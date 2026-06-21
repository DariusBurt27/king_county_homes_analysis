CREATE DATABASE IF NOT EXISTS king_county_housing;

USE king_county_housing;

DROP TABLE IF EXISTS sales;
DROP TABLE IF EXISTS residential_buildings;
DROP TABLE IF EXISTS parcel_addresses;
DROP TABLE IF EXISTS extra_parcels;

CREATE TABLE sales (
    excise_tax_nbr   VARCHAR(10),
    major            VARCHAR(6),
    minor            VARCHAR(4),
    document_date    DATE,
    sale_price       BIGINT,
    sale_instrument  VARCHAR(5),
    sale_reason      VARCHAR(5),
    sale_warning     VARCHAR(100),
    INDEX idx_sales_parcel (major, minor),
    INDEX idx_sales_date (document_date),
    INDEX idx_sales_price (sale_price)
);

CREATE TABLE residential_buildings (
    major                  VARCHAR(6),
    minor                  VARCHAR(4),
    bldg_nbr               VARCHAR(5),
    nbr_living_units       SMALLINT,
    sqft_tot_living        INT,
    sqft_tot_basement      INT,
    sqft_fin_basement      INT,
    sqft_unfin_full        INT,
    sqft_unfin_half        INT,
    sqft_garage_basement   INT,
    sqft_garage_attached   INT,
    bedrooms               SMALLINT,
    bath_half_count        SMALLINT,
    bath_3qtr_count        SMALLINT,
    bath_full_count        SMALLINT,
    yr_built               SMALLINT,
    yr_renovated           SMALLINT,
    INDEX idx_buildings_parcel (major, minor)
);

CREATE TABLE parcel_addresses (
    major         VARCHAR(6),
    minor         VARCHAR(4),
    site_type     VARCHAR(5),
    addr_full     VARCHAR(100),
    zip5          VARCHAR(5),
    cty_name      VARCHAR(50),
    lat           DECIMAL(16,13),
    lon           DECIMAL(16,13),
    lot_sqft      BIGINT,
    prop_type     VARCHAR(5),
    preuse_code   VARCHAR(10),
    INDEX idx_addresses_parcel (major, minor),
    INDEX idx_addresses_zip5 (zip5)
);

CREATE TABLE extra_parcels (
    major          VARCHAR(6),
    minor          VARCHAR(4),
    wfnt_footage   INT,
    INDEX idx_extra_parcels_parcel (major, minor)
);