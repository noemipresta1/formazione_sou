## Report esercizi - Noemi

# In questa cartella ho raccolto l'esercizio 9 della track extra bash.

***Esercizio n.9:*** 

Questo script in Bash emula un port scanner che utilizza il comando nc (Netcat) per testare porte e connessioni, eseguendo la scansione di un range di porte e mostrando quali di queste sono aperte.

***Funzione `usage()`:*** fornisce un esempio pratico e le opzioni disponibili.

```
usage () {
echo "Uso: $0 <target> <start_port> <end_port>"
echo "Esempio target1: $0 192.168.1.1 20 80"
echo "Esempio target2: $0 localhost.localdomain 20 80"
echo "Opzioni: -h, --help  Ecco le istruzioni"
}

```

**-h / --help:** lanciando lo script seguito dalla richiesta di aiuto da parte dell'utente, viene richiamata la funzione usage che stampa a schermo le info contenute a supporto. <br>
**"${1:-}"** se lanci lo script senza argomenti la variabile posizionale 1 non esiste e set -u farebbe interrompere subito lo script. <br>
Scrivendo ${1:-} stai dicendo: "se $1 è indefinito o vuoto, usa una stringa vuota "" al suo posto".
```
if [[ "${1:-}" == "-h" || "${1:-}" == "--help" ]]; then
    usage
    exit 0
fi
```
## Customizzazione
Possiamo indicare i valori subito dopo il nome dello script, ad esempio:

```
./portscan.sh 192.168.3.99 20 80
```

## Sanificazione 
La sanificazione dell'input consiste nel verificare che i dati inseriti dall'utente siano sicuri e corretti prima di lanciare lo script, così da interromperne l'esecuzione se i dati non sono validi.
Senza questi controlli lo script potrebbe generare comportamenti imprevisti.

## Svolgimento
***controllo il numero di argomenti passati allo script***, ne richiede tre: <br>

```
if [ $# -ne 3 ]; then
   echo "Correggi: $0 <IP> <start_port> <end_port>"
   exit 1
fi
```

```
target=$1 
start_port=$2 
end_port=$3 
```

***Controllo degli errori (`set -uo pipefail`)*** In questo modo viene attivata la modalità di Bash che previene comportamenti imprevisti e gestisce gli *edge case*:
* **`-u` (`nounset`):** interrompe lo script se si utilizza una variabile non definita o vuota.
* **`-o pipefail`:** Una pipeline restituisce un codice di errore se uno qualsiasi dei comandi concatenati fallisce.


***Verifico che l'indirizzo IP o l'hostname sia valido***
```
if ! [[ "$target" =~ ^((25[0-5]|2[0-4][0-9]|1[0-9]{2}|[1-9]?[0-9])\.){3}(25[0-5]|2[0-4][0-9]|1[0-9]{2}|[1-9]?[0-9])$ ]] || ! [[ "$target" =~ ^[a-z]+(\.[a-z]+){0,2}$ ]]; then
   echo "target non valido."
   exit 1
fi
```
<br>

***se IP o hostname irraggiungibili***

```
if ! ping -c 1 -W 1 "$target" > /dev/null 2>&1; then
    echo "Attenzione: host '$target' irraggiungibile."
    exit 1
fi
```
***Verifico il range di porte***

* Controllo che la porta iniziale e la porta finale contengano solo cifre e che la prima cifra non sia 0:

```
if ! [[ "$start_port" =~ ^[1-9][0-9]*$ ]] || ! [[ "$end_port" =~ ^[1-9][0-9]*$ ]]; then
   echo "Attenzione: Le porte devono essere numeri."
   exit 1
fi 
```
<br>

* Controllo i limiti delle porte di rete (da 1 a 65535). <br>
* Controllo che la porta iniziale non sia > di quella finale. <br>
```
if [ "$start_port" -lt 1 ] || [ "$end_port" -gt 65535 ] || [ "$start_port" -gt "$end_port" ]; then
   echo "Errore: Il range deve essere tra 1 e 65535 e la porta iniziale deve essere <= della finale."
   exit 1
fi
```

***Parte il ciclo for con comando nc per la scansione***
  
Viene creata la variabile “porta” a cui viene dato il valore iniziale (start port), si avvia un ciclo che parte da questa variabile e incrementa di 1 a ogni giro finché non raggiunge il valore di end port.
* **Esecuzione parallela (`xargs -P`)** Invece di testare una porta alla volta, lo script utilizza **`xargs -P 50`** per avviare **50 processi in parallelo**. Questo permette di ridurre i tempi di scansione.

```
echo "Avvio scansione su $target dalla porta $start_port alla $end_port…"`
for (( p=start_port; p<=end_port; p++ )); do
    echo "$porta"
done | xargs -P 50 -I {} bash -c '
    if nc -w 1 "$1" "$2" < /dev/null &> /dev/null; then 
        echo "Porta $2 APERTA"
    fi
' _ "$target" {}

exit 0
```
`if nc -G 1 "$1" "$2" < /dev/null &> /dev/null; then #timeout di connessione di nc su macOS.` 

***nc*** tenta di aprire una connessione TCP verso l'IP sulla porta corrente. <br>
***-w 1***: timeout di 1 secondo per non restare bloccati su porte filtrate.<br>
***&>/dev/null***: nasconde sia eventuali messaggi di risposta del server sia gli eventuali messaggi di errore di connessione. <br>
***$?*** contiene il codice di uscita dell'ultimo comando eseguito (nc). <br>
Se esce ***0***, la connessione è riuscita (porta aperta). <br>
**_ ($0)**. È un segnaposto che rappresenta il nome dello script; <br>
**"$target"** (**$1**). Passa l'indirizzo IP o l'hostname dentro la subshell. <br>
**{}** (diventa **$2**). È il segnaposto di xargs -I {} che viene sostituito con ogni numero di porta corrente.


