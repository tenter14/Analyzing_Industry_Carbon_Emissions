# Analyzing Industry Carbon Emissions

## Objective
Examine the carbon footprint of various industries using product carbon 
footprint (PCF) data. PCFs measure the greenhouse gas emissions attributable 
to a given product, expressed in CO2 equivalent. Greenhouse gas emissions 
from products make up more than 75% of global emissions when factoring in 
heat generation, manufacturing, and transportation.

## Dataset
Publicly available data from nature.com, stored in a PostgreSQL database.

| Column | Description |
|--------|-------------|
| `id` | Product identifier |
| `year` | Year of record |
| `product_name` | Name of the product |
| `company` | Company producing the product |
| `country` | Country of the company |
| `industry_group` | Industry classification |
| `weight_kg` | Product weight in kilograms |
| `carbon_footprint_pcf` | Carbon footprint in CO2 equivalent |
| `upstream_percent_total_pcf` | Emissions from upstream production |
| `operations_percent_total_pcf` | Emissions from operations |
| `downstream_percent_total_pcf` | Emissions from downstream processes |

## Tools Used
- SQL (PostgreSQL)

## Questions Answered

**Which industries have the highest total carbon footprint?**
- Filtered for the most recent year in the dataset using a subquery
- Counted unique companies per industry group
- Summed total carbon footprint per industry and ranked from highest to lowest

## Key Takeaway
By isolating the most recent year and aggregating by industry, the query 
reveals which sectors contribute most to product-related carbon emissions,
providing a data-driven view of where emission reduction efforts may have 
the most impact.

## Source
The Carbon Catalogue — nature.com
