USE baking_classdwys;

INSERT INTO schedules (
  studio_id,
  instructor_id,
  class_id,
  schedule_date,
  session_time,
  slot_remaining,
  slot_capacity,
  is_active
)
SELECT
  planned.studio_id,
  planned.instructor_id,
  planned.class_id,
  planned.schedule_date,
  planned.session_time,
  planned.slot_capacity,
  planned.slot_capacity,
  1
FROM (
  SELECT 1 AS class_id, 2 AS instructor_id, 1 AS studio_id, '2026-12-12' AS schedule_date, '09:00:00' AS session_time, 15 AS slot_capacity
  UNION ALL
  SELECT 1, 2, 1, '2027-01-09', '09:00:00', 15
  UNION ALL
  SELECT 2, 1, 2, '2026-12-13', '13:00:00', 20
  UNION ALL
  SELECT 2, 1, 2, '2027-01-10', '13:00:00', 20
  UNION ALL
  SELECT 3, 2, 2, '2026-12-19', '09:00:00', 20
  UNION ALL
  SELECT 3, 2, 2, '2027-01-16', '09:00:00', 20
) AS planned
JOIN classes c ON c.class_id = planned.class_id AND c.is_active = 1
JOIN instructors i ON i.instructor_id = planned.instructor_id AND i.is_active = 1
JOIN studios st ON st.studio_id = planned.studio_id
  AND st.is_active = 1
  AND st.capacity >= planned.slot_capacity
WHERE NOT EXISTS (
  SELECT 1
  FROM schedules existing
  WHERE existing.class_id = planned.class_id
    AND existing.schedule_date = planned.schedule_date
    AND existing.session_time = planned.session_time
    AND existing.is_active = 1
);
