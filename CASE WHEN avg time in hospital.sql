SELECT min(num_lab_procedures), max(num_lab_procedures), AVG(num_lab_procedures) 
FROM health
;


SELECT
num_lab_procedures,
CASE WHEN num_lab_procedures >= 0
	AND num_lab_procedures < 25
    THEN 'few'
WHEN num_lab_procedures >= 25
	AND num_lab_procedures < 55
	THEN 'average'
ELSE 'many'
END AS procedure_frequency
FROM health
;


SELECT
ROUND(AVG(time_in_hospital), 2) AS avg_time_in_hospital_days
, CASE WHEN num_lab_procedures >= 0
AND num_lab_procedures < 25
THEN "few"
WHEN num_lab_procedures >= 25
AND num_lab_procedures < 55
THEN "average"
ELSE "many"
END AS procedure_frequency
FROM patient.health
GROUP BY procedure_frequency
ORDER BY avg_time_in_hospital_days DESC;