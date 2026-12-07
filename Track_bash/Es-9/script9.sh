#!/usr/bin/env bash

# 1. Raccolta argomenti
# $0 è il nome dello script
# $1, $2, $3 sono i primi tre parametri passati

target=$1
start_port=$2
end_port=$3

# 2. Check presenza argomenti
if [ $# -ne 3 ]; then
    echo "Correggi: $0 <IP> <start port> <end port>"
    exit 1
# Se un argomento su 3 manca, stampiamo le istruzioni e usciamo con errore (exit 1).
fi

#  3. Sanificazione IP
if ! [[ $target =~ ^((25[0-5]|2[0-4][0-9]|1[0-9]{2}|[1-9]?[0-9])\.){3}(25[0-5]|2[0-4][0-9]|1[0-9]{2}|[1-9]?[0-9])$ ]]; then
    echo "IP non valido."
   exit 1
fi

# 4. Sanificazione range di porte
# controllo con una regex che start_port e end _port contengano solo cifre (0-9).
if ! [[ "$start_port" =~ ^[0-9]+$ ]] || ! [[ "$end_port" =~ ^[0-9]+$ ]]; then
    echo "Attenzione: Le porte devono essere numeri interi positivi."
    exit 1
fi
# controllo i limiti delle porte di rete (da 1 a 65535).
# controllo che la porta iniziale non è  > di quella finale.
if [ "$start_port" -lt 1 ] || [ "$end_port" -gt 65535 ] || [ "$start_port" -gt "$end_port" ]; then
# -lt = less than | -gt = greater than.
  echo "Errore: Il range deve essere tra 1 e 65535 e la porta iniziale deve essere <= della finale."
    exit 1
fi

# 5. Utilizzo il ciclo for per la scansiione
    echo "Avvio scansione su $target dalla porta $start_port alla $end_port…" 
#viene creata la variabile “porta” a cui viene dato il valore iniziale (start_port), si avvia un ciclo che parte da questa variabile e incrementa di 1 a ogni giro finché non raggiunge il valore di end_port.
for (( porta=start_port; porta<=end_port; porta++ )); do 
# lancio netcat sulla porta corrente: 
  nc -w 1 "$target" "$porta" </dev/null &>/dev/null

#nc tenta di aprire una connessione TCP verso l'IP o il dominio $target sulla porta corrente.
# -w 1: timeout di 1 secondo per non restare bloccati su porte filtrate 
# < /dev/null: serve a chiudere l'input di nc, altrimenti nc resterebbe in attesa di input da tastiera. 
# >/dev/null 2>&1: nasconde sia eventuali messaggi di risposta del server sia gli eventuali messaggi di errore di connessione.

if [ $? -eq 0 ]; then 
    echo "Porta $porta aperta" 
  
  done
fi

# $? contiene il codice di uscita dell'ultimo comando eseguito (nc). 
# Se esce 0, la connessione è riuscita (porta aperta). 


