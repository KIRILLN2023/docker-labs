local fiber = require('fiber')
local http = require('http.client')
local server = require('http.server').new('0.0.0.0', 8080)

box.cfg({
    memtx_dir = '/var/lib/tarantool',
    wal_dir = '/var/lib/tarantool',
})

-- создаем таблицу для хранения страницы
local cache = box.schema.space.create('cache', {if_not_exists = true})
cache:format({
    {name = 'id', type = 'unsigned'},
    {name = 'html', type = 'string'},
    {name = 'updated', type = 'unsigned'},
})
cache:create_index('primary', {if_not_exists = true})

-- получаем страницу nginx и записываем ее в базу
local function refresh()
    local ok, response = pcall(http.get, 'http://nginx/', {timeout = 5})
    if ok and response and response.status == 200 then
        cache:replace({1, response.body, os.time()})
        print('Кэш обновлен: ' .. os.date('%Y-%m-%d %H:%M:%S'))
        return true
    end
    print('Не удалось обновить кэш')
    return false
end

-- при запросе читаем страницу только из кэша
server:route({path = '/', method = 'GET'}, function()
    local page = cache:get(1)
    if not page then
        return {status = 503, body = 'Кэш пока пуст'}
    end
    return {
        status = 200,
        headers = {
            ['content-type'] = 'text/html; charset=utf-8',
            ['cache-control'] = 'no-store',
            ['x-cache-status'] = 'HIT',
            ['x-cache-updated-at'] = tostring(page.updated),
        },
        body = page.html,
    }
end)

server:start()

-- обновляем кэш в фоне каждые 300 секунд
fiber.create(function()
    while true do
        if refresh() then
            fiber.sleep(300)
        else
            fiber.sleep(5)
        end
    end
end)
