{{ config(materialized='table') }}

SELECT DISTINCT
  DATE(`Date of Transfer`) AS date_key,
  EXTRACT(YEAR FROM DATE(`Date of Transfer`)) AS year,
  EXTRACT(MONTH FROM DATE(`Date of Transfer`)) AS month,
  EXTRACT(QUARTER FROM DATE(`Date of Transfer`)) AS quarter
FROM `olap-project-477121.olap_dataset.raw_property_data`
