#!/usr/bin/env bash

set -uo pipefail
#-u (nounset): interrompe subito lo script se una variabile non è definita.
#-o pipefail: in una pipeline fa in modo che se uno dei comandi nella catena dà errore e gli altri no, l'intero comando fallisce.

usage () {
echo "Opzioni: -h, --help  Ecco le istruzioni"
echo "Usare: $0 <target> <start_port> <end_port>"
echo "Esempio target1: $0 192.168.1.1 20 80"
echo "Esempio target2: $0 localhost.localdomain 20 80"
}

#se $1 è -h o --help mostra le istruzioni ed esce.
#${1:-} restituisce stringa vuota se $1 non è passato, evitando l'errore di set -u.
if [[ "${1:-}" == "-h" || "${1:-}" == "--help" ]]; then
    usage
    exit 0
fi

#check presenza argomenti
#se un argomento su 3 manca, stampiamo le istruzioni e usciamo con errore (exit 1)

if [ $# -ne 3 ]; then
    usage
    exit 1
fi

#check
#sanificazione IP e hostname

if ! [[ "$1" =~ ^((25[0-5]|2[0-4][0-9]|1[0-9]{2}|[1-9]?[0-9])\.){3}(25[0-5]|2[0-4][0-9]|1[0-9]{2}|[1-9]?[0-9])$ || "$1" =~ ^[a-z]+(\.[a-z]+){0,2}$ ]]; then
   echo "Attenzione: target inserito (ip o hostname) non valido"
   usage
   exit 1
fi

#se IP o hostname irraggiungibili

if ! ping -c 1 -W 1 "$1" > /dev/null 2>&1; then
    echo "Attenzione: host '$1' irraggiungibile."
    exit 1
fi

#sanificazione range di porte
#controllo con una regex che $2 e $3 contengano solo cifre (0-9)
#controllo anche che le porte non inizino con la cifra 0

if ! [[ "$2" =~ ^[1-9][0-9]*$ ]] || ! [[ "$3" =~ ^[1-9][0-9]*$ ]]; then
    echo "Attenzione: Le porte devono essere numeri interi positivi e la prima cifra ≠ da 0."
    exit 1
fi

#controllo i limiti delle porte di rete (da 1 a 65535)
#controllo che $2 non è  > di $3
#-lt = less than | -gt = greater than

if [ "$2" -lt 1 ] || [ "$3" -gt 65535 ] || [ "$2" -gt "$3" ]; then
    echo "Errore: Il range deve essere tra 1 e 65535 e la porta iniziale deve essere <= della finale."
    exit 1
fi

target=$1
start_port=$2
end_port=$3

#utilizzo il ciclo for per la scansione
#-G 1: timeout di connessione di nc su macOS.
#xargs: legge i numeri di porta uno dopo l'altro per eseguire il comando che segue.
#-P 50: dice a xargs di lavorare in parallelo avviando fino a 50 processi insieme per ottimizzare i tempi.
#-I {} definisce un segnaposto (placeholder) che viene sostituito con ogni input ricevuto dal ciclo.
#bash -c ': avvia una nuova shell Bash dove esegue il codice incluso nei due apici.
#_ "$target" {}: passa gli argomenti $target e il numero di porta alla subshell lanciata da bash -c.
# _ ($0). È un segnaposto che rappresenta il nome dello script;
# "$target" ($1). Passa l'indirizzo IP o l'hostname dentro la subshell.
# {} (diventa $2). È il segnaposto di xargs -I {} che viene sostituito con ogni numero di porta corrente.

for (( porta=start_port; porta<=end_port; porta++ )); do
    echo "$porta"
done | xargs -P 50 -I {} bash -c '
    if nc -w 1 "$1" "$2" < /dev/null &> /dev/null; then
        echo "Porta $2 APERTA"
    fi
    ' _ "$target" {}
exit 0


