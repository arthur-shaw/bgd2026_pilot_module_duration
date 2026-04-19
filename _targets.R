# load packages required to define the pipeline:
library(targets)
library(tarchetypes)

# set target options:
targets::tar_option_set(
  # packages needed for the pipeline
  packages = c(
    "here",
    "fs",
    "susometa",
    "susopara",
    "tidytable",
    "data.table",
    "dplyr",
    "quarto"
  )
)

# set paths
data_dir <- here::here("data")
paradata_dir <- fs::path(data_dir, "01_paradata")
metadata_dir <- fs::path(data_dir, "02_metadata")
r_script_dir <- here::here("R")

dirs <- list(
  para = list(
    r0 = fs::path(paradata_dir, "round_0"),
    r1 = list(
      d1 = fs::path(paradata_dir, "round_1", "d1"),
      d2 = fs::path(paradata_dir, "round_1", "d2")
    )
  ),
  meta = list(
    r0 = fs::path(metadata_dir, "round_0"),
    r1 = fs::path(metadata_dir, "round_1")
  ),
  inst = here::here("inst")
)

# run the R scripts in the R/ folder with your custom functions:
paths_plans <- fs::path(r_script_dir, "plans") |>
  fs::dir_ls(type = "file", glob = "*.R")

# TODO: delete interactive shim
# r_script_paths <- here::here("R") |>
#   fs::dir_ls(type = "file", glob = "*.R", recurse = TRUE)
# purrr::walk(.x = r_script_paths, .f = source)

# load R scripts
# ... in the main R directory
targets::tar_source()
# ... in the `plans/` directory containing thematic target lists
targets::tar_source(paths_plans)

# specify the targets, referencing the names of thematic target lists above
list(
  targets_prepare_metadata,
  targets_prepare_paradata,
  targets_compute_stats,
  targets_render_report
)
