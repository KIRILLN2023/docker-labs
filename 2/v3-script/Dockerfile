FROM node:22-alpine
RUN apk add --no-cache git
RUN npm install -g http-server@14.1.1
WORKDIR /app
ENV SOURCE_REPO=https://github.com/KIRILLN2023/docker-labs.git
COPY v3-script/start.sh /start.sh
EXPOSE 8080
ENTRYPOINT ["sh", "/start.sh"]
