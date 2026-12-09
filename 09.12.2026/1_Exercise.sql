USE `client_db`;

-- 1а. Общее количество записей
SELECT COUNT(*) AS total_clients FROM clients;
-- 1б. Клиенты старше 1990 года
SELECT COUNT(*) AS older_than_1990
FROM clients
WHERE YEAR(dbirth) < 1990;
-- 1в. Количество клиентов с именами Thomas, Barbara, Willie
SELECT name, COUNT(*) AS cnt
FROM clients
WHERE name IN ('Thomas', 'Barbara', 'Willie')
GROUP BY name;
-- 2а. Клиенты по каждому году рождения
SELECT YEAR(dbirth) AS birth_year, COUNT(*) AS cnt
FROM clients
GROUP BY YEAR(dbirth);
-- 2б. По году рождения среди мужчин и женщин
SELECT YEAR(dbirth) AS birth_year, gender, COUNT(*) AS cnt
FROM clients
GROUP BY YEAR(dbirth), gender;
-- 3. Клиенты по месяцам рождения
SELECT MONTH(dbirth) AS birth_month, COUNT(*) AS cnt
FROM clients
GROUP BY MONTH(dbirth)
ORDER BY birth_month;
-- 4. Средний, максимальный, минимальный возраст
SELECT
  AVG(TIMESTAMPDIFF(YEAR, dbirth, CURDATE())) AS avg_age,
  MIN(TIMESTAMPDIFF(YEAR, dbirth, CURDATE())) AS min_age,
  MAX(TIMESTAMPDIFF(YEAR, dbirth, CURDATE())) AS max_age
FROM clients;
-- 5. Уникальные имена по периодам
SELECT DISTINCT name FROM clients WHERE YEAR(dbirth) BETWEEN 1960 AND 1969;
SELECT DISTINCT name FROM clients WHERE YEAR(dbirth) BETWEEN 1970 AND 1979;
SELECT DISTINCT name FROM clients WHERE YEAR(dbirth) BETWEEN 1980 AND 1989;
SELECT DISTINCT name FROM clients WHERE YEAR(dbirth) BETWEEN 1990 AND 1999;
-- 6. Женщины и мужчины, рожденные в соответствующие периоды
SELECT gender, COUNT(*) AS cnt FROM clients WHERE YEAR(dbirth) BETWEEN 1940 AND 1949 GROUP BY gender;
SELECT gender, COUNT(*) AS cnt FROM clients WHERE YEAR(dbirth) BETWEEN 1950 AND 1959 GROUP BY gender;
SELECT gender, COUNT(*) AS cnt FROM clients WHERE YEAR(dbirth) BETWEEN 1960 AND 1969 GROUP BY gender;
SELECT gender, COUNT(*) AS cnt FROM clients WHERE YEAR(dbirth) BETWEEN 1970 AND 1979 GROUP BY gender;
