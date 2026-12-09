// Rutas relativas: funcionan tanto en la raíz como en /calculadora-llaveros/ (GitHub Pages).
const CACHE_NAME = 'llaveros-cache-v4';
const FILES_TO_CACHE = [
  './',
  './index.html',
  './manifest.json',
  './icons/icon.svg',
  './icons/icon-192.png',
  './icons/icon-512.png',
  './fonts/Barlow-400.woff2',
  './fonts/Barlow-500.woff2',
  './fonts/Barlow-600.woff2',
  './fonts/BarlowSemiCondensed-600.woff2',
  './fonts/BarlowSemiCondensed-700.woff2'
];

self.addEventListener('install', (evt) => {
  evt.waitUntil(caches.open(CACHE_NAME).then((cache) => cache.addAll(FILES_TO_CACHE)));
  self.skipWaiting();
});

self.addEventListener('activate', (evt) => {
  evt.waitUntil(
    caches.keys().then((keys) => Promise.all(
      keys.filter((k) => k !== CACHE_NAME).map((k) => caches.delete(k))
    ))
  );
  self.clients.claim();
});

self.addEventListener('fetch', (evt) => {
  if (evt.request.method !== 'GET') return;
  // Red primero (y actualiza la caché); si no hay conexión, usa la caché.
  evt.respondWith(
    fetch(evt.request)
      .then((res) => {
        if (res.ok && new URL(evt.request.url).origin === self.location.origin) {
          const copy = res.clone();
          caches.open(CACHE_NAME).then((cache) => cache.put(evt.request, copy));
        }
        return res;
      })
      .catch(() => caches.match(evt.request).then((resp) => resp || caches.match('./index.html')))
  );
});
