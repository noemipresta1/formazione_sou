# Esercizio bonus:

**Scrivere tre regex diverse che grabbino SOLO gli ip privati; Unire le tre regex in una sola e testarle su regex101 con questo testo:**

*"Il mio indirizzo è 192.168.20.4 - sto provando a pingare il mailserver 10.0.0.1 passando per il proxy 172.16.0.5. Il mio indirizzo pubblico è 51.34.2.28"*

(IP pubblico non deve matchare).

````
Private IP address
10.0.0.0 - 10.255.255.255 
172.16.0.0 - 172.31.255.255
192.168.0.0 - 192.168.255.255
````

# Prima regex

<pre>
$ grep -E '10(\.(25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9])){2}\.(25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9])' regexx.txt
Il mio indirizzo è 192.168.20.4 - sto provando a pingare il mailserver <b><mark>10.0.0.1</mark></b> passando per il proxy 172.16.0.5 Il mio indirizzo pubblico è 51.34.2.28
</pre>

La regex matcha tutti gli indirizzi IPv4 riservati alle reti private da ***10.0.0.0 a 10.255.255.255***
* **Il 1° ottetto** è fisso a `10`; <br>
* **Il 2°-3° ottetto** <br>
`\.` Cerca il punto separatore. <br>
`(25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9])` Regola che accetta qualsiasi numero tra 0 e 255; <br>
`{2}` Ripete l'intero blocco per due volte.
* **Il 4° ottetto**
`\.(25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9])` Un punto seguito da un numero compreso tra 0 e 255.

# Seconda regex

<pre>
$ grep -E '172\.(1[6-9]|2[0-9]|3[0-1])(\.(25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9])){2}' regexx.txt
Il mio indirizzo è 192.168.20.4 - sto provando a pingare il mailserver 10.0.0.1 passando per il proxy <b><mark>172.16.0.5</mark></b> Il mio indirizzo pubblico è 51.34.2.28.
</pre>

La regex matcha tutti gli indirizzi IPv4 riservati alle reti private da ***172.16.0.0 a 172.31.255.255***
* **Il 1° ottetto** è fisso a `172`; <br>
`\.` Cerca il punto separatore. <br>
* **Il 2° ottetto** <br>
`(1[6-9]|2[0-9]|3[0-1])` Regola che accetta numeri tra 16 e 31. <br>
* **Il 3°-4° ottetto** <br>
`\.` Punto separatore prima dell'ottetto; <br>
`(25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9])` Regola che accetta qualsiasi numero tra 0 e 255; <br>
`{2}` Ripete l'intero blocco per 2 volte.

# Terza regex

<pre>
$ grep -E '192\.(168)(\.(25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9])){2}' regexx.txt
Il mio indirizzo è <b><mark>192.168.20.4</mark></b> - sto provando a pingare il mailserver 10.0.0.1 passando per il proxy 172.16.0.5 Il mio indirizzo pubblico è 51.34.2.28 
</pre>

La regex matcha tutti gli indirizzi IPv4 riservati alle reti private da ***192.168.0.0 a 192.168.255.255***
* **Il 1° ottetto** è fisso a `192`; <br>
`\.` Cerca il punto separatore. <br>
* **Il 2° ottetto** <br>
`(168)` Impone che il secondo ottetto sia 168.
* **Il 3°-4° ottetto** <br>
`(\.25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9])` Un punto seguito da un numero compreso tra 0 e 255. <br>
`{2}` Ripete l'intero blocco per 2 volte.

# Quarta regex

<pre>
$ grep -E '(10(\.(25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9]))|172(\.(1[6-9]|2[0-9]|3[0-1]))|192(\.168))(\.(25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9])){2}' regexx.txt
Il mio indirizzo è <b><mark>192.168.20.4</mark></b> - sto provando a pingare il mailserver <b><mark>10.0.0.1</mark></b> passando per il proxy <b><mark>172.16.0.5</mark></b> Il mio indirizzo pubblico è 51.34.2.28
</pre>

La regex matcha gli indirizzi IPv4 riservati alle reti private di tutti e tre i blocchi. <br>
Per realizzarla ho scomposto la regex fissando i primi ottetti rispettivamente a 10;172;192 seguiti dai loro rispettivi secondi ottetti, dunque:

* **Il 1°-2° ottetto** <br>
`(10(\.(25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9]))` ovvero ***10.(0-255)***; <br>
`172(\.(1[6-9]|2[0-9]|3[0-1]))` ovvero ***172.(16-31)***; <br>
`192(\.168))` ovvero ***192.168***. <br>
* **Il 3°-4° ottetto** <br>
`(\.(25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9]))` Un punto seguito da un numero compreso tra 0 e 255. <br>
`{2}` Ripete l'intero blocco per 2 volte.

**Questa regex presenta però un limite, matcha anche dei falsi positivi perciò andiamo a formularne una che risolva questo problema:**

# Regex con lookaround
La regex matcha gli indirizzi IPv4 riservati alle reti private di tutti e tre i blocchi ma senza includere altre cifre precedenti o successive al risultato finale. <br>

```
(?<![0-9])(10(\.(25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9]))|172(\.(1[6-9]|2[0-9]|3[0-1]))|192(\.168))(\.(25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9])){2}(?![0-9])
```

`(?<![0-9])` ***Lookbehind negativo*** trova X solo se non è preceduto da Y. <br>
`(?![0-9])`  ***Lookahead negativo*** trova X solo se non è seguito da Y.
