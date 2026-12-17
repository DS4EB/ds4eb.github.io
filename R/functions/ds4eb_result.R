ds4eb_result <- function(component, status, detail) {
  data.frame(
    component = component,
    status = status,
    detail = detail,
    stringsAsFactors = FALSE
  )
}
