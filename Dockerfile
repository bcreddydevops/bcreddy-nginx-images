FROM nginx:alpine

LABEL maintainer="BCReddy DevOps"

COPY index.html /usr/share/nginx/html/index.html

EXPOSE 80