#!/bin/bash

#quali sono i file da eliminare nella cartella /var/log vecchi più di 30 giorni
sudo find /var/log -type f -mtime +30

#script di pulizia
sudo find /var/log -type f -mtime +30 -delete

#lo rendo eseguibile 
sudo chmod +x log.sh

#istruisco pianificatore di sistema per far partire lo script ogni lunedì mattina alle 06.30h reindirizzando l'esito in un file di log.
30 6 * * 1 /home/noemi/log.sh > /var/log/pulizia_script.log

#verifico che la pianificazione è andata a buon fine
sudo crontab -l 30 6 * * 1 /home/noemi/log.sh > /var/log/pulizia_script.log
