# Italian Commuting Flows

Where do the residents of an Italian province go to work, and where do its workers come from?
This project uses base R and the 2021 Istat commuting matrix to answer both questions for **any
of the 107 Italian provinces**. The province of **Alessandria (code 006)** is used as an example.

## Questions

1. In which other provinces do the residents of the chosen province work?
2. In which other provinces do the people who work there live?
3. Does the province send out more commuters than it receives?

## Contents

| Path | Content |
|---|---|
| `R/01_commuting_flows.R` | Settings, analysis and output |
| `R/functions.R` | Functions that work for any province |
| `data/raw/` | Original data |
| `data/DATA_SOURCES.txt` | Origin, links and variables |
| `output/alessandria_summary.csv` | Total commuters within, out of and into the province |
| `output/alessandria_outgoing_commuters.csv` | Top 20 provinces of work |
| `output/alessandria_incoming_commuters.csv` | Top 20 provinces of residence |

## Example: Alessandria

- 15,511 residents work in another province, mainly Genova (21.9%), Pavia (19.5%) and Asti (18.1%).
- 13,357 workers live in another province, mainly Pavia (29.9%), Asti (23.5%) and Genova (14.9%).
- The province therefore sends out 2,154 more commuters than it receives.

## Use it for another province

The commuting matrix already covers the whole country, so no other download is needed.

1. Find the code in the column `Codice Provincia (storico)` of `data/raw/provinces.csv`. For Sardinia, use the 2021 codes: `090` Sassari, `091` Nuoro, `092` Cagliari, `095` Oristano, `111` Sud Sardegna.
2. Change `province_code` at the top of `R/01_commuting_flows.R`, for example `"015"` for Milano.
3. Run from the repository root (R 4.0 or later, no packages required):

```r
source("R/01_commuting_flows.R")
```

The output files take the name of the chosen province.

## Method

- Flows between municipalities are added up by province of residence and province of work.
- Commuters who live and work in the same province are excluded from the rankings and shown in the summary.
- Percentages refer to all commuters leaving or entering the province, not only to the provinces listed.

## Limitations

- The data refer to 31 December 2021 and to people who travel to work at least three days a week. They do not cover travel for study.
- Flows are Istat estimates, so very small numbers should be read with caution.
- Provinces follow the 2021 boundaries. The new Sardinian provinces are not available.

## Source

Istat, *Matrice di pendolarismo per lavoro*, permanent census 2021. See `data/DATA_SOURCES.txt`.
