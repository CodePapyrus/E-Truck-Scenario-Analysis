# If ggplot2 is not installed, run install.packages("ggplot2") first
library(ggplot2)

# 1. Prepare the data
df <- data.frame(
  BET_Ratio = rep(c(0, 0.25, 0.5, 0.75, 1.0), 6),
  Emissions = c(
    21.67, 21.67, 21.67, 21.67, 21.67,               # CP Downtown
    42.22, 42.22, 42.22, 42.22, 42.22,               # CP Suburbs
    1083.18, 5855.19, 11471.07, 18313.48, 24066.68, # CDP Downtown
    1210.57, 8736.03, 17246.58, 25788.52, 34791.09, # CDP Suburbs
    1856.18, 1565.36, 1334.51, 986.80, 53.02,       # EP Downtown
    3701.97, 3188.52, 2816.80, 2344.27, 384.68      # EP Suburbs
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

# 2. Create the plot
p <- ggplot(df, aes(x = BET_Ratio, y = Emissions, color = Location)) +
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
    y = "Carbon Emissions (kg)",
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
print(p)

# Save the figure as PDF
ggsave(
  filename = "bet_penetration_carbon_emissions_english.pdf",
  plot = p,
  width = 12,
  height = 4,
  units = "in",
  dpi = 300
)

# Save the figure as PNG
ggsave(
  filename = "bet_penetration_carbon_emissions_english.png",
  plot = p,
  width = 12,
  height = 4,
  units = "in",
  dpi = 300
)
