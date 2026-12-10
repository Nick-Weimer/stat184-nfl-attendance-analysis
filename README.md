# NFL Attendance vs. Team Winning Percentage
### STAT 184 | Fall 2026

## Group Members
- Dylan Bonasera
- Elijah Grandas
- Nick Mannone
- Nick Weimer

## Project Overview
This project investigates the relationship between NFL team winning percentages and home-game attendance as well as defensive performance. Our goal is to determine whether more successful NFL teams consistently attract higher attendance and if there is a statistically significant correlation between fan attendance and team performance.

## Research Question
Is there a significant correlation between NFL teams' winning percentages and their home-game attendance rates?

Is there a relationship between NFL game attendance and defensive performance via sacks recorded from 2019 to 2023?

## Datasets
1. NFL Stadium Attendance Dataset
   - Source: https://www.kaggle.com/datasets/sujaykapadnis/nfl-stadium-attendance-dataset
   - Years: 2000–2019
   - Includes: NFL attendance by team, season, and week.
   - License: Listed as "other" on Kaggle
2. ESPN NFL Stadium Attendance Dataset
   - Sources:
   - https://www.espn.com/nfl/attendance/_/year/2019
   - https://www.espn.com/nfl/attendance/_/year/2020
   - https://www.espn.com/nfl/attendance/_/year/2021
   - https://www.espn.com/nfl/attendance/_/year/2022
   - https://www.espn.com/nfl/attendance/_/year/2023
   - Years: 2019-2023
   - Includes: Average NFL attendance by team
   - License: Proprietary — Disney Terms of Use
3. NFL Team Defensive Sack Dataset 
- Sources:
- [2019 Defensive Sacks](https://www.nfl.com/stats/team-stats/defense/passing/2019/reg/all)
- [2020 Defensive Sacks](https://www.nfl.com/stats/team-stats/defense/passing/2020/reg/all)
- [2021 Defensive Sacks](https://www.nfl.com/stats/team-stats/defense/passing/2021/reg/all)
- [2022 Defensive Sacks](https://www.nfl.com/stats/team-stats/defense/passing/2022/reg/all)
- [2023 Defensive Sacks](https://www.nfl.com/stats/team-stats/defense/passing/2023/reg/all)
- Years: 2019-2023
- Includes: Every teams defensive sack statistics
- License: 	Proprietary NFL.com
4. NFL Team Data 2003–2023
- Source: https://www.kaggle.com/datasets/nickcantalupa/nfl-team-data-2003-2023
- Years: 2003–2023
- Includes team-level performance statistics and winning percentages.
- License: Public Domain

The overlapping period is 2003–2019 for the first wrangled dataset and 2003-2023 for the second wrangled dataset.

## Project Plan
1. Import all datasets into R.
2. Clean and standardize team names, seasons, and relevant variables.
3. Join the datasets by team and season for our first cleaned dataset.
4. Calculate season-level home attendance metrics and summarize winning percentages and defensive performance.
5. Explore the relationship through tables, graphics, and statistical inference.

## Planned Visualizations
- Distribution of home-game attendance rates (Histogram).
- Scatterplot of team winning percentage versus attendance, with a fitted regression line.
- Distribution of sacks recorded (Bar-graph).

## Statistical Analysis
Null hypothesis (H0): There is no linear correlation between either team winning percentage or defensive performance and home attendance (rho = 0).

Alternative hypothesis (H1): There is a nonzero linear correlation (rho != 0).

We plan to estimate the Pearson correlation coefficient, conduct a two-sided correlation test, and report a 95% confidence interval.

## How to Reproduce
1. Clone or download this GitHub repository into Posit Cloud or RStudio.
2. Open the `report.qmd` file in the project directory.
3. Install the required R packages, including `tidyverse`, if they are not already installed.
4. Verify that the original NFL datasets are located in `data/raw/` and that the cleaned dataset is available in `data/clean/`.
5. In RStudio, select **Session > Restart R** to clear the current environment.
6. Click **Render** in the Quarto editor to execute the R code and generate the final report.
7. The report includes the data wrangling process, summary statistics, visualizations, and statistical analysis

All project files use relative paths so the report can be reproduced without relying on files outside the repository.

## Repository Files
- **`README.md`** — Provides the project overview, research question, data sources, and instructions for reproducing the analysis.
- **`report.qmd`** — Main Quarto document containing R code for data cleaning, statistical analysis, visualizations, and interpretation of results.
- **`data/raw/`** — Contains the original NFL datasets before any cleaning or modifications.
- **`data/clean/nfl_clean.csv`** — Cleaned dataset combining NFL team winning percentages and home attendance for the 2003–2019 seasons.
- **`report.html`** — Rendered HTML version of the final project report.
- **`ai-log.md`** — Documents the group's use of generative AI, including conversation links, contributors, and explanations of how AI-assisted suggestions were used.
- **`project.Rproj`** — RStudio project configuration file.

## AI Use and Code Sources
Our group used ChatGPT throughout the project to assist with R programming, GitHub connection, and visualization development.

All AI-assisted suggestions were reviewed, tested, and modified as necessary by group members. The final code, analysis, and interpretations remain the responsibility of our group.

A detailed record of our AI conversations is provided below.

**(ai-log.md)**

## Course
STAT 184 – Introduction to R
Pennsylvania State University
Fall 2026
