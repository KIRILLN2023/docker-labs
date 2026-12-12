# Лабораторная работа №3. Docker Compose и базы данных

В docker-compose.yml описаны пять сервисов:

- Nginx принимает HTTP-запросы и передает их PHP-FPM.
- PHP подключается к MariaDB, PostgreSQL и Redis.
- MariaDB (совместимая с MySQL) и PostgreSQL возвращают свои версии.
- Redis хранит счетчик просмотров.

## Запуск

Из корня репозитория:

```sh
docker compose -p lab3 -f 3/docker-compose.yml up -d --build
docker compose -p lab3 -f 3/docker-compose.yml ps
```

В браузере открываем http://localhost:8083. В таблице должны быть три строки со статусом «Подключено». После обновления страницы счетчик просмотров Redis увеличивается на единицу.

```sh
curl -fsS http://localhost:8083/
```

В Compose используется учебный пароль по умолчанию. Его можно заменить переменной окружения LAB_DB_PASSWORD перед первым запуском. Порты СУБД внутри Docker-сети наружу не выведены.

Остановка:

```sh
docker compose -p lab3 -f 3/docker-compose.yml down
```
