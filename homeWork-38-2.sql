USE study_database;

SELECT Supplier, Year, Category, Total 
FROM (
    SELECT 
        b.brand AS 'Supplier',
        '' AS 'Year',
        '' AS 'Category',
        ROUND(SUM(a.qty * a.price), 2) AS 'Total',
        b.brand AS sort_supplier,
        0 AS sort_year,
        '' AS sort_category
    FROM actions a
    INNER JOIN products p ON a.product_id = p.id
    INNER JOIN brands b ON p.brand_id = b.id
    GROUP BY b.brand

    UNION ALL

    SELECT 
        '' AS 'Supplier',
        CONCAT('   ', YEAR(a.action_date)) AS 'Year',
        '' AS 'Category',
        ROUND(SUM(a.qty * a.price), 2) AS 'Total',
        b.brand AS sort_supplier,
        YEAR(a.action_date) AS sort_year,
        '' AS sort_category
    FROM actions a
    INNER JOIN products p ON a.product_id = p.id
    INNER JOIN brands b ON p.brand_id = b.id
    GROUP BY 
        b.brand,
        CONCAT('   ', YEAR(a.action_date)),
        YEAR(a.action_date)

    UNION ALL

    SELECT 
        '' AS 'Supplier',
        '' AS 'Year',
        CONCAT('      ', c.category) AS 'Category',
        ROUND(SUM(a.qty * a.price), 2) AS 'Total',
        b.brand AS sort_supplier,
        YEAR(a.action_date) AS sort_year,
        c.category AS sort_category
    FROM actions a
    INNER JOIN products p ON a.product_id = p.id
    INNER JOIN brands b ON p.brand_id = b.id
    INNER JOIN categories c ON p.category_id = c.id
    GROUP BY 
        b.brand,
        YEAR(a.action_date),
        CONCAT('      ', c.category),
        c.category
) AS subquery
ORDER BY sort_supplier ASC, sort_year ASC, sort_category ASC;