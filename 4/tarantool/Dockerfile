FROM tarantool/tarantool:3.9.0
WORKDIR /opt/lab
RUN apt-get update \
    && apt-get install -y --no-install-recommends git build-essential \
    && tt rocks install http \
    && rm -rf /var/lib/apt/lists/*
COPY app.lua .
CMD ["tarantool", "app.lua"]
