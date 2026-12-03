# Ultimate Conversion Array Mapper (Web)

Google Tag Manager Web variable template that converts ecommerce product arrays (`ecommerce.items`) into schemas for 13 ad and analytics platforms. Requires zero GTM permissions.

## What it handles

- Parses US, European, and space-grouped prices (`$1,299.50`, `€75,09`, `1.299,50`, `1 299,50`, `BDT 1,500`, `Rs. 1,500`) to 2-decimal numbers, returning `0` on invalid values.
- Supports dividing item prices and discounts by 100 (`priceInCents`, not applied to `primaryValue`), subtracting per-item discounts (`subtractDiscount`), and falling back from `primaryValue` to `sum((price - discount) * quantity)` when empty or zero.
- Converts decimal and string quantities (`"2.0"` to `2`), defaulting `0`, negative, or invalid values to `1`.
- Accepts array variables, JSON-stringified arrays or objects, and single product objects; drops `null` and non-object entries.
- Resolves dot-notation paths (such as `variant.price.amount`) in all key fields and custom parameter mappings.
- Supports comma-separated fallback chains in ID keys (`item_id,id,sku`), `useAdditionalKeyId` (`fallback` or `override`), Shopify GID stripping, `shopify_<market>_<id>_<variant>` formatting with missing-variant fallback, prefix/suffix/case options, and `dedupeIds`.
- Strips `undefined`, `null`, and empty-string properties from output objects (`omitEmpty`), caps array length (`maxItems`), converts totals to OpenAI minor units (`currencyValue`), and controls multi-item `name` and `category` outputs (`single_only`, `first`, `comma_separated`).
- Includes 8 test scenarios in the template Tests tab.

## Output formats by platform

| Platform | Output mode | Structure |
| :--- | :--- | :--- |
| Meta | `contents` | `[ { id, quantity, item_price } ]` |
| | `content_ids` | `[ "101", "202" ]` |
| | `content_name` / `content_category` | String |
| | `num_items` / `value` | Integer / float |
| Google Ads | `ecomm_prodid` | `[ "101", "202" ]` |
| | `ecomm_totalvalue` | Float |
| | `items_retail` | `[ { id, price, quantity, google_business_vertical: "retail" } ]` (+ `item_brand`, `item_variant`, `coupon` only when the matching key field is set) |
| | `items_offline` | `[ { productId, unitPrice, quantity } ]` (+ `item_brand`, `item_variant`, `coupon` only when the matching key field is set) |
| | `value` | Float |
| GA4 | `items` | `[ { item_id, item_name, price, quantity, item_category } ]` (+ `item_brand`, `item_variant`, `coupon` when present; key fields default to those names) |
| | `item_ids` / `items_name` / `value` | IDs array / names array / float |
| TikTok | `contents` | `[ { content_id, content_type, content_name, content_category, price, quantity } ]` |
| | `content_ids` / `quantity` / `value` | IDs array / integer / float |
| Twitter / X | `contents` | `[ { content_id, content_name, content_type, num_items, content_price } ]` |
| | `content_ids` / `num_items` / `value` | IDs array / integer / float |
| Snapchat | `contents` | `[ { id, item_category, item_price, quantity } ]` |
| | `item_ids` / `number_items` / `price` | IDs array / integer / float |
| Pinterest | `contents` / `line_items` | `[ { id, item_price, quantity, item_name, item_category } ]` / `[ { product_id, product_name, product_quantity, product_price, product_category } ]` |
| | `content_ids` / `num_items` / `value` | IDs array / integer / float |
| Microsoft Ads | `items` / `ecomm_prodid` | `[ { id, price, name, quantity } ]` / IDs array |
| Klaviyo | `items` / `item` | Array or single item object |
| | `ItemNames` / `Categories` | String arrays |
| | `total_price` | Float |
| Reddit | `products` / `content_ids` | `[ { id, name, item_price, quantity, category } ]` / IDs array |
| Criteo | `items` / `item` / `item_ids` | Items array / single object / IDs array |
| OpenAI Ads | `products` / `amount` | Items array with minor currency units / integer |
| Rakuten | `items` / `sku_ids` | `[ { sku, product_name, quantity, amount, optional_data.category } ]` / IDs array |

## Install

1. Download `template.tpl`.
2. In GTM (Web container), open Templates, click New under Variable Templates, then click Import from the menu and select `template.tpl`.
3. Click Run Tests, then Save.

## Author

Md Kalimullah ([LinkedIn](https://www.linkedin.com/in/kalimullahh/))

## License

Apache 2.0
