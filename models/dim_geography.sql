{{ config(materialized='table') }}

SELECT DISTINCT
  County,
  District,
  `Town_or_City` AS town_city
FROM `olap-project-477121.olap_dataset.raw_property_data`
