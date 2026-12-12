library(ggplot2)

options(scipen = 999)  # Disable scientific notation

# Prepare the data
df_time <- data.frame(
  TimeWindow = factor(
    rep(
      c(
        "300 min\n(Tight)",
        "800 min\n(Baseline)",
        "2000 min\n(Relaxed)"
      ),
      each = 2
    ),
    levels = c(
      "300 min\n(Tight)",
      "800 min\n(Baseline)",
      "2000 min\n(Relaxed)"
    )
  ),
  Location = factor(
    rep(c("Downtown", "Suburbs"), 3),
    levels = c("Downtown", "Suburbs")
  ),
  Cost = c(
    1119007.71, 1529508.03,  # 300 min
    436006.77, 604507.10,    # 800 min
    178005.87, 248006.21     # 2000 min
  )
)

# Create the plot
p_time <- ggplot(df_time, aes(x = TimeWindow, y = Cost, fill = Location)) +
  geom_bar(stat = "identity", position = "dodge", width = 0.6) +
  scale_fill_manual(
    values = c(
      "Downtown" = "#1F77B4",
      "Suburbs" = "#87CEEB"
    )
  ) +
  scale_y_continuous(labels = scales::comma) +
  labs(
    title = "Impact of Time Window Stringency on Transportation Cost",
    x = "Delivery Time Window",
    y = "Total Cost (Yuan)",
    fill = "Location"
  ) +
  theme_minimal() +
  theme(
    panel.grid.minor = element_blank(),
    panel.grid.major.x = element_blank(),
    legend.position = "bottom",
    plot.title = element_text(hjust = 0.5, face = "bold", size = 12),
    axis.text = element_text(size = 10),
    axis.title = element_text(size = 11)
  )

# Display the figure
print(p_time)

# Save the figure as PDF
ggsave(
  filename = "time_window_stringency_transportation_cost_english.pdf",
  plot = p_time,
  width = 8,
  height = 5,
  units = "in",
  dpi = 300
)

# Save the figure as PNG
ggsave(
  filename = "time_window_stringency_transportation_cost_english.png",
  plot = p_time,
  width = 8,
  height = 5,
  units = "in",
  dpi = 300
)
