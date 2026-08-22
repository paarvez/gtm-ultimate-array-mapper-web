# Ultimate Conversion Array Mapper (Web)

GTM Web variable template that transforms DataLayer product arrays (`ecommerce.items`) into platform-compliant payload objects for 13 ad and analytics networks.

---

## Features

* **Type Sanitization:** Parses numeric strings to numbers (`"$700.00"` → `700`), strings to integers (`"2"` → `2`), and IDs to trimmed strings (`28` → `"28"`).
* **Google Ads Dynamic Remarketing:** Generates `ecomm_prodid` and `ecomm_totalvalue`, plus retail and offline item formats.
* **Klaviyo Email Flow Extractors:** Extracts `ItemNames` and `Categories` arrays for abandoned checkout flows.
* **Custom Parameter Mapping:** Injects extra properties (`variant`, `discount`, `sku`) into output arrays.
* **Smart UI Visibility:** Hides unused input fields based on selected return parameter.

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
| | `items_retail` | `[ { id, price, quantity, google_business_vertical: "retail" } ]` |
| | `items_offline` | `[ { productId, unitPrice, quantity } ]` |
| | `value` | Total conversion value |
| **GA4** | `items` | `[ { item_id, item_name, price, quantity, item_category } ]` |
| | `item_ids` / `items_name` / `value` | Array of IDs, names, or total value |
| **TikTok** | `contents` | `[ { content_id, content_type, content_name, content_category, price, quantity } ]` |
| | `content_ids` / `quantity` / `value` | Array of IDs, total count, or total value |
| **Twitter / X** | `contents` | `[ { content_id, content_name, content_type, num_items, content_price } ]` |
| | `content_ids` / `num_items` / `value` | Array of IDs, total count, or total value |
| **Snapchat** | `contents` | `[ { id, item_category, item_price, quantity } ]` |
| | `item_ids` / `number_items` / `price` | Array of IDs, total count, or total price |
| **Pinterest** | `contents` / `line_items` | `[ { id, item_price, quantity, item_name, item_category } ]` |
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
