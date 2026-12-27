# This script installs (if not already done) the R packages needed in the course.

# 1: Run it in RStudio with CTRL/CMD + SHIFT + S or clicking "Source" in the topright.

# In the unlikely case you're prompted to select a CRAN mirror, 
# pick any of the options. It will be set permanently in 4b later.

if(!requireNamespace("pacman", quietly=TRUE)) install.packages("pacman")
pacman::p_load("reticulate", "rmarkdown", "berryFunctions", "rdwd", "remotes", 
			   "pkgbuild", "readr", "jsonlite")

# Check RStudio version:
if(requireNamespace("rstudioapi", quietly=TRUE)) {
  rsv <- rstudioapi::versionInfo()$version
  latest <- tryCatch({
    v <- readLines("https://download2.rstudio.org/current.ver", warn=FALSE)
    sub("\\+.*$", "", v) # strip the "+build" (and possibly ".proX") suffix
    }, error=function(e) "2026.11.0")
  if(rsv < latest) message(
    "NOTE: your RStudio (", rsv, ") is older than the current release (", latest, ").\n",
    "Consider updating: Help -> Check for RStudio Updates.")
}

message("Package installation successful :). Keep RStudio opened. Continue in step 3.")
