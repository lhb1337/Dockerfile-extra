# selecionando a imagem que será usada no container (node com base alpine)
FROM node:20-alpine

# criamos a pasta para armeznar os arquivos que serao usados no container 
WORKDIR /app

# instalacao das dependencias do http server
RUN npm i -g http-server

# pegando tudo que vai ser colocado no container (. -> pegando tudo da raiz) e direcionando aonde o container vai ficar (. -> também sera na raiz)
COPY . .

# Abrindo a porta 8080 para o container
EXPOSE 8080

# Executando
CMD ["http-server",".", "-p", "8080", "-c-1"]