FROM debian:bookworm-20251117-slim

# Check for updates
RUN apt update

# Install MariaDB 
RUN apt install -y mariadb-server gettext-base systemd

WORKDIR /var/simple

COPY . .

RUN cat new.cnf > /etc/mysql/mariadb.conf.d/50-server.cnf

USER mysql

CMD ["./run.sh"]