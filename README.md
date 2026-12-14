# Renewable Energy Capacity Around the World

An analysis of renewable electricity-generating capacity per person across 240 countries from 2000 to 2024, done in R. Looking at capacity per person instead of total capacity shows how smaller and less developed countries compare with the leaders. This ties to UN Sustainable Development Goal 7.B, which aims to expand sustainable energy in developing countries by 2030.

- **Report:** https://tctant.github.io/renewable-energy-capacity-analysis
- **Interactive app:** https://01a1befd-ead8-12eb-f837-971c9aabedd4.share.connect.posit.cloud/

## Questions

1. How much has renewable capacity per person changed, and has growth sped up or slowed down?
2. Is the gap between the leading and lagging countries growing or shrinking?
3. Which regions grew the most, and which countries go against their region's trend?

## Key findings

- World capacity went from 123.9 to 544.5 watts per person between 2000 and 2024, even as population grew by about 2 billion. Growth sped up over time instead of leveling off.
- Asia had the fastest relative growth, more than tripling from 2014 to 2024. Africa has stayed mostly flat.
- The bottom quarter of countries grew over 250x (0.23 to 52 W), while the top quarter grew about 5x (135 to 659 W). The lower countries are growing faster but are still far behind.
- A few countries have less capacity per person now than in 2000. Paraguay had the biggest drop, because its hydropower stayed the same while its population grew.

## Data

Renewable electricity-generating capacity per person, from [Our World in Data](https://archive.ourworldindata.org/20261102-112946/grapher/renewable-electricity-generating-capacity-per-capita.html), based on IRENA capacity data and UN population estimates.

Cleaning steps:
- split country rows from region totals so nothing is double counted
- removed Montenegro's rows before 2005, when it was still part of Serbia
- set Barbados' 2023 value to 250, since the reported value (958) looks like an error
- kept Saint Pierre and Miquelon's drop to 0 in 2015, since its wind farm really did shut down

## Files

- `analysis.Rmd`: the full analysis
- `index.html`: the knitted report
- `app/app.R`: Shiny app to look at any country's trend, compare it to the world, and see the fitted model
- `data/`: the dataset

## Running it

Packages: `tidyverse`, `plotly`, `countrycode`, `shiny`

Knit `analysis.Rmd` from the project root. To run the app, open `app/app.R` and click Run App.
