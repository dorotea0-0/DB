-- 1. Приведение имен к верхнему и нижнему регистру

-- а) К верхнему регистру
SELECT id, UPPER(name) AS name_upper 
FROM clients;

-- б) К нижнему регистру
SELECT id, LOWER(name) AS name_lower 
FROM clients;

-- 2. ФИО в одном столбце и маскированный телефон

SELECT 
    CONCAT(lastname, ' ', name) AS full_name,
    CONCAT(LEFT(phone, 3), '***', RIGHT(TRIM(phone), 1)) AS phone_number
FROM clients;

-- 3. Поиск подстрок в фамилии и сокращение имени

SELECT 
    CONCAT(LEFT(name, 1), '. ', lastname) AS short_name
FROM clients
WHERE lastname LIKE '%tt%' 
   OR lastname LIKE '%ss%' 
   OR lastname LIKE '%ll%';

-- 4.1 Поиск по телефону (вариант через LIKE)

-- а) Начинаются на 586
SELECT * FROM clients WHERE phone LIKE '586%';

-- б) Содержат 657
SELECT * FROM clients WHERE phone LIKE '%657%';

-- в) Заканчиваются на 707
SELECT * FROM clients WHERE phone LIKE '%707';

-- 4.2 Поиск по телефону (вариант через функции)

-- а) Начинаются на 586
SELECT * FROM clients WHERE LEFT(phone, 3) = '586';

-- б) Содержат 657
SELECT * FROM clients WHERE LOCATE('657', phone) > 0;

-- в) Заканчиваются на 707
SELECT * FROM clients WHERE RIGHT(TRIM(phone), 3) = '707';

-- 4.3 Поиск по телефону (вариант через REGEXP)

-- а) Начинаются на 586
SELECT * FROM clients WHERE phone REGEXP '^586';

-- б) Содержат 657
SELECT * FROM clients WHERE phone REGEXP '657';

-- в) Заканчиваются на 707
SELECT * FROM clients WHERE phone REGEXP '707$';