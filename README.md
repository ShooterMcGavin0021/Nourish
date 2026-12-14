# NOURISH v0.2.0 — Nutrition edition

A local-first PWA prototype. Upload the extracted files to the existing GitHub Pages repository root and commit to `main`. No build step. Keep `index.html`, `style.css`, `app.js`, `menu.js`, `data.js`, `sw.js`, `manifest.webmanifest`, icons and `.nojekyll` together. Reopen the Pages URL after deployment; refresh if the old service worker still controls a tab. The new service worker replaces the previous cache. Existing browser-local v0.1 data uses the same localStorage key; keep the same origin and browser, and don't clear website data to update. Different installations/browsers may have separate data.

## Included
- Responsive theme with light/dark toggle, perpetual month calendar, per-date meal swaps and completion.
- 47 recipes and sauces (including leftover/freezer meal), original portion notes, local illustrations and optional user-selected meal photo imports. Illustrations are not photographs.
- Ingredient-level search links for five retailers, manual package price and size comparisons, editable draft grocery list and 131 weekly reference rows. Unit comparisons are valid only across compatible units. Historical list estimates are not current quotes. No automated exact-product lookup or cart addition.
- Bottled water inventory, receiving cases, monthly case calculations and local water tracker.
- Existing sample-only BMI and BP calculators; fitness is a placeholder.

## Important limits
Public repository: no real names, private records, keys or credentials. This version has no authentication, server or household sync; do not enter personal health data. Recipes contain generic Member A/B options; confirm allergy labels, portions and medical requirements independently. Calorie values are prior planning estimates, not recalculated from verified ingredient labels. No personal medical prescriptions or supplement recommendations. Photo imports are compressed to local browser storage and never uploaded by this code. Browser storage may be cleared by the OS or user. Do not use for sensitive images. Pricing is manual and retailer links may lead to search or home pages; checkout is manual. No live retailer API or Apple Health connection.

## Next
Secure household synchronization, licensed meal photos, verified nutrition and pricing data, individual illustrated exercise programs, health history and supplement tracking. Never commit personal medical information, tokens, or API secrets.
