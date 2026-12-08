# NFL Attendance vs. Team Winning Percentage
### STAT 184 | Fall 2026

## Group Members
- Dylan Bonasera
- Elijah Grandas
- Nick Mannone
- Nick Weimer

## Project Overview
This project investigates the relationship between NFL team winning percentages and home-game attendance as well as QB rating. Our goal is to determine whether more successful NFL teams consistently attract higher attendance, whether QB rating attracts higher attendance, and if there is a statistically significant correlation between team performance and fan attendance.

## Research Question
Is there a significant correlation between NFL teams' winning percentages and their home-game attendance rates?

Is there a significant correlation between players' quarterback ratings and their respective teams' home-game attendance rates?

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
4. Calculate season-level home attendance metrics and summarize winning percentages and QB ratings.
5. Explore the relationship through tables, graphics, and statistical inference.

## Planned Visualizations
- Distribution of home-game attendance rates (Histogram).
- Scatterplot of team winning percentage versus attendance, with a fitted regression line.
- Distribution of QB rating (Histogram).

## Statistical Analysis
Null hypothesis (H0): There is no linear correlation between either team winning percentage or quarterback rating and home attendance (rho = 0).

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
