MOST IMPORTANT:
Do NOT upload a .env to any repository!
So set up a .gitignore at root with "<path>\.env"
<path>: The path, starting at repository root, to your .env
Example:
/src/\.env

.env files are uses to store passwords,
keyphrases and other information, 
that should NOT end up in a repository, that anyone might acces.

(Keep in mind that files starting with . are hidden by default.
Your file Explorer should have an option for showing hidden files.)

For the context of our Docker Project, this file will containe login data.

A docker-compose will automatically look for a .env inside the same folder.
It will include the variables stored there, 
and substitute them in their code, when the variables are called like:
${ENV_VAR_NAME}
This is done, when the
docker compose build
is called.

Take a look at the examples in this folder.
Normally, the name of them would just be
.env and .gitignore
