FROM debian:bookworm

# Update packages
RUN apt-get update

# Install Prerequisites
RUN apt --yes install curl gnupg2 ca-certificates lsb-release debian-archive-keyring

# Create signing key for NGINX
RUN curl https://nginx.org/keys/nginx_signing.key | gpg --dearmor | tee /usr/share/keyrings/nginx-archive-keyring.gpg >/dev/null

# Add NGINX to package list
RUN echo "deb [signed-by=/usr/share/keyrings/nginx-archive-keyring.gpg] http://nginx.org/packages/debian `lsb_release -cs` nginx" | tee /etc/apt/sources.list.d/nginx.list

# Update again
RUN apt update

# Install NGINX
RUN apt --yes install nginx

# Create ssl directory for NGINX
RUN mkdir /etc/nginx/ssl
# Copy Certificate and Key for NGINX
COPY ./ssl/server.key /etc/nginx/ssl/server.key
COPY ./ssl/server.crt /etc/nginx/ssl/server.crt

# Delte old nginx config
RUN rm -f /etc/nginx/nginx.conf
# Delte old nginx server config
RUN rm -f /etc/nginx/config.d/default.conf
# Delete old index file
RUN rm -f /usr/share/nginx/html/index.html

# Copy NGINX Config into Docker
COPY ./nginx_configs /etc/nginx/
# Copy Server Config into Docker
COPY ./server_configs /etc/nginx/conf.d
# Copy all html files into target
COPY ./html_pages /usr/share/nginx/html

# Open port for binding to Host Machine
EXPOSE 443

# Run nginx as main process, so the Docker doesnt stop
CMD ["nginx", "-g", "daemon off;"]