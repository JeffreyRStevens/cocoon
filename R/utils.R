#' @keywords internal
build_string <- function(
  mean_label = NULL,
  mean_value = NULL,
  cis = NULL,
  stat_label,
  stat_value,
  pvalue,
  full
) {
  .case_when(
    full & !is.null(mean_label) & !is.null(mean_value) & !is.null(cis) ~
      paste0(
        mean_label,
        mean_value,
        ", 95% CI [",
        cis[1],
        ", ",
        cis[2],
        "], ",
        stat_label,
        " = ",
        stat_value,
        ", ",
        pvalue
      ),
    full & is.null(mean_label) & is.null(mean_value) & !is.null(cis) ~
      paste0(
        stat_label,
        " = ",
        stat_value,
        ", 95% CI [",
        cis[1],
        ", ",
        cis[2],
        "], ",
        pvalue
      ),
    full & !is.null(mean_label) & !is.null(mean_value) & is.null(cis) ~
      paste0(
        mean_label,
        mean_value,
        ", ",
        stat_label,
        " = ",
        stat_value,
        ", ",
        pvalue
      ),
    !full | (is.null(mean_label) & !is.null(mean_value) & !is.null(cis)) ~
      paste0(stat_label, " = ", stat_value, ", ", pvalue)
  )
}

.standalone_types_check_dot_call <- .Call

#' @keywords internal
check_match <- function(
  x,
  vec,
  ...,
  allow_empty = TRUE,
  allow_na = FALSE,
  allow_null = FALSE,
  arg = rlang::caller_arg(x),
  call = rlang::caller_env()
) {
  if (!missing(x)) {
    if (x %in% vec) {
      return(invisible(NULL))
    }
  }
  if (is.character(vec)) {
    vec <- paste0("\"", vec, "\"")
  }

  rlang::stop_input_type(
    x,
    vec,
    ...,
    allow_na = allow_na,
    allow_null = allow_null,
    arg = arg,
    call = call
  )
}


#' @keywords internal
check_numeric <- function(
  x,
  ...,
  allow_na = TRUE,
  allow_null = FALSE,
  arg = rlang::caller_arg(x),
  call = rlang::caller_env()
) {
  if (!missing(x)) {
    if (is.numeric(x)) {
      if (!allow_na && any(is.na(x))) {
        rlang::abort(
          sprintf("`%s` can't contain NA values.", arg),
          arg = arg,
          call = call
        )
      }

      return(invisible(NULL))
    }

    if (allow_null && rlang::is_null(x)) {
      return(invisible(NULL))
    }
  }

  rlang::stop_input_type(
    x,
    "a numeric vector",
    ...,
    allow_null = allow_null,
    arg = arg,
    call = call
  )
}


#' @keywords internal
check_character <- function(
  x,
  ...,
  allow_na = TRUE,
  allow_null = FALSE,
  arg = rlang::caller_arg(x),
  call = rlang::caller_env()
) {
  if (!missing(x)) {
    if (rlang::is_character(x)) {
      if (!allow_na && any(is.na(x))) {
        rlang::abort(
          sprintf("`%s` can't contain NA values.", arg),
          arg = arg,
          call = call
        )
      }

      return(invisible(NULL))
    }

    if (allow_null && rlang::is_null(x)) {
      return(invisible(NULL))
    }
  }

  rlang::stop_input_type(
    x,
    "a character vector",
    ...,
    allow_null = allow_null,
    arg = arg,
    call = call
  )
}
