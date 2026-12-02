USE baking_classdwys;

UPDATE classes
SET image_url = CASE
  WHEN class_name LIKE '%Croissant%' OR class_name LIKE '%Pastry%' THEN '/images/croissant.jpg'
  WHEN class_name LIKE '%Wedding%' OR class_name LIKE '%Tier%' THEN '/images/wedding-tier-cake.jpg'
  WHEN class_name LIKE '%Cupcake%' OR class_name LIKE '%Buttercream%' THEN '/images/cupcakes.jpg'
  ELSE image_url
END
WHERE image_url IS NULL OR TRIM(image_url) = '';
