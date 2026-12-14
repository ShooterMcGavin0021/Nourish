# NOURISH v0.1.0 — Foundation

A static, local-first PWA foundation. No dependencies or build step. No real personal records, names, keys or account credentials are included. This is a public demo, not a medical device or secure record system. Use sample data only until authentication and data access policies are in place.

## Deploy
1. Create a NEW repository named `nourish` (public for free GitHub Pages).
2. Upload the extracted files directly at the repository root, not the zip itself or its enclosing folder.
3. Commit to `main`. Settings → Pages → Deploy from a branch → main → / (root) → Save.
4. Open the Pages URL. On iPhone or iPad, use Safari Share → Add to Home Screen. The service worker requires HTTPS or localhost.

## Implemented
Perpetual calendar, 31-day default menu, per-date meal edits, manual grocery list, editable basket prices, retailer search links, bottled-water logging, BMI and BP calculators (no persistence for weight or BP), install manifest and offline shell. Local preferences, grocery list, edits and water counts persist per browser only. No shared sync or authentication. ALDI link is the retailer homepage. All other links are retailer searches, not exact products or verified prices. No actual supplement guidance, workout prescriptions or licensed media yet.

## Next
Secure household accounts with tested access policies; private health entries and reports; recipes and licensed food/exercise photos; workout plans and logging; price APIs and product matching; Apple Shortcuts integration. Never put private records or service credentials into the public repository. If you modify cached assets, change the service worker CACHE version.
