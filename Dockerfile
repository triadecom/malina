# статика: один файл, поэтому образ максимально лёгкий
FROM nginx:1.27-alpine

COPY index.html robots.txt /usr/share/nginx/html/

# страница самодостаточная: картинка вшита в html, внешних запросов нет
RUN printf '%s\n' \
  'server {' \
  '  listen 80;' \
  '  root /usr/share/nginx/html;' \
  '  index index.html;' \
  '  gzip on;' \
  '  gzip_types text/html text/plain;' \
  '  location / { try_files $uri /index.html; }' \
  '}' > /etc/nginx/conf.d/default.conf

EXPOSE 80
