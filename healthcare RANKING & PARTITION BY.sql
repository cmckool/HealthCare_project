SELECT *
FROM health;


WITH long_health_cte AS (
SELECT patient_nbr, 'metformin' AS medication, metformin AS med_usage FROM patient.health
UNION ALL
SELECT patient_nbr, 'glipizide' AS medication, glipizide AS med_usage FROM patient.health
UNION ALL
SELECT patient_nbr, 'insulin' AS medication, insulin AS med_usage FROM patient.health
)
SELECT age, medication, COUNT(*) AS total_users,
	RANK() OVER(PARTITION BY age ORDER BY COUNT(*) DESC) AS medication_rank
FROM long_health_cte
JOIN patient.demographics ON long_health_cte.patient_nbr = demographics.patient_nbr
WHERE med_usage NOT IN ('No')
GROUP BY medication, age
ORDER BY demographics.age;