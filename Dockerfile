# Use the official Ubuntu image
FROM apache:latest

# Avoid prompts from apt
ENV DEBIAN_FRONTEND=noninteractive

# Install Apache (httpd)
RUN apt-get update && \
    apt-get install -y apache2 && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Copy local index.html to the web root
COPY index.html /var/www/Docker-file/html/index.html

# Expose port 80 for the web server
EXPOSE 80

# Start Apache in the foreground to keep the container alive
CMD ["apachectl", "-D", "FOREGROUND"]