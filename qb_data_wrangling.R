library(tidyverse)
library(rvest)

# Import quarterback data
qb_2019 <- read_html("https://www.espn.com/nfl/qbr/_/season/2019") %>% html_table()
qb_2020 <- read_html("https://www.espn.com/nfl/qbr/_/season/2020") %>% html_table()
qb_2021 <- read_html("https://www.espn.com/nfl/qbr/_/season/2021") %>% html_table()
qb_2022 <- read_html("https://www.espn.com/nfl/qbr/_/season/2022") %>% html_table()
qb_2023 <- read_html("https://www.espn.com/nfl/qbr/_/season/2023") %>% html_table()

# Import attendance data
attendance_2019 <- read_html("https://www.espn.com/nfl/attendance/_/year/2019") %>% html_table()
attendance_2020 <- read_html("https://www.espn.com/nfl/attendance/_/year/2020") %>% html_table()
attendance_2021 <- read_html("https://www.espn.com/nfl/attendance/_/year/2021") %>% html_table()
attendance_2022 <- read_html("https://www.espn.com/nfl/attendance/_/year/2022") %>% html_table()
attendance_2023 <- read_html("https://www.espn.com/nfl/attendance/_/year/2023") %>% html_table()

# Combine quarterback names and statistics
qb_data <- bind_rows(
  mutate(bind_cols(qb_2019[[1]], qb_2019[[2]]), year = 2019),
  mutate(bind_cols(qb_2020[[1]], qb_2020[[2]]), year = 2020),
  mutate(bind_cols(qb_2021[[1]], qb_2021[[2]]), year = 2021),
  mutate(bind_cols(qb_2022[[1]], qb_2022[[2]]), year = 2022),
  mutate(bind_cols(qb_2023[[1]], qb_2023[[2]]), year = 2023)
)

# Clean quarterback data
qb_clean <- qb_data %>%
  select(year, Name, QBR) %>%
  rename(quarterback = Name, qbr = QBR) %>%
  mutate(qbr = as.numeric(qbr),
         team = str_extract(str_trim(quarterback), "[A-Z]{2,3}$"),
         quarterback = str_remove(str_trim(quarterback), "[A-Z]{2,3}$")) %>%
  distinct()

View(qb_clean)

unique(qb_clean$team)

# Combine attendance data
attendance_data <- bind_rows(
  mutate(attendance_2019[[1]], year = 2019),
  mutate(attendance_2020[[1]], year = 2020),
  mutate(attendance_2021[[1]], year = 2021),
  mutate(attendance_2022[[1]], year = 2022),
  mutate(attendance_2023[[1]], year = 2023)
)

# Clean attendance data
attendance_clean <- attendance_data %>%
  filter(str_detect(X1, "^[0-9]+$")) %>%
  select(year, X2, X3, X4, X5) %>%
  rename(team = X2,
         home_games = X3,
         total_attendance = X4,
         average_attendance = X5) %>%
  mutate(home_games = parse_number(home_games),
         total_attendance = parse_number(total_attendance),
         average_attendance = parse_number(average_attendance)) %>%
  distinct()

View(attendance_clean)

count(attendance_clean, year)

# View cleaned datasets
View(qb_clean)
View(attendance_clean)

# Check for missing values
colSums(is.na(qb_clean))
colSums(is.na(attendance_clean))

# Save cleaned datasets locally
write_csv(qb_clean, "qb_clean.csv")
write_csv(attendance_clean, "attendance_clean.csv")

head(qb_clean)
head(attendance_clean)

nrow(qb_clean)
nrow(attendance_clean)

qb_clean <- qb_clean %>%
  mutate(team = str_extract(quarterback, "[A-Z]{2,3}$"),
         quarterback = str_remove(quarterback, "[A-Z]{2,3}$"))

View(qb_clean)

# Check observations per year
count(qb_clean, year)
count(attendance_clean, year)

# Check team names
unique(qb_clean$team)
unique(attendance_clean$team)

# Clean quarterback data and extract teams
qb_clean <- qb_data %>%
  select(year, Name, QBR) %>%
  rename(quarterback = Name, qbr = QBR) %>%
  mutate(qbr = as.numeric(qbr),
         team = str_extract(str_trim(quarterback), "[A-Z]{2,3}$"),
         quarterback = str_remove(str_trim(quarterback), "[A-Z]{2,3}$")) %>%
  distinct()

# Standardize team names
qb_clean <- qb_clean %>%
  mutate(team = recode(team,
                       "SEA" = "Seattle",
                       "KC" = "Kansas City",
                       "HOU" = "Houston",
                       "TEN" = "Tennessee",
                       "MIN" = "Minnesota",
                       "GB" = "Green Bay",
                       "NO" = "New Orleans",
                       "SF" = "San Francisco",
                       "BUF" = "Buffalo",
                       "NE" = "New England",
                       "BAL" = "Baltimore",
                       "PHI" = "Philadelphia",
                       "IND" = "Indianapolis",
                       "TB" = "Tampa Bay",
                       "CLE" = "Cleveland",
                       "PIT" = "Pittsburgh",
                       "WSH" = "Washington",
                       "CHI" = "Chicago",
                       "CIN" = "Cincinnati",
                       "LV" = "Las Vegas",
                       "DAL" = "Dallas",
                       "ARI" = "Arizona",
                       "NYG" = "NY Giants",
                       "JAX" = "Jacksonville",
                       "MIA" = "Miami",
                       "DET" = "Detroit"
  ))

# Merge quarterback and attendance data
nfl_qb_clean <- left_join(qb_clean, attendance_clean,
                          by = c("team", "year"))

# View merged data
View(nfl_qb_clean)

# Check unmatched observations
nfl_qb_clean %>%
  filter(is.na(average_attendance))

# Check how many observations matched
sum(!is.na(nfl_qb_clean$average_attendance))

# Remove observations with missing values
nfl_qb_final <- nfl_qb_clean %>%
  drop_na(qbr, average_attendance) %>%
  distinct()

# Select necessary columns
nfl_qb_final <- nfl_qb_final %>%
  select(year, quarterback, team, qbr, average_attendance)

# Sort data by year
nfl_qb_final <- arrange(nfl_qb_final, year)

# Check final dataset
View(nfl_qb_final)
nrow(nfl_qb_final)
colSums(is.na(nfl_qb_final))

# Export cleaned data locally
write_csv(nfl_qb_final, "nfl_qb_final.csv")
