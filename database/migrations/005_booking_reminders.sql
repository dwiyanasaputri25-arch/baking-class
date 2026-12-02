USE baking_classdwys;

ALTER TABLE registrations
  ADD COLUMN phone_number_snapshot VARCHAR(20) NULL AFTER terms_agreed_at,
  ADD COLUMN reminder_consent TINYINT(1) NOT NULL DEFAULT 0 AFTER phone_number_snapshot,
  ADD COLUMN reminder_consent_at DATETIME NULL AFTER reminder_consent;

CREATE TABLE booking_reminders (
  reminder_id BIGINT NOT NULL AUTO_INCREMENT,
  registration_id INT NOT NULL,
  reminder_type VARCHAR(32) NOT NULL,
  scheduled_for DATETIME NOT NULL,
  status ENUM('pending', 'sending', 'sent', 'failed') NOT NULL DEFAULT 'pending',
  attempts TINYINT UNSIGNED NOT NULL DEFAULT 0,
  last_attempt_at DATETIME NULL,
  sent_at DATETIME NULL,
  provider_message_id VARCHAR(128) NULL,
  last_error VARCHAR(500) NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (reminder_id),
  UNIQUE KEY uq_booking_reminder_type (registration_id, reminder_type),
  KEY ix_booking_reminder_queue (status, scheduled_for, last_attempt_at),
  CONSTRAINT fk_booking_reminder_registration
    FOREIGN KEY (registration_id) REFERENCES registrations (registration_id)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
