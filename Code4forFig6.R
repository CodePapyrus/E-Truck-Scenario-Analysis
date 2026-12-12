library(ggplot2)
library(patchwork)  # For combining plots
options(scipen = 999)  # Disable scientific notation

# Data for Figure 6a (with constraints)
df_a <- data.frame(
  Capacity = factor(
    rep(c("2.5t", "6t", "12t"), each = 2),
    levels = c("2.5t", "6t", "12t")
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

# Data for Figure 6b (without constraints)
df_b <- data.frame(
  Capacity = factor(
    rep(c("2.5t", "6t", "12t"), each = 2),
    levels = c("2.5t", "6t", "12t")
  ),
  Location = factor(
    rep(c("Downtown", "Suburbs"), 3),
    levels = c("Downtown", "Suburbs")
  ),
  Cost = c(
    167005.81, 231006.14,
    70504.95, 98505.28,
    36504.29, 50004.61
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

# Figure 6a
p_a <- ggplot(df_a, aes(x = Capacity, y = Cost, fill = Location)) +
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
    x = "Vehicle Capacity",
    y = "Total Cost (Yuan)",
    fill = "Location"
  ) +
  my_theme

# Figure 6b
p_b <- ggplot(df_b, aes(x = Capacity, y = Cost, fill = Location)) +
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
    x = "Vehicle Capacity",
    y = "Total Cost (Yuan)",
    fill = "Location"
  ) +
  my_theme

# Combine plots
final_plot <- p_a + p_b

# Display the plot
print(final_plot)

# Save the figure as PDF
ggsave(
  filename = "figure_6_vehicle_capacity_cost_english.pdf",
  plot = final_plot,
  width = 12,
  height = 5,
  units = "in",
  dpi = 300
)

# Save the figure as PNG
ggsave(
  filename = "figure_6_vehicle_capacity_cost_english.png",
  plot = final_plot,
  width = 12,
  height = 5,
  units = "in",
  dpi = 300
)
