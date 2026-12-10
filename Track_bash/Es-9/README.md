## Report esercizi - Noemi

# In questa cartella ho raccolto l'esercizio 9 della track extra bash.

* ***Esercizio n.9:*** 

Questo script in Bash emula un port scanner che utilizza il comando nc (Netcat) per testare porte e connessioni, eseguendo la scansione di un range di porte e mostrando quali di queste sono aperte.

## Customizzazione
Possiamo indicare i valori subito dopo il nome dello script, ad esempio:

```
./portsc.sh 192.168.3.99 20 80
```

(Nel nostro caso possiamo inserire l'IP della VM target)

## Sanificazione 
La sanificazione dell'input consiste nel verificare che i dati inseriti dall'utente siano sicuri e corretti prima di lanciare lo script, così da interromperne l'esecuzione se i dati non sono validi.
Senza questi controlli lo script potrebbe generare comportamenti imprevisti.

## Svolgimento
* ***Per prima cosa controllo il numero di argomenti passati allo script***, ne richiede tre: <br>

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

* ***Verifico che l'indirizzo IP sia valido:***
```
if ! [[ "$target" =~ ^((25[0-5]|2[0-4][0-9]|1[0-9]{2}|[1-9]?[0-9])\.){3}(25[0-5]|2[0-4][0-9]|1[0-9]{2}|[1-9]?[0-9])$ ]]; then
   echo "IP non valido."
   exit 1
fi
```
<br>

* ***Verifico il range di porte***

1. Controllo che la porta iniziale e la porta finale contengano solo cifre:

```
if ! [[ "$start_port" =~ ^[0-9]+$ ]] || ! [[ "$end_port" =~ ^[0-9]+$ ]]; then
   echo "Attenzione: Le porte devono essere numeri."
   exit 1
fi 
```
<br>

2. Controllo i limiti delle porte di rete (da 1 a 65535). <br>
3. Controllo che la porta iniziale non sia > di quella finale. <br>
```
if [ "$start_port" -lt 1 ] || [ "$end_port" -gt 65535 ] || [ "$start_port" -gt "$end_port" ]; then
   echo "Errore: Il range deve essere tra 1 e 65535 e la porta iniziale deve essere <= della finale."
   exit 1
fi
```

* ***Parte il ciclo for con comando nc per la scansione***
  
Viene creata la variabile “porta” a cui viene dato il valore iniziale (start port), si avvia un ciclo che parte da questa variabile e incrementa di 1 a ogni giro finché non raggiunge il valore di end port.


```
echo "Avvio scansione su $target dalla porta $start port alla $end_port…"

for (( porta=start_port; port<=end_port; porta++ )); do
   nc -w 1 "$target" "$porta" < /dev/null &>/dev/null
   if [ $? -eq 0 ]; then
      echo "porta $porta aperta"
   fi
done
exit 0
```

***nc*** tenta di aprire una connessione TCP verso l'IP sulla porta corrente. <br>
***-w 1***: timeout di 1 secondo per non restare bloccati su porte filtrate.<br>
***&>/dev/null***: nasconde sia eventuali messaggi di risposta del server sia gli eventuali messaggi di errore di connessione. <br>
***$?*** contiene il codice di uscita dell'ultimo comando eseguito (nc). <br>
Se esce ***0***, la connessione è riuscita (porta aperta). 
