#!/bin/bash

running=$ (uname -r | cut -d'-' -f1)  

#assegno alla variabile "running" la versione del kernel attualmente in esecuzione, tagliandola (a partire dal delimitatore "-") e tenendo soltanto il primo blocco dell'output.

nextboot=$(rpm -q kernel | cut -d'-'-f2 | sort -V I tail -n 1)

#alla variabile "nextboot" assegno il risultato che si ottiene interrogando il gestore dei pacchetti rpm sul kernel, prendendo la seconda parte del nome dei pacchetti (perchè iniziano con kernel-), si ordinano versionalmente e si prende l'ultima riga.

if [ "$running" = "$nextboot" ]; then
echo "VERO" else echo "FALSO"
#con l'istruzione "if" confronto le due stringhe e se risultano uguali, chiedo di stampare a schermo "VERO", altrimenti "FALSO".

fi

