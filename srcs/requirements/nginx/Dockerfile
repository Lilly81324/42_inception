FROM debian:bookworm-20251117-slim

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
# If this fails, make sure to add put the certificate and key
# into the directory as specified here:
COPY ./tools/ssl/server.key /etc/nginx/ssl/server.key
COPY ./tools/ssl/server.crt /etc/nginx/ssl/server.crt

# Delte old nginx config
RUN rm -f /etc/nginx/nginx.conf
# Delete old html files
RUN rm -rf /usr/share/nginx/html
RUN mkdir /usr/share/nginx/html

# Copy NGINX Config into Docker
COPY ./tools/nginx.conf /etc/nginx/nginx.conf
# Copy all html files into target
COPY ./tools/html /usr/share/nginx/html

# Open port for binding to Host Machine
EXPOSE 443

# Run nginx as main process, so the Docker doesnt stop
CMD ["nginx", "-g", "daemon off;"]