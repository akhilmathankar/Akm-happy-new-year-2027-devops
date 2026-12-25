#FROM nginx:alpine

#COPY index.html /usr/share/nginx/html/index.html

#EXPOSE 80

#CMD ["nginx", "-g", "daemon off;"]

# FROM nginx:alpine

# FROM nginx:alpine

#FROM nginx@sha256:25a0ee122bb000ec1286aa01f6dd34c8e01fb1a2c730e723398c513093cdc2c8

#RUN cat /etc/alpine-release && apk list -I busybox

# RUN apk upgrade --no-cache
#RUN apk update && apk upgrade --no-cache

#COPY index.html /usr/share/nginx/html/index.html

#EXPOSE 80

FROM nginx@sha256:25a0ee122bb000ec1286aa01f6dd34c8e01fb1a2c730e723398c513093cdc2c8

RUN apk update && apk upgrade --no-cache

COPY index.html /usr/share/nginx/html/index.html

EXPOSE 80