library(ggplot2)

# Prevent R from displaying axis labels in scientific notation
options(scipen = 999)

# Prepare the original data
df_outsource <- data.frame(
  Ratio = rep(seq(0, 100, by = 10), 2),
  Cost = c(
    436006.77, 462106.67, 488206.55, 514606.41, 540706.26,
    566806.08, 592905.86, 619005.57, 645405.16, 671504.47,
    697600,                                                  # Downtown
    604507.10, 640806.99, 677106.87, 713406.74, 749706.59,
    786006.40, 822006.18, 858305.89, 894605.49, 930904.80,
    967200                                                   # Suburbs
  ),
  Location = factor(
    rep(c("Downtown", "Suburbs"), each = 11),
    levels = c("Downtown", "Suburbs")
  )
)

# Create the line chart
p_outsource <- ggplot(df_outsource, aes(x = Ratio, y = Cost, color = Location)) +
  geom_line(linewidth = 1.2) +
  geom_point(size = 2.5) +
  scale_color_manual(
    values = c(
      "Downtown" = "#1F77B4",
      "Suburbs" = "#87CEEB"
    )
  ) +
  scale_x_continuous(breaks = seq(0, 100, by = 10)) +
  scale_y_continuous(labels = scales::comma) +
  labs(
    x = "Outsourcing Ratio (%)",
    y = "Transportation Cost (Yuan)",
    color = "Location"
  ) +
  theme_minimal() +
  theme(
    panel.grid.minor = element_blank(),
    panel.grid.major.x = element_blank(),
    legend.position = "bottom",
    axis.text = element_text(size = 10),
    axis.title = element_text(size = 11)
  )

# Display the plot
print(p_outsource)

# Save the figure as PDF
ggsave(
  filename = "outsourcing_ratio_transportation_cost_english.pdf",
  plot = p_outsource,
  width = 8,
  height = 5,
  units = "in",
  dpi = 300
)

# Save the figure as PNG
ggsave(
  filename = "outsourcing_ratio_transportation_cost_english.png",
  plot = p_outsource,
  width = 8,
  height = 5,
  units = "in",
  dpi = 300
)
