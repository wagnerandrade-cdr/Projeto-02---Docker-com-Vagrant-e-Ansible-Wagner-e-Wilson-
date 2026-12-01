FROM nginx:stable

# Instala ping e curl
RUN apt-get update \
 && apt-get install -y --no-install-recommends iputils-ping curl \
 && rm -rf /var/lib/apt/lists/*

# Configuração de Load Balance Layer 4 (TCP stream)
# Requisições na porta 8080 -> webserver:80
COPY nginx.conf /etc/nginx/nginx.conf

EXPOSE 8080

CMD ["nginx", "-g", "daemon off;"]
