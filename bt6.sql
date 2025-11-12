-- a. B-tree: tìm bệnh nhân theo số điện thoại
CREATE INDEX idx_patients_phone ON patients USING BTREE (phone);

-- b. Hash: tìm bệnh nhân theo city
CREATE INDEX idx_patients_city ON patients USING HASH (city);

-- c. GIN: tìm bệnh nhân theo từ khóa trong mảng symptoms
CREATE INDEX idx_patients_symptoms ON patients USING GIN (symptoms);

-- d. GIST: tìm cuộc hẹn theo khoảng phí
CREATE INDEX idx_appointments_fee ON appointments USING BTREE (fee);

-- Tạo Clustered Index trên bảng appointments theo ngày khám
CREATE INDEX idx_appointments_date ON appointments (appointment_date);
CLUSTER appointments USING idx_appointments_date;

-- Thực hiện các truy vấn trên View
-- a. Tìm top 3 bệnh nhân có tổng phí khám cao nhất
SELECT
    p.patient_id,
    p.full_name,
    SUM(a.fee) AS total_fee
FROM
    patients p
JOIN
    appointments a ON p.patient_id = a.patient_id
GROUP BY
    p.patient_id, p.full_name
ORDER BY
    total_fee DESC
LIMIT 3;

-- b. Tính tổng số lượt khám theo bác sĩ
SELECT
    d.doctor_id,
    d.full_name AS doctor_name,
    COUNT(a.appointment_id) AS total_appointments
FROM
    doctors d
LEFT JOIN
    appointments a ON d.doctor_id = a.doctor_id
GROUP BY
    d.doctor_id, d.full_name
ORDER BY
    total_appointments DESC;

-- Tạo View có thể cập nhật để thay đổi city của bệnh nhân
CREATE VIEW v_patient_city AS
SELECT
    patient_id,
    full_name,
    city
FROM
    patients
WITH CHECK OPTION;

-- Update
UPDATE v_patient_city
SET city = 'Hà Nội Mới'
WHERE patient_id = 1;