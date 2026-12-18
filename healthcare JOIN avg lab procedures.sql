SELECT *
FROM health
JOIN demographics 
	ON demographics.patient_nbr = health.patient_nbr
;

SELECT *
FROM health h
JOIN demographics d
	ON d.patient_nbr = h.patient_nbr
;

SELECT d.race, 
ROUND(AVG(h.num_lab_procedures),2) AS avg_lab_procedures
FROM health h
JOIN demographics d
	ON d.patient_nbr = h.patient_nbr
GROUP BY d.race
ORDER BY avg_lab_procedures DESC
;