# PATA static website — container image (overkill, but handy for trying it out)
# Build:  docker build -t pata-website .
# Run:    docker run --rm -p 8080:80 pata-website
# Visit:  http://localhost:8080
FROM nginx:alpine
COPY index.html /usr/share/nginx/html/index.html
COPY images /usr/share/nginx/html/images
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
