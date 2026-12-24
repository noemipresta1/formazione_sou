# Esercizio n.5 Git
**Obiettivo 1:** Individuare i comandi necessari per creare un secondo repository remoto oltre a quello principale. <br>
**Obiettivo 2:** Eseguire pull e push puntando ai diversi remote configurati ed effettuare il mirroring completo di un repository A verso un repository B. <br>
**Obiettivo 3:** Gestire un eventuale conflitto creatosi tra i due repository.

# Svolgimento e comandi utilizzati

## 1. **Inizializzazione e configurazione dei remote:** <br>
Creazione della directory locale di lavoro e collegamento ai due repository remoti
```
mkdir extra5-remote
cd extra5-remote
git init

# Aggiunta primo remote (repo hello-world)
git remote add hello-world https://github.hello-world.com

# Aggiunta secondo remote (repo hello-earth)
git remote add hello-earth https://github.hello-earth.com

# Verifica remote configurati
git remote -v
```
## 2. Pull dal primo remote (repo hello-world)

Scaricamento contenuto in repository hello-world nella cartella locale:

```#la prima volta che colleghi un progetto locale a un repository remoto che contiene già dei file
git pull hello-world main --allow-unrelated-histories --no-rebase
```
Creazione di un nuovo file in locale e invio verso hello-world:
```
echo "prova push su hello-world" >> remote.txt
git add remote.txt
git commit -m "aggiunto remote.txt"
git push hello-world main
```

## Mirroring verso il secondo remote (repo B)
Replicazione di tutta la cronologia, i branch (se esistono) e i file di hello-world all'interno di hello-earth:
```
git push --mirror hello-earth
```

## 3.Vediamo un caso in cui si riscontra un conflitto

## Aggiunta di una riga al file remote.txt e invio al primo repository remoto

```
git checkout main
echo "prima prova push su hello-world" >> remote.txt
git add .
git commit -m "add edit"
git push hello-world main
```

## Aggiornamento dal remoto hello-earth e invio di una nuova modifica

```
git pull hello-earth main
echo "seconda prova push su hello-earth" >> remote.txt
#prepara tutti i file nuovi o modificati nella cartella attuale per essere salvati, inserendoli nell'area di staging.
git add .
git commit -m "edit on hello-earth"
git push hello-earth main
```

##  Sincronizzazione dello stato con `hello-world/main`:
```
git fetch --all
git reset --hard hello-world/main
```

## Conflitto riscontrato durante il push
Tentando di inviare nuovamente le modifiche a `hello-earth` dopo il reset, Git ha bloccato l'operazione perché la cronologia locale risultava indietro rispetto al remoto:
```text
conflitto: git push hello-earth main
 ! [rejected]        main -> main (non-fast-forward)
error: failed to push some refs to 'https://github.com/noemipresta1/hello-earth'
```

## Scarico e provo a unire le modifiche di hello-earth per risolvere l'errore
```
git pull hello-earth main --no-rebase
```

## Aprire remote.txt e scegliere quali righe tenere:
```
git add remote.txt
git commit -m "risolto conflitto"
git push hello-earth main
```


