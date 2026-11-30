# Report esercizi - Noemi
## In questa cartella ho raccolto l'esercizio n.1 della track extra bash.

***Esercizio 1:** Illustrare almeno 2 casi in cui il comando touch può generare errori.*

* Nel primo caso ho provato a creare un nuovo file vuoto attraverso il comando
  
```
touch cartellaprova/fileprova.txt
```
chiedendo di inserirlo in una cartella (che ancora non esiste). In questo caso l'errore generato è "No such file or directory" perchè la cartella non è stata trovata.

* Nel secondo caso ho modificato i permessi relativi al file "fileprova.txt" rimuovendo quello di scrittura

 ```
chmod -w fileprova.txt
 ```

 Come possiamo vedere con 
 
 ```
ls -l fileprova.txt
```

i permessi sono stati modificati ma visto che l'utente che ha creato il file sono io mi permette di utilizzare touch come modifica di timestamp, (se fosse stato creato da un altro utente avrebbe generato errore di permesso negato).

* Dunque ora non ho più il permesso di scrittura, cosi nel terzo caso ho provato a dare il comando

```
echo "ciao" > fileprova.txt
```
(andando a sostituire il contenuto del testo all'interno del file). L'errore generato è "permission denied".
