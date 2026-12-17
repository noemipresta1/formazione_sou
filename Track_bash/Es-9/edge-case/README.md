
## In questo script stiamo implementando delle utility necessarie a renderlo più sicuro ed efficiente nella sua eseguibilità:

* **Funzione `usage()`:** fornisce un esempio pratico e le opzioni disponibili.

```
usage () {
echo "Uso: $0 <target> <start_port> <end_port>"
echo "Esempio: $0 192.168.1.1 20 80"
echo "Opzioni: -h, --help  Ecco le istruzioni"
}

```

* **`-h` / `--help`:** lanciando lo script seguito dalla richiesta di aiuto da parte dell'utente (-h o --help), viene richiamata la funzione usage che stampa a schermo le info contenute a supporto.

```
if [[ "$1" == "-h" || "$1" == "--help" ]]; then
    usage
    exit 0
fi
```

* **Controllo degli errori (`set -uo pipefail`)** In questo modo viene attivata la modalità di Bash che previene comportamenti imprevisti e gestisce gli *edge case*:
* **`-u` (`nounset`):** interrompe lo script se si utilizza una variabile non definita o vuota.
* **`-o pipefail`:** Una pipeline restituisce un codice di errore se uno qualsiasi dei comandi concatenati fallisce.

* **Sanificazione target: aggiunta regex per matchare anche hostname con (lettere e opzionalmente uno o due punti).** <br>
`"$target" =~ ^[a-z]+(\.[a-z]+){0,2}$`

* **Sanificazione range porte: modificata regex affinché venga esclusa un'ipotetica cifra 0 iniziale.** <br>
* `^[1-9][0-9]*$`

* **Esecuzione parallela (`xargs -P`)** Invece di testare una porta alla volta, lo script utilizza **`xargs -P 50`** per avviare **50 processi in parallelo**. Questo permette di ridurre i tempi di scansione.

```
for (( p=start_port; p<=end_port; p++ )); do
    echo "$p"
done | xargs -P 50 -I {} bash -c '
    if nc -w 1 "$1" "$2" < /dev/null &> /dev/null; then
        echo "Porta $2 APERTA"
    fi
' _ "$target" {}

exit 0
```
