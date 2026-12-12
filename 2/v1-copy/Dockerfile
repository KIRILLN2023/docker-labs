FROM node:22-alpine
RUN npm install -g http-server@14.1.1
WORKDIR /app
COPY app/ .
EXPOSE 8080
CMD ["http-server", ".", "-p", "8080", "-c-1"]
