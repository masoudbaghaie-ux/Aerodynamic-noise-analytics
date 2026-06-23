CREATE TABLE airfoil_data (
    frequency INTEGER,
    angle_of_attack DOUBLE PRECISION,
    chord_length DOUBLE PRECISION,
    velocity DOUBLE PRECISION,
    thickness DOUBLE PRECISION,
    sound_pressure_level DOUBLE PRECISION
);




SELECT COUNT(*) FROM airfoil_data;


SELECT * FROM airfoil_data LIMIT 10;

SELECT * 
FROM airfoil_data
LIMIT 10;


SELECT AVG(sound_pressure_level) AS avg_noise
FROM airfoil_data;


SELECT MAX(sound_pressure_level) AS max_noise
FROM airfoil_data;


SELECT velocity,
       AVG(sound_pressure_level) AS avg_noise
FROM airfoil_data
GROUP BY velocity
ORDER BY velocity;




SELECT angle_of_attack,
       AVG(sound_pressure_level) AS avg_noise
FROM airfoil_data
GROUP BY angle_of_attack
ORDER BY angle_of_attack;




SELECT *
FROM airfoil_data
ORDER BY sound_pressure_level DESC
LIMIT 10;



SELECT AVG(sound_pressure_level) FROM airfoil_data;




SELECT 
    velocity,
    COUNT(*) AS samples,
    AVG(sound_pressure_level) AS avg_noise,
    MIN(sound_pressure_level) AS min_noise,
    MAX(sound_pressure_level) AS max_noise
FROM airfoil_data
GROUP BY velocity
ORDER BY velocity;




SELECT 
    angle_of_attack,
    COUNT(*) AS samples,
    AVG(sound_pressure_level) AS avg_noise,
    STDDEV(sound_pressure_level) AS noise_variation
FROM airfoil_data
GROUP BY angle_of_attack
ORDER BY angle_of_attack;


SELECT *
FROM airfoil_data
WHERE sound_pressure_level > (
    SELECT AVG(sound_pressure_level) + STDDEV(sound_pressure_level)
    FROM airfoil_data
)
ORDER BY sound_pressure_level DESC;




SELECT 
    CASE 
        WHEN velocity < 40 THEN 'Low Velocity'
        WHEN velocity BETWEEN 40 AND 60 THEN 'Medium Velocity'
        ELSE 'High Velocity'
    END AS velocity_group,
    AVG(sound_pressure_level) AS avg_noise
FROM airfoil_data
GROUP BY velocity_group;



SELECT *
FROM airfoil_data
ORDER BY sound_pressure_level DESC
LIMIT 20;



SELECT velocity, AVG(sound_pressure_level)
FROM airfoil_data
GROUP BY velocity
ORDER BY velocity;



SELECT *
FROM airfoil_data
ORDER BY sound_pressure_level DESC
LIMIT 10;




SELECT 
    COUNT(*) AS total_rows,
    COUNT(DISTINCT velocity) AS velocity_levels,
    COUNT(DISTINCT angle_of_attack) AS angle_levels
FROM airfoil_data;




SELECT 
    velocity,
    AVG(sound_pressure_level) AS avg_noise
FROM airfoil_data
GROUP BY velocity
ORDER BY velocity;



SELECT 
    angle_of_attack,
    AVG(sound_pressure_level) AS avg_noise
FROM airfoil_data
GROUP BY angle_of_attack
ORDER BY angle_of_attack;




SELECT *
FROM airfoil_data
ORDER BY sound_pressure_level DESC
LIMIT 10;



SELECT 
    velocity,
    AVG(sound_pressure_level) AS avg_noise,
    MAX(sound_pressure_level) AS max_noise,
    MIN(sound_pressure_level) AS min_noise
FROM airfoil_data
GROUP BY velocity
ORDER BY velocity;



SELECT 
    angle_of_attack,
    AVG(sound_pressure_level) AS avg_noise,
    MAX(sound_pressure_level) - MIN(sound_pressure_level) AS noise_range
FROM airfoil_data
GROUP BY angle_of_attack
ORDER BY noise_range DESC;




SELECT COUNT(*) FROM airfoil_data;

SELECT AVG(sound_pressure_level) FROM airfoil_data;


SELECT velocity, AVG(sound_pressure_level)
FROM airfoil_data
GROUP BY velocity
ORDER BY velocity;



