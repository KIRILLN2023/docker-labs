FROM node:22-alpine
RUN apk add --no-cache git
RUN npm install -g http-server@14.1.1
WORKDIR /app
ARG SOURCE_REPO=https://github.com/KIRILLN2023/docker-labs.git
RUN git clone --depth 1 "$SOURCE_REPO" /tmp/labs \
    && cp -r /tmp/labs/2/app/. /app/ \
    && rm -rf /tmp/labs
EXPOSE 8080
CMD ["http-server", ".", "-p", "8080", "-c-1"]
