# 1° esercizio della track extra Git

## Simulare un merge conflict tra due branch. Dare evidenza dall'intera sessione Git, l'errore riscontrato e risoluzione del conflitto.

* Viene creato **branch_one**, ci si sposta all'interno e si crea il file **bond.txt**
```
noemip@MBP-di-Noemi hello-world % git checkout -b branch_one
Switched to a new branch 'branch_one'
noemip@MBP-di-Noemi hello-world % echo "My name is" > bond.txt
noemip@MBP-di-Noemi hello-world % git add bond.txt
noemip@MBP-di-Noemi hello-world % git commit -m "Add bond.txt"
```

* Viene creato **branch_two**, ci si sposta all'interno e si modifica il file **bond.txt**
```
noemip@MBP-di-Noemi hello-world % git checkout -b branch_two
Switched to a new branch 'branch_two'
noemip@MBP-di-Noemi hello-world % echo "My name is Bond" > bond.txt
noemip@MBP-di-Noemi hello-world % git commit -am "Update bond.txt with name"
```

* Si torna sul branch iniziale **(branch_one)** e si modifica il file **bond.txt**
```
noemip@MBP-di-Noemi hello-world % git checkout branch_one
Switched to branch 'branch_one'
noemip@MBP-di-Noemi hello-world % echo "My name is Bond, James Bond" > bond.txt
noemip@MBP-di-Noemi hello-world % git commit -am "Update bond.txt with full name"
```

* Si fa il **merge** dei due branch ma si genera un conflitto:
```
noemip@MBP-di-Noemi hello-world % git merge branch_two
Auto-merging bond.txt
CONFLICT (content): Merge conflict in bond.txt
Automatic merge failed; fix conflicts and then commit the result.
```
# Conflitto riscontrato
Se lo stesso punto dello stesso file è modificato in modo diverso, Git si ferma, non sapendo quale modifica scegliere.
* versione file bond.txt iniziale: "My name is"
* versione file bond.txt con modifica in *branch_two*: **"My name is Bond"**
* versione file bond.txt con modifica in *branch_one*: **"My name is Bond, James Bond"**

# Risoluzione conflitto <br>
si modifica il file tenendo la versione che si preferisce, poi git add segna il file come risolto e git commit conclude il merge.
```
noemip@MBP-di-Noemi hello-world % vi bond.txt
noemip@MBP-di-Noemi hello-world % git add bond.txt
noemip@MBP-di-Noemi hello-world % git commit -m "fix"
```

* **Verifiche**
```
noemip@MBP-di-Noemi hello-world % git status
On branch branch_one
nothing to commit, working tree clean

noemip@MBP-di-Noemi hello-world % git log --oneline --graph --all -n 4

*   930730f (HEAD -> branch_one) fix
|\  
| * 5ef32bc (branch_two) Update bond.txt with name
* | 9eeff33 Update bond.txt with full name
|/  
* b6753c1 Add bond.txt
```
