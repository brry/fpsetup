# This script installs (if not already done) the R packages needed in the course.

# 1: Run it in RStudio with CTRL/CMD + SHIFT + S or clicking "Source" in the topright.

# In the unlikely case you're prompted to select a CRAN mirror, 
# pick any of the options. It will be set permanently in 4b later.

if(!requireNamespace("pacman", quietly=TRUE)) install.packages("pacman")
pacman::p_load("reticulate", "rmarkdown", "berryFunctions", "rdwd", "remotes", 
			   "pkgbuild", "readr", "jsonlite")

# Check RStudio version:
if(requireNamespace("rstudioapi", quietly=TRUE)) {
  # Ask the same endpoint RStudio's own "Help -> Check for Updates" uses.
  # (download2.rstudio.org/current.ver is NOT reliable here: it tracks
  # Pro/daily preview builds, not the publicly-promoted stable release.)
  newver <- tryCatch({
    rsv <- sub("\\.(?=[0-9]+$)", "+", rstudioapi::versionInfo()$version, perl=TRUE) # e.g. "2026.11.0+203"
    url <- paste0("https://www.rstudio.org/links/check_for_update?version=", utils::URLencode(rsv, reserved=TRUE))
    sub(".*update-version=([^&]*).*", "\\1", readLines(url, warn=FALSE))
    }, error=function(e) "")
  if(nzchar(newver)) message(
    "NOTE: a newer RStudio (", newver, ") is available.\n",
    "Consider updating: Help -> Check for RStudio Updates.")
}

message("Package installation successful :). Keep RStudio opened. Continue in step 3.")
