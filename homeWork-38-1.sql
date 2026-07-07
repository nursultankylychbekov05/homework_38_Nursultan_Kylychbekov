USE study_database;

SELECT Year, Month, Day, Total 
FROM (
    SELECT 
        CAST(YEAR(action_date) AS CHAR(50)) AS 'Year',
        '' AS 'Month',
        '' AS 'Day',
        ROUND(SUM(qty * price), 2) AS 'Total',
        YEAR(action_date) AS sort_year,
        0 AS sort_month,
        0 AS sort_day
    FROM actions
    GROUP BY 
        CAST(YEAR(action_date) AS CHAR(50)),
        YEAR(action_date)

    UNION ALL

    SELECT 
        '' AS 'Year',
        CASE MONTH(action_date)
            WHEN 1 THEN '   January' WHEN 2 THEN '   February' WHEN 3 THEN '   March'
            WHEN 4 THEN '   April' WHEN 5 THEN '   May' WHEN 6 THEN '   June'
            WHEN 7 THEN '   July' WHEN 8 THEN '   August' WHEN 9 THEN '   September'
            WHEN 10 THEN '   October' WHEN 11 THEN '   November' WHEN 12 THEN '   December'
        END AS 'Month',
        '' AS 'Day',
        ROUND(SUM(qty * price), 2) AS 'Total',
        YEAR(action_date) AS sort_year,
        MONTH(action_date) AS sort_month,
        0 AS sort_day
    FROM actions
    GROUP BY 
        CASE MONTH(action_date)
            WHEN 1 THEN '   January' WHEN 2 THEN '   February' WHEN 3 THEN '   March'
            WHEN 4 THEN '   April' WHEN 5 THEN '   May' WHEN 6 THEN '   June'
            WHEN 7 THEN '   July' WHEN 8 THEN '   August' WHEN 9 THEN '   September'
            WHEN 10 THEN '   October' WHEN 11 THEN '   November' WHEN 12 THEN '   December'
        END,
        YEAR(action_date),
        MONTH(action_date)

    UNION ALL

    SELECT 
        '' AS 'Year',
        '' AS 'Month',
        CONCAT('      ', DAY(action_date)) AS 'Day',
        ROUND(SUM(qty * price), 2) AS 'Total',
        YEAR(action_date) AS sort_year,
        MONTH(action_date) AS sort_month,
        DAY(action_date) AS sort_day
    FROM actions
    GROUP BY 
        CONCAT('      ', DAY(action_date)),
        YEAR(action_date),
        MONTH(action_date),
        DAY(action_date)
) AS subquery
ORDER BY sort_year ASC, sort_month ASC, sort_day ASC;