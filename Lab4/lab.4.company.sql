USE company;

-- Завдання 4.1: Вибірка всіх зареєстрованих клієнтів (усі поля) із сортуванням за прізвищем в алфавітному порядку.
SELECT *
FROM customer
ORDER BY last_name ASC;

-- Завдання 4.2: Виведення списку унікальних назв виробників товарів, відсортованих за алфавітом.
SELECT DISTINCT manufacture
FROM product
ORDER BY manufacture ASC;

-- Завдання 4.3: Вибірка основної інформації про товари (назва, виробник, категорія, тип, ціна) бренду 'DELL' із сортуванням за назвою.
SELECT
    product_name,
    manufacture,
    category,
    product_type,
    price
FROM
    product
WHERE
    manufacture = 'DELL'
ORDER BY
    product_name ASC;

-- Завдання 4.4: Вибірка контактних та особистих даних клієнтів-жінок (gender = 'F'), народжених у період з 1990 по 2000 рік, відсортованих за прізвищем.
SELECT
    first_name,
    last_name,
    gender,
    birth_date,
    phone_number
FROM
    customer
WHERE
    gender = 'F'
    AND birth_date BETWEEN '1990-01-01' AND '2000-12-31'
ORDER BY
    last_name ASC;

-- Завдання 4.5: Пошук наявних на складі (amount > 0) ноутбуків з об'ємом накопичувача 512 ГБ.
SELECT *
FROM product
WHERE
    category = 'NOTEBOOK'
    AND amount > 0
    AND product_description LIKE '%512GB%';

-- Завдання 4.6: Пошук наявних на складі (amount > 0) ноутбуків або настільних ПК із накопичувачами на 512 ГБ або 1 ТБ.
SELECT *
FROM product
WHERE
    amount > 0
    AND (category = 'NOTEBOOK' OR category = 'Desktops')
    AND (product_description LIKE '%512GB%' OR product_description LIKE '%1TB%');

-- Завдання 4.7: Вибірка всіх рахунків-фактур (покупок), оформлених неавторизованими покупцями (де customer_id має значення NULL).
SELECT *
FROM invoice
WHERE
    customer_id IS NULL;
