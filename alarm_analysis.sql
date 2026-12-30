-- 1. Create the table and load synthetic stepdown alarm data
CREATE TABLE stepdown_alarms (
    patient_id TEXT,
    shift TEXT,
    alarm_type TEXT,
    heart_rate INTEGER,
    is_false_alarm INTEGER
);

INSERT INTO stepdown_alarms VALUES
('P001', 'Night', 'V-Tach', 148, 0),
('P002', 'Night', 'Leads Off', 72, 1),
('P003', 'Night', 'A-Fib RVR', 132, 0),
('P004', 'Night', 'Artifact', 68, 1),
('P005', 'Day', 'Leads Off', 75, 1),
('P006', 'Night', 'A-Fib RVR', 128, 0),
('P007', 'Day', 'V-Tach', 155, 0),
('P008', 'Night', 'Artifact', 80, 1),
('P009', 'Night', 'Leads Off', 77, 1),
('P010', 'Day', 'Artifact', 64, 1);

-- 2. Count and rank false alarms
SELECT alarm_type, COUNT(*) AS total_alarms
FROM stepdown_alarms
WHERE is_false_alarm = 1
GROUP BY alarm_type
ORDER BY total_alarms DESC;

