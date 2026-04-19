#' Prepare paradata for analysis
#'
#' @description
#' Create a data frame of active events with their duration.
#'
#' @param dir Character. Directory where `paradata.tab` can be found.
#' @param names_computed_variables Character vector. Names of
#' computed variables.
#'
#' @return Data table of active events with their duration.
#'
#' @importFrom fs dir_ls
#' @importFrom susopara read_paradata parse_paradata
prepare_paradata <- function(
  dir,
  names_computed_variables
) {

  # construct path to file 
  paradata_path  <- fs::dir_ls(path = dir, glob = "*.tab", type = "file")

  # read paradata
  paradata_df <- susopara::read_paradata(file = paradata_path)

  # parse raw contents by:
  # splitting parameters column into its components piecs
  # keeping only the active events
  paradata_active_events_df <- susopara::parse_paradata(dt = paradata_df)

  # keep the active events only
  active_events <- keep_active_events(
    paradata_df = paradata_active_events_df,
    names_computed_variables = names_computed_variables
  )

  # compute time between active events
  event_durations <- compute_time_btw_events(events_df = active_events)

  return(event_durations)

}

keep_active_events <- function(paradata_df, names_computed_variables) {

  paradata_durations <- paradata_df |>
    # remove "passive" events of variables being computed
    tidytable::filter(!.data$variable %in% .env$names_computed_variables) |>
    # remove passive events currently not removed by `susopara`
    tidytable::filter(
      !.data$event %in%
      c("InterviewCreated", "InterviewModeChanged", "InterviewerAssigned")
    )

  return(paradata_durations)

}

compute_time_btw_events <- function(events_df) {

  event_duration_df <- events_df |>
    susopara::calc_time_btw_active_events() |>
    # # select completed interviews
    # tidytable::filter(
    #   interview__id %in% completed_interview_ids
    # ) |>
    # remove extreme durations
    tidytable::filter(
      # less than 99th percentile of duration
      (.data$elapsed_min < stats::quantile(
        x = .data$elapsed_min,
        probs = 0.99,
        na.rm = TRUE)
      ) &
      # non-negative
      (.data$elapsed_min > 0)
    )

  return(event_duration_df)

}

#' Add section information to the event duration data
#'
#' @description
#' Join section data to event duration data to permit section-level
#' reporting of interview duration.
#'
#' @param event_duration_df Data frame of evetns
#' @param variables_by_section_df Data frame of variables and their sections
#'
#' @return Data frame of event duration data with sections
#'
#' @importFrom tidytable left_join filter
add_sections_to_events <- function(
  event_duration_df,
  variables_by_section_df
) {

  events_w_sections_df <- event_duration_df |>
    tidytable::left_join(variables_by_section_df, by = "variable") |>
    tidytable::filter(!is.na(.data$section))

  return(events_w_sections_df)

}
