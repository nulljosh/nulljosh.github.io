// Retired. The old worker served icons and docs from its cache first and ignored ?v=, so returning
// visitors kept stale files. This one empties those caches and removes itself. Keep it: deleting the
// file would leave the old worker installed on any device that has not been back yet.
self.addEventListener("install", () => self.skipWaiting());
self.addEventListener("activate", e => e.waitUntil(
  caches.keys()
    .then(ks => Promise.all(ks.map(k => caches.delete(k))))
    .then(() => self.registration.unregister())
));
