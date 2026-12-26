# Render folder_structure.txt as a png (edit the txt, rerun this script)
# This script was completely written by claude Sonnet 5.5 in Posit Assistant.
# It took several iterations, so it may not be clean code, but it works.

library(ggplot2)

infile  <- "folder_structure.txt"
outfile <- "folder_structure.png"
root    <- "FunProg"

lines <- trimws(readLines(infile))
lines <- lines[lines != ""]

# Lines of dashes (---) separate columns
is_sep <- grepl("^-+$", lines)
column <- (cumsum(is_sep) + 1)[!is_sep]
lines  <- lines[!is_sep]

# Build the node table: one row per unique path; "etc" becomes a grey entry under its group
nodes <- list()
group <- NULL
for (k in seq_along(lines)) {
  l <- lines[k]
  if (l == "etc") {
    nodes[[length(nodes) + 1]] <- c(path = paste0(group, "/etc"), is_dir = FALSE, col = column[k])
    next
  }
  parts <- strsplit(sub("/$", "", l), "/")[[1]]
  group <- parts[1]
  is_dir_leaf <- grepl("/$", l)
  for (i in seq_along(parts)) {
    nodes[[length(nodes) + 1]] <- c(
      path = paste(parts[1:i], collapse = "/"),
      is_dir = i < length(parts) || is_dir_leaf,
      col = column[k]
    )
  }
}
d <- as.data.frame(do.call(rbind, nodes))
d$is_dir <- d$is_dir == "TRUE"
d$col    <- as.integer(d$col)
d <- d[!duplicated(d$path), ]
d$path   <- paste0(root, "/", d$path)
d$parent <- sub("/[^/]*$", "", d$path)
d$label  <- sub(".*/", "", d$path)
d$depth  <- lengths(regmatches(d$path, gregexpr("/", d$path)))
# Row within each column; row 1 is the root row
d$y      <- -(ave(seq_len(nrow(d)), d$col, FUN = seq_along) + 1)
# Hardcoded extra gap: "slides" has no "etc" line, so refcards sits too
# close beneath it; nudge refcards (and everything below it) down a bit.
is_below_slides <- d$col == 1 &
  d$y <= d$y[d$path == "FunProg/refcards"]
d$y[is_below_slides] <- d$y[is_below_slides] - 0.4
d$ext    <- ifelse(d$is_dir, "folder", tolower(tools::file_ext(d$label)))
d$type <- ifelse(d$label == "etc", "more",
          ifelse(d$is_dir, "folder",
          ifelse(d$ext %in% c("py", "r", "qmd", "rproj", "sh", "png"), d$ext, "other")))
d$type <- factor(d$type, c("folder", "py", "r", "rproj", "qmd", "sh", "png", "other", "more"))

# Elbow connectors: vertical from parent, horizontal to child
indent <- 0.4   # inches per depth level
fsize  <- 5     # label font size (mm)
gap    <- 0.3   # inches between columns
# Approximate monospace char width in inches: 0.6 * font size (pt)
char_in <- 0.6 * fsize * 2.845 / 72

# Column x offsets from the widest label in each previous column
col_w   <- tapply((d$depth - 1) * indent + nchar(d$label) * char_in + 0.1, d$col, max)
col_off <- c(0, cumsum(col_w + gap))[seq_along(col_w)] + indent
d$x     <- d$depth * indent - indent + col_off[d$col]
d$px    <- d$x - indent + 0.1

# Root box repeated at the top of every column, with a vertical spine below it
ncols <- max(d$col)
d <- rbind(
  data.frame(path = root, is_dir = TRUE, col = seq_len(ncols), parent = NA, label = root,
             depth = 0, y = -1, ext = "folder", type = "folder",
             x = col_off - indent, px = NA),
  transform(d, type = as.character(type))
)
d$type <- factor(d$type, c("folder", "py", "r", "rproj", "qmd", "sh", "png", "other", "more"))
kids <- d[!is.na(d$parent), ]
vert <- aggregate(y ~ parent + px + col, kids, min)
vert$ymax <- vert$y
vert$ytop <- d$y[match(vert$parent, d$path)] - 0.4

# Light fills + near-black text for contrast
cols <- c(folder = "#FFD66B", py = "#A9D1F7", r = "#BFD0FF", rproj = "#D9E2F2",
          qmd = "#B5E6C3", sh = "#E0E0E0", png = "#F1C6EA", other = "#E0E0E0",
          more = "#F0F0F0")
names(cols) <- c("folder", "py", "r", "rproj", "qmd", "sh", "png", "other", "more")

xmax <- max(d$x + nchar(d$label) * char_in) + 0.1
row_in <- 0.27

p <- ggplot(d) +
  geom_segment(data = vert, aes(x = px, xend = px, y = ytop, yend = ymax),
               colour = "grey70") +
  geom_segment(data = kids, aes(x = px, xend = x - 0.03, y = y, yend = y),
               colour = "grey70") +
  # Boxes are drawn separately so they extend behind underscores
  geom_rect(data = d[d$type != "more", ],
            aes(xmin = x - 0.05, xmax = x + nchar(label) * char_in + 0.05,
                ymin = y - 0.47, ymax = y + 0.47, fill = type), show.legend = FALSE) +
  geom_text(data = d[d$type != "more", ],
            aes(x = x, y = y + 0.07, label = label,
                fontface = ifelse(is_dir, "bold", "plain")),
            hjust = 0, colour = "grey10", family = "mono", size = fsize) +
  # "etc" as plain grey italic text, no box
  geom_text(data = d[d$type == "more", ], aes(x = x, y = y + 0.07, label = label),
            hjust = 0, colour = "grey40", fontface = "italic", family = "mono",
            size = fsize) +
  # "(continued)" next to the repeated root box
  geom_text(data = d[d$depth == 0 & d$col > 1, ],
            aes(x = x + nchar(label) * char_in + 0.15, y = y + 0.07),
            label = "(continued)", hjust = 0, colour = "grey40",
            fontface = "italic", family = "mono", size = fsize) +
  scale_fill_manual(values = cols) +
  # x units are inches: panel fills the whole png (no plot margin)
  coord_cartesian(xlim = c(-0.1, xmax + 0.1),
                  ylim = c(min(d$y) - 0.7, max(d$y) + 0.7), expand = FALSE) +
  theme_void() +
  theme(plot.background = element_rect(fill = "white", colour = NA),
        plot.margin = margin(0, 0, 0, 0))

ggsave(outfile, p, width = xmax + 0.2, height = row_in * (-min(d$y) + 0.4), dpi = 200)
