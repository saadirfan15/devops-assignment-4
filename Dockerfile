FROM ubuntu:latest

# Install NGINX
RUN apt-get update && \
    apt-get install -y --no-install-recommends nginx && \
    rm -rf /var/lib/apt/lists/*

# Remove the default site and add our own config
RUN rm -f /etc/nginx/sites-enabled/default
COPY mysite.conf /etc/nginx/conf.d/mysite.conf

# Copy the web page
COPY index.html /var/www/mysite/index.html

EXPOSE 80

# Run NGINX in the foreground so the container keeps running
ENTRYPOINT ["nginx", "-g", "daemon off;"]
