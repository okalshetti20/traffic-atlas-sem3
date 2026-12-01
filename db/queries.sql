-- Dataset coverage
SELECT MIN(observed_at) AS first_hour, MAX(observed_at) AS last_hour, COUNT(*) AS recorded_hours
FROM traffic_hour;

-- Peak weekday hour
SELECT HOUR(observed_at) AS local_hour, ROUND(AVG(volume),2) AS mean_volume
FROM traffic_hour WHERE WEEKDAY(observed_at) < 5
GROUP BY HOUR(observed_at) ORDER BY AVG(volume) DESC, local_hour LIMIT 1;

-- Peak weekend hour
SELECT HOUR(observed_at) AS local_hour, ROUND(AVG(volume),2) AS mean_volume
FROM traffic_hour WHERE WEEKDAY(observed_at) >= 5
GROUP BY HOUR(observed_at) ORDER BY AVG(volume) DESC, local_hour LIMIT 1;

-- Five busiest hours
SELECT observed_at, volume FROM traffic_hour
ORDER BY volume DESC, observed_at LIMIT 5;

-- Weekday weather at 09:00
WITH flags AS (
  SELECT r.observed_at, MAX(CASE WHEN l.category IN
    ('Rain','Drizzle','Snow','Thunderstorm') THEN 1 ELSE 0 END) AS wet
  FROM weather_record r JOIN weather_label l ON l.label_id = r.label_id
  GROUP BY r.observed_at
)
SELECT f.wet, COUNT(*) AS hours, ROUND(AVG(h.volume),2) AS mean_volume
FROM flags f JOIN traffic_hour h ON h.observed_at = f.observed_at
WHERE WEEKDAY(h.observed_at) < 5 AND HOUR(h.observed_at) = 9
GROUP BY f.wet ORDER BY f.wet;

-- Check the complete import
SELECT COUNT(*) AS reconstructed_rows FROM source_observations;
