# King County Homes Analysis

## Overview

This project analyzes King County housing data to identify areas that may be worth further review for luxury home redevelopment.

The analysis is based on the idea that a home builder may be interested in expensive or appreciating ZIP codes where some homes are still relatively small compared with the surrounding housing stock. When those smaller homes are also located on lots larger than the ZIP code average, they may be useful candidates for deeper parcel research.

This project is not intended to prove that any specific property would be profitable to redevelop. Instead, it is a screening tool meant to narrow a large housing market into a more focused set of areas and properties for further investigation.

## Dashboard

The Tableau dashboard can be viewed here:

[Tableau Public Dashboard](https://public.tableau.com/app/profile/darius.burt/viz/Smallhomesonlarger-than-averagelotsinappreciatingKingCountyZIPcodes/Dashboard1)

<img width="900" alt="Screenshot 2026-06-21 104139" src="https://github.com/user-attachments/assets/a668e36e-b223-4397-b8a6-3347ac64af0b" />

The ZIP areas are shaded by price growth, while the red points show homes that are small compared with the ZIP code average and located on lots larger than the ZIP code average.

## Business Question

Where should a luxury home builder focus initial redevelopment research in King County?

The intended stakeholder is a residential home builder, real estate developer, or market analyst looking for areas where luxury redevelopment may be worth further review.

## Data Sources

This project uses public property and sales data from King County.

[King County Assessor Data Download](https://info.kingcounty.gov/assessor/datadownload/default.aspx)

[King County GIS Open Data, Parcel Address Area](https://gis-kingcounty.opendata.arcgis.com/datasets/203f285e0db44975abc96940345f1454_0/explore)

## Tools Used

I used MySQL to clean, filter, and aggregate the data. Tableau was used to build the interactive map dashboard.

## Data Preparation

I loaded the data into tables, then created two analysis datasets with the fields needed for the project.

The first dataset contains qualifying home sales. I filtered the data to focus on arms length single family residential sales with one building on the parcel and one living unit in the building. This dataset was used to compare ZIP codes by average sale price, sales volume, and price growth over time.

The second dataset contains eligible single family homes, regardless of whether they sold during the sales period. This dataset was used to compare individual homes with the average home size and lot size in their ZIP code.

This setup separated the project into two parts. The sales data shows which ZIP codes have stronger price trends, while the property data shows which homes may be small compared with nearby housing stock.

## Methodology

The analysis combines ZIP code market trends with property redevelopment indicators.

At the ZIP code level, I compared recent home sales with an earlier sales period to measure price growth and changes in sales volume. I also included the share of newer homes in each ZIP code to provide context on how much newer construction already exists in the area.

At the property level, I compared each home’s living area and lot size with the average values for its ZIP code. A smaller home on a larger lot may be more relevant to a builder than a small home on a small lot, especially if it is located in a ZIP code where sale prices have been increasing.

The Tableau dashboard combines these two views. ZIP codes are shaded based on price growth, while individual homes are shown as points on the map. The filters allow the user to adjust how strict the screening criteria should be.

## Key Metrics

Price growth ratio compares the average sale price in a ZIP code from 2022 to 2026 with the average sale price from 2017 to 2021.

Sales volume change compares recent sales activity with sales activity from the earlier period.

Newer home share measures the percentage of eligible homes in a ZIP code that were built after 2010.

Home size versus ZIP average compares a home’s living area with the average living area in the same ZIP code.

Lot size versus ZIP average compares a property’s lot size with the average lot size in the same ZIP code.

## Dashboard Design

The dashboard is designed to show market context and individual property candidates in the same view.

The shaded ZIP areas show where prices have increased over time. The red points show homes that may be worth further review based on their home size and lot size ratios.

Hovering over a ZIP code shows market information such as price growth, sales activity, and newer home share. Hovering over a property shows details such as address, square footage, lot size, year built, and how the home and lot compare with the ZIP code averages.

The goal of the dashboard is to make it easier to see where appreciating markets overlap with smaller homes on relatively larger lots.

## Takeaways and Limitations

The main value of this project is that it combines market trends with property screening. Looking only at price growth can show which ZIP codes have become more expensive, but it does not show whether there are individual homes that may be relevant for redevelopment. Looking only at small homes can identify possible underbuilt properties, but it does not show whether those homes are located in markets with stronger buyer demand. The dashboard is most useful when both parts are considered together.

The map helps narrow the search by showing where appreciating ZIP codes overlap with homes that are small compared with the ZIP code average and located on larger lots. This is useful as an early screening method because it gives a home builder a smaller set of areas and properties to investigate further.

The biggest limitation is that the property comparisons are based on ZIP code averages. ZIP codes can contain multiple submarkets, and housing patterns can vary a lot within the same ZIP code. Because of that, a home that appears small compared with the ZIP code average may still be normal for its immediate neighborhood. Large clusters of “underbuilt” homes should also be interpreted carefully, because a cluster may simply reflect an older or lower density part of the ZIP code rather than a group of individually unusual redevelopment candidates.

A more precise version of the analysis would compare each home with nearby homes instead of the full ZIP code. For example, each property could be compared with the closest 50 homes, or with homes within a defined radius. That would make it easier to identify homes that are truly small relative to their immediate surroundings rather than just small relative to the broader ZIP code average.

The analysis also does not estimate redevelopment profit. It does not include zoning restrictions, permitting requirements, construction costs, demolition costs, financing costs, ownership status, environmental constraints, land value versus structure value, or actual property availability. These factors would be necessary before making any real investment decision.

Because of these limitations, the dashboard should be interpreted as a first pass screening tool. It can help identify areas where market strength and potentially underbuilt housing stock appear to overlap, but it should not be used as a final recommendation to buy or redevelop any specific property.

