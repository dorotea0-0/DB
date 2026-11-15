-- 1. Выборка года рождения
SELECT id, name, lastname, YEAR(dbirth) AS birth_year
FROM clients;

-- 2. Текущий возраст

-- а) Полных лет
SELECT 
    id, 
    name, 
    lastname, 
    dbirth,
    TIMESTAMPDIFF(YEAR, dbirth, CURDATE()) AS age_full_years
FROM clients;

-- б) Лет до конца текущего года (возраст на 31 декабря текущего года)
SELECT 
    id, 
    name, 
    lastname, 
    dbirth,
    TIMESTAMPDIFF(YEAR, dbirth, MAKEDATE(YEAR(CURDATE()), 365)) AS age_by_year_end
FROM clients;

-- 3. Возраст на конкретные даты

-- а) На 8 декабря 1992 года
SELECT 
    id, 
    name, 
    lastname, 
    dbirth,
    TIMESTAMPDIFF(YEAR, dbirth, '1992-12-08') AS age_on_1992_12_08
FROM clients;

-- б) На 15 июля 2024 года
SELECT 
    id, 
    name, 
    lastname, 
    dbirth,
    TIMESTAMPDIFF(YEAR, dbirth, '2024-07-15') AS age_on_2024_07_15
FROM clients;

-- 4. День рождения в ближайшие периоды

-- а) В ближайшую неделю (7 дней)
SELECT 
    id, 
    name, 
    lastname, 
    dbirth,
    MONTH(dbirth) AS birth_month,
    DAY(dbirth) AS birth_day
FROM clients
WHERE 
    MAKEDATE(YEAR(CURDATE()), DAYOFYEAR(dbirth)) 
    BETWEEN CURDATE() AND DATE_ADD(CURDATE(), INTERVAL 7 DAY);

-- б) В ближайшие две недели (14 дней)
SELECT 
    id, 
    name, 
    lastname, 
    dbirth
FROM clients
WHERE 
    MAKEDATE(YEAR(CURDATE()), DAYOFYEAR(dbirth)) 
    BETWEEN CURDATE() AND DATE_ADD(CURDATE(), INTERVAL 14 DAY);

-- в) До конца текущего месяца
SELECT 
    id, 
    name, 
    lastname, 
    dbirth
FROM clients
WHERE 
    MONTH(dbirth) = MONTH(CURDATE())
    AND DAY(dbirth) >= DAY(CURDATE())
    AND DAY(dbirth) <= LAST_DAY(CURDATE());