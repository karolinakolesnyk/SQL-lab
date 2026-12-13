USE company;

-- ДЗ 1: Каталог товарів - ID з нулями, назва у форматі [виробник] :: [назва без номера моделі], категорія у форматі [тип] - [категорія] великими літерами (LPAD, CONCAT, SUBSTRING_INDEX, TRIM, CONCAT_WS, UPPER)
SELECT
    LPAD(product_id, 4, '0') AS 'Product ID',
    CONCAT(manufacture, ' :: ', TRIM(SUBSTRING_INDEX(product_name, '/', 1))) AS 'Product Name',
    UPPER(CONCAT_WS(' - ', product_type, category)) AS 'Category'
FROM
    product
ORDER BY
    manufacture;
    
   -- ДЗ 2: Виручка помісячно (місяць, загальна виручка, квартал і рік)
-- Примітка: групування виконано за роком і місяцем, тому отримано 14 рядків (09.2022 - 10.2023).
-- На скріні в презентації 12 рядків: там, імовірно, групування лише за місяцем, тому вересень і жовтень 2022 та 2023 років об'єдналися
-- (333,797.15 = 174,529.11 + 159,268.04; 149,080.19 = 136,726.11 + 12,354.08). Суми за інші місяці збігаються.
SELECT LPAD(MONTH(i.transaction_moment), 2, '0') AS 'Month',
 FORMAT(SUM(o.quantity * p.price), 2) AS 'Total revenue',
 CONCAT('Quater ', QUARTER(i.transaction_moment), ' - ', YEAR(i.transaction_moment)) AS 'Sales Period'
FROM orders AS o JOIN product AS p ON o.product_id = p.product_id
JOIN invoice AS i ON o.invoice_id = i.invoice_id
GROUP BY `Sales Period`, `Month`
ORDER BY MIN(i.transaction_moment);

-- ДЗ 3 (1): Товари, загальна сума продажу яких перевищує 50 000
-- Примітка: отримано 14 товарів, відсортованих за спаданням суми.
-- На скріні в презентації показано 10 товарів, упорядкованих за ID; суми цих 10 товарів повністю збігаються з отриманими.
SELECT p.product_id AS 'Product ID', p.product_name AS 'Product name', p.price AS 'Product Price',
 SUM(o.quantity) AS 'Product Quantity', ROUND(SUM(o.quantity * p.price), 2) AS 'Total Amount'
FROM orders AS o JOIN product AS p ON o.product_id = p.product_id
GROUP BY p.product_id HAVING SUM(o.quantity * p.price) > 50000
ORDER BY SUM(o.quantity * p.price) DESC;

-- ДЗ 3 (2): ТОП-10 клієнтів за загальною сумою покупок
-- Примітка: результат відрізняється від скріну в презентації. Спільний для обох ТОП-10 лише клієнт 021 Leshchenko Serhij:
-- на скріні в нього 82,215.63, а в цій базі 48,989.70. Решта клієнтів у ТОП-10 різні. Імовірно, скрін зроблено на іншій версії даних.
-- Логіка запиту: сума (кількість * ціна) за всі покупки клієнта, сортування за спаданням, LIMIT 10.
SELECT LPAD(c.customer_id, 3, '0') AS 'Customer ID', c.last_name AS 'Customer last name',
 c.first_name AS 'Customer first name', ROUND(SUM(o.quantity * p.price), 2) AS 'Total Amount'
FROM orders AS o JOIN product AS p ON o.product_id = p.product_id
JOIN invoice AS i ON o.invoice_id = i.invoice_id
JOIN customer AS c ON i.customer_id = c.customer_id
GROUP BY c.customer_id ORDER BY SUM(o.quantity * p.price) DESC LIMIT 10;