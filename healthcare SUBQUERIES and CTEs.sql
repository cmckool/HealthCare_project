SELECT AVG(time_in_hospital)
FROM health
;


SELECT *
FROM health
WHERE admission_type_id = 1 
	AND time_in_hospital < (SELECT AVG(time_in_hospital) FROM health)
;



WITH avg_time AS(
	SELECT AVG(time_in_hospital) AS avg_time_in_hospital
    FROM health
)
SELECT * 
FROM health
WHERE admission_type_id = 1 
	AND time_in_hospital < (SELECT avg_time_in_hospital FROM avg_time);