FROM debian:bookworm-20251208-slim

WORKDIR /var/www/html/html_data

RUN mkdir -p /var/www/html/sikunne.42.fr/static

COPY ./tools .

CMD ["./run.sh"]