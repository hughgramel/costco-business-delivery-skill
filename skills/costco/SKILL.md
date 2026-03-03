---
name: costco
description: Search Costco Business Delivery for products, prices, deals, and warehouse locations using the costco-business-sdk. Use when the user asks about Costco products, bulk pricing, Business Center locations, or product availability.
allowed-tools: Bash(costco-biz *), Bash(python *), Read, Write
argument-hint: "[search query or command]"
---

# Costco Business Delivery Search

You have access to the `costco-business-sdk`, a Python SDK and CLI tool that queries the real-time Costco Business Delivery product catalog API. Use it to search products, check prices, find deals, browse categories, and discover warehouse locations.

## CLI Tool: `costco-biz`

### Search Products

```bash
# Search by keyword (default 20 results)
costco-biz search "coffee" --location 115

# Search with limit
costco-biz search "paper towels" --location 115 --limit 50

# Export search results to CSV
costco-biz search "water" --location 115 --format csv --output results.csv

# Export to JSON
costco-biz search "snacks" --location 115 --format json --output results.json
```

### Find Deals

```bash
# All items on sale at a location
costco-biz deals --location 115

# Items with at least 20% discount
costco-biz deals --location 115 --min-discount 20

# Limit results
costco-biz deals --location 115 --min-discount 10 --limit 30
```

### Find Nearest Business Center

```bash
# Find closest Business Centers to a zip code
costco-biz nearest 98105

# Limit results
costco-biz nearest 90210 --limit 3
```

### List All Locations

```bash
costco-biz locations
```

### Browse Categories

```bash
costco-biz categories
```

### Count Products

```bash
# Total products at a location
costco-biz count --location 115

# Count matching a query
costco-biz count "organic" --location 115
```

### Export Full Catalog

```bash
# Full catalog to CSV
costco-biz dump --location 115 --format csv --output ./data/

# Full catalog to JSON
costco-biz dump --location 115 --format json --output ./data/
```

## Python Library (for complex tasks)

For tasks requiring filtering, aggregation, or custom logic, use the Python library directly:

```python
from costco_business_sdk import CostcoBusiness
from costco_business_sdk.exporters import to_csv, to_json

with CostcoBusiness(location="115") as client:
    # Search
    products = client.search("coffee", limit=20)

    # Deals with filtering
    deals = client.deals(min_discount=20)

    # Find nearest to a zip code
    nearby = client.find_nearest("98105", limit=5)

    # Full catalog
    all_products = client.dump()

    # Count
    total = client.count()

    # Categories
    cats = client.categories()

    # Export
    to_csv(products, "output.csv")
    to_json(products, "output.json")
```

### Product Fields

Each product object has these attributes:
- `item_number`, `name`, `description`, `brand`, `upc`
- `list_price`, `sale_price`, `discount_pct`, `on_sale`
- `stock_status`, `availability`, `warehouse_id`
- `category_path`, `department`
- `image_url`, `rating`, `review_count`
- `case_count`, `container_size`
- `buyable`, `member_only`, `fsa_eligible`

### Location Fields

Each location object has: `id`, `name`, `city`, `state`, `zip_code`, `latitude`, `longitude`, `distance_mi`

## Key Location IDs

| ID | City | State |
|----|------|-------|
| 115 | Lynnwood | WA |
| 767 | Fife | WA |
| 654 | South San Francisco | CA |
| 823 | Hayward | CA |
| 848 | San Jose | CA |
| 893 | Sacramento | CA |
| 564 | Hawthorne | CA |
| 569 | Commerce | CA |
| 653 | North Hollywood | CA |
| 943 | Westminster | CA |
| 947 | Ontario | CA |
| 1581 | San Marcos | CA |
| 578 | San Diego | CA |
| 827 | Phoenix | AZ |
| 563 | Las Vegas | NV |
| 113 | Salt Lake City | UT |
| 650 | Denver | CO |
| 655 | Dallas | TX |
| 1487 | Stafford | TX |
| 580 | Chicago | IL |
| 652 | Minneapolis | MN |
| 651 | Orlando | FL |
| 579 | Morrow | GA |
| 10 | Hackensack | NJ |
| 1663 | Southfield | MI |
| 1665 | St. Louis | MO |
| 63 | Anchorage | AK |
| 1661 | Anchorage | AK |

If the user doesn't specify a location, use `costco-biz nearest <their zip>` to find the closest one first, then use that location ID for subsequent queries.

## Guidelines

1. **Always specify a location** — Prices vary by warehouse. Use `--location <id>` for accurate local pricing.
2. **Find nearest first** — If the user mentions a city or zip but not a warehouse ID, run `costco-biz nearest <zip>` to find their closest Business Center.
3. **Format output clearly** — Present product results in readable tables or lists with name, price, and discount info.
4. **Note the scope** — This covers Costco **Business Center** locations only (~30 locations), not regular Costco warehouses.
5. **Rate limiting** — The CLI waits 1 second between API calls. Full catalog dumps take several minutes.
6. **Real-time data** — Prices and stock come from the live API. Results reflect current availability.
