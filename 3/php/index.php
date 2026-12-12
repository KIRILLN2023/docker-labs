<?php
header('Content-Type: text/html; charset=utf-8');
$password = getenv('DB_PASSWORD');
$results = [];

// подключение к mariaDB
try {
    $mysql = new PDO('mysql:host=mysql;dbname=labdb', 'labuser', $password);
    $results[] = ['MariaDB (MySQL)', true, $mysql->query('SELECT VERSION()')->fetchColumn()];
} catch (Throwable $e) {
    $results[] = ['MariaDB (MySQL)', false, $e->getMessage()];
}

// подключение к postgreSQL
try {
    $pg = new PDO('pgsql:host=postgres;dbname=labdb', 'labuser', $password);
    $results[] = ['PostgreSQL', true, $pg->query('SELECT VERSION()')->fetchColumn()];
} catch (Throwable $e) {
    $results[] = ['PostgreSQL', false, $e->getMessage()];
}

// redis хранит количество просмотров страницы
try {
    $redis = new Redis();
    $redis->connect('redis', 6379);
    $views = $redis->incr('views');
    $results[] = ['Redis', true, 'Просмотров: ' . $views];
} catch (Throwable $e) {
    $results[] = ['Redis', false, $e->getMessage()];
}
?>
<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Лабораторная №3</title>
    <style>
        body { font-family: Arial, sans-serif; color: #1c283a; padding: 32px; background: #f2f5f9; }
        main { max-width: 850px; margin: auto; }
        table { width: 100%; border-collapse: collapse; background: white; }
        th, td { text-align: left; padding: 14px; border-bottom: 1px solid #dce3eb; }
        th { background: #dce8f5; }
        .ok { color: #16803b; }
        .error { color: #b82424; }
    </style>
</head>
<body>
<main>
    <h1>Подключение к базам данных</h1>
    <p>Лабораторная работа №3. Nginx, PHP и Docker Compose.</p>
    <table>
        <tr><th>База данных</th><th>Статус</th><th>Результат</th></tr>
        <?php foreach ($results as [$name, $ok, $details]): ?>
            <tr>
                <td><?= htmlspecialchars($name) ?></td>
                <td class="<?= $ok ? 'ok' : 'error' ?>"><?= $ok ? 'Подключено' : 'Ошибка' ?></td>
                <td><?= htmlspecialchars((string)$details) ?></td>
            </tr>
        <?php endforeach; ?>
    </table>
    <p>При обновлении страницы счетчик Redis увеличивается.</p>
</main>
</body>
</html>
