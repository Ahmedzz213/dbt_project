{{ config(materialized='table') }}

SELECT
  Transaction_Unique_Identifier AS transaction_id,
  Price,
  DATE(`Date of Transfer`) AS transaction_date,
  Property_Type,
  Old_or_New AS property_age,
  `Town_or_City` AS town_city,
  District,
  County,
  `PPD Category Type` AS ppd_category_type
FROM `olap-project-477121.olap_dataset.raw_property_data`
