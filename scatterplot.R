library(tidyverse)

nfl_data <- read_csv("https://raw.githubusercontent.com/Nick-Weimer/stat184-nfl-attendance-analysis/3a21f3dd31a474aa4f3bcb5b2376ffb82444f0bb/data/clean/nfl_clean.csv")

correlation <- cor(nfl_data$win_loss_perc, nfl_data$home_attendance, method = "pearson")
cor_label <- paste0("r = ", round(correlation, 3))

ggplot(nfl_data, aes(x = win_loss_perc, y = home_attendance)) +
  geom_point() +
  geom_smooth(method = "lm") +
  annotate(
    "label",
    x = -Inf,
    y = Inf,
    label = cor_label,
    hjust = -0.1,
    vjust = 1.5,
    size = 5
  ) +
  scale_x_continuous(labels = scales::label_percent()) +
  scale_y_continuous(labels = scales::label_comma()) +
  labs(title = "Winning Percentage vs. Home Attendance (2003-2019)",
       x = "Winning Percentage",
       y = "Total Home Attendance") +
  theme_minimal()


cor(nfl_data$win_loss_perc, nfl_data$home_attendance)


cor.test(nfl_data$win_loss_perc, nfl_data$home_attendance)


model <- lm(home_attendance ~ win_loss_perc, data = nfl_data)
summary(model)
