ours <- ursidae()
ecoregions_merged <- merge(
  ecoregions_species,
  ours,
  by = "species_id",
  all = TRUE,
  no.dups = FALSE
)
ecoregions_merged <- merge(
  ecoregions_merged,
  ecoregions_list,
  by = "ecoregion_id",
  all = TRUE,
  no.dups = FALSE
)
ecoregions_merged <- ecoregions_merged[!is.na(ecoregions_merged$family), ]

my_count <- ecoregions_merged |>
  dplyr::group_by(sci_name) |>
  dplyr::count(ecoregion)

write.csv(my_count, "outputs/tableau_ours.csv")

figure <- ggplot(my_count, aes(x = sci_name, y = my_count)) +
  geom_col(fill = "steelblue") +
  coord_flip() +
  labs(
    x = "",
    y = "",
    title = ""
  ) +
  theme_minimal()


ggsave(
  filename = "figure.png",
  plot = figure,
  width = 8,
  height = 6,
  units = "in",
  dpi = 300
)

