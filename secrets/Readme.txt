This folder is a place to copy paste all secret data, needed for Inception.
This includes things like ssl certificate and key.
The data will be copied from here,
to the place it needs to be,
when "make" is run.


Ssl Certificates:
Generate your own server.crt and server.key with
openssl req -x509 -sha256 -days 356 -nodes -newkey rsa:2048 -subj \
"/CN=<secret_key>" \
-keyout ./server.key -out ./server.crt
Except replace
<secret_key> with some keyphrase that you have to keep private.
Your network is only as safe as this keyphrase

.Env file:
For the .env make a file based on how template.env looks like.
Except add the blank fields with chosen values.
The VOLUME_DIR has to be a path, 
where you want to store your files for this project.
It should not end in '/' and should be either an empty folder,
or one that does not exist.
Make sure, to set line 14 in the Makefile to the same value as in the .env
The fields that are called "..._MAIL" need to be set to an email.
Root and User Email MUST NOT be the same!
The other fields can be set however you want.

For more information, 
look at the README.md at the repositories root
