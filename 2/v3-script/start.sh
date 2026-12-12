#!/bin/sh
set -e

# загружаем приложение при запуске контейнера
if [ ! -f /app/index.html ]; then
    git clone --depth 1 "$SOURCE_REPO" /tmp/labs
    cp -r /tmp/labs/2/app/. /app/
    rm -rf /tmp/labs
fi

exec http-server /app -p 8080 -c-1
