USE baking_classdwys;

DROP TABLE IF EXISTS booking_reminders;

ALTER TABLE registrations
  DROP COLUMN reminder_consent_at,
  DROP COLUMN reminder_consent,
  DROP COLUMN phone_number_snapshot;
