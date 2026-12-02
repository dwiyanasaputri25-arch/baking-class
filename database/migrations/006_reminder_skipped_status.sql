USE baking_classdwys;

ALTER TABLE booking_reminders
  MODIFY COLUMN status ENUM('pending', 'sending', 'sent', 'failed', 'skipped')
  NOT NULL DEFAULT 'pending';
