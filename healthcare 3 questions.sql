SELECT *
FROM health h
JOIN demographics d
	ON h.patient_nbr = d.patient_nbr
;



-- 1. Hospital Stay Distribution
SELECT COUNT(encounter_id) AS total_encounter, time_in_hospital
FROM health
GROUP BY time_in_hospital
ORDER BY total_encounter DESC
;



-- 2. Age and Hospital Readmission
SELECT COUNT(h.encounter_id) AS total_encounters, d.age,
SUM(CASE
	WHEN h.readmitted = '<30' THEN 1
    ELSE 0
END) AS readmitted_30,
ROUND((SUM(CASE 
WHEN h.readmitted = '<30' THEN 1
ELSE 0
END) / COUNT(h.encounter_id)) * 100, 2) AS readmission_pct
FROM health h
JOIN demographics d
	ON h.patient_nbr = d.patient_nbr
GROUP BY d.age
ORDER BY d.age ASC
;



-- 3. Medication and Hospital Stay
SELECT COUNT(encounter_id) AS total_encounter, num_medications, ROUND(AVG(time_in_hospital),2) AS avg_hospital_time
FROM health
GROUP BY num_medications
HAVING COUNT(encounter_id) >= 25
ORDER BY num_medications ASC
;
