library(ggplot2)

# Prepare the original data
df <- data.frame(
  BET_Ratio = rep(c(0, 0.25, 0.5, 0.75, 1.0), 4),
  Damage = c(
    # CDP
    694, 3551.5, 6446, 9827.5, 13710,               # CDP Downtown
    655.5, 6788.5, 13209, 18924.5, 25787,           # CDP Suburbs
    # EP
    410, 3659, 6964.5, 9941.5, 13710,               # EP Downtown
    378.5, 6391, 12823, 18657, 25787                # EP Suburbs
  ),
  Strategy = factor(
    rep(c("CDP", "EP"), each = 10),
    levels = c("CDP", "EP")
  ),
  Location = factor(
    rep(rep(c("Downtown", "Suburbs"), each = 5), 2),
    levels = c("Downtown", "Suburbs")
  )
)

# Create the plot
p <- ggplot(df, aes(x = BET_Ratio, y = Damage, color = Location)) +
  geom_line(linewidth = 1.2) +
  geom_point(size = 2.5) +
  facet_wrap(~ Strategy, nrow = 1) +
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
    y = "Cargo Damage",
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
  filename = "bet_penetration_cargo_damage_english.pdf",
  plot = p,
  width = 10,
  height = 4,
  units = "in",
  dpi = 300
)

# Save the figure as PNG
ggsave(
  filename = "bet_penetration_cargo_damage_english.png",
  plot = p,
  width = 10,
  height = 4,
  units = "in",
  dpi = 300
)
