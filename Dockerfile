FROM nginx:1.27-alpine

# Remove default nginx page
RUN rm -rf /usr/share/nginx/html/*

# Copy site files
COPY . /usr/share/nginx/html/

# Lightweight nginx config: serve static files, gzip, correct MIME types
RUN printf 'server {\n\
    listen 80;\n\
    server_name _;\n\
    root /usr/share/nginx/html;\n\
    index index.html;\n\
    \n\
    gzip on;\n\
    gzip_types text/html text/css application/javascript image/jpeg image/png image/gif;\n\
    gzip_min_length 1024;\n\
    \n\
    location / {\n\
    try_files $uri $uri/ =404;\n\
    }\n\
    \n\
    # Cache static assets\n\
    location ~* \.(gif|jpe?g|png|ico|css|js|woff2?)$ {\n\
    expires 7d;\n\
    add_header Cache-Control "public";\n\
    }\n\
    }\n' > /etc/nginx/conf.d/default.conf

EXPOSE 80
