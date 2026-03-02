-- What is the number of distinct countries present in the database?

SELECT
	COUNT(DISTINCT country_name) AS total_distinct_countries
FROM public.international_debt;

-- Answer: 124



-----------------------------------------------------------------

-- What country has the highest amount of debt?

SELECT
	country_name,
	SUM(debt) AS total_debt
FROM public.international_debt
GROUP BY country_name
ORDER BY SUM(debt) DESC
LIMIT 1;

-- Answer: China with a total debt of $285793494734.2



-----------------------------------------------------------------

-- What country has the lowest amount of principal repayments (indicated by the "DT.AMT.DLXF.CD" indicator code)?

SELECT 
    country_name,
    indicator_name,
    debt AS lowest_repayment
FROM international_debt
WHERE indicator_code = 'DT.AMT.DLXF.CD'
  AND debt = (
      SELECT MIN(debt)
      FROM international_debt
      WHERE indicator_code = 'DT.AMT.DLXF.CD'
  );

-- Answer: It was Timor-Leste with the lowest repayment of $825000
