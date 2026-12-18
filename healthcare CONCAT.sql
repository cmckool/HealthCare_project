  SELECT CONCAT('Patient ', health.patient_nbr, ' was ', demographics.race, '   and ',
(CASE WHEN readmitted = 'NO'
	THEN ' was not readmitted. They   had '
	ELSE ' was readmitted. They had ' END),
num_medications, '   medications and ',num_lab_procedures, ' lab procedures.' ) AS summary
FROM   patient.health
INNER JOIN patient.demographics ON   demographics.patient_nbr = health.patient_nbr
ORDER BY num_medications   DESC, num_lab_procedures DESC
LIMIT 50;


SELECT column_name, DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE table_schema = 'patient'
and table_name = 'health'
;


SELECT AVG(num_medications) FROM health;
SELECT AVG(CAST(num_medications AS FLOAT)) FROM health;



ALTER TABLE health
MODIFY COLUMN num_medications INT;

ALTER TABLE health
MODIFY COLUMN num_procedures INT;

ALTER TABLE health
MODIFY COLUMN num_lab_procedures INT;