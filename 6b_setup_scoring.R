# This script sets up the exercise scoring mechanism.
# Set the cursor anywhere in a line of code (skip the stop line) and 
# press CTRL/CMD + ENTER to run that whole line.
stop("Do not run this entire file! Run code line by line!")

# 1: On Windows only: if wanted, run step 6a.
# Otherwise, ignore Rtools message in 3: and 5: below.

# 2: On Windows only: let RTools be found:
if(.Platform$OS.type == "windows" && !pkgbuild::check_build_tools() ) {
  rtools_home <- Sys.getenv("R_RTOOLS45_PATH") # for older versions use "RTOOLS44_HOME"
  if(rtools_home!="")
  {
  renviron <- "~/.Renviron"
  renviron_lines <- if(file.exists(renviron)) readr::read_lines(renviron) else character(0)
  renviron_lines <- renviron_lines[!grepl("^PATH=.*Rtools", renviron_lines)]
  readr::write_lines(c(renviron_lines, paste0('PATH="',rtools_home,';${PATH}"')), renviron)
  stop("RTools added to R's PATH. Restart R (CTRL + SHIFT + F10) and run this check again.")
  } else warning("Rtools not found. Fix line 11 (R_RTOOLS45_PATH) / run step 6a / ignore this.")
}

# 3: Install the scoring package (used for both Python and R exercises)
remotes::install_github("openHPI/codeoceanR")
# to solve installation issues (like the system libraries on Linux), see
browseURL("https://github.com/openHPI/codeoceanR#issues")


# 4: create folders + content:
# ex_r/
if(basename(getwd()) != "fpsetup") stop(
  "Please run this script from your main_course_folder/fpsetup/.\n->",
  "Make sure you're in the fpsetup project from step 2d.")
dir.create("../ex_r", showWarnings=FALSE)
cat("Version: 1.0\n\nRestoreWorkspace: No\nSaveWorkspace: No\nEncoding: UTF-8", 
	file="../ex_r/ex_r.Rproj", sep="")

# refcards/
file.copy("refcards", "..", recursive=TRUE)

# slides/
download.file("https://www.dropbox.com/scl/fo/h8j6ckpeaqlfq5nbbcrok/ACzRP2qmnHjAxgFZMaqoz5I?rlkey=u6tknfg3szpqy3rshxnlxn6l2&dl=1",
              "../slides.zip", mode="wb")
unzip("../slides.zip", exdir="../slides")
unlink("../slides.zip")


# 5: set keyboard shortcut in Rstudio:
remotes::install_github("brry/rskey")
rskey::setKeyboardBindings()

# Scoring defaults to ALT + S. If you wanted to change it, go to
# RStudio - Tools - Modify Keyboard Shortcurts
# Filter (search) for "score", click on the field and change it
# (potentially restart Rstudio)

# for more info if wanted, see
browseURL("https://github.com/brry/rskey#rskey")

# For the exercises later (not now), open the folder FunProg/ex_py in VScode
# and the project FunProg/ex_r/ex_r.Rproj in RStudio (see README step 6c).

# You're almost done! Continue with step 7a.
