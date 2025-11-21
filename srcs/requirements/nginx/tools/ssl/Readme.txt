Put your ssl certificate and ssl key in here,
named server.crt and server.key respectively.
Do NOT upload them, as that would be insecure.

Or generate your own with
openssl req -x509 -sha256 -days 356 -nodes -newkey rsa:2048 -subj "/CN=<secret_key>" -keyout ./server.key -out ./server.crt
Except replace
<secret_key> with some keyphrase that you have to keep private.
Your network is only as safe as this keyphrase