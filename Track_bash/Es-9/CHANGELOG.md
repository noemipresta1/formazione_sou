# Changelog

Tutte le modifiche che riguardano il file `portscan.sh` sono documentate qui.

## - 2026-12-21

### Added
- Funzione usage con opzioni `-h`/`--help`
- Scansione parallela delle porte con `xargs -P`
- Implementazione target (aggiunta hostname)
- Controllo raggiungibilità con `ping -c 1 -W 1 "$1"` e messaggio `Attenzione: host '$1' irraggiungibile`
- Controllo degli errori con `set -uo pipefail` per gestire gli edge case

### Changed
- Spostati tutti i controlli di validazione direttamente su `$1`, `$2` e `$3` prima dell'assegnazione di `target`, `start_port` ed `end_port` spostata in fondo allo script, subito prima del ciclo
- Aggiornata la regex delle porte (zero iniziali)
- ${1:-} modifica per spostamento set -uo pipefail dopo lo shebang

### Fixed
- Spostato `set -uo pipefail` all'inizio dopo lo shebang e assicurato il controllo iniziale di `-h`/`--help` con `"${1:-}"` per non andare in contro ad errori di variabile non definita in assenza di argomenti
