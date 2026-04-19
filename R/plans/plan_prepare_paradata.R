targets_prepare_paradata <- list(
  # ============================================================================
  # Round 0
  # ============================================================================
  targets::tar_target(
    name = r0_paradata,
    command = prepare_paradata(
      dir = dirs$para$r0,
      names_computed_variables = r0_computed_variable_names
    )
  ),
  targets::tar_target(
    name = r0_paradata_w_sections,
    command = add_sections_to_events(
      event_duration_df = r0_paradata,
      variables_by_section_df = r0_variables_by_section
    )
  ),
  # ============================================================================
  # Round 1
  # ============================================================================
  # Design 1
  targets::tar_target(
    name = r1_d1_paradata,
    command = prepare_paradata(
      dir = dirs$para$r1$d1,
      names_computed_variables = r1_computed_variable_names
    )
  ),
  targets::tar_target(
    name = r1_d1_paradata_w_sections,
    command = add_sections_to_events(
      event_duration_df = r1_d2_paradata,
      variables_by_section_df = r1_variables_by_section
    )
  ),
  # Design 2
  targets::tar_target(
    name = r1_d2_paradata,
    command = prepare_paradata(
      dir = dirs$para$r1$d2,
      names_computed_variables = r1_computed_variable_names
    )
  ),
  targets::tar_target(
    name = r1_d2_paradata_w_sections,
    command = add_sections_to_events(
      event_duration_df = r1_d2_paradata,
      variables_by_section_df = r1_variables_by_section
    )
  )
)
