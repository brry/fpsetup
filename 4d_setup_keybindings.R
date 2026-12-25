# This script sets optional VScode keyboard shortcuts that mimic RStudio's defaults.

# Some of these intentionally re-use existing VScode keys.
# VScode uses whichever matching binding was added last.
# If a shortcut later does the wrong thing, open the shortcuts (CTRL/CMD + K + S),
# right-click the key -> "Show Same Keybindings", and remove the one you don't want.

# 1: Adapt the list below (if wanted) before running this.
# "ctrl" will become "cmd" on MacOS.
keybindings <- read.table(header = TRUE, sep = "|", strip.white = TRUE,
                         stringsAsFactors = FALSE, quote = "", text = "
key          | command                         | label                                        | when
ctrl+enter   | python.execSelectionInTerminal  | Python: Run Selection/Line in Python Terminal| editorTextFocus && editorLangId == 'python'
ctrl+shift+s | python.execInTerminal           | Python: Run Python File in Terminal          | editorLangId == 'python'
ctrl+shift+c | editor.action.commentLine       | Toggle Line Comment                          |
ctrl+shift+c | editor.action.blockComment      | Toggle Block Comment                         |
ctrl+d       | editor.action.deleteLines       | Delete Line                                  |
ctrl+shift+d | editor.action.duplicateSelection| Duplicate Selection                          |
")

# 2: In RStudio, run this script with the Source button or  CTRL/CMD + SHIFT + S
# Confirm the shortcuts when asked.


# get confirmation ----
conf <- readline("Can I add the keybindings as listed? y/n: ")
if(conf != "y") stop("Aborting. Please adapt the table in section 1 and re-run.")

# convert to list ----
k_new <- apply(keybindings, 1, function(row) {
  row <- as.list(row)
  if (!nzchar(row$when)) row$when <- NULL # drop when" where it's blank
  row$label <- NULL # "label" field is just documentation, not used in VScode
  row
})

# convert ctrl to cmd on Mac ----
if(Sys.info()[["sysname"]] == "Darwin")
  k_new <- lapply(k_new, function(x) {x$key <- gsub("ctrl", "cmd", x$key); x})

# locate keybindings.json ----
u_path <- switch(Sys.info()[["sysname"]],
  Windows = file.path(Sys.getenv("APPDATA"), "Code", "User"),
  Darwin  = "~/Library/Application Support/Code/User",
            "~/.config/Code/User"  # Linux
)
k_path <- berryFunctions::normalizePathCP(file.path(u_path, "keybindings.json"))
if(!dir.exists(dirname(k_path)))
  dir.create(dirname(k_path), recursive=TRUE)

# update keybindings ----
k_old <- if(file.exists(k_path)) jsonlite::read_json(k_path) else list()
# only add entries not already present (matched on key + command, so re-running is a no-op):
key_cmd <- function(x) paste(x$key, x$command)
old_key_cmds <- sapply(k_old, key_cmd)
new_key_cmds <- sapply(k_new, key_cmd)
to_add <- k_new[!new_key_cmds %in% old_key_cmds]

# write as needed ----
if(length(to_add) > 0){
  k_final <- c(k_old, to_add)
  jsonlite::write_json(k_final, k_path, pretty=TRUE, auto_unbox=TRUE)
  message("NOTE: added ", length(to_add), " keybindings to: ", k_path)
} else
  message("NOTE: all keybindings already present in: ", k_path)

message("\nGo to VScode, press CTRL+SHIFT+P > 'Reload Window'",
        "to activate the new keybindings.\nThen continue with step 4e.")
