library(ggplot2)
library(patchwork)

color_suburbs <- "#87CEEB"
color_downtown <- "#1F77B4"

# Data preparation
df_a <- data.frame(
  Strategy = rep(c("CDP", "CP", "EP"), each = 2),
  Location = rep(c("Suburbs", "Downtown"), 3),
  Value = c(17246.58, 11471.07, 42.22, 21.67, 2816.80, 1334.51)
)
df_a$Strategy <- factor(df_a$Strategy, levels = c("EP", "CP", "CDP"))

df_b <- data.frame(
  Strategy = rep(c("CDP", "CP", "EP"), each = 2),
  Location = rep(c("Suburbs", "Downtown"), 3),
  Value = c(28717.65, 6446.00, 0, 0, 4151.31, 6964.50)
)
df_b$Strategy <- factor(df_b$Strategy, levels = c("EP", "CP", "CDP"))

df_c <- data.frame(
  Strategy = rep(c("CDP", "CP", "EP"), each = 2),
  Location = rep(c("Suburbs", "Downtown"), 3),
  Value = c(14277.49, 7333.11, 63547.30, 43372.91, 13887.09, 7851.40)
)
df_c$Strategy <- factor(df_c$Strategy, levels = c("EP", "CP", "CDP"))

# Common theme
my_theme <- theme_minimal() +
  theme(
    panel.grid.major.y = element_blank(),
    panel.grid.minor = element_blank(),
    plot.title = element_text(hjust = 0.5, face = "bold", size = 12),
    axis.text = element_text(size = 10),
    axis.title = element_text(size = 10)
  )

# Figure 3a
p_a <- ggplot(df_a, aes(x = Value, y = Strategy)) +
  geom_line(aes(group = Strategy), color = "grey80", linewidth = 1.5) +
  geom_point(aes(color = Location), size = 3.5) +
  scale_color_manual(
    values = c("Suburbs" = color_suburbs, "Downtown" = color_downtown)
  ) +
  labs(title = "(a) Carbon Emission", x = "Emissions", y = "") +
  my_theme +
  theme(legend.position = "none")

# Figure 3b
p_b <- ggplot(df_b, aes(x = Value, y = Strategy)) +
  geom_line(aes(group = Strategy), color = "grey80", linewidth = 1.5) +
  geom_point(aes(color = Location), size = 3.5) +
  scale_color_manual(
    values = c("Suburbs" = color_suburbs, "Downtown" = color_downtown)
  ) +
  labs(title = "(b) Cargo Damage", x = "Damage", y = "") +
  my_theme +
  theme(legend.position = "none")

# Figure 3c
p_c <- ggplot(df_c, aes(x = Value, y = Strategy)) +
  geom_line(aes(group = Strategy), color = "grey80", linewidth = 1.5) +
  geom_point(aes(color = Location), size = 3.5) +
  scale_color_manual(
    values = c("Suburbs" = color_suburbs, "Downtown" = color_downtown)
  ) +
  labs(title = "(c) Total Cost", x = "Cost", y = "") +
  my_theme +
  theme(
    legend.position = "right",
    legend.title = element_blank()
  )

# Combine plots
final_plot <- p_a + p_b + p_c +
  plot_layout(guides = "collect")

# Print plot
print(final_plot)

# Save figure as PDF
ggsave(
  filename = "figure_3_english.pdf",
  plot = final_plot,
  width = 12,
  height = 4,
  units = "in",
  dpi = 300
)

# Save figure as PNG
ggsave(
  filename = "figure_3_english.png",
  plot = final_plot,
  width = 12,
  height = 4,
  units = "in",
  dpi = 300
)
