library(nanoparquet)
library(yaml)
library(dplyr)

# Convert the clean tissue ontology parquet file to a yaml file for use in the package.

ontology <- read_parquet(
  ("inst/extdata/tissue_ontology_annotated_table_clean.parquet")
)

ontology <- ontology |>
  mutate(tissue_id = as.integer(tissue_id), rnum = as.integer(rnum))

tissue_list_object <- list(
  metadata = list(
    table_name = "tissue_ontology_full",
    table_description = "Controlled vocabulary for biological tissues, harmonised with UBERON and BTO. Based on proposed revision to RADB table 16.12.2026. Should not be modified without checking against RADB.",
    table_schema = "vocab",
    last_updated = as.Date("2026/12/16"),
    updated_by = "SAW"
  ),
  vocabulary = ontology
)

write_yaml(
  tissue_list_object,
  "inst/extdata/tissue_ontology_full.yaml",
  column.major = FALSE,
)
