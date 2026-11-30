#!/bin/bash

if [ "$#" -ne 1 ]; then                                                    #se gli argomenti passati allo script sono diversi da 1, allora
    echo "Attenzione al numero di argomenti inseriti." >&2
    exit 1
fi

numero=$1

if ! [[ "$numero" =~ ^[1-9][0-9]*$ ]]; then                                #se $numero non rispetta lo schema (!) di numero intero positivo, allora
    echo "Attenzione,'$numero' non è un numero intero positivo." >&2
    exit 1
fi

for (( i=1; i<=N; i++ )); do       #viene creato i, un contatore che partendo da 1 aumenta di 1 ad ogni giro
    if (( i % 2 == 0 )); then      #continua a ripetere le istruzioni fino a quando i<=numero, ovvero i non supera il valore della variabile numero
                                   #L'operatore % calcola il resto della divisione tra i e 2: se il resto è 0, allora stampa "pari" altrimenti "dispari"
        echo "$i: Pari" 
    else
        echo "$i: Dispari"
    fi
done

exit 0
