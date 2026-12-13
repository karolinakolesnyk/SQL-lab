USE company;

-- 5.1: Список керівників (CEO, Manager) з перейменованими стовпцями (псевдоніми AS)
SELECT
    employee_id "Manager ID",
    last_name "Manager Last Name",
    first_name 'Manager First Name',
    position 'Manager Title',
    employment_date AS 'Manager Hire Date'
FROM
    employee AS Managers
WHERE
    position IN ('CEO', 'Manager');
    
    -- 5.2: Список працівників та їхніх керівників (self join таблиці employee)
SELECT
    e.employee_id "Employee ID",
    e.last_name "Employee Last Name",
    e.first_name 'Employee First Name',
    e.position 'Employee Title',
    e.employment_date AS 'Employee Hire Date',
    e.manager_id "Employee Manager ID",
    m.employee_id "Manager ID",
    m.last_name "Manager Last Name",
    m.first_name 'Manager First Name',
    m.position 'Manager Title',
    m.employment_date AS 'Manager Hire Date'
FROM
    employee AS e,
    employee AS m
WHERE
    e.manager_id = m.employee_id;
    
    -- 5.3: Список працівників та назви їхніх департаментів (equijoin через WHERE)
SELECT
    e.employee_id "Employee ID",
    e.last_name "Employee Last Name",
    e.first_name 'Employee First Name',
    e.position 'Employee Title',
    e.department_id "Employee Department ID",
    d.department_id "Department ID",
    d.department_name "Department name"
FROM
    employee AS e,
    department AS d
WHERE
    e.department_id = d.department_id;
    
    -- 5.4: Працівники, які здійснювали продажі (INNER JOIN ... ON - умову з'єднання прописано повністю)
SELECT
    e.employee_id "Employee ID",
    e.last_name "Employee Last Name",
    e.first_name 'Employee First Name',
    e.position 'Employee Title',
    i.employee_id "Invoice Employee ID",
    i.invoice_id 'Invoice',
    i.transaction_moment 'Transaction moment'
FROM
    employee AS e
JOIN
    invoice AS i
ON
    e.employee_id = i.employee_id
ORDER BY
    i.transaction_moment;

-- 5.4 (варіант 2): те саме через JOIN ... USING - коротший запис, можливий, коли стовпець в обох таблицях називається однаково
SELECT
    e.employee_id "Employee ID",
    e.last_name "Employee Last Name",
    e.first_name 'Employee First Name',
    e.position 'Employee Title',
    i.employee_id "Invoice Employee ID",
    i.invoice_id 'Invoice',
    i.transaction_moment 'Transaction moment'
FROM
    employee AS e
JOIN
    invoice AS i
USING (employee_id)
ORDER BY
    i.transaction_moment;
    
    -- 5.5: Працівники, які здійснювали продажі (NATURAL JOIN - таблиці з'єднуються автоматично за стовпцями з однаковою назвою, тут employee_id), (NATURAL JOIN - результат той самий, що в 5.4, але умову з'єднання не прописуємо: MySQL сам з'єднує таблиці за стовпцями з однаковою назвою, тут employee_id)
SELECT
    e.employee_id "Employee ID",
    e.last_name "Employee Last Name",
    e.first_name 'Employee First Name',
    e.position 'Employee Title',
    i.employee_id "Invoice Employee ID",
    i.invoice_id 'Invoice',
    i.transaction_moment 'Transaction moment'
FROM
    employee AS e
NATURAL JOIN
    invoice AS i
ORDER BY
    i.transaction_moment;
    
    -- 5.6: Працівники, які здійснювали продажі, та клієнти (JOIN трьох таблиць: employee і invoice з'єднуються через NATURAL JOIN, а customer приєднується через USING (customer_id), бо в employee і customer є однакові стовпці first_name і last_name, і NATURAL JOIN помилково з'єднав би і за ними)
SELECT
    e.employee_id "Employee ID",
    e.last_name "Employee Last Name",
    e.first_name 'Employee First Name',
    e.position 'Employee Title',
    i.employee_id "Invoice Employee ID",
    i.invoice_id 'Invoice',
    i.customer_id 'Invoice Customer ID',
    i.transaction_moment 'Transaction moment',
    c.customer_id 'Customer ID',
    c.last_name 'Customer Last Name',
    c.first_name 'Customer First Name'
FROM
    employee AS e
NATURAL JOIN
    invoice AS i
JOIN
    customer AS c
USING (customer_id)
ORDER BY
    i.transaction_moment;
    
    -- 5.7: Працівники, які здійснювали продажі неавторизованим клієнтам (LEFT JOIN - залишає всі продажі, навіть ті, для яких немає клієнта; WHERE customer_id IS NULL відбирає саме такі продажі)
SELECT
    e.employee_id "Employee ID",
    e.last_name "Employee Last Name",
    e.first_name 'Employee First Name',
    e.position 'Employee Title',
    i.invoice_id 'Invoice',
    i.customer_id 'Invoice Customer ID',
    i.transaction_moment 'Transaction moment',
    c.customer_id 'Customer ID',
    c.last_name 'Customer Last Name',
    c.first_name 'Customer First Name'
FROM
    employee AS e
NATURAL JOIN
    invoice AS i
LEFT JOIN
    customer AS c
USING (customer_id)
WHERE customer_id IS NULL
ORDER BY
    i.transaction_moment;
    
    -- 5.8: Організаційна структура компанії (RIGHT JOIN - залишає всіх працівників, навіть без департаменту; LEFT JOIN - залишає всіх працівників, навіть без керівника)
SELECT
-- Employee as e
    e.employee_id 'Employee id',
    e.last_name 'Employee Last Name',
    e.first_name 'Employee First Name',
    e.position 'Employee position',
    e.manager_id 'Employee Manager Id',
    e.department_id 'Employee department_id',
-- Manager as m
    m.employee_id 'Manager ID',
    m.last_name 'Manager Last Name',
    m.first_name 'Manager First Name',
    m.position 'Manager position',
    m.department_id 'Manager Department Id',
-- department
    d.department_id 'Department ID',
    d.department_name 'Department Name',
    d.city 'Department City'
FROM
    department AS d
RIGHT JOIN
    employee AS e
ON
    e.department_id = d.department_id
LEFT JOIN
    employee AS m
ON e.manager_id = m.employee_id;

-- 5.9: Працівники, які можуть / не можуть консультувати (UNION - об'єднує результати двох SELECT в одну таблицю, розміщуючи рядки один під одним)
SELECT
    employee_id,
    first_name,
    last_name,
    position,
    'Consulting' as Responsibility
FROM
    employee
WHERE
    position LIKE '%Consultant%'
UNION
SELECT
    employee_id,
    first_name,
    last_name,
    position, 'Not Consulting'
FROM
    employee
WHERE
    position NOT LIKE '%Consultant%'
ORDER BY last_name;