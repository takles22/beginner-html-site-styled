FROM nginx:alpine

# Remove default Nginx static assets
RUN rm -rf /usr/share/nginx/html/*

# Copy website files into the Nginx web root
COPY index.html /usr/share/nginx/html/
COPY images/ /usr/share/nginx/html/images/
COPY styles/ /usr/share/nginx/html/styles/

# Expose port 80
EXPOSE 80

# Start Nginx in the foreground
CMD ["nginx", "-g", "daemon off;"]
