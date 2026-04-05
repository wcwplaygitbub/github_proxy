FROM nginx:alpine

RUN apk add --no-cache ca-certificates && update-ca-certificates

RUN rm -f /etc/nginx/conf.d/default.conf
COPY nginx.conf /etc/nginx/conf.d/github-proxy.conf

EXPOSE 12345

CMD ["nginx", "-g", "daemon off;"]
