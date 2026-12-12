FROM nginx:alpine

# Remove default Nginx static assets
RUN rm -rf /usr/share/nginx/html/*

# Copy website files into the Nginx web root
COPY index.html /usr/share/nginx/html/
COPY images/ /usr/share/nginx/html/images/
COPY styles/ /usr/share/nginx/html/styles/

# Change Nginx listening port from 80 to 99
RUN sed -i 's/80;/99;/g' /etc/nginx/conf.d/default.conf

# Expose port 99
EXPOSE 99

# Start Nginx in the foreground
CMD ["nginx", "-g", "daemon off;"]
