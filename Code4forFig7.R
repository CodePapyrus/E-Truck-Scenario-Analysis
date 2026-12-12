library(ggplot2)
library(patchwork)

options(scipen = 999)  # Disable scientific notation

# Data for Figure 7a (with time-window constraints)
df_a <- data.frame(
  Range = factor(
    rep(c("300 km", "400 km", "500 km"), each = 2),
    levels = c("300 km", "400 km", "500 km")
  ),
  Location = factor(
    rep(c("Downtown", "Suburbs"), 3),
    levels = c("Downtown", "Suburbs")
  ),
  Cost = c(
    436006.77, 604507.10,
    436006.77, 604507.10,
    436006.77, 604507.10
  )
)

# Data for Figure 7b (without time-window constraints)
df_b <- data.frame(
  Range = factor(
    rep(c("300 km", "400 km", "500 km"), each = 2),
    levels = c("300 km", "400 km", "500 km")
  ),
  Location = factor(
    rep(c("Downtown", "Suburbs"), 3),
    levels = c("Downtown", "Suburbs")
  ),
  Cost = c(
    167005.81, 231006.14,
    167005.81, 231006.14,
    167005.81, 231006.14
  )
)

# Common theme
my_theme <- theme_minimal() +
  theme(
    panel.grid.minor = element_blank(),
    panel.grid.major.x = element_blank(),
    legend.position = "bottom",
    axis.text = element_text(size = 10),
    axis.title = element_text(size = 11),
    plot.title = element_text(hjust = 0.5, face = "bold", size = 12)
  )

# Figure 7a
p_a <- ggplot(df_a, aes(x = Range, y = Cost, fill = Location)) +
  geom_bar(stat = "identity", position = "dodge", width = 0.6) +
  scale_fill_manual(
    values = c(
      "Downtown" = "#1F77B4",
      "Suburbs" = "#87CEEB"
    )
  ) +
  scale_y_continuous(labels = scales::comma) +
  labs(
    title = "(a) With Time-Window Constraints",
    x = "BET Driving Range",
    y = "Total Cost (Yuan)",
    fill = "Location"
  ) +
  my_theme

# Figure 7b
p_b <- ggplot(df_b, aes(x = Range, y = Cost, fill = Location)) +
  geom_bar(stat = "identity", position = "dodge", width = 0.6) +
  scale_fill_manual(
    values = c(
      "Downtown" = "#1F77B4",
      "Suburbs" = "#87CEEB"
    )
  ) +
  scale_y_continuous(labels = scales::comma) +
  labs(
    title = "(b) Without Time-Window Constraints",
    x = "BET Driving Range",
    y = "Total Cost (Yuan)",
    fill = "Location"
  ) +
  my_theme

# Combine plots
final_plot <- p_a + p_b

# Display the figure
print(final_plot)

# Save as PDF
ggsave(
  filename = "figure_7_bet_driving_range_cost_english.pdf",
  plot = final_plot,
  width = 12,
  height = 5,
  units = "in",
  dpi = 300
)

# Save as PNG
ggsave(
  filename = "figure_7_bet_driving_range_cost_english.png",
  plot = final_plot,
  width = 12,
  height = 5,
  units = "in",
  dpi = 300
)
