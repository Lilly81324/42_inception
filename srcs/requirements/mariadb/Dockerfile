FROM debian:bookworm-20251117-slim

# Check for updates
RUN apt update

# Install MariaDB 
RUN apt install -y mariadb-server gettext-base systemd

WORKDIR /var/simple

COPY . .

# Set config for Mariadb
RUN cat ./conf/new.cnf > /etc/mysql/mariadb.conf.d/50-server.cnf

RUN mkdir -p /run/mysqld

RUN chown -R mysql:mysql /run/mysqld

CMD ["./tools/run.sh"]