# NFL Attendance vs. Team Winning Percentage
### STAT 184 | Fall 2026

## Group Members
- Dylan Bonasera
- Elijah Grandas
- Nick Mannone
- Nick Weimer

## Project Overview
This project investigates the relationship between NFL team winning percentages and home-game attendance. Our goal is to determine whether more successful NFL teams consistently attract higher attendance and whether there is a statistically significant correlation between team performance and fan attendance.

## Research Question
Is there a significant correlation between NFL teams' winning percentages and their home-game attendance rates?

## Datasets
1. NFL Stadium Attendance Dataset
   - Source: https://www.kaggle.com/datasets/sujaykapadnis/nfl-stadium-attendance-dataset
   - Years: 2000–2019
   - Includes: NFL attendance by team, season, and week.
   - License: Listed as "other" on Kaggle
2. ESPN NFL Stadium Attendance Dataset
   - Sources:https://www.espn.com/nfl/attendance/_/year/2019
            https://www.espn.com/nfl/attendance/_/year/2020
            https://www.espn.com/nfl/attendance/_/year/2021
            https://www.espn.com/nfl/attendance/_/year/2022
            https://www.espn.com/nfl/attendance/_/year/2023
   - Years: 2019-2023
   - Includes: Average NFL attendance by team
   - License: Proprietary — Disney Terms of Use
3. NFL Quarterback Rating
   - Sources:https://www.espn.com/nfl/qbr/_/season/2019
            https://www.espn.com/nfl/qbr/_/season/2020
            https://www.espn.com/nfl/qbr/_/season/2021
            https://www.espn.com/nfl/qbr/_/season/2022
            https://www.espn.com/nfl/qbr/_/season/2023
   - Years: 2019-2023
   - Includes: Every quarterback's rating of each season
   - License: 	ESPN proprietary data
4. NFL Team Data 2003–2023
   - Source: https://www.kaggle.com/datasets/nickcantalupa/nfl-team-data-2003-2023
   - Years: 2003–2023
   - Includes team-level performance statistics and winning percentages.
   - License: Public Domain

The overlapping period is 2003–2023.

## Project Plan
1. Import both datasets into R.
2. Clean and standardize team names, seasons, and relevant variables.
3. Join the datasets by team and season.
4. Calculate season-level home attendance metrics and summarize winning percentages.
5. Explore the relationship through tables, graphics, and statistical inference.

## Planned Visualizations
- Distribution of home-game attendance rates.
- Scatterplot of team winning percentage versus attendance, with a fitted regression line.
- Team-by-season heatmaps comparing attendance and winning percentages.

## Statistical Analysis
Null hypothesis (H0): There is no linear correlation between team winning percentage and home attendance (rho = 0).

Alternative hypothesis (H1): There is a nonzero linear correlation (rho != 0).

We plan to estimate the Pearson correlation coefficient, conduct a two-sided correlation test, and report a 95% confidence interval.

## How to Reproduce
1. NOT COMPLETE

## Repository Files
- NOT COMPLETE

## AI Use and Code Sources
- NOT COMPLETE

## Course
STAT 184 – Introduction to R
Pennsylvania State University
Fall 2026
