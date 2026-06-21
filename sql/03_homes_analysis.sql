USE king_county_housing;

DROP TABLE IF EXISTS qualifying_home_sales;
DROP TABLE IF EXISTS eligible_homes;

-- Create table for eligible homes. Homes must be single family residential properties with one building of a reasonable size (greater than 100 finished square feet) with one living unit.
CREATE TABLE eligible_homes AS
SELECT
    a.major,
    a.minor,
    a.lat,
    a.lon,
    a.addr_full,
    a.zip5,
    a.cty_name,
    a.lot_sqft,
    b.sqft_tot_living,
    (
        b.sqft_tot_living
        + b.sqft_tot_basement
        - b.sqft_fin_basement
        + b.sqft_unfin_full
        + b.sqft_unfin_half
        + b.sqft_garage_attached
        + b.sqft_garage_basement
    ) AS total_sqft,
    b.bedrooms,
    (
        0.5 * b.bath_half_count
        + b.bath_full_count
        + 0.75 * b.bath_3qtr_count
    ) AS bathrooms,
    b.yr_built,
    b.yr_renovated,
    p.wfnt_footage
FROM (
    SELECT
        rb.*,
        COUNT(*) OVER (PARTITION BY rb.major, rb.minor) AS building_count
    FROM residential_buildings rb
) b
JOIN parcel_addresses a
    ON a.major = b.major
   AND a.minor = b.minor
JOIN extra_parcels p
    ON p.major = b.major
   AND p.minor = b.minor
WHERE
    b.building_count = 1
    AND b.nbr_living_units = 1
    AND b.sqft_tot_living > 100
    AND a.site_type = 'R1'
    AND a.prop_type = 'R'
    AND a.preuse_code = '2';

-- Create table for qualifying home sales. Sales must be arms-length and of a reasonable price (at least $1000).
CREATE TABLE qualifying_home_sales AS
SELECT
    h.zip5,
    s.document_date,
    s.sale_price
FROM eligible_homes h
JOIN sales s
    ON s.major = h.major
   AND s.minor = h.minor
WHERE
    s.sale_instrument IN ('2', '3')
    AND s.sale_reason = '1'
    AND s.sale_warning IS NULL
    AND s.sale_price > 1000;

-- Export 1: price and sales-volume change by ZIP code and percent of homes built recently
WITH recent_sales AS (
    SELECT
        zip5,
        AVG(sale_price) AS avg_price_new,
        COUNT(*) AS homes_sold_new
    FROM qualifying_home_sales
    WHERE document_date >= '2021-06-03'
    GROUP BY zip5
),
prior_sales AS (
    SELECT
        zip5,
        AVG(sale_price) AS avg_price_old,
        COUNT(*) AS homes_sold_old
    FROM qualifying_home_sales
    WHERE document_date >= '2016-06-03'
      AND document_date <  '2021-06-03'
    GROUP BY zip5
),
zip_stock AS (
    SELECT
        zip5,
        COUNT(*) AS total_homes,
        AVG(CASE WHEN yr_built > 2010 THEN 1 ELSE 0 END) AS zip_percent_new
    FROM eligible_homes
    GROUP BY zip5
)
SELECT
    r.zip5,
    r.avg_price_new,
    r.homes_sold_new,
    p.avg_price_old,
    p.homes_sold_old,
    z.total_homes,
    z.zip_percent_new,
    r.avg_price_new / p.avg_price_old AS price_ratio,
    r.homes_sold_new / p.homes_sold_old AS sales_ratio
FROM recent_sales r
JOIN prior_sales p
    ON p.zip5 = r.zip5
JOIN zip_stock z
    ON z.zip5 = r.zip5
WHERE r.homes_sold_new > 100
ORDER BY price_ratio DESC;

-- Export 2: home and lot size relative to ZIP-code averages
WITH zip_sizes AS (
    SELECT
        *,
        AVG(sqft_tot_living) OVER (PARTITION BY zip5) AS zip_home_size_avg,
        AVG(lot_sqft) OVER (PARTITION BY zip5) AS zip_lot_size_avg
    FROM eligible_homes
)
SELECT
    *,
    sqft_tot_living /zip_home_size_avg AS zip_home_ratio,
    lot_sqft /zip_lot_size_avg AS zip_lot_ratio
FROM zip_sizes
ORDER BY zip_home_size_avg DESC;