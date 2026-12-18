## In questo progetto andiamo a creare due nodi Linux con all'interno Docker, i quali gireranno alternatamente ogni 60 secondi il container ealen/echo-server.

## Procedimento
**1.** Come prima cosa **vado a creare e a spostarmi in una cartella del progetto che chiamerò *vagrant-pingpong*.** <br>
**2. Genero un vagrantfile** in cui vado a creare e configurare i due nodi: <br>
**2.1. Il sistema operativo:** `config.vm.box = "ubuntu/jammy64"`<br>
scarica e installa Ubuntu su entrambe le macchine. <br>
**2.2. Installazione Docker:** `config.vm.provision "docker"`<br>
installa automaticamente Docker su entrambi i nodi al primo avvio. <br>
**2.3. Creazione del container:** `docker run -d --name container-pingpong -p 8080:80 ealen/echo-server`<br>
Il comando avvia in background un container Docker chiamato container-pingpong basato sull'immagine ealen/echo-server, rendendolo accessibile localmente sulla porta 8080. (ealen/echo-server: È il nome dell'immagine Docker da utilizzare) <br>
**2.4. Definizione dei due nodi:** `config.vm.define`<br>
I blocchi creano nodo1 e nodo2 e assegnano a ciascuno un indirizzo IP privato per poter comunicare nella stessa rete locale.

# vagrantfile

```
Vagrant.configure("2") do |config|
# Immagine di base per entrambi i nodi
  config.vm.box = "ubuntu/jammy64"
  config.vm.provision "docker"
config.vm.provision "shell", inline: "docker run -d --name container-pingpong -p 8080:80 ealen/echo-server

# Creazione nodo 1
  config.vm.define "nodo1" do |nodo1|
    nodo1.vm.hostname = "nodo1"
    nodo1.vm.network "private_network", ip: "192.168.56.11"
  end

# Creazione nodo 2
  config.vm.define "nodo2" do |nodo2|
    nodo2.vm.hostname = "nodo2"
    nodo2.vm.network "private_network", ip: "192.168.56.12"
  end
end
```

**3.** Vado a **creare lo script in Bash** che comunicherà ai due nodi cosa fare e lo lancerò dopo aver avviato le due vm con `vagrant up`.<br>
**3.1** Attraverso il ciclo (**while true**) lo script ripete le operazioni all'infinito finché non viene fermato manualmente. <br>
**3.2 Alternanza dei nodi:** `for ATTIVO in nodo1 nodo2` sceglie a ogni giro quale nodo deve essere attivo. <br>
**3.3** La riga `SPENTO=(["ATTIVO" = "nodo1" ] && echo "nodo2" || echo "nodo1")` decide che l'altro nodo sarà quello (SPENTO). <br>
**3.4 Pingpong del container:** Lo script si collega ai due nodi con SSH: <br>
*Sul nodo SPENTO ferma il container con `docker stop`. <br>
*Sul nodo ATTIVO avvia il container con `docker start`. <br>
**3.5** Pausa `sleep 60`. Rimane in attesa per 60 secondi e poi ripete il ciclo invertendo le attività di nodo1 e nodo2.

# script (container-pingpong.sh)
```
#!/bin/bash

NOME="container-pingpong"

#ciclo while true che (sempre vero) impedisce allo script di fermarsi dopo aver passato il container una sola volta
while true; do

  #a ogni giro cambia valore della variabile $ATTIVO
  for ATTIVO in nodo1 nodo2; do

    #condizione se...allora...altrimenti
    SPENTO=$([ "$ATTIVO" = "nodo1" ] && echo "nodo2" || echo "nodo1")

    #chiede al computer orario attuale
    echo "[$(date +%T)] START su $ATTIVO | STOP su $SPENTO"

    #entra nella vm $SPENTO ed esegue il comando tra "" quindi spegna il container
    vagrant ssh "$SPENTO" -c "docker stop $NOME" 2>/dev/null

    #entra nella vm $ATTIVO e accende il container
    vagrant ssh "$ATTIVO" -c "docker start $NOME"

    #mette lo script in pausa per 60 sec(in questo min il container resta acceso su $ATTIVO)
    sleep 60

  done
done
```
<br>

**Quello che otterremo risulterà più o meno in questo modo:** <br>

```
noemip@MBP-di-Noemi vagrant-pingpong % ./container-pingpong.sh   
[11:39:48] START su nodo1 | STOP su nodo2
container-pingpong
container-pingpong
[11:40:54] START su nodo2 | STOP su nodo1
container-pingpong
container-pingpong
[11:42:12] START su nodo1 | STOP su nodo2
container-pingpong
container-pingpong
```
