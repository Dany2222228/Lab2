-- Лабораторная работа 2. Вариант 12

-- Вариант 12, запрос 1
-- Преподаватели без высшего образования со стажем работы от 3 до 10 лет
SELECT *
FROM teachers
WHERE education NOT ILIKE 'высшее%'
  AND experience BETWEEN 3 AND 10;

-- Вариант 12, запрос 2
-- Преподаватели с фамилиями на буквы от «А» до «К», оплата часа которых не ниже 150 рублей
SELECT DISTINCT t.*
FROM teachers t
JOIN workload w ON w.teacher_id = t.teacher_id
WHERE t.last_name ~ '^[А-К]'
  AND w.hour_cost >= 150;

-- Вариант 12, запрос 3
-- Таблица с данными 2 запроса с указанием контактных телефонов
SELECT DISTINCT t.teacher_id,
       t.last_name,
       t.first_name,
       t.middle_name,
       t.phone
INTO teachers_phones
FROM teachers t
JOIN workload w ON w.teacher_id = t.teacher_id
WHERE t.last_name ~ '^[А-К]'
  AND w.hour_cost >= 150;

SELECT * FROM teachers_phones;

-- Вариант 12, запрос 4
-- Добавление в созданную таблицу преподавателей, выбранных в 1 запросе
-- (уже имеющиеся в таблице преподаватели повторно не добавляются)
INSERT INTO teachers_phones (teacher_id, last_name, first_name, middle_name, phone)
SELECT t.teacher_id, t.last_name, t.first_name, t.middle_name, t.phone
FROM teachers t
WHERE t.education NOT ILIKE 'высшее%'
  AND t.experience BETWEEN 3 AND 10
  AND t.teacher_id NOT IN (SELECT teacher_id FROM teachers_phones);

SELECT * FROM teachers_phones;

-- Вариант 12, запрос 5
-- Для всех преподавателей, у которых телефон содержит код 499, изменить его на 495
UPDATE teachers_phones
SET phone = REPLACE(phone, '499', '495')
WHERE phone LIKE '%499%';

SELECT * FROM teachers_phones;

-- Вариант 12, запрос 6
-- Удалить записи преподавателей, у которых не указан контактный телефон
DELETE FROM teachers_phones
WHERE phone IS NULL
   OR TRIM(phone) = '';

SELECT * FROM teachers_phones;

-- Вариант 12, запрос 7
-- Количество дисциплин, которые ведёт каждый преподаватель, и средняя оплата часа
SELECT t.teacher_id,
       t.last_name,
       t.first_name,
       t.middle_name,
       COUNT(w.discipline_id)     AS disciplines_count,
       ROUND(AVG(w.hour_cost), 2) AS avg_hour_cost
FROM teachers t
JOIN workload w ON w.teacher_id = t.teacher_id
GROUP BY t.teacher_id, t.last_name, t.first_name, t.middle_name
ORDER BY t.last_name;

