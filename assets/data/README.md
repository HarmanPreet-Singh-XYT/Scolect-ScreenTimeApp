# Category data

`app_categories.json` and `website_categories.json` drive `CategoryCatalog`
(`lib/sections/controller/category_catalog.dart`). Bump `CategoryCatalog.dataVersion`
when the data changes enough that apps stored as "Uncategorized" should be re-checked.

## Sources
- Hand-curated app and site lists (most specific category wins when a name is listed more than once).
- Mac App Store top charts per genre (Apple iTunes RSS feeds) — app names and genres.
- Flathub category listings — app names and categories.
- Tranco top-sites ranking (https://tranco-list.eu) — used to pick which domains are worth including.
- UT1 Blacklists, Université Toulouse 1 Capitole (https://dsi.ut-capitole.fr/blacklists/),
  licensed CC BY-SA 4.0 (https://creativecommons.org/licenses/by-sa/4.0/) — domain categories
  (adult, gambling, shopping, news, games, etc.). Changes made: lists were filtered to domains in the
  Tranco top 300k, UT1 category names were remapped to this app's categories, and entries were merged
  with other sources. `website_categories.json` is an adaptation of that data and remains under CC BY-SA 4.0.

## Format
- `app_categories.json`: `categories` (name, color, productive), `apps` (category → names, process names, bundle ids),
  `exactOnly` (keys too generic to match inside longer names).
- `website_categories.json`: category → domains. A host matches its most specific known suffix.
