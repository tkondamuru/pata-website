# PATA static website — container image
# Build:  docker build -t pata-website .
# Run:    docker run --rm -p 8080:80 pata-website
# Visit:  http://localhost:8080
FROM nginx:alpine
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY *.html /usr/share/nginx/html/
COPY images /usr/share/nginx/html/images
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
