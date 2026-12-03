# Ultimate Conversion Array Mapper (Web)

GTM Web variable template that transforms DataLayer product arrays (`ecommerce.items`) into platform-compliant payload objects for 13 ad and analytics networks.

---

## Features

* **Zero Permissions Required:** Runs strictly on explicit inputs/variables (`___WEB_PERMISSIONS___: []`) with optional `currencyValue` fallback for OpenAI.
* **US/EU Monetary & Quantity Sanitization:** Parses US, European, and space-grouped prices (`$1,299.50`, `€75,09`, `1.299,50`, `1 299,50`, `BDT 1,500`), converts decimal quantities (`"2.0"` → `2`), supports `priceInCents`, and handles `subtractDiscount` (`max(0, price - discount)`).
* **Primary Value Override:** Accepts an optional `primaryValue` variable on all `value` tasks and automatically falls back to `sum((price - discount) * quantity)` if empty/zero/invalid.
* **Input Resilience & Nested Paths:** Auto-parses JSON-stringified arrays/objects, wraps single product objects, ignores `null`/empty items, and resolves dot-notation paths (`variant.price.amount`) across all key fields and `customParams`.
* **Product ID Power Tools:** Supports comma-separated fallback chains (`item_id,id,sku`), fallback/override additional ID key mode, Shopify GraphQL GID stripping, missing-variant fallback (`shopify_<market>_<id>` or plain), prefix/suffix/case formatting, and ID deduplication (`dedupeIds`).
* **Clean Output & Multi-Item Controls:** Omits empty/undefined keys (`omitEmpty`), caps payloads (`maxItems`), supports `single_only`/`first`/`comma_separated` text modes, and maps GA4/Google Ads `item_brand`, `item_variant`, and `coupon`.
* **Embedded GTM Tests:** Includes 8 unit test scenarios ready for **Run Tests** in the GTM Template Editor.

---

## Output Formats by Platform

| Platform | Output Mode | Generated Structure |
| :--- | :--- | :--- |
| **Meta** | `contents` | `[ { id, quantity, item_price } ]` |
| | `content_ids` | `[ "101", "202" ]` |
| | `content_name` / `content_category` | Single item string |
| | `num_items` / `value` | Total items integer and total order float |
| **Google Ads** | `ecomm_prodid` | `[ "101", "202" ]` (GMC Product IDs) |
| | `ecomm_totalvalue` | Total value number (`700.00`) |
| | `items_retail` | `[ { id, price, quantity, google_business_vertical: "retail" } ]` (+ optional `item_brand`, `item_variant`, `coupon`) |
| | `items_offline` | `[ { productId, unitPrice, quantity } ]` (+ optional `item_brand`, `item_variant`, `coupon`) |
| | `value` | Total conversion value |
| **GA4** | `items` | `[ { item_id, item_name, price, quantity, item_category } ]` (+ optional `item_brand`, `item_variant`, `coupon`) |
| | `item_ids` / `items_name` / `value` | Array of IDs, names, or total value |
| **TikTok** | `contents` | `[ { content_id, content_type, content_name, content_category, price, quantity } ]` |
| | `content_ids` / `quantity` / `value` | Array of IDs, total count, or total value |
| **Twitter / X** | `contents` | `[ { content_id, content_name, content_type, num_items, content_price } ]` |
| | `content_ids` / `num_items` / `value` | Array of IDs, total count, or total value |
| **Snapchat** | `contents` | `[ { id, item_category, item_price, quantity } ]` |
| | `item_ids` / `number_items` / `price` | Array of IDs, total count, or total price |
| **Pinterest** | `contents` / `line_items` | `[ { id, item_price, quantity, item_name, item_category } ]` / `[ { product_id, product_name, product_quantity, product_price, product_category } ]` |
| | `content_ids` / `num_items` / `value` | Array of IDs, total count, or total value |
| **Microsoft Ads** | `items` / `ecomm_prodid` | `[ { id, price, name, quantity } ]` and Product IDs array |
| **Klaviyo** | `items` / `item` | Cart array or single item object |
| | `ItemNames` / `Categories` | Array of item names and unique categories |
| | `total_price` | Total order value |
| **Reddit** | `products` / `content_ids` | `[ { id, name, item_price, quantity, category } ]` |
| **Criteo** | `items` / `item` / `item_ids` | Items array, single item, or IDs array |
| **OpenAI Ads** | `products` / `amount` | Items array with minor unit amounts (e.g. cents) |
| **Rakuten** | `items` / `sku_ids` | `[ { sku, product_name, quantity, amount, optional_data.category } ]` |

---

## Installation

1. Download `template.tpl`.
2. In GTM (Web Container) → **Templates** → **Variable Templates** → **New**.
3. Click menu (**⋮**) → **Import** → select `template.tpl`.
4. Click **Save**.

---

## Author

**Md Kalimullah** ([LinkedIn](https://www.linkedin.com/in/kalimullahh/))

---

## License

Apache 2.0
