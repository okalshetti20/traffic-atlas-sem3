CREATE TABLE traffic_hour (
    observed_at DATETIME PRIMARY KEY,
    volume INTEGER NOT NULL CHECK (volume >= 0),
    holiday VARCHAR(64) NOT NULL DEFAULT 'None'
);
CREATE TABLE weather_label (
    label_id INTEGER PRIMARY KEY,
    description VARCHAR(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL UNIQUE,
    category VARCHAR(32) NOT NULL
);
CREATE TABLE weather_record (
    observed_at DATETIME NOT NULL,
    seq INTEGER NOT NULL CHECK (seq > 0),
    label_id INTEGER NOT NULL,
    temp_k DECIMAL(9,3) NOT NULL CHECK (temp_k >= 0),
    rain_mm DECIMAL(10,3) NOT NULL CHECK (rain_mm >= 0),
    snow_mm DECIMAL(9,3) NOT NULL CHECK (snow_mm >= 0),
    cloud_pct INTEGER NOT NULL CHECK (cloud_pct BETWEEN 0 AND 100),
    PRIMARY KEY (observed_at, seq),
    FOREIGN KEY (observed_at) REFERENCES traffic_hour(observed_at),
    FOREIGN KEY (label_id) REFERENCES weather_label(label_id)
);
CREATE SQL SECURITY INVOKER VIEW source_observations AS
SELECT h.holiday, r.temp_k AS temp, r.rain_mm AS rain_1h, r.snow_mm AS snow_1h,
       r.cloud_pct AS clouds_all, l.category AS weather_main, l.description AS weather_description,
       h.observed_at AS date_time, h.volume AS traffic_volume
FROM weather_record r
JOIN traffic_hour h ON h.observed_at = r.observed_at
JOIN weather_label l ON l.label_id = r.label_id;
