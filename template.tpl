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
        "help": "Select your e-commerce items DataLayer variable (e.g. {{dlv - ecommerce.items}} or custom JS array).",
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
      "help": "The property name for product ID or SKU in your source array. Defaults to 'item_id'.",
      "simpleValueType": true,
      "valueHint": "item_id",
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
            "simpleValueType": true,
            "valueHint": "productId",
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
          }
        ]
      },
      {
        "type": "TEXT",
        "name": "keyNm",
        "displayName": "Product Name Key",
      "help": "The property name for product name in your source array. Defaults to 'item_name'.",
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
        "name": "keyPr",
        "displayName": "Product Price Key",
      "help": "The property name for unit price in your source array. Defaults to 'price'. Automatically cleans string prices ($700.00 -> 700).",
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
        "type": "TEXT",
        "name": "keyQt",
        "displayName": "Product Quantity Key",
      "help": "The property name for quantity in your source array. Defaults to 'quantity'. Automatically cleans strings to integers ('1' -> 1).",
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
        "help": "The property name for product category in your source array. Defaults to 'item_category'.",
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
        "displayName": "Currency Key",
        "simpleValueType": true,
        "valueHint": "currency",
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
    "name": "customParamsGroup",
    "displayName": "Additional / Custom Parameters",
    "help": "Map any extra attributes (e.g. item_variant, discount, brand, sku) from your raw items into the final output items under a custom key.",
    "groupStyle": "ZIPPY_CLOSED",
    "subParams": [
      {
        "type": "SIMPLE_TABLE",
        "name": "customParams",
        "displayName": "",
        "simpleTableColumns": [
          {
            "defaultValue": "",
            "displayName": "Source Array Key",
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
        "type": "CHECKBOX",
        "name": "jsonOutput",
        "checkboxText": "Output as JSON string?",
        "simpleValueType": true
      }
    ]
  }
]


___SANDBOXED_JS_FOR_WEB_TEMPLATE___

const copyFromDataLayer = require('copyFromDataLayer');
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
const customParamMap = data.customParams ? makeTableMap(data.customParams, 'cusKey', 'cusName') : {};
const keyCatList = data.keyCatList ? data.keyCatList.split(',') : [];
const inputArray = data.orderItems;

if (getType(inputArray) !== 'array' || !inputArray.length) return;

function getId(item) {
  if (!item) return undefined;
  let id = item[keyId];
  if (!id && data.useAdditionalKeyId && data.keyIdAdditional && item[data.keyIdAdditional]) {
    id = item[data.keyIdAdditional];
  }
  if (data.formatIdInShopifyFormat && data.shopifyKeyVariant && item[data.shopifyKeyVariant]) {
    const marketCode = data.shopifyMarketCode || 'ZZ';
    if (id) id = 'shopify_' + marketCode + '_' + id + '_' + item[data.shopifyKeyVariant];
  }
  return id;
}

function applyCustomParams(targetObj, sourceItem) {
  if (!customParamMap) return targetObj;
  for (let srcKey in customParamMap) {
    if (sourceItem[srcKey] !== undefined && sourceItem[srcKey] !== null) {
      let targetKey = customParamMap[srcKey];
      if (targetKey) {
        targetObj[targetKey] = sourceItem[srcKey];
      }
    }
  }
  return targetObj;
}

function runTask() {
  const platform = data.platform;
  const task = data[platform + '_task'];

  let result;
  switch (task) {
    case 'contents':
      result = getContents(inputArray, platform);
      break;
    case 'items':
      result = getItems(inputArray, platform);
      break;
    case 'items_retail':
      result = getGoogleAdsRetailItems(inputArray);
      break;
    case 'items_offline':
      result = getGoogleAdsOfflineItems(inputArray);
      break;
    case 'item':
      result = getItem(inputArray, platform);
      break;
    case 'ids':
    case 'ecomm_prodid':
      result = getIdsArray(inputArray);
      break;
    case 'name':
      result = getSingleName(inputArray, keyNm);
      break;
    case 'names':
      result = getNamesArray(inputArray, keyNm);
      break;
    case 'category':
      result = getSingleCategory(inputArray, keyCat);
      break;
    case 'categories':
      result = getCategoriesArray(inputArray, keyCat);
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
    if (!arr[i]) continue;
    let itemObj = {
      id: cleanId(getId(arr[i])),
      price: cleanPrice(arr[i][keyPr]),
      quantity: cleanQuantity(arr[i][keyQt]),
      google_business_vertical: vertical
    };
    applyCustomParams(itemObj, arr[i]);
    items.push(itemObj);
  }
  return items;
}

function getGoogleAdsOfflineItems(arr) {
  let items = [];
  for (let i = 0; i < arr.length; i++) {
    if (!arr[i]) continue;
    let itemObj = {
      productId: cleanId(getId(arr[i])),
      unitPrice: cleanPrice(arr[i][keyPr]),
      quantity: cleanQuantity(arr[i][keyQt])
    };
    applyCustomParams(itemObj, arr[i]);
    items.push(itemObj);
  }
  return items;
}

function getContents(arr, platform) {
  let contents = [];

  for (let i = 0; i < arr.length; i++) {
    if (!arr[i]) continue;
    let qt = cleanQuantity(arr[i][keyQt]);

    if (platform === 'meta') {
      let itemObj = {
        id: cleanId(getId(arr[i])),
        quantity: qt,
        item_price: cleanPrice(arr[i][keyPr])
      };
      applyCustomParams(itemObj, arr[i]);
      contents.push(itemObj);
    }

    if (platform === 'snap') {
      let itemObj = {
        id: cleanId(getId(arr[i])),
        item_category: arr[i][keyCat],
        item_price: cleanPrice(arr[i][keyPr]),
        quantity: qt
      };
      applyCustomParams(itemObj, arr[i]);
      contents.push(itemObj);
    }

    if (platform === 'tiktok') {
      const id = getId(arr[i]);
      let itemObj = {
        content_id: id ? cleanId(id) : undefined,
        content_type: 'product',
        content_name: arr[i][keyNm],
        content_category: arr[i][keyCat],
        quantity: qt,
        price: cleanPrice(arr[i][keyPr])
      };
      applyCustomParams(itemObj, arr[i]);
      contents.push(itemObj);
    }

    if (platform === 'twitter') {
      let itemObj = {
        content_id: cleanId(getId(arr[i])),
        content_name: arr[i][keyNm],
        content_type: 'product',
        num_items: qt,
        content_price: cleanPrice(arr[i][keyPr])
      };
      applyCustomParams(itemObj, arr[i]);
      contents.push(itemObj);
    }

    if (platform === 'pinterest') {
      let itemObj = {
        id: cleanId(getId(arr[i])),
        item_price: cleanPrice(arr[i][keyPr]),
        quantity: qt,
        item_name: arr[i][keyNm],
        item_category: arr[i][keyCat]
      };
      applyCustomParams(itemObj, arr[i]);
      contents.push(itemObj);
    }

    if (platform === 'openai') {
      const keyCurrency = data.keyCurrency || 'currency';
      const id = getId(arr[i]);
      const amount = cleanPrice(arr[i][keyPr]);
      const currency = arr[i][keyCurrency] || copyFromDataLayer(keyCurrency);
      let itemObj = {
        id: id ? cleanId(id) : undefined,
        name: arr[i][keyNm] ? makeString(arr[i][keyNm]) : undefined,
        quantity: qt,
        amount: convertCurrencyValueToMinorUnit(amount, currency),
        content_type: 'product',
        currency: currency
      };
      applyCustomParams(itemObj, arr[i]);
      contents.push(itemObj);
    }
  }

  return contents;
}

function getItems(arr, platform) {
  let items = [];

  for (let i = 0; i < arr.length; i++) {
    if (!arr[i]) continue;
    let qt = cleanQuantity(arr[i][keyQt]);

    if (platform === 'ga4') {
      let itemObj = {
        item_id: cleanId(getId(arr[i])),
        item_name: arr[i][keyNm],
        quantity: qt,
        price: cleanPrice(arr[i][keyPr]),
        item_category: arr[i][keyCat]
      };
      applyCustomParams(itemObj, arr[i]);
      items.push(itemObj);
    }

    if (platform === 'microsoft') {
      let itemObj = {
        id: cleanId(getId(arr[i])),
        price: cleanPrice(arr[i][keyPr]),
        name: arr[i][keyNm],
        quantity: qt
      };
      applyCustomParams(itemObj, arr[i]);
      items.push(itemObj);
    }

    if (platform === 'klaviyo') {
      let cat = [];
      if (arr[i][keyCat]) cat.push(arr[i][keyCat]);

      let itemObj = {
        ProductID: cleanId(getId(arr[i])),
        ProductName: arr[i][keyNm],
        Quantity: qt,
        ItemPrice: cleanPrice(arr[i][keyPr]),
        ImageURL: arr[i][keyImg],
        ProductCategories: cat
      };
      applyCustomParams(itemObj, arr[i]);
      items.push(itemObj);
    }

    if (platform === 'criteo') {
      let itemObj = {
        id: cleanId(getId(arr[i])),
        quantity: qt,
        price: cleanPrice(arr[i][keyPr])
      };
      applyCustomParams(itemObj, arr[i]);
      items.push(itemObj);
    }

    if (platform === 'pinterest') {
      let itemObj = {
        product_id: cleanId(getId(arr[i])),
        product_name: arr[i][keyNm],
        product_quantity: qt,
        product_price: cleanPrice(arr[i][keyPr]),
        product_category: arr[i][keyCat]
      };
      applyCustomParams(itemObj, arr[i]);
      items.push(itemObj);
    }

    if (platform === 'reddit') {
      const id = getId(arr[i]);
      let itemObj = {
        id: id ? cleanId(id) : undefined,
        item_price: cleanPrice(arr[i][keyPr]),
        quantity: qt,
        name: arr[i][keyNm],
        category: arr[i][keyCat]
      };
      applyCustomParams(itemObj, arr[i]);
      items.push(itemObj);
    }

    if (platform === 'rakuten') {
      let p = cleanPrice(arr[i][keyPr]);
      let itemObj = {
        sku: cleanId(getId(arr[i])),
        product_name: arr[i][keyNm],
        quantity: qt,
        amount: toFixed2(p * 100 * qt),
        optional_data: {}
      };

      if (keyCatList.length > 0) {
        let catArr = [];
        for (let c = 0; c < keyCatList.length; c++) {
          if (arr[i][keyCatList[c]]) catArr.push(arr[i][keyCatList[c]]);
        }
        itemObj.optional_data = { category: catArr.join(' > ') };
      }

      applyCustomParams(itemObj.optional_data, arr[i]);
      items.push(itemObj);
    }
  }

  return items;
}

function getItem(arr, platform) {
  if (!arr[0]) return;
  if (platform === 'criteo') {
    let itemObj = {
      id: cleanId(getId(arr[0])),
      quantity: cleanQuantity(arr[0][keyQt]),
      price: cleanPrice(arr[0][keyPr])
    };
    applyCustomParams(itemObj, arr[0]);
    return itemObj;
  }
  let cat = [];
  if (arr[0][keyCat]) cat.push(arr[0][keyCat]);
  let itemObj = {
    ProductID: cleanId(getId(arr[0])),
    ProductName: arr[0][keyNm],
    Quantity: cleanQuantity(arr[0][keyQt]),
    ItemPrice: cleanPrice(arr[0][keyPr]),
    ImageURL: arr[0][keyImg],
    Categories: cat
  };
  applyCustomParams(itemObj, arr[0]);
  return itemObj;
}

function getValue(arr, platform) {
  const value = getTotalValue(arr, keyPr, keyQt);
  if (platform === 'openai') {
    const keyCurrency = data.keyCurrency || 'currency';
    const currency = (arr[0] && arr[0][keyCurrency]) || copyFromDataLayer(keyCurrency);
    return convertCurrencyValueToMinorUnit(value, currency);
  }
  return value;
}

function toFixed2(value) {
  if (value === undefined || value === null || value === '') return 0;
  const rounded = Math.round(makeNumber(value) * 100) / 100;
  return rounded === 0 ? 0 : rounded;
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
  if (lower === 'undefined' || lower === 'null' || lower === 'nan') return undefined;

  const isNeg = str.charAt(0) === '-';
  let clean = '';
  for (let i = 0; i < str.length; i = i + 1) {
    const ch = str.charAt(i);
    if ((ch >= '0' && ch <= '9') || ch === '.' || ch === ',') {
      clean = clean + ch;
    }
  }
  if (!clean) return undefined;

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

function cleanPrice(val) {
  const parsed = parseMonetaryNumber(val);
  if (parsed === undefined) return 0;
  return toFixed2(parsed);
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
  return makeString(val).trim();
}

function getIdsArray(arr) {
  let ids = [];
  for (let i = 0; i < arr.length; i++) {
    if (!arr[i]) continue;
    const id = cleanId(getId(arr[i]));
    if (id) ids.push(id);
  }
  return ids;
}

function getNamesArray(arr, nameKey) {
  let names = [];
  for (let i = 0; i < arr.length; i++) {
    if (arr[i] && arr[i][nameKey]) names.push(makeString(arr[i][nameKey]));
  }
  return names;
}

function getCategoriesArray(arr, catKey) {
  let cats = [];
  for (let i = 0; i < arr.length; i++) {
    if (!arr[i]) continue;
    let c = arr[i][catKey];
    if (c) {
      let str = makeString(c).trim();
      if (str && cats.indexOf(str) === -1) {
        cats.push(str);
      }
    }
  }
  return cats;
}

function getSingleName(arr, nameKey) {
  if (arr.length !== 1 || !arr[0]) return '';
  return arr[0][nameKey] ? makeString(arr[0][nameKey]) : '';
}

function getSingleCategory(arr, catKey) {
  if (arr.length !== 1 || !arr[0]) return '';
  return arr[0][catKey] ? makeString(arr[0][catKey]) : '';
}

function getTotalValue(arr, priceKey, qtyKey) {
  let total = 0;
  for (let i = 0; i < arr.length; i++) {
    if (!arr[i]) continue;
    let pr = cleanPrice(arr[i][priceKey]);
    let qt = cleanQuantity(arr[i][qtyKey]);
    total = total + (pr * qt);
  }
  return toFixed2(total);
}

function getTotalQuantity(arr, qtyKey) {
  let total = 0;
  for (let i = 0; i < arr.length; i++) {
    if (!arr[i]) continue;
    total = total + cleanQuantity(arr[i][qtyKey]);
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

[
  {
    "instance": {
      "key": {
        "publicId": "read_data_layer",
        "versionId": "1"
      },
      "param": [
        {
          "key": "allowedKeys",
          "value": {
            "type": 1,
            "string": "any"
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  }
]


___TESTS___

scenarios: []


___NOTES___

Developer: Md Kalimullah (Web Analytics Pro)
LinkedIn: https://www.linkedin.com/in/kalimullahh/
