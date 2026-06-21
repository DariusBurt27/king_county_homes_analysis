USE king_county_housing;

TRUNCATE TABLE sales;

LOAD DATA LOCAL INFILE 'data/EXTR_RPSale.csv'
INTO TABLE sales
CHARACTER SET latin1
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
ESCAPED BY ''
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(
    @excise_tax_nbr,
    @major,
    @minor,
    @document_date,
    @sale_price,
    @recording_nbr,
    @volume,
    @page_value,
    @plat_nbr,
    @plat_type,
    @plat_lot,
    @plat_block,
    @seller_name,
    @buyer_name,
    @property_type,
    @principal_use,
    @sale_instrument,
    @af_forest_land,
    @af_current_use_land,
    @af_non_profit_use,
    @af_historic_property,
    @sale_reason,
    @property_class,
    @sale_warning
)
SET
    excise_tax_nbr  = NULLIF(TRIM(@excise_tax_nbr), ''),
    major           = NULLIF(TRIM(@major), ''),
    minor           = NULLIF(TRIM(@minor), ''),
    document_date   = STR_TO_DATE(NULLIF(TRIM(@document_date), ''), '%m/%d/%Y'),
    sale_price      = CAST(NULLIF(TRIM(@sale_price), '') AS SIGNED),
    sale_instrument = NULLIF(TRIM(@sale_instrument), ''),
    sale_reason     = NULLIF(TRIM(@sale_reason), ''),
    sale_warning    = NULLIF(TRIM(@sale_warning), '');

TRUNCATE TABLE residential_buildings;

LOAD DATA LOCAL INFILE 'data/EXTR_ResBldg.csv'
INTO TABLE residential_buildings
CHARACTER SET latin1
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
ESCAPED BY ''
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(
    @major,
    @minor,
    @bldg_nbr,
    @nbr_living_units,
    @address,
    @building_number,
    @fraction,
    @direction_prefix,
    @street_name,
    @street_type,
    @direction_suffix,
    @zip_code,
    @stories,
    @bldg_grade,
    @bldg_grade_var,
    @sqft_1st_floor,
    @sqft_half_floor,
    @sqft_2nd_floor,
    @sqft_upper_floor,
    @sqft_unfin_full,
    @sqft_unfin_half,
    @sqft_tot_living,
    @sqft_tot_basement,
    @sqft_fin_basement,
    @fin_basement_grade,
    @sqft_garage_basement,
    @sqft_garage_attached,
    @daylight_basement,
    @sqft_open_porch,
    @sqft_enclosed_porch,
    @sqft_deck,
    @heat_system,
    @heat_source,
    @brick_stone,
    @view_utilization,
    @bedrooms,
    @bath_half_count,
    @bath_3qtr_count,
    @bath_full_count,
    @fp_single_story,
    @fp_multi_story,
    @fp_freestanding,
    @fp_additional,
    @yr_built,
    @yr_renovated,
    @pcnt_complete,
    @obsolescence,
    @pcnt_net_condition,
    @condition_value,
    @addnl_cost
)
SET
    major                 = NULLIF(TRIM(@major), ''),
    minor                 = NULLIF(TRIM(@minor), ''),
    bldg_nbr              = NULLIF(TRIM(@bldg_nbr), ''),
    nbr_living_units      = CAST(NULLIF(TRIM(@nbr_living_units), '') AS SIGNED),
    sqft_tot_living       = CAST(NULLIF(TRIM(@sqft_tot_living), '') AS SIGNED),
    sqft_tot_basement     = CAST(NULLIF(TRIM(@sqft_tot_basement), '') AS SIGNED),
    sqft_fin_basement     = CAST(NULLIF(TRIM(@sqft_fin_basement), '') AS SIGNED),
    sqft_unfin_full       = CAST(NULLIF(TRIM(@sqft_unfin_full), '') AS SIGNED),
    sqft_unfin_half       = CAST(NULLIF(TRIM(@sqft_unfin_half), '') AS SIGNED),
    sqft_garage_basement  = CAST(NULLIF(TRIM(@sqft_garage_basement), '') AS SIGNED),
    sqft_garage_attached  = CAST(NULLIF(TRIM(@sqft_garage_attached), '') AS SIGNED),
    bedrooms              = CAST(NULLIF(TRIM(@bedrooms), '') AS SIGNED),
    bath_half_count       = CAST(NULLIF(TRIM(@bath_half_count), '') AS SIGNED),
    bath_3qtr_count       = CAST(NULLIF(TRIM(@bath_3qtr_count), '') AS SIGNED),
    bath_full_count       = CAST(NULLIF(TRIM(@bath_full_count), '') AS SIGNED),
    yr_built              = CAST(NULLIF(TRIM(@yr_built), '') AS SIGNED),
    yr_renovated          = CAST(NULLIF(TRIM(@yr_renovated), '') AS SIGNED);

TRUNCATE TABLE parcel_addresses;

LOAD DATA LOCAL INFILE 'data/parcel_address_area_clean.csv'
INTO TABLE parcel_addresses
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
ESCAPED BY ''
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(
    @object_id,
    @major,
    @minor,
    @pin,
    @comments,
    @site_type,
    @addr_hn,
    @addr_pd,
    @addr_pt,
    @addr_sn,
    @addr_st,
    @addr_sd,
    @addr_num,
    @addr_full,
    @full_name,
    @zip5,
    @plus4,
    @cty_name,
    @postal_cty_name,
    @lat,
    @lon,
    @point_x,
    @point_y,
    @county,
    @kroll,
    @kctp_city,
    @kctp_state,
    @plss,
    @prop_name,
    @plat_name,
    @plat_lot,
    @plat_block,
    @lot_sqft,
    @levy_code,
    @levy_juris,
    @new_constr,
    @taxval_rsn,
    @appr_lnd_val,
    @appr_impr,
    @tax_lnd_val,
    @tax_impr,
    @accnt_num,
    @kctp_attn,
    @kctp_addr,
    @kctp_ctyst,
    @kctp_zip,
    @kctp_taxyr,
    @unit_num,
    @bldg_num,
    @condo_situs,
    @qts,
    @sec,
    @twp,
    @rng,
    @primary_addr,
    @annexing_city,
    @paa_unique_name,
    @prop_type,
    @alias1,
    @alias2,
    @kca_zoning,
    @kca_acres,
    @legal_desc,
    @preuse_code,
    @preuse_desc,
    @site_id,
    @state_abbr,
    @shape_area,
    @shape_length
)
SET
    major        = NULLIF(TRIM(@major), ''),
    minor        = NULLIF(TRIM(@minor), ''),
    site_type    = NULLIF(TRIM(@site_type), ''),
    addr_full    = NULLIF(TRIM(@addr_full), ''),
    zip5         = NULLIF(TRIM(@zip5), ''),
    cty_name     = NULLIF(TRIM(@cty_name), ''),
    lat          = CAST(NULLIF(TRIM(@lat), '') AS DECIMAL(16,13)),
    lon          = CAST(NULLIF(TRIM(@lon), '') AS DECIMAL(16,13)),
    lot_sqft     = CAST(NULLIF(TRIM(@lot_sqft), '') AS SIGNED),
    prop_type    = NULLIF(TRIM(@prop_type), ''),
    preuse_code  = NULLIF(TRIM(@preuse_code), '');

TRUNCATE TABLE extra_parcels;

LOAD DATA LOCAL INFILE 'C:/Users/Darius/Documents/Data_Projects/King_County_Homes_Analysis/data/EXTR_Parcel.csv'
INTO TABLE extra_parcels
CHARACTER SET latin1
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
ESCAPED BY ''
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(
    @major,
    @minor,
    @prop_name,
    @plat_name,
    @plat_lot,
    @plat_block,
    @plss_range,
    @township,
    @section,
    @quarter_section,
    @prop_type,
    @area_value,
    @sub_area,
    @spec_area,
    @spec_sub_area,
    @district_name,
    @levy_code,
    @current_zoning,
    @hbu_as_if_vacant,
    @hbu_as_improved,
    @present_use,
    @sqft_lot,
    @water_system,
    @sewer_system,
    @access,
    @topography,
    @street_surface,
    @restrictive_sz_shape,
    @inadequate_parking,
    @pcnt_unusable,
    @unbuildable,
    @mt_rainier,
    @olympics,
    @cascades,
    @territorial,
    @seattle_skyline,
    @puget_sound,
    @lake_washington,
    @lake_sammamish,
    @small_lake_river_creek,
    @other_view,
    @wfnt_location,
    @wfnt_footage,
    @wfnt_bank,
    @wfnt_poor_quality,
    @wfnt_restricted_access,
    @wfnt_access_rights,
    @wfnt_proximity_influence,
    @tideland_shoreland,
    @lot_depth_factor,
    @traffic_noise,
    @airport_noise,
    @power_lines,
    @other_nuisances,
    @nbr_bldg_sites,
    @contamination,
    @dnr_lease,
    @adjacent_golf_fairway,
    @adjacent_greenbelt,
    @historic_site,
    @current_use_designation,
    @native_growth_prot_esmt,
    @easements,
    @other_designation,
    @deed_restrictions,
    @development_rights_purch,
    @coal_mine_hazard,
    @critical_drainage,
    @erosion_hazard,
    @landfill_buffer,
    @hundred_yr_flood_plain,
    @seismic_hazard,
    @landslide_hazard,
    @steep_slope_hazard,
    @stream_value,
    @wetland,
    @species_of_concern,
    @sensitive_area_tract,
    @water_problems,
    @transp_concurrency,
    @other_problems
)
SET
    major         = NULLIF(TRIM(@major), ''),
    minor         = NULLIF(TRIM(@minor), ''),
    wfnt_footage  = CAST(NULLIF(TRIM(@wfnt_footage), '') AS SIGNED);