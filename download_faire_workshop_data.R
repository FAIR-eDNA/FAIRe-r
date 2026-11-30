download_faire_workshop_data <- function(dest = "FAIRe_workshop_demo_data") {
  url_repo <- "https://raw.githubusercontent.com/FAIR-eDNA/Workshop/main/workshop_demo_data/"
  files <- c("FAIReWorkshop_demodata.xlsx", "gbr2022_with_errors.xlsx")
  
  dir.create(dest, showWarnings = FALSE)
  
  for (f in files) {
    destfile <- file.path(dest, f)
    if (file.exists(destfile)) {
      message(f, " already exists, skipped")
    } else {
      download.file(url = paste0(url_repo, f), destfile = destfile, mode = "wb")
      message(f, " downloaded")
    }
  }
}