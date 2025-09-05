# Use Nginx as base image
FROM nginx:alpine

# Copy static files to Nginx html directory
COPY index.html /usr/share/nginx/html/

# Expose port 80
EXPOSE 80
