
  create view "postgres"."public"."stg_appointments__dbt_tmp"
    
    
  as (
    SELECT
    id AS appointment_id,
    doctor_id,
    patient_id,
    date AS appointment_date,
    time_slot,
    reason,
    status,
    EXTRACT(MONTH FROM date) AS appointment_month,
    EXTRACT(YEAR FROM date) AS appointment_year,
    CASE WHEN EXTRACT(DOW FROM date) IN (0, 6) THEN 'Weekend' ELSE 'Weekday' END AS day_type
FROM "postgres"."public"."appointments"
  );