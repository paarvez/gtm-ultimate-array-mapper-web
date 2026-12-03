___TERMS_OF_SERVICE___

By creating or modifying this file you agree to Google Tag Manager's Community
Template Gallery Developer Terms of Service available at
https://developers.google.com/tag-manager/gallery-tos (or such other URL as
Google may provide), as modified from time to time.


___INFO___

{
  "type": "MACRO",
  "id": "cvt_temp_public_id",
  "version": 1,
  "securityGroups": [],
  "displayName": "Ultimate Conversion Array Mapper",
  "categories": [
    "UTILITY",
    "CONVERSIONS",
    "REMARKETING"
  ],
  "description": "Maps and converts an input array of products to the supported platforms expected schema for Meta, GA4, TikTok, Google Ads, Klaviyo, and more.",
  "containerContexts": [
    "WEB"
  ]
}


___TEMPLATE_PARAMETERS___

[
  {
    "type": "SELECT",
    "name": "platform",
    "displayName": "Platform",
    "macrosInSelect": false,
    "selectItems": [
      {
        "value": "meta",
        "displayValue": "Meta Pixel/CAPI"
      },
      {
        "value": "ga4",
        "displayValue": "Google Analytics 4"
      },
      {
        "value": "googleAds",
        "displayValue": "Google Ads (Remarketing & Conversions)"
      },
      {
        "value": "tiktok",
        "displayValue": "TikTok CAPI"
      },
      {
        "value": "twitter",
        "displayValue": "Twitter CAPI"
      },
      {
        "value": "microsoft",
        "displayValue": "Microsoft Ads"
      },
      {
        "value": "klaviyo",
        "displayValue": "Klaviyo"
      },
      {
        "value": "snap",
        "displayValue": "Snapchat"
      },
      {
        "value": "pinterest",
        "displayValue": "Pinterest"
      },
      {
        "value": "rakuten",
        "displayValue": "Rakuten"
      },
      {
        "value": "criteo",
        "displayValue": "Criteo"
      },
      {
        "value": "reddit",
        "displayValue": "Reddit"
      },
      {
        "value": "openai",
        "displayValue": "OpenAI"
      }
    ],
    "simpleValueType": true,
    "help": "Choose which platform to generate parameter"
  },
  {
    "type": "GROUP",
    "name": "returnParametersGroup",
    "displayName": "",
    "groupStyle": "NO_ZIPPY",
    "subParams": [
      {
        "type": "RADIO",
        "name": "meta_task",
        "displayName": "What to return",
        "radioItems": [
          {
            "value": "contents",
            "displayValue": "contents [ { } ]",
            "help": "Returns standard Meta contents array: [ { id, quantity, item_price } ]"
          },
          {
            "value": "ids",
            "displayValue": "content_ids [ ]",
            "help": "Returns array of product IDs: [ '28', '101' ]"
          },
          {
            "value": "name",
            "displayValue": "content_name",
            "help": "Returns product name string for single-product events (e.g. ViewContent)"
          },
          {
            "value": "category",
            "displayValue": "content_category",
            "help": "Returns category string for single-product events"
          },
          {
            "value": "numitems",
            "displayValue": "num_items",
            "help": "Returns total count of items across all products (integer)"
          },
          {
            "value": "value",
            "displayValue": "value",
            "help": "Calculates total order value based on item prices and quantities"
          }
        ],
        "simpleValueType": true,
        "enablingConditions": [
          {
            "paramName": "platform",
            "paramValue": "meta",
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "RADIO",
        "name": "ga4_task",
        "displayName": "What to return",
        "radioItems": [
          {
            "value": "items",
            "displayValue": "items [ { } ]",
            "help": "Returns standard GA4 items array: [ { item_id, item_name, price, quantity, item_category... } ]"
          },
          {
            "value": "ids",
            "displayValue": "item_ids [ ]",
            "help": "Returns array of item IDs: [ '28', '101' ]"
          },
          {
            "value": "names",
            "displayValue": "items_name [ ]",
            "help": "Returns array of item names: [ 'T-Shirt', 'Jeans' ]"
          },
          {
            "value": "value",
            "displayValue": "value",
            "help": "Calculates total order value"
          }
        ],
        "simpleValueType": true,
        "enablingConditions": [
          {
            "paramName": "platform",
            "paramValue": "ga4",
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "RADIO",
        "name": "googleAds_task",
        "displayName": "What to return",
        "radioItems": [
          {
            "value": "ecomm_prodid",
            "displayValue": "ecomm_prodid [ ]",
            "help": "Returns product IDs array matching Google Merchant Center feed for Dynamic Remarketing"
          },
          {
            "value": "ecomm_totalvalue",
            "displayValue": "ecomm_totalvalue",
            "help": "Calculates total dynamic remarketing monetary value (number)"
          },
          {
            "value": "items_retail",
            "displayValue": "items [ { id, price, quantity, google_business_vertical: 'retail' } ]",
            "help": "Returns modern Google Ads retail dynamic remarketing items array"
          },
          {
            "value": "items_offline",
            "displayValue": "items [ { productId, unitPrice, quantity } ]",
            "help": "Returns items array for Google Ads Enhanced Conversions and Offline Conversions API"
          },
          {
            "value": "value",
            "displayValue": "value",
            "help": "Calculates total conversion value"
          }
        ],
        "simpleValueType": true,
        "enablingConditions": [
          {
            "paramName": "platform",
            "paramValue": "googleAds",
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "RADIO",
        "name": "tiktok_task",
        "displayName": "What to return",
        "radioItems": [
          {
            "value": "contents",
            "displayValue": "contents [ { } ]",
            "help": "Returns TikTok contents array: [ { content_id, content_type, content_name, content_category, price, quantity } ]"
          },
          {
            "value": "ids",
            "displayValue": "content_ids [ ]",
            "help": "Returns array of content IDs: [ '28', '101' ]"
          },
          {
            "value": "name",
            "displayValue": "content_name",
            "help": "Returns content name string for single-product events"
          },
          {
            "value": "category",
            "displayValue": "content_category",
            "help": "Returns content category string for single-product events"
          },
          {
            "value": "numitems",
            "displayValue": "quantity",
            "help": "Returns total items quantity count (integer)"
          },
          {
            "value": "value",
            "displayValue": "value",
            "help": "Calculates total conversion value"
          }
        ],
        "simpleValueType": true,
        "enablingConditions": [
          {
            "paramName": "platform",
            "paramValue": "tiktok",
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "RADIO",
        "name": "twitter_task",
        "displayName": "What to return",
        "radioItems": [
          {
            "value": "contents",
            "displayValue": "contents [ { } ]",
            "help": "Returns Twitter/X contents array: [ { content_id, content_name, content_type, num_items, content_price } ]"
          },
          {
            "value": "ids",
            "displayValue": "content_ids [ ]",
            "help": "Returns array of content IDs: [ '28', '101' ]"
          },
          {
            "value": "name",
            "displayValue": "content_name",
            "help": "Returns content name string for single-product events"
          },
          {
            "value": "category",
            "displayValue": "content_type",
            "help": "Returns category string placed inside content_type"
          },
          {
            "value": "numitems",
            "displayValue": "num_items",
            "help": "Returns total items quantity count (integer)"
          },
          {
            "value": "value",
            "displayValue": "value",
            "help": "Calculates total conversion value"
          }
        ],
        "simpleValueType": true,
        "enablingConditions": [
          {
            "paramName": "platform",
            "paramValue": "twitter",
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "RADIO",
        "name": "snap_task",
        "displayName": "What to return",
        "radioItems": [
          {
            "value": "contents",
            "displayValue": "contents [ { } ]",
            "help": "Returns Snapchat contents array: [ { id, item_category, item_price, quantity } ]"
          },
          {
            "value": "ids",
            "displayValue": "item_ids [ ]",
            "help": "Returns array of item IDs: [ '28', '101' ]"
          },
          {
            "value": "name",
            "displayValue": "content_name",
            "help": "Returns content name string for single-product events"
          },
          {
            "value": "category",
            "displayValue": "item_category",
            "help": "Returns item category string for single-product events"
          },
          {
            "value": "numitems",
            "displayValue": "number_items",
            "help": "Returns total items quantity count (integer)"
          },
          {
            "value": "value",
            "displayValue": "price",
            "help": "Calculates total order price (number)"
          }
        ],
        "simpleValueType": true,
        "enablingConditions": [
          {
            "paramName": "platform",
            "paramValue": "snap",
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "RADIO",
        "name": "pinterest_task",
        "displayName": "What to return",
        "radioItems": [
          {
            "value": "contents",
            "displayValue": "contents [ { } ]",
            "help": "Returns Pinterest contents array: [ { id, item_price, quantity, item_name, item_category } ]"
          },
          {
            "value": "items",
            "displayValue": "line_items [ { } ]",
            "help": "Returns Pinterest line items array: [ { product_id, product_name, product_quantity, product_price, product_category } ]"
          },
          {
            "value": "ids",
            "displayValue": "content_ids [ ]",
            "help": "Returns array of product IDs: [ '28', '101' ]"
          },
          {
            "value": "name",
            "displayValue": "item_name",
            "help": "Returns product name string for single-product events"
          },
          {
            "value": "category",
            "displayValue": "item_category",
            "help": "Returns category string for single-product events"
          },
          {
            "value": "numitems",
            "displayValue": "num_items",
            "help": "Returns total items count (integer)"
          },
          {
            "value": "value",
            "displayValue": "value",
            "help": "Calculates total conversion value"
          }
        ],
        "simpleValueType": true,
        "enablingConditions": [
          {
            "paramName": "platform",
            "paramValue": "pinterest",
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "RADIO",
        "name": "microsoft_task",
        "displayName": "What to return",
        "radioItems": [
          {
            "value": "items",
            "displayValue": "items [ { } ]",
            "help": "Returns Microsoft Advertising items array: [ { id, price, name, quantity } ]"
          },
          {
            "value": "ids",
            "displayValue": "ecomm_prodid [ ]",
            "help": "Returns array of Merchant Center product IDs for UET dynamic remarketing"
          },
          {
            "value": "value",
            "displayValue": "revenue_value",
            "help": "Calculates total conversion revenue value"
          }
        ],
        "simpleValueType": true,
        "enablingConditions": [
          {
            "paramName": "platform",
            "paramValue": "microsoft",
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "RADIO",
        "name": "klaviyo_task",
        "displayName": "What to return",
        "radioItems": [
          {
            "value": "items",
            "displayValue": "items [ { } ]",
            "help": "Returns Klaviyo items array: [ { ProductID, ProductName, Quantity, ItemPrice, ImageURL, ProductCategories } ]"
          },
          {
            "value": "item",
            "displayValue": "item [ { } ]",
            "help": "Returns single item object for single-product events (e.g. Added to Cart, Viewed Product)"
          },
          {
            "value": "names",
            "displayValue": "ItemNames [ ]",
            "help": "Returns array of product names: [ 'T-Shirt', 'Jeans' ] for dynamic email flows"
          },
          {
            "value": "categories",
            "displayValue": "Categories [ ]",
            "help": "Returns array of unique category strings: [ 'Apparel', 'Footwear' ] for flows"
          },
          {
            "value": "value",
            "displayValue": "total_price",
            "help": "Calculates total order value"
          }
        ],
        "simpleValueType": true,
        "enablingConditions": [
          {
            "paramName": "platform",
            "paramValue": "klaviyo",
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "RADIO",
        "name": "criteo_task",
        "displayName": "What to return",
        "radioItems": [
          {
            "value": "items",
            "displayValue": "items [ { } ]",
            "help": "Returns Criteo items array: [ { id, price, quantity } ]"
          },
          {
            "value": "item",
            "displayValue": "item [ { } ]",
            "help": "Returns single item object: { id, price, quantity }"
          },
          {
            "value": "ids",
            "displayValue": "item_ids [ ]",
            "help": "Returns array of item IDs: [ '28', '101' ]"
          }
        ],
        "simpleValueType": true,
        "enablingConditions": [
          {
            "paramName": "platform",
            "paramValue": "criteo",
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "RADIO",
        "name": "reddit_task",
        "displayName": "What to return",
        "radioItems": [
          {
            "value": "items",
            "displayValue": "products [ { } ]",
            "help": "Returns Reddit products array: [ { id, name, category, item_price, quantity } ]"
          },
          {
            "value": "ids",
            "displayValue": "content_ids [ ]",
            "help": "Returns array of product IDs: [ '28', '101' ]"
          },
          {
            "value": "numitems",
            "displayValue": "item_count",
            "help": "Returns total items count (integer)"
          },
          {
            "value": "value",
            "displayValue": "value",
            "help": "Calculates total conversion value"
          }
        ],
        "simpleValueType": true,
        "enablingConditions": [
          {
            "paramName": "platform",
            "paramValue": "reddit",
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "RADIO",
        "name": "rakuten_task",
        "displayName": "What to return",
        "radioItems": [
          {
            "value": "items",
            "displayValue": "items [ { } ]",
            "help": "Returns Rakuten items array: [ { sku, product_name, quantity, amount, optional_data: { category } } ]"
          },
          {
            "value": "ids",
            "displayValue": "sku_ids [ ]",
            "help": "Returns array of SKU IDs: [ '28', '101' ]"
          }
        ],
        "simpleValueType": true,
        "enablingConditions": [
          {
            "paramName": "platform",
            "paramValue": "rakuten",
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "RADIO",
        "name": "openai_task",
        "displayName": "What to return",
        "radioItems": [
          {
            "value": "contents",
            "displayValue": "products [ { } ]",
            "help": "Returns OpenAI products array with amount converted to minor units (e.g. cents)"
          },
          {
            "value": "value",
            "displayValue": "amount",
            "help": "Calculates total value in minor currency units"
          }
        ],
        "simpleValueType": true,
        "enablingConditions": [
          {
            "paramName": "platform",
            "paramValue": "openai",
            "type": "EQUALS"
          }
        ]
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "arrayGroup",
    "displayName": "Input Array",
    "groupStyle": "ZIPPY_OPEN",
    "subParams": [
      {
        "type": "TEXT",
        "name": "orderItems",
        "displayName": "Array of Objects Variable",
        "simpleValueType": true,
        "help": "Select your e-commerce items DataLayer variable (e.g. {{dlv - ecommerce.items}}), a single product object, or a JSON-stringified array/object.",
        "valueHint": "{{dlv - ecommerce.items}}",
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          }
        ]
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "keyGroup",
    "displayName": "Input Array Keys",
    "groupStyle": "ZIPPY_OPEN",
    "subParams": [
      {
        "type": "TEXT",
        "name": "keyId",
        "displayName": "Product ID/SKU Key",
        "help": "Property name or dot-notation path (e.g. variant.sku). Supports comma-separated fallback chains like 'item_id,id,sku,product_id'. Defaults to 'item_id'.",
        "simpleValueType": true,
        "valueHint": "item_id,id,sku",
        "enablingConditions": [
          { "paramName": "meta_task", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "meta_task", "paramValue": "ids", "type": "EQUALS" },
          { "paramName": "ga4_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "ga4_task", "paramValue": "ids", "type": "EQUALS" },
          { "paramName": "googleAds_task", "paramValue": "ecomm_prodid", "type": "EQUALS" },
          { "paramName": "googleAds_task", "paramValue": "items_retail", "type": "EQUALS" },
          { "paramName": "googleAds_task", "paramValue": "items_offline", "type": "EQUALS" },
          { "paramName": "tiktok_task", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "tiktok_task", "paramValue": "ids", "type": "EQUALS" },
          { "paramName": "twitter_task", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "twitter_task", "paramValue": "ids", "type": "EQUALS" },
          { "paramName": "snap_task", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "snap_task", "paramValue": "ids", "type": "EQUALS" },
          { "paramName": "pinterest_task", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "pinterest_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "pinterest_task", "paramValue": "ids", "type": "EQUALS" },
          { "paramName": "microsoft_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "microsoft_task", "paramValue": "ids", "type": "EQUALS" },
          { "paramName": "klaviyo_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "klaviyo_task", "paramValue": "item", "type": "EQUALS" },
          { "paramName": "criteo_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "criteo_task", "paramValue": "item", "type": "EQUALS" },
          { "paramName": "criteo_task", "paramValue": "ids", "type": "EQUALS" },
          { "paramName": "reddit_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "reddit_task", "paramValue": "ids", "type": "EQUALS" },
          { "paramName": "rakuten_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "rakuten_task", "paramValue": "ids", "type": "EQUALS" },
          { "paramName": "openai_task", "paramValue": "contents", "type": "EQUALS" }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "useAdditionalKeyId",
        "checkboxText": "Use additional Product ID/SKU Key Source",
        "simpleValueType": true,
        "enablingConditions": [
          { "paramName": "meta_task", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "meta_task", "paramValue": "ids", "type": "EQUALS" },
          { "paramName": "ga4_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "ga4_task", "paramValue": "ids", "type": "EQUALS" },
          { "paramName": "googleAds_task", "paramValue": "ecomm_prodid", "type": "EQUALS" },
          { "paramName": "googleAds_task", "paramValue": "items_retail", "type": "EQUALS" },
          { "paramName": "googleAds_task", "paramValue": "items_offline", "type": "EQUALS" },
          { "paramName": "tiktok_task", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "tiktok_task", "paramValue": "ids", "type": "EQUALS" },
          { "paramName": "twitter_task", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "twitter_task", "paramValue": "ids", "type": "EQUALS" },
          { "paramName": "snap_task", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "snap_task", "paramValue": "ids", "type": "EQUALS" },
          { "paramName": "pinterest_task", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "pinterest_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "pinterest_task", "paramValue": "ids", "type": "EQUALS" },
          { "paramName": "microsoft_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "microsoft_task", "paramValue": "ids", "type": "EQUALS" },
          { "paramName": "klaviyo_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "klaviyo_task", "paramValue": "item", "type": "EQUALS" },
          { "paramName": "criteo_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "criteo_task", "paramValue": "item", "type": "EQUALS" },
          { "paramName": "criteo_task", "paramValue": "ids", "type": "EQUALS" },
          { "paramName": "reddit_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "reddit_task", "paramValue": "ids", "type": "EQUALS" },
          { "paramName": "rakuten_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "rakuten_task", "paramValue": "ids", "type": "EQUALS" },
          { "paramName": "openai_task", "paramValue": "contents", "type": "EQUALS" }
        ],
        "subParams": [
          {
            "type": "TEXT",
            "name": "keyIdAdditional",
            "displayName": "Additional Product ID/SKU Key",
            "help": "Supports dot-notation paths and comma-separated fallback keys.",
            "simpleValueType": true,
            "valueHint": "productId",
            "enablingConditions": [
              {
                "paramName": "useAdditionalKeyId",
                "paramValue": true,
                "type": "EQUALS"
              }
            ]
          },
          {
            "type": "SELECT",
            "name": "additionalKeyIdMode",
            "displayName": "Additional Key Behavior",
            "macrosInSelect": false,
            "defaultValue": "fallback",
            "selectItems": [
              {
                "value": "fallback",
                "displayValue": "Fallback (use only when primary ID is missing/empty)"
              },
              {
                "value": "override",
                "displayValue": "Override (replace primary ID when additional key exists)"
              }
            ],
            "simpleValueType": true,
            "enablingConditions": [
              {
                "paramName": "useAdditionalKeyId",
                "paramValue": true,
                "type": "EQUALS"
              }
            ]
          }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "formatIdInShopifyFormat",
        "checkboxText": "Format Product ID in Shopify Product Feed format",
        "simpleValueType": true,
        "enablingConditions": [
          { "paramName": "meta_task", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "meta_task", "paramValue": "ids", "type": "EQUALS" },
          { "paramName": "ga4_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "ga4_task", "paramValue": "ids", "type": "EQUALS" },
          { "paramName": "googleAds_task", "paramValue": "ecomm_prodid", "type": "EQUALS" },
          { "paramName": "googleAds_task", "paramValue": "items_retail", "type": "EQUALS" },
          { "paramName": "googleAds_task", "paramValue": "items_offline", "type": "EQUALS" },
          { "paramName": "tiktok_task", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "tiktok_task", "paramValue": "ids", "type": "EQUALS" },
          { "paramName": "twitter_task", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "twitter_task", "paramValue": "ids", "type": "EQUALS" },
          { "paramName": "snap_task", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "snap_task", "paramValue": "ids", "type": "EQUALS" },
          { "paramName": "pinterest_task", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "pinterest_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "pinterest_task", "paramValue": "ids", "type": "EQUALS" },
          { "paramName": "microsoft_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "microsoft_task", "paramValue": "ids", "type": "EQUALS" },
          { "paramName": "klaviyo_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "klaviyo_task", "paramValue": "item", "type": "EQUALS" },
          { "paramName": "criteo_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "criteo_task", "paramValue": "item", "type": "EQUALS" },
          { "paramName": "criteo_task", "paramValue": "ids", "type": "EQUALS" },
          { "paramName": "reddit_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "reddit_task", "paramValue": "ids", "type": "EQUALS" },
          { "paramName": "rakuten_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "rakuten_task", "paramValue": "ids", "type": "EQUALS" },
          { "paramName": "openai_task", "paramValue": "contents", "type": "EQUALS" }
        ],
        "subParams": [
          {
            "type": "TEXT",
            "name": "shopifyKeyVariant",
            "displayName": "Product Variant ID Key",
            "help": "Supports dot-notation paths and comma-separated fallback keys.",
            "simpleValueType": true,
            "valueHint": "variant_id",
            "enablingConditions": [
              {
                "paramName": "formatIdInShopifyFormat",
                "paramValue": true,
                "type": "EQUALS"
              }
            ]
          },
          {
            "type": "TEXT",
            "name": "shopifyMarketCode",
            "displayName": "Shopify Market Code",
            "simpleValueType": true,
            "valueHint": "US",
            "enablingConditions": [
              {
                "paramName": "formatIdInShopifyFormat",
                "paramValue": true,
                "type": "EQUALS"
              }
            ]
          },
          {
            "type": "SELECT",
            "name": "shopifyVariantFallback",
            "displayName": "When Variant ID is Missing",
            "macrosInSelect": false,
            "defaultValue": "shopify_id",
            "selectItems": [
              {
                "value": "shopify_id",
                "displayValue": "Format as shopify_<market>_<id>"
              },
              {
                "value": "plain",
                "displayValue": "Return plain Product ID (<id>)"
              }
            ],
            "simpleValueType": true,
            "help": "Choose whether to fall back to shopify_<market>_<id> or plain <id> when variant ID is empty.",
            "enablingConditions": [
              {
                "paramName": "formatIdInShopifyFormat",
                "paramValue": true,
                "type": "EQUALS"
              }
            ]
          }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "stripShopifyGid",
        "checkboxText": "Auto-strip Shopify GraphQL GIDs (gid://shopify/Product/ & ProductVariant/)",
        "simpleValueType": true,
        "defaultValue": true,
        "help": "Strips 'gid://shopify/Product/' and 'gid://shopify/ProductVariant/' prefixes from product and variant IDs.",
        "enablingConditions": [
          { "paramName": "meta_task", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "meta_task", "paramValue": "ids", "type": "EQUALS" },
          { "paramName": "ga4_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "ga4_task", "paramValue": "ids", "type": "EQUALS" },
          { "paramName": "googleAds_task", "paramValue": "ecomm_prodid", "type": "EQUALS" },
          { "paramName": "googleAds_task", "paramValue": "items_retail", "type": "EQUALS" },
          { "paramName": "googleAds_task", "paramValue": "items_offline", "type": "EQUALS" },
          { "paramName": "tiktok_task", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "tiktok_task", "paramValue": "ids", "type": "EQUALS" },
          { "paramName": "twitter_task", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "twitter_task", "paramValue": "ids", "type": "EQUALS" },
          { "paramName": "snap_task", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "snap_task", "paramValue": "ids", "type": "EQUALS" },
          { "paramName": "pinterest_task", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "pinterest_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "pinterest_task", "paramValue": "ids", "type": "EQUALS" },
          { "paramName": "microsoft_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "microsoft_task", "paramValue": "ids", "type": "EQUALS" },
          { "paramName": "klaviyo_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "klaviyo_task", "paramValue": "item", "type": "EQUALS" },
          { "paramName": "criteo_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "criteo_task", "paramValue": "item", "type": "EQUALS" },
          { "paramName": "criteo_task", "paramValue": "ids", "type": "EQUALS" },
          { "paramName": "reddit_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "reddit_task", "paramValue": "ids", "type": "EQUALS" },
          { "paramName": "rakuten_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "rakuten_task", "paramValue": "ids", "type": "EQUALS" },
          { "paramName": "openai_task", "paramValue": "contents", "type": "EQUALS" }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "dedupeIds",
        "checkboxText": "Deduplicate Product IDs",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "Removes duplicate product IDs while preserving original order (useful when multiple variants share a parent ID).",
        "enablingConditions": [
          { "paramName": "meta_task", "paramValue": "ids", "type": "EQUALS" },
          { "paramName": "ga4_task", "paramValue": "ids", "type": "EQUALS" },
          { "paramName": "googleAds_task", "paramValue": "ecomm_prodid", "type": "EQUALS" },
          { "paramName": "tiktok_task", "paramValue": "ids", "type": "EQUALS" },
          { "paramName": "twitter_task", "paramValue": "ids", "type": "EQUALS" },
          { "paramName": "snap_task", "paramValue": "ids", "type": "EQUALS" },
          { "paramName": "pinterest_task", "paramValue": "ids", "type": "EQUALS" },
          { "paramName": "microsoft_task", "paramValue": "ids", "type": "EQUALS" },
          { "paramName": "criteo_task", "paramValue": "ids", "type": "EQUALS" },
          { "paramName": "reddit_task", "paramValue": "ids", "type": "EQUALS" },
          { "paramName": "rakuten_task", "paramValue": "ids", "type": "EQUALS" }
        ]
      },
      {
        "type": "SELECT",
        "name": "contentType",
        "displayName": "TikTok Content Type",
        "macrosInSelect": false,
        "defaultValue": "product",
        "selectItems": [
          {
            "value": "product",
            "displayValue": "product"
          },
          {
            "value": "product_group",
            "displayValue": "product_group"
          }
        ],
        "simpleValueType": true,
        "help": "Sets content_type for TikTok contents array items ('product' or 'product_group').",
        "enablingConditions": [
          { "paramName": "tiktok_task", "paramValue": "contents", "type": "EQUALS" }
        ]
      },
      {
        "type": "TEXT",
        "name": "contentTypeOpenAI",
        "displayName": "OpenAI Content Type",
        "simpleValueType": true,
        "defaultValue": "product",
        "valueHint": "product",
        "help": "Sets content_type on OpenAI product objects. Defaults to 'product'.",
        "enablingConditions": [
          { "paramName": "openai_task", "paramValue": "contents", "type": "EQUALS" }
        ]
      },
      {
        "type": "TEXT",
        "name": "keyNm",
        "displayName": "Product Name Key",
        "help": "Property name or dot-notation path (e.g. product.title) for product name. Defaults to 'item_name'.",
        "simpleValueType": true,
        "valueHint": "item_name",
        "enablingConditions": [
          { "paramName": "meta_task", "paramValue": "name", "type": "EQUALS" },
          { "paramName": "ga4_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "ga4_task", "paramValue": "names", "type": "EQUALS" },
          { "paramName": "tiktok_task", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "tiktok_task", "paramValue": "name", "type": "EQUALS" },
          { "paramName": "twitter_task", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "twitter_task", "paramValue": "name", "type": "EQUALS" },
          { "paramName": "snap_task", "paramValue": "name", "type": "EQUALS" },
          { "paramName": "pinterest_task", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "pinterest_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "pinterest_task", "paramValue": "name", "type": "EQUALS" },
          { "paramName": "microsoft_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "klaviyo_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "klaviyo_task", "paramValue": "item", "type": "EQUALS" },
          { "paramName": "klaviyo_task", "paramValue": "names", "type": "EQUALS" },
          { "paramName": "reddit_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "rakuten_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "openai_task", "paramValue": "contents", "type": "EQUALS" }
        ]
      },
      {
        "type": "TEXT",
        "name": "primaryValue",
        "displayName": "Primary Value Override",
        "simpleValueType": true,
        "valueHint": "{{dlv - ecommerce.value}}",
        "help": "Optional pre-calculated order value variable (not divided by priceInCents). If empty, 0, or invalid, automatically falls back to sum((price - discount) * quantity).",
        "enablingConditions": [
          { "paramName": "meta_task", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "ga4_task", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "googleAds_task", "paramValue": "ecomm_totalvalue", "type": "EQUALS" },
          { "paramName": "googleAds_task", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "tiktok_task", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "twitter_task", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "snap_task", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "pinterest_task", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "microsoft_task", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "klaviyo_task", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "reddit_task", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "openai_task", "paramValue": "value", "type": "EQUALS" }
        ]
      },
      {
        "type": "TEXT",
        "name": "keyPr",
        "displayName": "Product Price Key",
        "help": "Property name or dot-notation path (e.g. variant.price.amount) for unit price. Defaults to 'price'. Automatically handles US/EU formats ($1,299.50, €75,09, 1.299,50).",
        "simpleValueType": true,
        "valueHint": "price",
        "enablingConditions": [
          { "paramName": "meta_task", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "meta_task", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "ga4_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "ga4_task", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "googleAds_task", "paramValue": "ecomm_totalvalue", "type": "EQUALS" },
          { "paramName": "googleAds_task", "paramValue": "items_retail", "type": "EQUALS" },
          { "paramName": "googleAds_task", "paramValue": "items_offline", "type": "EQUALS" },
          { "paramName": "googleAds_task", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "tiktok_task", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "tiktok_task", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "twitter_task", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "twitter_task", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "snap_task", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "snap_task", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "pinterest_task", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "pinterest_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "pinterest_task", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "microsoft_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "microsoft_task", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "klaviyo_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "klaviyo_task", "paramValue": "item", "type": "EQUALS" },
          { "paramName": "klaviyo_task", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "criteo_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "criteo_task", "paramValue": "item", "type": "EQUALS" },
          { "paramName": "reddit_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "reddit_task", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "rakuten_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "openai_task", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "openai_task", "paramValue": "value", "type": "EQUALS" }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "subtractDiscount",
        "checkboxText": "Subtract item-level discount from price",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "Computes max(0, price - discount) for both unit price and calculated total value.",
        "enablingConditions": [
          { "paramName": "meta_task", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "meta_task", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "ga4_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "ga4_task", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "googleAds_task", "paramValue": "ecomm_totalvalue", "type": "EQUALS" },
          { "paramName": "googleAds_task", "paramValue": "items_retail", "type": "EQUALS" },
          { "paramName": "googleAds_task", "paramValue": "items_offline", "type": "EQUALS" },
          { "paramName": "googleAds_task", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "tiktok_task", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "tiktok_task", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "twitter_task", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "twitter_task", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "snap_task", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "snap_task", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "pinterest_task", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "pinterest_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "pinterest_task", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "microsoft_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "microsoft_task", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "klaviyo_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "klaviyo_task", "paramValue": "item", "type": "EQUALS" },
          { "paramName": "klaviyo_task", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "criteo_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "criteo_task", "paramValue": "item", "type": "EQUALS" },
          { "paramName": "reddit_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "reddit_task", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "rakuten_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "openai_task", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "openai_task", "paramValue": "value", "type": "EQUALS" }
        ],
        "subParams": [
          {
            "type": "TEXT",
            "name": "keyDiscount",
            "displayName": "Item Discount Key",
            "simpleValueType": true,
            "valueHint": "discount",
            "help": "Property name or dot-notation path for item discount. Defaults to 'discount'.",
            "enablingConditions": [
              {
                "paramName": "subtractDiscount",
                "paramValue": true,
                "type": "EQUALS"
              }
            ]
          }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "priceInCents",
        "checkboxText": "Source prices are in minor units / cents (divide by 100)",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "Enable if source item prices/discounts are sent in cents (e.g. 1999 -> 19.99). Does not divide Primary Value Override.",
        "enablingConditions": [
          { "paramName": "meta_task", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "meta_task", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "ga4_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "ga4_task", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "googleAds_task", "paramValue": "ecomm_totalvalue", "type": "EQUALS" },
          { "paramName": "googleAds_task", "paramValue": "items_retail", "type": "EQUALS" },
          { "paramName": "googleAds_task", "paramValue": "items_offline", "type": "EQUALS" },
          { "paramName": "googleAds_task", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "tiktok_task", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "tiktok_task", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "twitter_task", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "twitter_task", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "snap_task", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "snap_task", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "pinterest_task", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "pinterest_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "pinterest_task", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "microsoft_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "microsoft_task", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "klaviyo_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "klaviyo_task", "paramValue": "item", "type": "EQUALS" },
          { "paramName": "klaviyo_task", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "criteo_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "criteo_task", "paramValue": "item", "type": "EQUALS" },
          { "paramName": "reddit_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "reddit_task", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "rakuten_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "openai_task", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "openai_task", "paramValue": "value", "type": "EQUALS" }
        ]
      },
      {
        "type": "TEXT",
        "name": "keyQt",
        "displayName": "Product Quantity Key",
        "help": "Property name or dot-notation path for quantity. Defaults to 'quantity'. Cleans decimal strings and defaults invalid/<=0 to 1.",
        "simpleValueType": true,
        "valueHint": "quantity",
        "enablingConditions": [
          { "paramName": "meta_task", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "meta_task", "paramValue": "numitems", "type": "EQUALS" },
          { "paramName": "meta_task", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "ga4_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "ga4_task", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "googleAds_task", "paramValue": "ecomm_totalvalue", "type": "EQUALS" },
          { "paramName": "googleAds_task", "paramValue": "items_retail", "type": "EQUALS" },
          { "paramName": "googleAds_task", "paramValue": "items_offline", "type": "EQUALS" },
          { "paramName": "googleAds_task", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "tiktok_task", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "tiktok_task", "paramValue": "numitems", "type": "EQUALS" },
          { "paramName": "tiktok_task", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "twitter_task", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "twitter_task", "paramValue": "numitems", "type": "EQUALS" },
          { "paramName": "twitter_task", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "snap_task", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "snap_task", "paramValue": "numitems", "type": "EQUALS" },
          { "paramName": "snap_task", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "pinterest_task", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "pinterest_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "pinterest_task", "paramValue": "numitems", "type": "EQUALS" },
          { "paramName": "pinterest_task", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "microsoft_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "microsoft_task", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "klaviyo_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "klaviyo_task", "paramValue": "item", "type": "EQUALS" },
          { "paramName": "klaviyo_task", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "criteo_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "criteo_task", "paramValue": "item", "type": "EQUALS" },
          { "paramName": "reddit_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "reddit_task", "paramValue": "numitems", "type": "EQUALS" },
          { "paramName": "reddit_task", "paramValue": "value", "type": "EQUALS" },
          { "paramName": "rakuten_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "openai_task", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "openai_task", "paramValue": "value", "type": "EQUALS" }
        ]
      },
      {
        "type": "TEXT",
        "name": "keyCat",
        "displayName": "Product Category Key",
        "help": "Property name or dot-notation path for product category. Defaults to 'item_category'.",
        "simpleValueType": true,
        "valueHint": "item_category",
        "enablingConditions": [
          { "paramName": "meta_task", "paramValue": "category", "type": "EQUALS" },
          { "paramName": "ga4_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "tiktok_task", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "tiktok_task", "paramValue": "category", "type": "EQUALS" },
          { "paramName": "twitter_task", "paramValue": "category", "type": "EQUALS" },
          { "paramName": "snap_task", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "snap_task", "paramValue": "category", "type": "EQUALS" },
          { "paramName": "pinterest_task", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "pinterest_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "pinterest_task", "paramValue": "category", "type": "EQUALS" },
          { "paramName": "klaviyo_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "klaviyo_task", "paramValue": "item", "type": "EQUALS" },
          { "paramName": "klaviyo_task", "paramValue": "categories", "type": "EQUALS" },
          { "paramName": "reddit_task", "paramValue": "items", "type": "EQUALS" }
        ]
      },
      {
        "type": "SELECT",
        "name": "multiItemBehavior",
        "displayName": "Multi-Item Name / Category Behavior",
        "macrosInSelect": false,
        "defaultValue": "single_only",
        "selectItems": [
          {
            "value": "single_only",
            "displayValue": "Only if single item (default)"
          },
          {
            "value": "first",
            "displayValue": "First item"
          },
          {
            "value": "comma_separated",
            "displayValue": "Comma-separated (unique values)"
          }
        ],
        "simpleValueType": true,
        "help": "Controls how single-string name/category tasks behave when multiple items are present.",
        "enablingConditions": [
          { "paramName": "meta_task", "paramValue": "name", "type": "EQUALS" },
          { "paramName": "meta_task", "paramValue": "category", "type": "EQUALS" },
          { "paramName": "tiktok_task", "paramValue": "name", "type": "EQUALS" },
          { "paramName": "tiktok_task", "paramValue": "category", "type": "EQUALS" },
          { "paramName": "twitter_task", "paramValue": "name", "type": "EQUALS" },
          { "paramName": "twitter_task", "paramValue": "category", "type": "EQUALS" },
          { "paramName": "snap_task", "paramValue": "name", "type": "EQUALS" },
          { "paramName": "snap_task", "paramValue": "category", "type": "EQUALS" },
          { "paramName": "pinterest_task", "paramValue": "name", "type": "EQUALS" },
          { "paramName": "pinterest_task", "paramValue": "category", "type": "EQUALS" }
        ]
      },
      {
        "type": "TEXT",
        "name": "keyBrand",
        "displayName": "Product Brand Key",
        "help": "Property name or dot-notation path for item_brand. Defaults to 'item_brand' on GA4; on Google Ads items it is attached only when set.",
        "simpleValueType": true,
        "valueHint": "item_brand",
        "enablingConditions": [
          { "paramName": "ga4_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "googleAds_task", "paramValue": "items_retail", "type": "EQUALS" },
          { "paramName": "googleAds_task", "paramValue": "items_offline", "type": "EQUALS" }
        ]
      },
      {
        "type": "TEXT",
        "name": "keyVariant",
        "displayName": "Product Variant Key",
        "help": "Property name or dot-notation path for item_variant. Defaults to 'item_variant' on GA4; on Google Ads items it is attached only when set.",
        "simpleValueType": true,
        "valueHint": "item_variant",
        "enablingConditions": [
          { "paramName": "ga4_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "googleAds_task", "paramValue": "items_retail", "type": "EQUALS" },
          { "paramName": "googleAds_task", "paramValue": "items_offline", "type": "EQUALS" }
        ]
      },
      {
        "type": "TEXT",
        "name": "keyCoupon",
        "displayName": "Item Coupon Key",
        "help": "Property name or dot-notation path for coupon. Defaults to 'coupon' on GA4; on Google Ads items it is attached only when set.",
        "simpleValueType": true,
        "valueHint": "coupon",
        "enablingConditions": [
          { "paramName": "ga4_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "googleAds_task", "paramValue": "items_retail", "type": "EQUALS" },
          { "paramName": "googleAds_task", "paramValue": "items_offline", "type": "EQUALS" }
        ]
      },
      {
        "type": "TEXT",
        "name": "googleBusinessVertical",
        "displayName": "Google Business Vertical",
        "simpleValueType": true,
        "valueHint": "retail",
        "defaultValue": "retail",
        "enablingConditions": [
          { "paramName": "googleAds_task", "paramValue": "items_retail", "type": "EQUALS" }
        ]
      },
      {
        "type": "TEXT",
        "name": "keyImg",
        "displayName": "Product Image URL Key",
        "help": "Property name or dot-notation path for image URL. Defaults to 'image_url'.",
        "simpleValueType": true,
        "valueHint": "image_url",
        "enablingConditions": [
          { "paramName": "klaviyo_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "klaviyo_task", "paramValue": "item", "type": "EQUALS" }
        ]
      },
      {
        "type": "TEXT",
        "name": "keyCurrency",
        "displayName": "Currency Key (per item)",
        "help": "Property name or dot-notation path for item currency. Defaults to 'currency'.",
        "simpleValueType": true,
        "valueHint": "currency",
        "enablingConditions": [
          { "paramName": "openai_task", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "openai_task", "paramValue": "value", "type": "EQUALS" }
        ]
      },
      {
        "type": "TEXT",
        "name": "currencyValue",
        "displayName": "Fallback Currency Value / Variable",
        "help": "Optional ISO currency code or GTM variable (e.g. {{dlv - ecommerce.currency}} or USD) used when item currency is missing. Requires zero permissions.",
        "simpleValueType": true,
        "valueHint": "{{dlv - ecommerce.currency}}",
        "enablingConditions": [
          { "paramName": "openai_task", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "openai_task", "paramValue": "value", "type": "EQUALS" }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "buildCatTree",
        "checkboxText": "Build Category Tree?",
        "simpleValueType": true,
        "enablingConditions": [
          { "paramName": "rakuten_task", "paramValue": "items", "type": "EQUALS" }
        ],
        "subParams": [
          {
            "type": "TEXT",
            "name": "keyCatList",
            "displayName": "Category Keys (comma-separated)",
            "help": "Supports dot-notation paths (e.g. item_category,item_category2).",
            "simpleValueType": true,
            "valueHint": "item_category,item_category2",
            "enablingConditions": [
              {
                "paramName": "buildCatTree",
                "paramValue": true,
                "type": "EQUALS"
              }
            ]
          }
        ]
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "idToolsGroup",
    "displayName": "Product ID Formatting (Prefix / Suffix / Case)",
    "groupStyle": "ZIPPY_CLOSED",
    "enablingConditions": [
      { "paramName": "meta_task", "paramValue": "contents", "type": "EQUALS" },
      { "paramName": "meta_task", "paramValue": "ids", "type": "EQUALS" },
      { "paramName": "ga4_task", "paramValue": "items", "type": "EQUALS" },
      { "paramName": "ga4_task", "paramValue": "ids", "type": "EQUALS" },
      { "paramName": "googleAds_task", "paramValue": "ecomm_prodid", "type": "EQUALS" },
      { "paramName": "googleAds_task", "paramValue": "items_retail", "type": "EQUALS" },
      { "paramName": "googleAds_task", "paramValue": "items_offline", "type": "EQUALS" },
      { "paramName": "tiktok_task", "paramValue": "contents", "type": "EQUALS" },
      { "paramName": "tiktok_task", "paramValue": "ids", "type": "EQUALS" },
      { "paramName": "twitter_task", "paramValue": "contents", "type": "EQUALS" },
      { "paramName": "twitter_task", "paramValue": "ids", "type": "EQUALS" },
      { "paramName": "snap_task", "paramValue": "contents", "type": "EQUALS" },
      { "paramName": "snap_task", "paramValue": "ids", "type": "EQUALS" },
      { "paramName": "pinterest_task", "paramValue": "contents", "type": "EQUALS" },
      { "paramName": "pinterest_task", "paramValue": "items", "type": "EQUALS" },
      { "paramName": "pinterest_task", "paramValue": "ids", "type": "EQUALS" },
      { "paramName": "microsoft_task", "paramValue": "items", "type": "EQUALS" },
      { "paramName": "microsoft_task", "paramValue": "ids", "type": "EQUALS" },
      { "paramName": "klaviyo_task", "paramValue": "items", "type": "EQUALS" },
      { "paramName": "klaviyo_task", "paramValue": "item", "type": "EQUALS" },
      { "paramName": "criteo_task", "paramValue": "items", "type": "EQUALS" },
      { "paramName": "criteo_task", "paramValue": "item", "type": "EQUALS" },
      { "paramName": "criteo_task", "paramValue": "ids", "type": "EQUALS" },
      { "paramName": "reddit_task", "paramValue": "items", "type": "EQUALS" },
      { "paramName": "reddit_task", "paramValue": "ids", "type": "EQUALS" },
      { "paramName": "rakuten_task", "paramValue": "items", "type": "EQUALS" },
      { "paramName": "rakuten_task", "paramValue": "ids", "type": "EQUALS" },
      { "paramName": "openai_task", "paramValue": "contents", "type": "EQUALS" }
    ],
    "subParams": [
      {
        "type": "TEXT",
        "name": "idPrefix",
        "displayName": "ID Prefix",
        "simpleValueType": true,
        "valueHint": "gla_",
        "help": "Prepended to non-empty product IDs (e.g. 'gla_' or 'shopify_US_')."
      },
      {
        "type": "TEXT",
        "name": "idSuffix",
        "displayName": "ID Suffix",
        "simpleValueType": true,
        "valueHint": "_US",
        "help": "Appended to non-empty product IDs."
      },
      {
        "type": "SELECT",
        "name": "idCase",
        "displayName": "ID Case Formatting",
        "macrosInSelect": false,
        "defaultValue": "as_is",
        "selectItems": [
          {
            "value": "as_is",
            "displayValue": "As-is"
          },
          {
            "value": "lower",
            "displayValue": "Lowercase"
          },
          {
            "value": "upper",
            "displayValue": "Uppercase"
          }
        ],
        "simpleValueType": true
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "customParamsGroup",
    "displayName": "Additional / Custom Parameters",
    "help": "Map any extra attributes (supports dot-notation paths like variant.sku) from your raw items into the final output items under a custom key.",
    "groupStyle": "ZIPPY_CLOSED",
    "subParams": [
      {
        "type": "SIMPLE_TABLE",
        "name": "customParams",
        "displayName": "",
        "simpleTableColumns": [
          {
            "defaultValue": "",
            "displayName": "Source Array Key (or dot path)",
            "name": "cusKey",
            "type": "TEXT"
          },
          {
            "defaultValue": "",
            "displayName": "Output Target Key",
            "name": "cusName",
            "type": "TEXT"
          }
        ]
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "generalConfigGroup",
    "displayName": "Output Formatting",
    "groupStyle": "ZIPPY_CLOSED",
    "subParams": [
      {
        "type": "TEXT",
        "name": "maxItems",
        "displayName": "Max Items Limit",
        "simpleValueType": true,
        "valueHint": "50",
        "help": "Optional integer limit to cap output array length (useful for large view_item_list payloads). Leave blank for unlimited.",
        "enablingConditions": [
          { "paramName": "meta_task", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "meta_task", "paramValue": "ids", "type": "EQUALS" },
          { "paramName": "ga4_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "ga4_task", "paramValue": "ids", "type": "EQUALS" },
          { "paramName": "ga4_task", "paramValue": "names", "type": "EQUALS" },
          { "paramName": "googleAds_task", "paramValue": "ecomm_prodid", "type": "EQUALS" },
          { "paramName": "googleAds_task", "paramValue": "items_retail", "type": "EQUALS" },
          { "paramName": "googleAds_task", "paramValue": "items_offline", "type": "EQUALS" },
          { "paramName": "tiktok_task", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "tiktok_task", "paramValue": "ids", "type": "EQUALS" },
          { "paramName": "twitter_task", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "twitter_task", "paramValue": "ids", "type": "EQUALS" },
          { "paramName": "snap_task", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "snap_task", "paramValue": "ids", "type": "EQUALS" },
          { "paramName": "pinterest_task", "paramValue": "contents", "type": "EQUALS" },
          { "paramName": "pinterest_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "pinterest_task", "paramValue": "ids", "type": "EQUALS" },
          { "paramName": "microsoft_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "microsoft_task", "paramValue": "ids", "type": "EQUALS" },
          { "paramName": "klaviyo_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "klaviyo_task", "paramValue": "names", "type": "EQUALS" },
          { "paramName": "klaviyo_task", "paramValue": "categories", "type": "EQUALS" },
          { "paramName": "criteo_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "criteo_task", "paramValue": "ids", "type": "EQUALS" },
          { "paramName": "reddit_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "reddit_task", "paramValue": "ids", "type": "EQUALS" },
          { "paramName": "rakuten_task", "paramValue": "items", "type": "EQUALS" },
          { "paramName": "rakuten_task", "paramValue": "ids", "type": "EQUALS" },
          { "paramName": "openai_task", "paramValue": "contents", "type": "EQUALS" }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "omitEmpty",
        "checkboxText": "Omit empty/undefined properties from output objects",
        "simpleValueType": true,
        "defaultValue": true,
        "help": "When checked, output item objects never include keys whose value is undefined, null, or an empty string."
      },
      {
        "type": "CHECKBOX",
        "name": "jsonOutput",
        "checkboxText": "Output as JSON string?",
        "simpleValueType": true
      }
    ]
  }
]


___SANDBOXED_JS_FOR_WEB_TEMPLATE___

const makeInteger = require('makeInteger');
const makeNumber = require('makeNumber');
const makeString = require('makeString');
const makeTableMap = require('makeTableMap');
const getType = require('getType');
const Math = require('Math');
const JSON = require('JSON');

const keyId = data.keyId || 'item_id';
const keyPr = data.keyPr || 'price';
const keyNm = data.keyNm || 'item_name';
const keyQt = data.keyQt || 'quantity';
const keyCat = data.keyCat || 'item_category';
const keyImg = data.keyImg || 'image_url';
const keyDiscount = data.keyDiscount || 'discount';
const shouldOmitEmpty = data.omitEmpty !== false;
const customParamMap = data.customParams ? makeTableMap(data.customParams, 'cusKey', 'cusName') : {};
const keyCatList = data.keyCatList ? data.keyCatList.split(',') : [];

function isEmptyValue(val) {
  if (val === undefined || val === null) return true;
  if (getType(val) === 'string' && val.trim() === '') return true;
  return false;
}

function isPrimitiveText(val) {
  const t = getType(val);
  if (t === 'number') return val * 0 === 0;
  return t === 'string' && val.trim() !== '';
}

function isNonEmptyObject(obj) {
  if (getType(obj) !== 'object') return false;
  for (let k in obj) {
    if (k !== undefined) return true;
  }
  return false;
}

function getScalarTextVal(item, keySpec) {
  const val = getFieldVal(item, keySpec);
  if (isPrimitiveText(val)) return val;
  if (getType(val) === 'array') {
    let parts = [];
    for (let i = 0; i < val.length; i++) {
      if (isPrimitiveText(val[i])) {
        parts.push(makeString(val[i]).trim());
      }
    }
    return parts.length ? parts.join(', ') : undefined;
  }
  return undefined;
}

function isUnsafeKey(key) {
  return key === '__proto__' || key === 'constructor' || key === 'prototype' ||
    key === 'toString' || key === 'valueOf' || key === 'hasOwnProperty';
}

function isNonNegativeIntString(str) {
  if (!str) return false;
  for (let i = 0; i < str.length; i++) {
    const ch = str.charAt(i);
    if (ch < '0' || ch > '9') return false;
  }
  return true;
}

function getPath(obj, path) {
  const rootType = getType(obj);
  if (rootType !== 'object' && rootType !== 'array') return undefined;
  if (!path || getType(path) !== 'string') return undefined;
  const cleanPath = path.trim();
  if (!cleanPath || isUnsafeKey(cleanPath)) return undefined;
  if (rootType === 'object' && obj[cleanPath] !== undefined && getType(obj[cleanPath]) !== 'function') {
    return obj[cleanPath];
  }
  if (cleanPath.indexOf('.') === -1) return undefined;

  const parts = cleanPath.split('.');
  let curr = obj;
  for (let i = 0; i < parts.length; i++) {
    const part = parts[i].trim();
    if (!part || isUnsafeKey(part)) return undefined;
    const currType = getType(curr);
    if (currType === 'object') {
      curr = curr[part];
    } else if (currType === 'array') {
      if (!isNonNegativeIntString(part)) return undefined;
      const idx = makeInteger(part);
      if (idx < 0 || idx >= curr.length) return undefined;
      curr = curr[idx];
    } else {
      return undefined;
    }
    if (getType(curr) === 'function') return undefined;
    if (curr === undefined || curr === null) {
      return i === parts.length - 1 ? curr : undefined;
    }
  }
  return curr;
}

function getFirstNonEmptyPath(item, keySpec) {
  if (getType(item) !== 'object' || !keySpec || getType(keySpec) !== 'string') {
    return undefined;
  }
  const keys = keySpec.split(',');
  for (let i = 0; i < keys.length; i++) {
    const candidateKey = keys[i].trim();
    if (!candidateKey) continue;
    const val = getPath(item, candidateKey);
    const valType = getType(val);
    if ((valType === 'string' || (valType === 'number' && val * 0 === 0)) && makeString(val).trim() !== '') {
      return val;
    }
  }
  return undefined;
}

function getFieldVal(item, keySpec) {
  if (getType(item) !== 'object' || !keySpec || getType(keySpec) !== 'string') {
    return undefined;
  }
  if (keySpec.indexOf(',') === -1) {
    return getPath(item, keySpec);
  }
  const direct = getPath(item, keySpec);
  if (direct !== undefined) return direct;
  return getFirstNonEmptyPath(item, keySpec);
}

function stripShopifyGidPrefix(str) {
  const prefixes = ['gid://shopify/ProductVariant/', 'gid://shopify/Product/'];
  for (let i = 0; i < prefixes.length; i++) {
    if (str.indexOf(prefixes[i]) === 0) {
      return str.substring(prefixes[i].length);
    }
  }
  return str;
}

function getId(item) {
  if (getType(item) !== 'object') return undefined;

  const shouldStripGid = data.stripShopifyGid !== undefined
    ? !!data.stripShopifyGid
    : !!data.formatIdInShopifyFormat;

  let id = cleanId(getFirstNonEmptyPath(item, keyId));
  if (shouldStripGid && id) {
    id = stripShopifyGidPrefix(id);
  }

  if (data.useAdditionalKeyId && data.keyIdAdditional) {
    const addMode = data.additionalKeyIdMode || 'fallback';
    let addId = cleanId(getFirstNonEmptyPath(item, data.keyIdAdditional));
    if (shouldStripGid && addId) {
      addId = stripShopifyGidPrefix(addId);
    }
    if (addMode === 'override') {
      if (addId) {
        id = addId;
      }
    } else {
      if (!id && addId) {
        id = addId;
      }
    }
  }

  if (!id) return undefined;

  if (data.formatIdInShopifyFormat) {
    const marketCodeRaw = data.shopifyMarketCode ? makeString(data.shopifyMarketCode).trim() : '';
    const marketCode = marketCodeRaw || 'ZZ';
    let variantVal = data.shopifyKeyVariant
      ? getFirstNonEmptyPath(item, data.shopifyKeyVariant)
      : undefined;
    let variantId = cleanId(variantVal);
    if (shouldStripGid && variantId) {
      variantId = stripShopifyGidPrefix(variantId);
    }
    if (variantId) {
      id = 'shopify_' + marketCode + '_' + id + '_' + variantId;
    } else if (data.shopifyVariantFallback === 'shopify_id') {
      id = 'shopify_' + marketCode + '_' + id;
    }
  }

  if (data.idPrefix !== undefined && data.idPrefix !== null && data.idPrefix !== '') {
    id = makeString(data.idPrefix) + id;
  }
  if (data.idSuffix !== undefined && data.idSuffix !== null && data.idSuffix !== '') {
    id = id + makeString(data.idSuffix);
  }

  if (data.idCase === 'lower') {
    id = id.toLowerCase();
  } else if (data.idCase === 'upper') {
    id = id.toUpperCase();
  }

  return id;
}

function applyCustomParams(targetObj, sourceItem) {
  if (!customParamMap || getType(sourceItem) !== 'object') return targetObj;
  for (let srcKey in customParamMap) {
    if (isUnsafeKey(srcKey)) continue;
    const val = getPath(sourceItem, srcKey);
    if (val !== undefined && val !== null) {
      let rawTargetKey = customParamMap[srcKey];
      let targetKey = rawTargetKey ? makeString(rawTargetKey).trim() : '';
      if (targetKey && !isUnsafeKey(targetKey)) {
        targetObj[targetKey] = val;
      }
    }
  }
  return targetObj;
}

function applyExtraStandardKeys(targetObj, sourceItem, requireExplicit) {
  const specs = [
    ['keyBrand', 'item_brand', 'item_brand'],
    ['keyVariant', 'item_variant', 'item_variant'],
    ['keyCoupon', 'coupon', 'coupon']
  ];
  for (let i = 0; i < specs.length; i++) {
    const rawKey = data[specs[i][0]];
    const explicitKey = rawKey !== undefined && rawKey !== null ? makeString(rawKey).trim() : '';
    const srcKey = requireExplicit ? explicitKey : (explicitKey || specs[i][1]);
    if (!srcKey) continue;
    const val = getFieldVal(sourceItem, srcKey);
    const valType = getType(val);
    if ((valType === 'string' || (valType === 'number' && val * 0 === 0)) && !isEmptyValue(val)) {
      targetObj[specs[i][2]] = val;
    }
  }
}

function sanitizeOutputObject(obj) {
  if (!shouldOmitEmpty || getType(obj) !== 'object') return obj;
  const cleaned = {};
  for (let key in obj) {
    const val = obj[key];
    if (!isEmptyValue(val)) {
      cleaned[key] = val;
    }
  }
  return cleaned;
}

function appendKlaviyoCategories(targetArr, val) {
  const t = getType(val);
  if (t === 'array') {
    for (let i = 0; i < val.length; i++) {
      if (isPrimitiveText(val[i])) {
        targetArr.push(val[i]);
      }
    }
  } else if (isPrimitiveText(val)) {
    targetArr.push(val);
  }
}

function hasBalancedJsonBrackets(str) {
  const firstCh = str.charAt(0);
  const lastCh = str.charAt(str.length - 1);
  if (!((firstCh === '[' && lastCh === ']') || (firstCh === '{' && lastCh === '}'))) {
    return false;
  }
  let braceDepth = 0;
  let bracketDepth = 0;
  let inString = false;
  let escaped = false;
  for (let i = 0; i < str.length; i = i + 1) {
    const ch = str.charAt(i);
    if (inString) {
      if (escaped) {
        escaped = false;
      } else if (ch === '\\') {
        escaped = true;
      } else if (ch === '"') {
        inString = false;
      }
      continue;
    }
    if (ch === '"') {
      inString = true;
    } else if (ch === '{') {
      braceDepth = braceDepth + 1;
    } else if (ch === '}') {
      braceDepth = braceDepth - 1;
      if (braceDepth < 0) return false;
    } else if (ch === '[') {
      bracketDepth = bracketDepth + 1;
    } else if (ch === ']') {
      bracketDepth = bracketDepth - 1;
      if (bracketDepth < 0) return false;
    }
  }
  return !inString && braceDepth === 0 && bracketDepth === 0;
}

function normalizeInputArray(raw) {
  let input = raw;
  if (getType(input) === 'string') {
    const trimmed = input.trim();
    if (trimmed && hasBalancedJsonBrackets(trimmed)) {
      const parsed = JSON.parse(trimmed);
      if (parsed !== undefined) {
        input = parsed;
      }
    }
  }
  if (getType(input) === 'object') {
    if (!isNonEmptyObject(input)) return undefined;
    input = [input];
  }
  if (getType(input) !== 'array' || !input.length) {
    return undefined;
  }
  let valid = [];
  for (let i = 0; i < input.length; i++) {
    if (getType(input[i]) === 'object') {
      valid.push(input[i]);
    }
  }
  return valid.length ? valid : undefined;
}

function parseMaxItems(val) {
  if (val === undefined || val === null) return 0;
  const s = makeString(val).trim();
  if (!s) return 0;
  const n = Math.floor(makeNumber(s));
  if (n * 0 !== 0 || n <= 0) return 0;
  return n;
}

function resolveCurrency(item, arr) {
  const keyCurrency = data.keyCurrency || 'currency';
  if (getType(item) === 'object') {
    const itemCur = getFieldVal(item, keyCurrency);
    if (isPrimitiveText(itemCur)) return makeString(itemCur).trim();
  }
  if (getType(arr) === 'array') {
    for (let i = 0; i < arr.length; i++) {
      if (getType(arr[i]) !== 'object') continue;
      const cur = getFieldVal(arr[i], keyCurrency);
      if (isPrimitiveText(cur)) return makeString(cur).trim();
    }
  }
  if (isPrimitiveText(data.currencyValue)) {
    return makeString(data.currencyValue).trim();
  }
  return undefined;
}

function getItemUnitPrice(item) {
  const applyCents = !!data.priceInCents;
  let price = cleanPrice(getFieldVal(item, keyPr), applyCents);
  if (data.subtractDiscount) {
    const disc = cleanPrice(getFieldVal(item, keyDiscount), applyCents);
    if (disc > 0) {
      price = toFixed2(price - disc);
    }
    if (price < 0) price = 0;
  }
  return price;
}

function runTask() {
  const platform = data.platform;
  if (!platform) return;
  const task = data[platform + '_task'];
  if (!task) return;

  const inputArray = normalizeInputArray(data.orderItems);
  const maxLimit = parseMaxItems(data.maxItems);

  if (inputArray === undefined) {
    if ((task === 'value' || task === 'ecomm_totalvalue') && !isEmptyValue(data.primaryValue)) {
      const primary = cleanPrice(data.primaryValue, false);
      if (primary > 0) {
        let valResult = primary;
        if (platform === 'openai') {
          const cur = resolveCurrency(undefined, undefined);
          valResult = convertCurrencyValueToMinorUnit(valResult, cur);
        }
        return data.jsonOutput ? JSON.stringify(valResult) : valResult;
      }
    }
    return;
  }

  const listArray = maxLimit > 0 ? inputArray.slice(0, maxLimit) : inputArray;

  let result;
  switch (task) {
    case 'contents':
      result = getContents(listArray, platform);
      break;
    case 'items':
      result = getItems(listArray, platform);
      break;
    case 'items_retail':
      result = getGoogleAdsRetailItems(listArray);
      break;
    case 'items_offline':
      result = getGoogleAdsOfflineItems(listArray);
      break;
    case 'item':
      result = getItem(inputArray, platform);
      break;
    case 'ids':
    case 'ecomm_prodid':
      result = getIdsArray(inputArray, maxLimit);
      break;
    case 'name':
      result = getSingleOrMultiText(inputArray, keyNm);
      break;
    case 'names':
      result = getNamesArray(inputArray, keyNm, maxLimit);
      break;
    case 'category':
      result = getSingleOrMultiText(inputArray, keyCat);
      break;
    case 'categories':
      result = getCategoriesArray(inputArray, keyCat, maxLimit);
      break;
    case 'numitems':
      result = getTotalQuantity(inputArray, keyQt);
      break;
    case 'value':
    case 'ecomm_totalvalue':
      result = getValue(inputArray, platform);
      break;
  }

  if (result !== undefined && data.jsonOutput) {
    return JSON.stringify(result);
  }
  return result;
}

function getGoogleAdsRetailItems(arr) {
  const vertical = data.googleBusinessVertical || 'retail';
  let items = [];
  for (let i = 0; i < arr.length; i++) {
    if (getType(arr[i]) !== 'object') continue;
    const itemId = getId(arr[i]);
    let itemObj = {
      id: itemId !== undefined ? itemId : (shouldOmitEmpty ? undefined : ''),
      price: getItemUnitPrice(arr[i]),
      quantity: cleanQuantity(getFieldVal(arr[i], keyQt)),
      google_business_vertical: vertical
    };
    applyExtraStandardKeys(itemObj, arr[i], true);
    applyCustomParams(itemObj, arr[i]);
    items.push(sanitizeOutputObject(itemObj));
  }
  return items;
}

function getGoogleAdsOfflineItems(arr) {
  let items = [];
  for (let i = 0; i < arr.length; i++) {
    if (getType(arr[i]) !== 'object') continue;
    const itemId = getId(arr[i]);
    let itemObj = {
      productId: itemId !== undefined ? itemId : (shouldOmitEmpty ? undefined : ''),
      unitPrice: getItemUnitPrice(arr[i]),
      quantity: cleanQuantity(getFieldVal(arr[i], keyQt))
    };
    applyExtraStandardKeys(itemObj, arr[i], true);
    applyCustomParams(itemObj, arr[i]);
    items.push(sanitizeOutputObject(itemObj));
  }
  return items;
}

function getContents(arr, platform) {
  let contents = [];

  for (let i = 0; i < arr.length; i++) {
    if (getType(arr[i]) !== 'object') continue;
    let qt = cleanQuantity(getFieldVal(arr[i], keyQt));
    const itemId = getId(arr[i]);
    const unitPrice = getItemUnitPrice(arr[i]);

    if (platform === 'meta') {
      let itemObj = {
        id: itemId !== undefined ? itemId : (shouldOmitEmpty ? undefined : ''),
        quantity: qt,
        item_price: unitPrice
      };
      applyCustomParams(itemObj, arr[i]);
      contents.push(sanitizeOutputObject(itemObj));
    }

    if (platform === 'snap') {
      let itemObj = {
        id: itemId !== undefined ? itemId : (shouldOmitEmpty ? undefined : ''),
        item_category: getScalarTextVal(arr[i], keyCat),
        item_price: unitPrice,
        quantity: qt
      };
      applyCustomParams(itemObj, arr[i]);
      contents.push(sanitizeOutputObject(itemObj));
    }

    if (platform === 'tiktok') {
      const contentType = data.contentType || 'product';
      let itemObj = {
        content_id: itemId,
        content_type: contentType,
        content_name: getScalarTextVal(arr[i], keyNm),
        content_category: getScalarTextVal(arr[i], keyCat),
        quantity: qt,
        price: unitPrice
      };
      applyCustomParams(itemObj, arr[i]);
      contents.push(sanitizeOutputObject(itemObj));
    }

    if (platform === 'twitter') {
      let itemObj = {
        content_id: itemId !== undefined ? itemId : (shouldOmitEmpty ? undefined : ''),
        content_name: getScalarTextVal(arr[i], keyNm),
        content_type: 'product',
        num_items: qt,
        content_price: unitPrice
      };
      applyCustomParams(itemObj, arr[i]);
      contents.push(sanitizeOutputObject(itemObj));
    }

    if (platform === 'pinterest') {
      let itemObj = {
        id: itemId !== undefined ? itemId : (shouldOmitEmpty ? undefined : ''),
        item_price: unitPrice,
        quantity: qt,
        item_name: getScalarTextVal(arr[i], keyNm),
        item_category: getScalarTextVal(arr[i], keyCat)
      };
      applyCustomParams(itemObj, arr[i]);
      contents.push(sanitizeOutputObject(itemObj));
    }

    if (platform === 'openai') {
      const contentType = data.contentTypeOpenAI || 'product';
      const currency = resolveCurrency(arr[i], arr);
      const rawNm = getFieldVal(arr[i], keyNm);
      let itemObj = {
        id: itemId,
        name: isPrimitiveText(rawNm) ? makeString(rawNm) : undefined,
        quantity: qt,
        amount: convertCurrencyValueToMinorUnit(unitPrice, currency),
        content_type: contentType,
        currency: currency
      };
      applyCustomParams(itemObj, arr[i]);
      contents.push(sanitizeOutputObject(itemObj));
    }
  }

  return contents;
}

function getItems(arr, platform) {
  let items = [];

  for (let i = 0; i < arr.length; i++) {
    if (getType(arr[i]) !== 'object') continue;
    let qt = cleanQuantity(getFieldVal(arr[i], keyQt));
    const itemId = getId(arr[i]);
    const unitPrice = getItemUnitPrice(arr[i]);

    if (platform === 'ga4') {
      let itemObj = {
        item_id: itemId !== undefined ? itemId : (shouldOmitEmpty ? undefined : ''),
        item_name: getScalarTextVal(arr[i], keyNm),
        quantity: qt,
        price: unitPrice,
        item_category: getScalarTextVal(arr[i], keyCat)
      };
      applyExtraStandardKeys(itemObj, arr[i], false);
      applyCustomParams(itemObj, arr[i]);
      items.push(sanitizeOutputObject(itemObj));
    }

    if (platform === 'microsoft') {
      let itemObj = {
        id: itemId !== undefined ? itemId : (shouldOmitEmpty ? undefined : ''),
        price: unitPrice,
        name: getScalarTextVal(arr[i], keyNm),
        quantity: qt
      };
      applyCustomParams(itemObj, arr[i]);
      items.push(sanitizeOutputObject(itemObj));
    }

    if (platform === 'klaviyo') {
      let cat = [];
      appendKlaviyoCategories(cat, getFieldVal(arr[i], keyCat));

      let itemObj = {
        ProductID: itemId !== undefined ? itemId : (shouldOmitEmpty ? undefined : ''),
        ProductName: getScalarTextVal(arr[i], keyNm),
        Quantity: qt,
        ItemPrice: unitPrice,
        ImageURL: getScalarTextVal(arr[i], keyImg),
        ProductCategories: cat
      };
      applyCustomParams(itemObj, arr[i]);
      items.push(sanitizeOutputObject(itemObj));
    }

    if (platform === 'criteo') {
      let itemObj = {
        id: itemId !== undefined ? itemId : (shouldOmitEmpty ? undefined : ''),
        quantity: qt,
        price: unitPrice
      };
      applyCustomParams(itemObj, arr[i]);
      items.push(sanitizeOutputObject(itemObj));
    }

    if (platform === 'pinterest') {
      let itemObj = {
        product_id: itemId !== undefined ? itemId : (shouldOmitEmpty ? undefined : ''),
        product_name: getScalarTextVal(arr[i], keyNm),
        product_quantity: qt,
        product_price: unitPrice,
        product_category: getScalarTextVal(arr[i], keyCat)
      };
      applyCustomParams(itemObj, arr[i]);
      items.push(sanitizeOutputObject(itemObj));
    }

    if (platform === 'reddit') {
      let itemObj = {
        id: itemId,
        item_price: unitPrice,
        quantity: qt,
        name: getScalarTextVal(arr[i], keyNm),
        category: getScalarTextVal(arr[i], keyCat)
      };
      applyCustomParams(itemObj, arr[i]);
      items.push(sanitizeOutputObject(itemObj));
    }

    if (platform === 'rakuten') {
      let itemObj = {
        sku: itemId !== undefined ? itemId : (shouldOmitEmpty ? undefined : ''),
        product_name: getScalarTextVal(arr[i], keyNm),
        quantity: qt,
        amount: toFixed2(unitPrice * 100 * qt),
        optional_data: {}
      };

      if (data.buildCatTree && keyCatList.length > 0) {
        let catArr = [];
        for (let c = 0; c < keyCatList.length; c++) {
          const catKey = keyCatList[c].trim();
          if (!catKey) continue;
          const catVal = getPath(arr[i], catKey);
          if (isPrimitiveText(catVal)) catArr.push(makeString(catVal).trim());
        }
        if (catArr.length > 0) {
          itemObj.optional_data = { category: catArr.join(' > ') };
        }
      }

      applyCustomParams(itemObj.optional_data, arr[i]);
      itemObj.optional_data = sanitizeOutputObject(itemObj.optional_data);
      items.push(sanitizeOutputObject(itemObj));
    }
  }

  return items;
}

function getItem(arr, platform) {
  if (!arr || !arr.length || getType(arr[0]) !== 'object') return;
  const itemId = getId(arr[0]);
  const unitPrice = getItemUnitPrice(arr[0]);
  const qt = cleanQuantity(getFieldVal(arr[0], keyQt));

  if (platform === 'criteo') {
    let itemObj = {
      id: itemId !== undefined ? itemId : (shouldOmitEmpty ? undefined : ''),
      quantity: qt,
      price: unitPrice
    };
    applyCustomParams(itemObj, arr[0]);
    return sanitizeOutputObject(itemObj);
  }
  let cat = [];
  appendKlaviyoCategories(cat, getFieldVal(arr[0], keyCat));
  let itemObj = {
    ProductID: itemId !== undefined ? itemId : (shouldOmitEmpty ? undefined : ''),
    ProductName: getScalarTextVal(arr[0], keyNm),
    Quantity: qt,
    ItemPrice: unitPrice,
    ImageURL: getScalarTextVal(arr[0], keyImg),
    Categories: cat
  };
  applyCustomParams(itemObj, arr[0]);
  return sanitizeOutputObject(itemObj);
}

function getValue(arr, platform) {
  let value = 0;
  if (!isEmptyValue(data.primaryValue)) {
    const primary = cleanPrice(data.primaryValue, false);
    value = primary > 0 ? primary : getTotalValue(arr, keyPr, keyQt);
  } else {
    value = getTotalValue(arr, keyPr, keyQt);
  }
  if (platform === 'openai') {
    const currency = resolveCurrency(arr[0], arr);
    return convertCurrencyValueToMinorUnit(value, currency);
  }
  return value;
}

function toFixed2(value) {
  if (value === undefined || value === null || value === '') return 0;
  const num = makeNumber(value);
  if (num * 0 !== 0) return 0;
  const rounded = Math.round(num * 100) / 100;
  return rounded === 0 ? 0 : rounded;
}

function isDigitChar(ch) {
  return ch >= '0' && ch <= '9';
}

function isAlphaChar(ch) {
  return (ch >= 'a' && ch <= 'z') || (ch >= 'A' && ch <= 'Z');
}

function parseMonetaryNumber(val) {
  const valType = getType(val);
  if (valType === 'number') {
    return val * 0 === 0 ? val : undefined;
  }
  if (valType !== 'string') return undefined;
  const str = val.trim();
  if (!str) return undefined;
  const lower = str.toLowerCase();
  if (lower === 'undefined' || lower === 'null' || lower === 'nan' || lower === 'infinity' || lower === '-infinity') {
    return undefined;
  }

  let isNeg = false;
  let clean = '';
  for (let i = 0; i < str.length; i = i + 1) {
    const ch = str.charAt(i);
    if (isDigitChar(ch)) {
      clean = clean + ch;
    } else if (ch === '.' || ch === ',') {
      const prevCh = i > 0 ? str.charAt(i - 1) : '';
      const nextCh = i + 1 < str.length ? str.charAt(i + 1) : '';
      const prevOk = isDigitChar(prevCh) || prevCh === '.' || prevCh === ',';
      const nextOk = isDigitChar(nextCh) || nextCh === '.' || nextCh === ',';
      if ((prevOk && nextOk) || (clean === '' && isDigitChar(nextCh) && !isAlphaChar(prevCh))) {
        clean = clean + ch;
      }
    } else if (ch === '-' && clean === '') {
      const prevCh = i > 0 ? str.charAt(i - 1) : '';
      if (i === 0 || !isAlphaChar(prevCh)) {
        isNeg = true;
      }
    }
  }
  if (!clean) return undefined;
  if (clean.indexOf('.,') !== -1 || clean.indexOf(',.') !== -1) return undefined;

  const lastDot = clean.lastIndexOf('.');
  const lastComma = clean.lastIndexOf(',');
  if (lastDot !== -1 && lastComma !== -1) {
    if (lastComma > lastDot) {
      clean = clean.split('.').join('').split(',').join('.');
    } else {
      clean = clean.split(',').join('');
    }
  } else if (lastComma !== -1) {
    const commaParts = clean.split(',');
    for (let c = 1; c < commaParts.length; c = c + 1) {
      if (commaParts[c] === '') return undefined;
    }
    if (commaParts.length === 2 && commaParts[1].length >= 1 && commaParts[1].length <= 2) {
      clean = commaParts[0] + '.' + commaParts[1];
    } else {
      clean = clean.split(',').join('');
    }
  }

  if (!clean || clean === '.') return undefined;
  const parsed = makeNumber(isNeg ? '-' + clean : clean);
  return parsed * 0 === 0 ? parsed : undefined;
}

function cleanPrice(val, applyCents) {
  const parsed = parseMonetaryNumber(val);
  if (parsed === undefined) return 0;
  const adjusted = applyCents ? parsed / 100 : parsed;
  return toFixed2(adjusted);
}

function cleanQuantity(val) {
  if (val === undefined || val === null || val === '') return 1;
  const valType = getType(val);
  if (valType !== 'number' && valType !== 'string') return 1;
  let parsed = makeNumber(val);
  if (parsed * 0 !== 0) {
    parsed = parseMonetaryNumber(val);
  }
  if (parsed === undefined) return 1;
  const qty = Math.floor(parsed);
  if (qty * 0 !== 0 || qty <= 0) return 1;
  return qty;
}

function cleanId(val) {
  if (val === undefined || val === null) return '';
  const valType = getType(val);
  if (valType === 'number') {
    return val * 0 === 0 ? makeString(val).trim() : '';
  }
  if (valType !== 'string') return '';
  return val.trim();
}

function getIdsArray(arr, maxLimit) {
  let ids = [];
  const dedupe = !!data.dedupeIds;
  for (let i = 0; i < arr.length; i++) {
    if (getType(arr[i]) !== 'object') continue;
    const id = getId(arr[i]);
    if (id) {
      if (!dedupe || ids.indexOf(id) === -1) {
        ids.push(id);
        if (maxLimit > 0 && ids.length >= maxLimit) break;
      }
    }
  }
  return ids;
}

function getNamesArray(arr, nameKey, maxLimit) {
  let names = [];
  for (let i = 0; i < arr.length; i++) {
    if (getType(arr[i]) !== 'object') continue;
    const nm = getFieldVal(arr[i], nameKey);
    if (isPrimitiveText(nm)) {
      names.push(makeString(nm));
      if (maxLimit > 0 && names.length >= maxLimit) break;
    }
  }
  return names;
}

function getCategoriesArray(arr, catKey, maxLimit) {
  let cats = [];
  for (let i = 0; i < arr.length; i++) {
    if (getType(arr[i]) !== 'object') continue;
    const c = getFieldVal(arr[i], catKey);
    const t = getType(c);
    if (t === 'array') {
      for (let j = 0; j < c.length; j++) {
        if (!isPrimitiveText(c[j])) continue;
        const str = makeString(c[j]).trim();
        if (str && cats.indexOf(str) === -1) {
          cats.push(str);
          if (maxLimit > 0 && cats.length >= maxLimit) return cats;
        }
      }
    } else if (isPrimitiveText(c)) {
      const str = makeString(c).trim();
      if (str && cats.indexOf(str) === -1) {
        cats.push(str);
        if (maxLimit > 0 && cats.length >= maxLimit) return cats;
      }
    }
  }
  return cats;
}

function getSingleOrMultiText(arr, textKey) {
  if (!arr || !arr.length) return '';
  const mode = data.multiItemBehavior || 'single_only';

  if (mode === 'first') {
    for (let i = 0; i < arr.length; i++) {
      if (getType(arr[i]) !== 'object') continue;
      const val = getScalarTextVal(arr[i], textKey);
      if (isPrimitiveText(val)) return makeString(val).trim();
    }
    return '';
  }

  if (mode === 'comma_separated') {
    let vals = [];
    for (let i = 0; i < arr.length; i++) {
      if (getType(arr[i]) !== 'object') continue;
      const val = getScalarTextVal(arr[i], textKey);
      if (isPrimitiveText(val)) {
        const s = makeString(val).trim();
        if (s && vals.indexOf(s) === -1) {
          vals.push(s);
        }
      }
    }
    return vals.join(', ');
  }

  if (arr.length !== 1 || getType(arr[0]) !== 'object') return '';
  const singleVal = getScalarTextVal(arr[0], textKey);
  return isPrimitiveText(singleVal) ? makeString(singleVal) : '';
}

function getTotalValue(arr, priceKey, qtyKey) {
  let total = 0;
  for (let i = 0; i < arr.length; i++) {
    if (getType(arr[i]) !== 'object') continue;
    let pr = getItemUnitPrice(arr[i]);
    let qt = cleanQuantity(getFieldVal(arr[i], qtyKey));
    total = total + (pr * qt);
  }
  return toFixed2(total);
}

function getTotalQuantity(arr, qtyKey) {
  let total = 0;
  for (let i = 0; i < arr.length; i++) {
    if (getType(arr[i]) !== 'object') continue;
    total = total + cleanQuantity(getFieldVal(arr[i], qtyKey));
  }
  return total;
}

function convertCurrencyValueToMinorUnit(value, currency) {
  if (!value) return 0;
  const zeroDecimalCurrencies = [
    'BIF', 'CLP', 'DJF', 'GNF', 'IDR', 'ISK',
    'JPY', 'KMF', 'KRW', 'MGA', 'PYG', 'RWF',
    'UGX', 'VND', 'VUV', 'XAF', 'XOF', 'XPF'
  ];
  const threeDecimalCurrencies = ['BHD', 'IQD', 'JOD', 'KWD', 'LYD', 'OMR', 'TND'];
  const upperCurrency = currency ? makeString(currency).toUpperCase() : '';
  let multiplier = 100;
  if (zeroDecimalCurrencies.indexOf(upperCurrency) !== -1) multiplier = 1;
  else if (threeDecimalCurrencies.indexOf(upperCurrency) !== -1) multiplier = 1000;
  return makeInteger(toFixed2(value * multiplier));
}

return runTask();


___WEB_PERMISSIONS___

[]


___TESTS___

scenarios:
  - name: "1 - useAdditionalKeyId fallback and override modes"
    code: |-
      const items = [
        { item_id: 'PRIMARY-1', productId: 'ALT-1', price: 10 },
        { item_id: '', productId: 'ALT-2', price: 20 },
        { productId: 'ALT-3', price: 30 },
        { price: 40 }
      ];

      const fallbackRes = runCode({
        platform: 'meta',
        meta_task: 'ids',
        orderItems: items,
        keyId: 'item_id',
        useAdditionalKeyId: true,
        keyIdAdditional: 'productId'
      });
      assertThat(fallbackRes).isEqualTo(['PRIMARY-1', 'ALT-2', 'ALT-3']);

      const overrideRes = runCode({
        platform: 'meta',
        meta_task: 'ids',
        orderItems: items,
        keyId: 'item_id',
        useAdditionalKeyId: true,
        keyIdAdditional: 'productId',
        additionalKeyIdMode: 'override'
      });
      assertThat(overrideRes).isEqualTo(['ALT-1', 'ALT-2', 'ALT-3']);

  - name: "2 - cleanPrice US EU spaced currency cents and invalid values"
    code: |-
      const contents = runCode({
        platform: 'meta',
        meta_task: 'contents',
        orderItems: [
          { item_id: '1', price: '$1,299.50', quantity: 1 },
          { item_id: '2', price: '€75,09', quantity: 1 },
          { item_id: '3', price: '1.299,50', quantity: 1 },
          { item_id: '4', price: '1 299,50', quantity: 1 },
          { item_id: '5', price: 'BDT 1,500', quantity: 1 },
          { item_id: '6', price: 'invalid-price', quantity: 1 },
          { item_id: '7', price: '12.34.56', quantity: 1 },
          { item_id: '8', price: 'NaN', quantity: 1 },
          { item_id: '9', price: 'Rs. 1,500', quantity: 1 },
          { item_id: '10', price: 'Rs.1500', quantity: 1 },
          { item_id: '11', price: '€ -75,09', quantity: 1 },
          { item_id: '12', price: '1..50', quantity: 1 }
        ]
      });
      assertThat(contents[0].item_price).isEqualTo(1299.5);
      assertThat(contents[1].item_price).isEqualTo(75.09);
      assertThat(contents[2].item_price).isEqualTo(1299.5);
      assertThat(contents[3].item_price).isEqualTo(1299.5);
      assertThat(contents[4].item_price).isEqualTo(1500);
      assertThat(contents[5].item_price).isEqualTo(0);
      assertThat(contents[6].item_price).isEqualTo(0);
      assertThat(contents[7].item_price).isEqualTo(0);
      assertThat(contents[8].item_price).isEqualTo(1500);
      assertThat(contents[9].item_price).isEqualTo(1500);
      assertThat(contents[10].item_price).isEqualTo(-75.09);
      assertThat(contents[11].item_price).isEqualTo(0);

      const centsContents = runCode({
        platform: 'meta',
        meta_task: 'contents',
        priceInCents: true,
        orderItems: [
          { item_id: 'c1', price: 1999, quantity: 1 },
          { item_id: 'c2', price: '$2,550', quantity: 1 },
          { item_id: 'c3', price: 'bad', quantity: 1 }
        ]
      });
      assertThat(centsContents[0].item_price).isEqualTo(19.99);
      assertThat(centsContents[1].item_price).isEqualTo(25.5);
      assertThat(centsContents[2].item_price).isEqualTo(0);

  - name: "3 - cleanQuantity decimals zero negative empty and integers"
    code: |-
      const contents = runCode({
        platform: 'meta',
        meta_task: 'contents',
        orderItems: [
          { item_id: 'q1', price: 10, quantity: '2.0' },
          { item_id: 'q2', price: 10, quantity: '1.00' },
          { item_id: 'q3', price: 10, quantity: 0 },
          { item_id: 'q4', price: 10, quantity: '' },
          { item_id: 'q5', price: 10, quantity: -5 },
          { item_id: 'q6', price: 10, quantity: 'abc' },
          { item_id: 'q7', price: 10, quantity: 4 }
        ]
      });
      assertThat(contents[0].quantity).isEqualTo(2);
      assertThat(contents[1].quantity).isEqualTo(1);
      assertThat(contents[2].quantity).isEqualTo(1);
      assertThat(contents[3].quantity).isEqualTo(1);
      assertThat(contents[4].quantity).isEqualTo(1);
      assertThat(contents[5].quantity).isEqualTo(1);
      assertThat(contents[6].quantity).isEqualTo(4);

      const totalQty = runCode({
        platform: 'meta',
        meta_task: 'numitems',
        orderItems: [
          { item_id: 'q1', quantity: '2.0' },
          { item_id: 'q2', quantity: '1.00' },
          { item_id: 'q3', quantity: 0 },
          { item_id: 'q4', quantity: '' },
          { item_id: 'q5', quantity: 3 }
        ]
      });
      assertThat(totalQty).isEqualTo(8);

  - name: "4 - Stale hidden task keys ignored on platform switch"
    code: |-
      const ga4Res = runCode({
        platform: 'ga4',
        meta_task: 'ids',
        tiktok_task: 'numitems',
        ga4_task: 'items',
        orderItems: [
          { item_id: 'SKU1', item_name: 'Jacket', price: 99.5, quantity: 2 }
        ]
      });
      assertThat(ga4Res).isEqualTo([
        { item_id: 'SKU1', item_name: 'Jacket', quantity: 2, price: 99.5 }
      ]);

      const metaValRes = runCode({
        platform: 'meta',
        ga4_task: 'items',
        meta_task: 'value',
        orderItems: [
          { item_id: 'SKU1', price: 25, quantity: 3 }
        ]
      });
      assertThat(metaValRes).isEqualTo(75);

  - name: "5 - KeyId fallback chain paths prefix suffix case Shopify GID dedupe"
    code: |-
      const powerIds = runCode({
        platform: 'googleAds',
        googleAds_task: 'ecomm_prodid',
        keyId: 'item_id, product.id, variant.sku, sku',
        idPrefix: 'gla_',
        idSuffix: '_us',
        idCase: 'upper',
        dedupeIds: true,
        orderItems: [
          { product: { id: 'abc' } },
          { variant: { sku: 'abc' } },
          { sku: 'xyz' },
          { name: 'no-id' }
        ]
      });
      assertThat(powerIds).isEqualTo(['GLA_ABC_US', 'GLA_XYZ_US']);

      const shopifyIds = runCode({
        platform: 'meta',
        meta_task: 'ids',
        formatIdInShopifyFormat: true,
        shopifyKeyVariant: 'variant.id',
        shopifyMarketCode: 'US',
        shopifyVariantFallback: 'shopify_id',
        orderItems: [
          {
            item_id: 'gid://shopify/Product/111',
            variant: { id: 'gid://shopify/ProductVariant/222' }
          },
          {
            item_id: 'gid://shopify/Product/333'
          }
        ]
      });
      assertThat(shopifyIds).isEqualTo(['shopify_US_111_222', 'shopify_US_333']);

      const shopifyPlainFallback = runCode({
        platform: 'meta',
        meta_task: 'ids',
        formatIdInShopifyFormat: true,
        shopifyKeyVariant: 'variant_id',
        shopifyMarketCode: 'UK',
        shopifyVariantFallback: 'plain',
        orderItems: [
          { item_id: 'gid://shopify/Product/555' }
        ]
      });
      assertThat(shopifyPlainFallback).isEqualTo(['555']);

      const emptyGidFallback = runCode({
        platform: 'meta',
        meta_task: 'ids',
        useAdditionalKeyId: true,
        keyIdAdditional: 'sku',
        stripShopifyGid: true,
        orderItems: [
          { item_id: 'gid://shopify/Product/', sku: 'ALT-1' }
        ]
      });
      assertThat(emptyGidFallback).isEqualTo(['ALT-1']);

  - name: "6 - primaryValue override and discount subtraction fallback"
    code: |-
      const overrideVal = runCode({
        platform: 'googleAds',
        googleAds_task: 'ecomm_totalvalue',
        primaryValue: '$249.95',
        orderItems: [
          { item_id: '1', price: 100, quantity: 2 }
        ]
      });
      assertThat(overrideVal).isEqualTo(249.95);

      const fallbackVal = runCode({
        platform: 'meta',
        meta_task: 'value',
        primaryValue: '0',
        subtractDiscount: true,
        keyDiscount: 'promo.discount',
        orderItems: [
          { item_id: '1', price: '50.00', quantity: 2, promo: { discount: '10.00' } },
          { item_id: '2', price: '15.00', quantity: 1, promo: { discount: '25.00' } }
        ]
      });
      assertThat(fallbackVal).isEqualTo(80);

      const discountedItems = runCode({
        platform: 'ga4',
        ga4_task: 'items',
        subtractDiscount: true,
        orderItems: [
          { item_id: '1', item_name: 'Shoes', price: 100, discount: 15, quantity: 2 },
          { item_id: '2', item_name: 'Socks', price: 5, discount: 12, quantity: 1 }
        ]
      });
      assertThat(discountedItems[0].price).isEqualTo(85);
      assertThat(discountedItems[1].price).isEqualTo(0);

  - name: "7 - JSON stringified array single object wrap null safety"
    code: |-
      const jsonArrRes = runCode({
        platform: 'meta',
        meta_task: 'contents',
        orderItems: '[{"item_id":"101","price":"25.50","quantity":"2.0"}]'
      });
      assertThat(jsonArrRes).isEqualTo([
        { id: '101', quantity: 2, item_price: 25.5 }
      ]);

      const singleObjRes = runCode({
        platform: 'ga4',
        ga4_task: 'items',
        orderItems: { item_id: '201', item_name: 'Cap', price: 15, quantity: 2 }
      });
      assertThat(singleObjRes).isEqualTo([
        { item_id: '201', item_name: 'Cap', quantity: 2, price: 15 }
      ]);

      const jsonSingleObjRes = runCode({
        platform: 'meta',
        meta_task: 'ids',
        orderItems: '{"item_id":"202"}'
      });
      assertThat(jsonSingleObjRes).isEqualTo(['202']);

      const mixedInvalidRes = runCode({
        platform: 'meta',
        meta_task: 'contents',
        orderItems: [null, undefined, 42, 'bad', ['nested'], { item_id: '301', price: '10.00', quantity: 2 }]
      });
      assertThat(mixedInvalidRes).isEqualTo([
        { id: '301', quantity: 2, item_price: 10 }
      ]);

      const badJsonRes = runCode({
        platform: 'meta',
        meta_task: 'contents',
        orderItems: '[{"broken":'
      });
      assertThat(badJsonRes).isUndefined();

      const allInvalidRes = runCode({
        platform: 'meta',
        meta_task: 'contents',
        orderItems: [null, undefined, 'bad', 42]
      });
      assertThat(allInvalidRes).isUndefined();

      const emptyObjRes = runCode({
        platform: 'meta',
        meta_task: 'contents',
        orderItems: '{}'
      });
      assertThat(emptyObjRes).isUndefined();

  - name: "8 - Category mapping contentType currency keys multiItem maxItems"
    code: |-
      const JSON = require('JSON');
      const tiktokJson = runCode({
        platform: 'tiktok',
        tiktok_task: 'contents',
        contentType: 'product_group',
        jsonOutput: true,
        orderItems: [
          { item_id: 'TT1', item_name: 'Hoodie', item_category: 'Apparel', price: 45, quantity: 1 }
        ]
      });
      assertThat(JSON.parse(tiktokJson)).isEqualTo([
        {
          content_id: 'TT1',
          content_type: 'product_group',
          content_name: 'Hoodie',
          content_category: 'Apparel',
          quantity: 1,
          price: 45
        }
      ]);

      const snapRes = runCode({
        platform: 'snap',
        snap_task: 'contents',
        orderItems: [{ item_id: 'S1', item_category: 'Shoes', price: 80, quantity: 1 }]
      });
      assertThat(snapRes[0].item_category).isEqualTo('Shoes');

      const pinContents = runCode({
        platform: 'pinterest',
        pinterest_task: 'contents',
        orderItems: [{ item_id: 'P1', item_name: 'Bag', item_category: 'Accessories', price: 60, quantity: 1 }]
      });
      assertThat(pinContents[0].item_category).isEqualTo('Accessories');

      const pinItems = runCode({
        platform: 'pinterest',
        pinterest_task: 'items',
        orderItems: [{ item_id: 'P1', item_name: 'Bag', item_category: 'Accessories', price: 60, quantity: 1 }]
      });
      assertThat(pinItems[0].product_category).isEqualTo('Accessories');

      const redditRes = runCode({
        platform: 'reddit',
        reddit_task: 'items',
        orderItems: [{ item_id: 'R1', name: 'Watch', item_category: 'Watches', price: 120, quantity: 1 }]
      });
      assertThat(redditRes[0].category).isEqualTo('Watches');

      const openaiRes = runCode({
        platform: 'openai',
        openai_task: 'contents',
        contentTypeOpenAI: 'product_group',
        currencyValue: 'USD',
        orderItems: [{ item_id: 'O1', item_name: 'Plan', price: 19.99, quantity: 1 }]
      });
      assertThat(openaiRes).isEqualTo([
        {
          id: 'O1',
          name: 'Plan',
          quantity: 1,
          amount: 1999,
          content_type: 'product_group',
          currency: 'USD'
        }
      ]);

      const ga4Extra = runCode({
        platform: 'ga4',
        ga4_task: 'items',
        keyBrand: 'brand.name',
        keyVariant: 'variant.title',
        keyCoupon: 'coupon',
        customParams: [{ cusKey: 'variant.size', cusName: 'size' }],
        orderItems: [
          {
            item_id: 'G1',
            item_name: 'Tee',
            price: 30,
            quantity: 1,
            brand: { name: 'Acme' },
            variant: { title: 'Blue / L', size: 'L' },
            coupon: 'VIP10'
          }
        ]
      });
      assertThat(ga4Extra[0].item_brand).isEqualTo('Acme');
      assertThat(ga4Extra[0].item_variant).isEqualTo('Blue / L');
      assertThat(ga4Extra[0].coupon).isEqualTo('VIP10');
      assertThat(ga4Extra[0].size).isEqualTo('L');
      assertThat(ga4Extra[0].item_category).isUndefined();

      const multiCatComma = runCode({
        platform: 'meta',
        meta_task: 'category',
        multiItemBehavior: 'comma_separated',
        orderItems: [
          { item_category: 'Shoes' },
          { item_category: 'Shoes' },
          { item_category: 'Hats' }
        ]
      });
      assertThat(multiCatComma).isEqualTo('Shoes, Hats');

      const multiNameFirst = runCode({
        platform: 'meta',
        meta_task: 'name',
        multiItemBehavior: 'first',
        orderItems: [
          { item_id: '0' },
          { item_name: 'First Item' },
          { item_name: 'Second Item' }
        ]
      });
      assertThat(multiNameFirst).isEqualTo('First Item');

      const capped = runCode({
        platform: 'meta',
        meta_task: 'ids',
        maxItems: '2',
        orderItems: [
          { item_id: '1' },
          { item_id: '2' },
          { item_id: '3' }
        ]
      });
      assertThat(capped).isEqualTo(['1', '2']);

      const cappedCats = runCode({
        platform: 'klaviyo',
        klaviyo_task: 'categories',
        maxItems: '2',
        orderItems: [
          { item_category: 'Shoes' },
          { item_category: 'Shoes' },
          { item_category: 'Hats' },
          { item_category: 'Coats' }
        ]
      });
      assertThat(cappedCats).isEqualTo(['Shoes', 'Hats']);

      const gadsItem = [{ item_id: 'A1', price: 10, quantity: 1, item_brand: 'Acme', item_variant: 'Red', coupon: 'X1' }];
      const gadsRetailDefault = runCode({
        platform: 'googleAds',
        googleAds_task: 'items_retail',
        orderItems: gadsItem
      });
      assertThat(gadsRetailDefault).isEqualTo([
        { id: 'A1', price: 10, quantity: 1, google_business_vertical: 'retail' }
      ]);

      const gadsOfflineDefault = runCode({
        platform: 'googleAds',
        googleAds_task: 'items_offline',
        orderItems: gadsItem
      });
      assertThat(gadsOfflineDefault).isEqualTo([
        { productId: 'A1', unitPrice: 10, quantity: 1 }
      ]);

      const gadsOfflineExplicit = runCode({
        platform: 'googleAds',
        googleAds_task: 'items_offline',
        keyBrand: 'item_brand',
        orderItems: gadsItem
      });
      assertThat(gadsOfflineExplicit).isEqualTo([
        { productId: 'A1', unitPrice: 10, quantity: 1, item_brand: 'Acme' }
      ]);

      const ga4ExtraDefault = runCode({
        platform: 'ga4',
        ga4_task: 'items',
        orderItems: gadsItem
      });
      assertThat(ga4ExtraDefault[0].item_brand).isEqualTo('Acme');
      assertThat(ga4ExtraDefault[0].item_variant).isEqualTo('Red');
      assertThat(ga4ExtraDefault[0].coupon).isEqualTo('X1');

      const centsPrimary = runCode({
        platform: 'meta',
        meta_task: 'value',
        priceInCents: true,
        primaryValue: '19.99',
        orderItems: [{ item_id: '1', price: 1999, quantity: 1 }]
      });
      assertThat(centsPrimary).isEqualTo(19.99);

      const centsFallback = runCode({
        platform: 'meta',
        meta_task: 'value',
        priceInCents: true,
        primaryValue: '0',
        orderItems: [{ item_id: '1', price: 1999, quantity: 2 }]
      });
      assertThat(centsFallback).isEqualTo(39.98);

      const centsNoItems = runCode({
        platform: 'meta',
        meta_task: 'value',
        priceInCents: true,
        primaryValue: '19.99',
        orderItems: []
      });
      assertThat(centsNoItems).isEqualTo(19.99);

setup: ''


___NOTES___

Developer: Md Kalimullah (Web Analytics Pro)
LinkedIn: https://www.linkedin.com/in/kalimullahh/
