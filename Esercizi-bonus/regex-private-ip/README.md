#Esercizio bonus:

## **Scrivere tre regex diverse che grabbino SOLO gli ip privati; Unire le tre regex in una sola e testarle su regex101 con questo testo:**

*"Il mio indirizzo è 192.168.20.4 - sto provando a pingare il mailserver 10.0.0.1 passando per il proxy 172.16.0.5. Il mio indirizzo pubblico è 51.34.2.28"*

(IP pubblico non deve matchare).

````
Private IP address
10.0.0.0 - 10.255.255.255 
172.16.0.0 - 172.31.255.255
192.168.0.0 - 192.168.255.255
````

* Prima regex per ***ip 10.0.0.0 - 10.255.255.255***

<pre>
$ grep -E '10(\.(25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9])){2}\.(25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9])' regexx.txt
Il mio indirizzo è 192.168.20.4 - sto provando a pingare il mailserver <b><mark>10.0.0.1</mark></b> passando per il proxy 172.16.0.5 Il mio indirizzo pubblico è 51.34.2.28
</pre>

* Seconda regex per ***ip 172.16.0.0 - 172.31.255.255***

<pre>
$ grep -E '172\.(1[6-9]|2[0-9]|3[0-1])(\.(25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9])){2}' regexx.txt
Il mio indirizzo è 192.168.20.4 - sto provando a pingare il mailserver 10.0.0.1 passando per il proxy <b><mark>172.16.0.5</mark></b> Il mio indirizzo pubblico è 51.34.2.28.
</pre>


* Terza regex per ***ip 192.168.0.0 - 192.168.255.255***

<pre>
$ grep -E '192\.(168)(\.(25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9])){2}' regexx.txt
Il mio indirizzo è <b><mark>192.168.20.4</mark></b> - sto provando a pingare il mailserver 10.0.0.1 passando per il proxy 172.16.0.5 Il mio indirizzo pubblico è 51.34.2.28 
</pre>

* ***Regex finale:***

<pre>
$ grep -E '(10(\.(25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9]))|172(\.(1[6-9]|2[0-9]|3[0-1]))|192(\.168))(\.(25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9])){2}' regexx.txt
Il mio indirizzo è <b><mark>192.168.20.4</mark></b> - sto provando a pingare il mailserver <b><mark>10.0.0.1</mark></b> passando per il proxy <b><mark>172.16.0.5</mark></b> Il mio indirizzo pubblico è 51.34.2.28
</pre>


