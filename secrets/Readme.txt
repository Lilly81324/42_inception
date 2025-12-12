This folder is a place to copy paste all secret data, needed for Inception.
This includes things like ssl certificate and key.
The data will be copied from here,
to the place it needs to be,
when "make" is run.


Generate your own server.crt and server.key with
openssl req -x509 -sha256 -days 356 -nodes -newkey rsa:2048 -subj \
"/CN=<secret_key>" \
-keyout ./server.key -out ./server.crt
Except replace
<secret_key> with some keyphrase that you have to keep private.
Your network is only as safe as this keyphrase

For the .env make a file based on how template.env looks like.
Except add the blank fields with arbitrary text

This requires:
.env
server.crt
server.key
