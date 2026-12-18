#!/bin/bash

NOME="container-pingpong"

#ciclo impedisce allo script di fermarsi dopo aver passato il container una sola volta
while true; do

  #considera ATTIVO a giro nodo1 e nodo2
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
