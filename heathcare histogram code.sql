SELECT ROUND(time_in_hospital,1) AS bucket, COUNT(*) AS count, rpad('', count(*)/100, '*') AS bar
FROM health
GROUP BY bucket
ORDER BY bucket ASC
;




