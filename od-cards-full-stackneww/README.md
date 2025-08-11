# OD Cards — Full Stack (Shop + Auctions)

**Important:** Deploy via **Netlify → Import from Git** (not drag & drop) so functions deploy.

## Files
- index.html, auctions.html, auction.html, admin.html, styles.css, utils.js, shop.js
- netlify/functions: ebay-search.js, list-auctions.js, get-auction.js, create-auction.js, place-bid.js
- netlify.toml (points functions folder)
- schema.sql (run in Supabase SQL Editor)
- package.json (Node >= 18)

## Setup
1) **GitHub**: create repo → upload all files/folders from this project.
2) **Netlify**: Add new project → Import from Git → choose repo → (Build command: blank, Publish dir: blank) → Deploy.
3) **Environment variables (Netlify → Site configuration → Environment variables)**
   - EBAY_CLIENT_ID (Production App ID)
   - EBAY_CLIENT_SECRET (Production Cert ID)
   - EBAY_SELLER = od-cards
   - EBAY_MARKETPLACE_ID = EBAY_US
   - SUPABASE_URL
   - SUPABASE_ANON_KEY
   - SUPABASE_SERVICE_ROLE
   - ADMIN_SECRET (you choose)
   → Save → Deploys → Trigger deploy → Deploy site
4) **Supabase**: SQL Editor → paste `schema.sql` → Run.

## Test URLs
- `/.netlify/functions/ebay-search`
- `/.netlify/functions/list-auctions?status=active`

If those return JSON, the site pages will work.
