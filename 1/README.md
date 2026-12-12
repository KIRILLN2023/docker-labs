# Лабораторная работа №1. Nginx в Docker

Создаем образ на основе Nginx и копируем в него статическую HTML-страницу.

Из корня репозитория:

```sh
docker build -t lab1 ./1
docker run -d --name lab1 -p 8081:80 lab1
```

В браузере открываем http://localhost:8081. Проверка через терминал:

```sh
curl -f http://localhost:8081/
docker ps --filter name=lab1
```

Остановка и удаление контейнера:

```sh
docker rm -f lab1
```

Образ остается в Docker. Его можно использовать для повторного запуска контейнера.
