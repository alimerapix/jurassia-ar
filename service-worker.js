const CACHE_NAME = 'jurassia-ar-v10';

const SHELL_ASSETS = [
  './',
  './index.html',
  './manifest.json',
  './dino-loading.png'
];

const MEDIA_PRECACHE_ASSETS = [
  './jurassia_optimized_models/trex.glb',
  './jurassia_optimized_models/triceratops.glb',
  './jurassia_optimized_models/apatosaurus.glb',
  './jurassia_optimized_models/mosasaurus.glb',
  './jurassia_optimized_models/thalassomedon.glb',
  './jurassia_optimized_models/archaeopteryx.glb',
  './sounds/trex.mp3',
  './sounds/triceratops.mp3',
  './sounds/apatosaurus.mp3',
  './sounds/mosasaurus.mp3',
  './sounds/thalassomedon.mp3',
  './sounds/archaeopteryx.mp3',
  './sounds/piko-trex.mp3',
  './sounds/riri-triceratops.mp3',
  './sounds/riri-apatosaurus.mp3',
  './sounds/piko-mosasaurus.mp3',
  './sounds/riri-thalassomedon.mp3',
  './sounds/piko-archaeopteryx.mp3',
  './sounds/bgm.mp3',
  './sounds/yayy.mp3'
];

let isPrecaching = false;

self.addEventListener('install', (event) => {
  event.waitUntil(
    caches.open(CACHE_NAME)
      .then((cache) => cache.addAll(SHELL_ASSETS))
      .catch((err) => console.warn('[Jurassia SW] Shell precache warning:', err))
      .then(() => self.skipWaiting())
  );
});

self.addEventListener('activate', (event) => {
  event.waitUntil(
    caches.keys()
      .then((keys) => Promise.all(
        keys.filter((key) => key !== CACHE_NAME).map((key) => caches.delete(key))
      ))
      .then(() => self.clients.claim())
  );
});

// Cache remaining models sequentially during idle so low-end connections stay responsive.
async function runIdlePrecache() {
  if (isPrecaching) return;
  isPrecaching = true;
  try {
    const cache = await caches.open(CACHE_NAME);
    for (const url of MEDIA_PRECACHE_ASSETS) {
      const existing = await cache.match(url);
      if (existing) continue;
      try {
        const res = await fetch(url);
        if (res && res.ok) {
          await cache.put(url, res);
        }
      } catch (_) {
        // Skip failed item and keep remaining offline assets available.
      }
    }
  } finally {
    isPrecaching = false;
  }
}

self.addEventListener('message', (event) => {
  if (event.data && event.data.type === 'START_IDLE_PRECACHE') {
    event.waitUntil(runIdlePrecache());
  }
});

self.addEventListener('fetch', (event) => {
  if (event.request.method !== 'GET') return;
  const reqUrl = new URL(event.request.url);
  if (reqUrl.protocol !== 'http:' && reqUrl.protocol !== 'https:') return;

  event.respondWith(
    caches.match(event.request).then((cached) => {
      if (cached) return cached;

      return fetch(event.request).then((networkRes) => {
        // Cache standard same-origin assets and CORS CDN assets (e.g. model-viewer) cleanly.
        if (networkRes && (networkRes.status === 200 || networkRes.type === 'opaque')) {
          const clone = networkRes.clone();
          caches.open(CACHE_NAME).then((cache) => cache.put(event.request, clone));
        }
        return networkRes;
      }).catch(() => {
        if (event.request.mode === 'navigate' || event.request.destination === 'document') {
          return caches.match('./index.html', { ignoreSearch: true });
        }
      });
    })
  );
});
