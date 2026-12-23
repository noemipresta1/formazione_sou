#creazione branch_one e file bond.txt
git checkout -b branch_one
echo "My name is" > bond.txt
git add bond.txt
git commit -m "Add bond.txt"

#creazione branch_two e modifica n.1 su bond.txt
git checkout -b branch_two
echo "My name is Bond" > bond.txt
git commit -am "Update bond.txt with name"

#modifica n.2 su bond.txt
git checkout branch_one
echo "My name is Bond, James Bond" > bond.txt
git commit -am "Update bond.txt with full name"

#merge tra i due branch
git merge branch_two

#risoluzione conflitto su bond.txt
#si modifica manualmente il file per rimuovere i marcatori e scegliere il testo definitivo
vi bond.txt
git add bond.txt
git commit -m "Risolto"

