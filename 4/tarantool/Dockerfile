FROM tarantool/tarantool:3.9.0
WORKDIR /opt/lab
RUN tt rocks install http
COPY app.lua .
CMD ["tarantool", "app.lua"]
