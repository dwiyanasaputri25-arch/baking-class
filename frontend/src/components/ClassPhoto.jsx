import { useEffect, useState } from 'react';

const photos = [
  { pattern: /croissant|pastry/i, src: '/images/croissant.jpg' },
  { pattern: /wedding|tier/i, src: '/images/wedding-tier-cake.jpg' },
  { pattern: /cupcake|buttercream/i, src: '/images/cupcakes.jpg' }
];

export function defaultClassPhoto(course) {
  const label = `${course.class_name || ''} ${course.category || ''}`;
  return photos.find(({ pattern }) => pattern.test(label))?.src || '/images/cupcakes.jpg';
}

export default function ClassPhoto({ course, alt, className }) {
  const fallback = defaultClassPhoto(course);
  const image = course.image_url?.trim() || fallback;
  const [src, setSrc] = useState(image);

  useEffect(() => setSrc(image), [image]);

  return (
    <img
      src={src}
      alt={alt}
      className={className}
      onError={() => {
        if (src !== fallback) setSrc(fallback);
      }}
    />
  );
}
