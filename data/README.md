# Data

## countries.csv

One row per country: the 194 countries that are Parties to the UNFCCC and have a World Bank income class.

| Column | Meaning |
|---|---|
| country | name as used by the World Bank |
| iso3 | three-letter country code |
| group | income class as a number: 1 = high, 2 = upper middle, 3 = lower middle, 4 = low |
| class | income class in words |
| population | total population 2025 |

Sources: population from the World Bank (indicator SP.POP.TOTL, year 2025). Income classes from the World Bank Country and Lending Groups (July 2026).

Left out: the 22 high-income territories on the World Bank list that are not Parties (such as Hong Kong, Puerto Rico, Greenland), Taiwan and Kosovo. Three Parties have no World Bank class and are not in the file: Cook Islands, Niue, Holy See.

Check: the populations of the upper middle, lower middle and low income countries add up exactly to the World Bank totals for these classes. For high income, the countries plus the territories are 23.3 million below the World Bank total; that gap is Taiwan, for which the World Bank gives no separate figure.
