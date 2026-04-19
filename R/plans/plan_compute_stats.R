targets_compute_stats <- list(
  # TODO: use purrr to iterate if need to combine data from several different versions
  # ============================================================================
  # Round 0
  # ============================================================================
  targets::tar_target(
    name = r0_duration_by_section,
    command = compute_stats_by_section(
      events_df = r0_paradata_w_sections,
      sections_df = r0_distinct_sections_df
    )
  ),
  # ============================================================================
  # Round 1
  # ============================================================================
  # Design 1
  targets::tar_target(
    name = r1_d1_duration_by_section,
    command = compute_stats_by_section(
      events_df = r1_d1_paradata_w_sections,
      sections_df = r1_distinct_sections_df
    )
  ),
  # Design 2
  targets::tar_target(
    name = r1_d2_duration_by_section,
    command = compute_stats_by_section(
      events_df = r1_d2_paradata_w_sections,
      sections_df = r1_distinct_sections_df
    )
  )
)
