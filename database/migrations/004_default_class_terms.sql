USE baking_classdwys;

UPDATE classes
SET terms_and_conditions = CASE class_id
  WHEN 1 THEN 'Kelas teknik dasar cupcake dan buttercream ini terbuka untuk peserta dari semua kalangan dan usia. Mohon hadir sesuai jadwal, mengikuti arahan instruktur dan aturan keselamatan studio, serta memberi tahu admin sebelum kelas jika memiliki alergi atau kebutuhan khusus. Hubungi admin untuk pertanyaan persiapan kelas atau perubahan jadwal.'
  WHEN 2 THEN 'Kelas ini berfokus pada teknik laminasi croissant dan puff pastry, serta terbuka untuk peserta dari semua kalangan dan usia. Mohon hadir sesuai jadwal, mengikuti arahan instruktur dan aturan keselamatan studio, serta memberi tahu admin sebelum kelas jika memiliki alergi atau kebutuhan khusus. Hubungi admin untuk pertanyaan persiapan kelas atau perubahan jadwal.'
  WHEN 3 THEN 'Kelas ini membahas struktur kue bertingkat dan dekorasi fondant, serta terbuka untuk peserta dari semua kalangan dan usia. Mohon hadir sesuai jadwal, mengikuti arahan instruktur dan aturan keselamatan studio, serta memberi tahu admin sebelum kelas jika memiliki alergi atau kebutuhan khusus. Hubungi admin untuk pertanyaan persiapan kelas atau perubahan jadwal.'
END
WHERE class_id IN (1, 2, 3)
  AND (terms_and_conditions IS NULL OR TRIM(terms_and_conditions) = '');
