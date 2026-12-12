# Лабораторная работа №2. Три способа получения приложения

В качестве приложения используется браузерная игра «Угадай число» из папки `app`. Во всех трех контейнерах работает один и тот же веб-сервер http-server.

| Вариант | Откуда берется приложение |
|---|---|
| v1-copy | Docker копирует локальные исходники при сборке образа |
| v2-run | Команда RUN скачивает исходники из GitHub при сборке образа |
| v3-script | Скрипт start.sh скачивает исходники из GitHub при первом запуске контейнера |

Все следующие команды выполняются из корня репозитория. Контекст сборки — папка `2`.

## Вариант 1 — COPY

```sh
docker build -t lab2-copy -f 2/v1-copy/Dockerfile 2
docker run -d --name lab2-copy -p 8082:8080 lab2-copy
```

Адрес: http://localhost:8082

## Вариант 2 — RUN

```sh
docker build -t lab2-run -f 2/v2-run/Dockerfile 2
docker run -d --name lab2-run -p 8086:8080 lab2-run
```

Адрес: http://localhost:8086

Чтобы гарантированно повторить скачивание при сборке, можно добавить флаг `--no-cache` к docker build.

## Вариант 3 — скрипт запуска

```sh
docker build -t lab2-script -f 2/v3-script/Dockerfile 2
docker run -d --name lab2-script -p 8087:8080 lab2-script
docker logs lab2-script
```

Адрес: http://localhost:8087

При первом запуске в журнале видна загрузка репозитория. При перезапуске того же контейнера игра уже находится в /app.

## Проверка

Открываем все три страницы и проверяем игру. Содержимое страниц одинаковое.

```sh
curl -fsS http://localhost:8082/ > /tmp/lab2-copy.html
curl -fsS http://localhost:8086/ > /tmp/lab2-run.html
curl -fsS http://localhost:8087/ > /tmp/lab2-script.html
cmp /tmp/lab2-copy.html /tmp/lab2-run.html
cmp /tmp/lab2-copy.html /tmp/lab2-script.html
```

Если cmp ничего не вывел, файлы совпадают. Остановка:

```sh
docker rm -f lab2-copy lab2-run lab2-script
```
