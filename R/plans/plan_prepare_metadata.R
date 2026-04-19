targets_prepare_metadata <- list(
  # ============================================================================
  # Round 0
  # ============================================================================
  targets::tar_target(
    name = r0_metadata,
    command = prepare_metadata(dir = dirs$meta$r0)
  ),
  targets::tar_target(
    name = r0_computed_variable_names,
    command = get_computed_variable_names(r0_metadata)
  ),
  targets::tar_target(
    name = r0_variables_by_section,
    command = create_questions_by_section(qnr_df = r0_metadata)
  ),
  targets::tar_target(
    name = r0_distinct_sections_df,
    command = create_distinct_sections_df(r0_variables_by_section)
  ),
  # ============================================================================
  # Round 1
  # ============================================================================
  # note: assume designs 1 and 2 have functionally identical metadata
  targets::tar_target(
    name = r1_metadata,
    command = prepare_metadata(dir = dirs$meta$r1)
  ),
  targets::tar_target(
    name = r1_computed_variable_names,
    command = get_computed_variable_names(r1_metadata)
  ),
  targets::tar_target(
    name = r1_variables_by_section,
    command = create_questions_by_section(qnr_df = r1_metadata)
  ),
  targets::tar_target(
    name = r1_distinct_sections_df,
    command = create_distinct_sections_df(r1_variables_by_section)
  )
)
