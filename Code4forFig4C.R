library(ggplot2)

# Prepare the data in ggplot format
df_cost <- data.frame(
  BET_Ratio = rep(c(0, 0.25, 0.5, 0.75, 1.0), 6),
  Cost = c(
    # CP
    43372.91, 43372.91, 43372.91, 43372.91, 43372.91, # CP Downtown
    63547.30, 63547.30, 63547.30, 63547.30, 63547.30, # CP Suburbs
    
    # CDP
    1581.11, 4438.61, 7333.11, 10714.61, 14597.11,    # CDP Downtown
    1723.99, 7856.99, 14277.49, 19992.99, 26855.49,   # CDP Suburbs
    
    # EP
    1296.90, 4545.90, 7851.40, 10828.40, 14596.90,    # EP Downtown
    1442.59, 7455.09, 13887.09, 19721.09, 26851.09    # EP Suburbs
  ),
  Strategy = factor(
    rep(c("CP", "CDP", "EP"), each = 10),
    levels = c("CP", "CDP", "EP")
  ),
  Location = factor(
    rep(rep(c("Downtown", "Suburbs"), each = 5), 3),
    levels = c("Downtown", "Suburbs")
  )
)

# Create the plot
p_cost <- ggplot(df_cost, aes(x = BET_Ratio, y = Cost, color = Location)) +
  geom_line(linewidth = 1.2) +
  geom_point(size = 2.5) +
  facet_wrap(~ Strategy, nrow = 1, scales = "free_y") +
  scale_color_manual(
    values = c(
      "Downtown" = "#1F77B4",
      "Suburbs" = "#87CEEB"
    )
  ) +
  scale_x_continuous(
    breaks = c(0, 0.25, 0.5, 0.75, 1),
    labels = c("0%", "25%", "50%", "75%", "100%")
  ) +
  labs(
    x = "BET Penetration Rate",
    y = "Total Cost",
    color = "Location"
  ) +
  theme_minimal() +
  theme(
    strip.text = element_text(size = 12, face = "bold"),
    panel.grid.minor = element_blank(),
    panel.grid.major.x = element_blank(),
    legend.position = "bottom",
    axis.text = element_text(size = 10),
    axis.title = element_text(size = 11)
  )

# Display the plot
print(p_cost)

# Save the figure as PDF
ggsave(
  filename = "bet_penetration_total_cost_english.pdf",
  plot = p_cost,
  width = 12,
  height = 4,
  units = "in",
  dpi = 300
)

# Save the figure as PNG
ggsave(
  filename = "bet_penetration_total_cost_english.png",
  plot = p_cost,
  width = 12,
  height = 4,
  units = "in",
  dpi = 300
)
