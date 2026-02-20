
  create view "postgres"."public"."appointments_summary__dbt_tmp"
    
    
  as (
    SELECT
    doctor_id,
    COUNT(*) AS total_appointments,
    SUM(CASE WHEN status = 'Approved' THEN 1 ELSE 0 END) AS approved_count,
    SUM(CASE WHEN status = 'Pending' THEN 1 ELSE 0 END) AS pending_count,
    MIN(appointment_date) AS first_appointment,
    MAX(appointment_date) AS latest_appointment
FROM "postgres"."public"."stg_appointments"
GROUP BY doctor_id
  );