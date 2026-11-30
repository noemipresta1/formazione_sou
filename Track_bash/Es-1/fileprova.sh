touch cartellaprova/fileprova.txt     #provo a creare il fileprova.txt dentro a una cartella non ancora esistente, (primo un errore)

touch fileprova.txt                   #creo il file fileprova.txt

ls -l fileprova.txt                   #verifico i permessi di questo file

chmod -w fileprova.txt                #modifico i permessi rimuovendo quello di scrittura

touch fileprova.txt                   #il timestamp funziona

echo "ciao" > fileprova.txt           #non è possibile scrivere nel file dopo la modifica sul permesso w, (secondo errore)
