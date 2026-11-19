# Render folder_structure.txt as a png (edit the txt, rerun this script)
library(ggplot2)

infile  <- "folder_structure.txt"
outfile <- "folder_structure.png"
root    <- "FunProg"

lines <- trimws(readLines(infile))
lines <- lines[lines != ""]
lines <- ifelse(lines == "etc", NA, lines)

# Build the node table: one row per unique path; "etc" becomes "..." under its group
nodes <- list()
group <- NULL
for (l in lines) {
  if (is.na(l)) {
    nodes[[length(nodes) + 1]] <- c(path = paste0(group, "/\u2026"), is_dir = FALSE)
    next
  }
  parts <- strsplit(sub("/$", "", l), "/")[[1]]
  group <- parts[1]
  is_dir_leaf <- grepl("/$", l)
  for (i in seq_along(parts)) {
    nodes[[length(nodes) + 1]] <- c(
      path = paste(parts[1:i], collapse = "/"),
      is_dir = i < length(parts) || is_dir_leaf
    )
  }
}
d <- as.data.frame(do.call(rbind, nodes))
d$is_dir <- d$is_dir == "TRUE"
d <- d[!duplicated(d$path), ]
d <- rbind(data.frame(path = root, is_dir = TRUE), transform(d, path = paste0(root, "/", path)))
d$parent <- ifelse(grepl("/", d$path), sub("/[^/]*$", "", d$path), NA)
d$label  <- sub(".*/", "", d$path)
d$depth  <- lengths(regmatches(d$path, gregexpr("/", d$path)))
d$y      <- -seq_len(nrow(d))
d$ext    <- ifelse(d$is_dir, "folder", tolower(tools::file_ext(d$label)))
d$type <- ifelse(d$label == "\u2026", "more",
          ifelse(d$is_dir, "folder",
          ifelse(d$ext %in% c("py", "r", "qmd", "rproj", "sh", "png"), d$ext, "other")))
d$type <- factor(d$type, c("folder", "py", "r", "rproj", "qmd", "sh", "png", "other", "more"))

# Elbow connectors: vertical from parent, horizontal to child
indent <- 0.4   # inches per depth level
fsize  <- 5     # label font size (mm)
d$x    <- d$depth * indent
d$px   <- d$x - indent + 0.1
d$py <- d$y[match(d$parent, d$path)]
kids <- d[!is.na(d$parent), ]
vert <- aggregate(y ~ parent + px, kids, min)
vert$ymax <- vert$y
vert$ytop <- d$y[match(vert$parent, d$path)] - 0.4

# Light fills + near-black text for contrast
cols <- c(folder = "#FFD66B", py = "#A9D1F7", r = "#BFD0FF", rproj = "#D9E2F2",
          qmd = "#B5E6C3", sh = "#E0E0E0", png = "#F1C6EA", other = "#E0E0E0",
          more = "#F0F0F0")
names(cols) <- c("folder", "py", "r", "rproj", "qmd", "sh", "png", "other", "more")

# Approximate monospace char width in inches: 0.6 * font size (pt)
char_in <- 0.6 * fsize * 2.845 / 72
xmax <- max(d$x + nchar(d$label) * char_in) + 0.35
row_in <- 0.27

p <- ggplot(d) +
  geom_segment(data = vert, aes(x = px, xend = px, y = ytop, yend = ymax),
               colour = "grey70") +
  geom_segment(data = kids, aes(x = px, xend = x - 0.03, y = y, yend = y),
               colour = "grey70") +
  geom_label(aes(x = x, y = y, label = label, fill = type,
                 fontface = ifelse(is_dir, "bold", "plain")),
             hjust = 0, text.colour = "grey10", border.colour = NA, family = "mono", size = fsize,
             label.size = 0, label.r = unit(0.2, "lines"),
             label.padding = unit(0.15, "lines"), show.legend = FALSE) +
  scale_fill_manual(values = cols) +
  scale_x_continuous(limits = c(0, xmax), expand = expansion(0)) +
  scale_y_continuous(expand = expansion(add = 0.5)) +
  theme_void() +
  theme(plot.background = element_rect(fill = "white", colour = NA),
        plot.margin = margin(10, 10, 10, 10))

ggsave(outfile, p, width = xmax + 0.2, height = row_in * (nrow(d) + 1.2) + 0.2, dpi = 200)
berryFunctions::openFile(outfile)
