# NOURISH v0.7.0 — Apple Integration

See [APPLE-SETUP.md](APPLE-SETUP.md) for launcher, quick actions, calendar export, optional Apple Health Shortcut and manual snapshot import. No native HealthKit access or background sync. Health imports require explicit review and vault save. Use sample data pending security review.

# NOURISH v0.6.0 — Household Sync Preview

See [HOUSEHOLD-SETUP.md](HOUSEHOLD-SETUP.md) for optional backend setup. The app still works locally without a backend. The included `household.sql` is a one-time Supabase setup script, not a credential. The shared fields exclude wellness vaults, workout history, personal hydration and photos. Manual sync uses revision checking, not automatic merge. Use sample data pending live testing and security review.

# NOURISH v0.3.1 — Fitness Visual Guide

A local-first PWA prototype. Upload the extracted files to the existing GitHub Pages repository root and commit to `main`. No build step. Keep `index.html`, `style.css`, `app.js`, `menu.js`, `data.js`, `sw.js`, `manifest.webmanifest`, icons and `.nojekyll` together. Reopen the Pages URL after deployment; refresh if the old service worker still controls a tab. The new service worker replaces the previous cache. Existing browser-local v0.1 data uses the same localStorage key; keep the same origin and browser, and don't clear website data to update. Different installations/browsers may have separate data.

## Included
- Responsive theme with light/dark toggle, perpetual month calendar, per-date meal swaps and completion.
- 47 recipes and sauces (including leftover/freezer meal), original portion notes, 47 recipe-specific AI-generated food images, and optional user-selected meal photo imports. The generated images are serving suggestions and not verified depictions of exact ingredients, allergy safety, or portions. The breakfast muffin depicts the egg option, not the egg-free alternative.
- Ingredient-level search links for five retailers, manual package price and size comparisons, editable draft grocery list and 131 weekly reference rows. Unit comparisons are valid only across compatible units. Historical list estimates are not current quotes. No automated exact-product lookup or cart addition.
- Bottled water inventory, receiving cases, monthly case calculations and local water tracker.
- Existing sample-only BMI and BP calculators; fitness has its own local training module.

## Important limits
Public repository: no real names, private records, keys or credentials. This version has no authentication, server or household sync; do not enter personal health data. Recipes contain generic Member A/B options; confirm allergy labels, portions and medical requirements independently. Calorie values are prior planning estimates, not recalculated from verified ingredient labels. No personal medical prescriptions or supplement recommendations. Photo imports are compressed to local browser storage and never uploaded by this code. Browser storage may be cleared by the OS or user. Do not use for sensitive images. Pricing is manual and retailer links may lead to search or home pages; checkout is manual. No live retailer API or Apple Health connection.

## Next
Secure household synchronization, verified nutrition and pricing data, individual clinician-informed exercise programs, health history and supplement tracking. Never commit personal medical information, tokens, or API secrets.

## Maintenance
The gear in the header opens Maintenance & Updates. Check for Updates reads the public version.json without using the offline cache. Update Now requests a service-worker refresh and reloads the app, leaving the existing localStorage key intact. Export Backup downloads unencrypted local data; never commit this file. Restore replaces this device's current data after validation and confirmation. Extract Current verifies SHA-256 hashes of the matching published release before creating a source-only ZIP; no private local data is included. It requires HTTPS and an internet connection. It does not retrieve older releases after the public version changes. Every future release must increment the version in maintenance.js, index.html and sw.js and regenerate version.json hashes. Hidden .nojekyll is optional and is not extracted by the app. If deployment is in progress, retry after the files match. This release contains 32 flat food-*.jpg assets. Upload them alongside the root files. The service worker pre-caches these images; the release manifest covers them so Extract Current includes them.

## Guided cooking
All 47 recipes now have individual preparation/cook time estimates, equipment, settings, doneness checks, ordered instructions, interactive session-only step checklists, and storage guidance. Recipe portions with previously unspecified quantities have practical starting amounts; nutrition estimates have not been recalculated. Follow actual appliance/package directions and verify temperature with a food thermometer. Reference: https://www.foodsafety.gov/food-safety-charts/safe-minimum-internal-temperatures and https://ask.fsis.usda.gov/article/How-do-I-handle-leftovers-safely. Existing 16 generated images and 31 illustrations remain unchanged.

## v0.2.4 — Appearance & Adaptive Layout
- 12 named palettes, Follow Device, and a custom background/text/accent palette with contrast validation; the palette button in the header opens Appearance. Themes persist locally; old dark/light preferences still work. Backups support the new palette settings.
- Bottom navigation in compact windows; compact sidebar from 700 CSS pixels; full sidebar and split calendar/menu preview from 1050 pixels. Recipe workspace is side-by-side when space permits. Layout responds to actual window width, including iPad multitasking.
- Retains all 47 guided recipes, 16 generated food photos, manual pricing and local data; no new dish images, health persistence, live carts or household synchronization in this release. Browser previews do not replace physical iOS/iPadOS tests.
- Upload all extracted files at repository root, including new appearance.js. Service worker cache and version manifest updated. Keep a private backup before updating.

## v0.2.5 — Expanded Food Imagery
- Adds 16 original AI-generated serving suggestions for S5–S12 and D1–D8. All breakfasts, lunches and snacks now have imagery, plus eight dinners. The remaining 11 dinner entries and four sauces retain illustrations. Images are not evidence of exact portion size, food safety, or allergen content; alternative proteins and egg-free versions may not be pictured. Leftover images are illustrative examples.
- All 47 recipe guides, local storage key, maintenance controls, 14 appearance options, and responsive layouts are unchanged. Personal photo overrides still take priority.
- Adds 16 root-level JPEG files, updates offline precache and release hashes. Upload all files at repository root.

## v0.2.6 — Complete Recipe Imagery
- Adds the remaining 11 dinner entries and four homemade sauce images, for 47/47 recipe entries. All are AI-generated serving suggestions rather than verified photographs of the exact recipes, portions or allergen-safe preparation. Alternative proteins and leftover meals may look different. Personal images still override the included assets.
- Keeps guided cooking, themes, adaptive layouts, local storage key, shopping and maintenance behavior unchanged. Updated service worker cache and public release hashes include all 47 JPEGs.
- Upload all extracted files directly to the existing repository root. Fitness remains a placeholder pending a separate training release.

## v0.3.0 — Fitness Center
- Two local profiles (optional nicknames), independent dated plans, weekly navigation, editable templates, individual workout logging, rest countdown, history and monthly set/cardio totals. Both profiles start unscheduled; templates are educational examples, not medical prescriptions. The daily meal view links to training for the same date.
- Ten original two-position schematic exercise guides, setup cues, common errors, reference links and guided/compact modes. Schematic diagrams are not verified photographs or exact machine instructions. Gym model, personal fitness details and medical clearance are not known. Ask gym staff to demonstrate the actual machine and confirm exercise restrictions with a clinician/physical therapist before training. No automatic weight progression or medical claims.
- Fitness state is added to the existing localStorage key and included in the validated private backup. No names or medical history are shipped in public code. Local profiles are NOT authenticated; do not record private information until secure accounts are in place. Timer is a foreground browser feature, not a guaranteed background alert. No Apple Health integration.
- Existing recipes, 47 food images, appearance options, shopping and maintenance are preserved. Upload all root files including new fitness.js. No external assets required for diagrams. Reference sources: ACE exercise library, Mayo Clinic technique/video collection, AAOS hip osteoarthritis guidance (linked in the app).

## v0.3.1 — Fitness Visual Guide
- Adds ten locally bundled AI-generated equipment identification examples to the exercise library and scheduled workout headers, with explicit limitations. Retains the existing 20 schematic movement positions and professional references. Images are not actual gym equipment photos, exact machine instructions, or clinically verified form demonstrations.
- Adds a beginner first-visit guide, muscle descriptions, setup cues, alternatives for unavailable equipment, and updated professional reference links. Use machine placards and staff instruction; personal orthopedic and cardiovascular clearance is still necessary. Both profiles remain unscheduled by default.
- No changes to local state structure or health-data handling. Training history, food images, recipes, themes, pricing and maintenance preserved. New images precached and included in Extract Current. No cloud sync or Apple Health integration.

## v0.4.0 — Health & Supplement Center
- Adds two separate local passphrase-protected wellness vaults using Web Crypto PBKDF2-SHA-256 (310,000 iterations) and AES-256-GCM with random salt and per-save IV. No private records, account identifiers or credentials are shipped. These are local vaults, not authenticated accounts; no independent security assessment. Use sample data only until reviewed. The ordinary household backup excludes both vaults; export encrypted vaults individually and keep passphrases private. No recovery if passphrase is lost, no synchronization, no guarantee against malicious code or compromised devices.
- Daily measurements, BMI, descriptive BP categories, estimated BMR and lean mass; day/7-day/month/year-to-date reports and recorded-value charts, unencrypted CSV export after confirmation. Manual lab history, supplement/medication list, daily checkmarks, manual supplement inventory and cost per serving. Regimen is user-entered; no prescribing, personalized safety approval, medication reminders, interaction checker or automatic inventory deduction. Retailer directory is homepage links only. Existing household water log remains separate. No Apple Health integration.
- References: CDC adult BMI categories, AHA home BP measurement, NIH ODS exercise supplement evidence (links in app). No automatic diagnoses.
- Upload all root files, including new wellness.js, then update. Encrypted vault storage has separate keys from existing application state and is not removed by normal update or ordinary backup restore.

## v0.5.0 — Intelligent Shopping

- Compare multiple user-entered product offers by ingredient, retailer, exact product, package size, normalized unit price, date, location, availability and optional HTTPS product URL. No verified live prices or API credentials are bundled. Existing price records remain accessible in the original comparison editor.
- Smart basket subtracts manually recorded, non-expired pantry stock, rounds purchases to full packages, and supports cheapest per required quantity, Kroger preference with a configurable premium, or a selected single retailer. Unknown stock can be included; unpriced items are explicitly excluded from totals. Fuel savings are a user-entered scenario, not a rewards-account integration. No automatic cross-product nutrition/allergen matching.
- Pantry counts and best-by reminders are manual. Bottled water remains in the dedicated bottle inventory; do not double-count it in pantry and shopping estimates. Actual purchase history is separate from planned basket totals; food, water, supplements and other spending have distinct monthly budgets.
- Store URLs open retailer sites or a user-saved product page; checkout is manual. ALDI links to its online storefront. Supplement shopping is price comparison only, not medical advice. Verify product labels and suitability separately.
- Shopping state is included in the ordinary local backup and excluded from Extract Current. Private health vaults remain separate. No cross-device sync; no actual personal data should be entered into this public prototype until security is reviewed.
- API research: Kroger public API app registration / OAuth: https://www.postman.com/kroger/the-kroger-co-s-public-workspace/documentation/ki6utqb/kroger-public-apis ; Walmart localized pricing and partner cart: https://www.walmart.io/docs/opd/recipe-similar-products/grocery-introduction . Server-side implementation and retailer permissions are future work. Never commit keys or tokens.
