-- Задача 1
-- Исходная ненормализованная таблица
CREATE DATABASE my_database;
USE my_database;

CREATE TABLE Employee (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(100),
    PosID INT,
    PosName VARCHAR(100)
);

INSERT INTO Employee (EmpID, EmpName, PosID, PosName) VALUES
(1, 'Иванов И.И.', 10, 'Менеджер'),
(2, 'Петров П.П.', 10, 'Менеджер'),
(3, 'Сидоров С.С.', 20, 'Разработчик');

-- Создаем таблицу для должностей и сохраняем туда уникальные данные
CREATE TABLE Position (
    PosID INT PRIMARY KEY,
    PosName VARCHAR(100)
);

INSERT INTO Position (PosID, PosName)
SELECT DISTINCT PosID, PosName FROM Employee;

-- Изменяем исходную таблицу, убирая дубли
ALTER TABLE Employee DROP COLUMN PosName;
