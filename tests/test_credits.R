# Copyright 2026 Esad Kopru, https://github.com/efkopru/income-level-prediction. Reuse only with credit: see LICENSE.md.
# Everything a reader could copy on its own names Esad Kopru: documents, code, figures and reports. Base R only.
args <- grep("^--file=", commandArgs(FALSE), value = TRUE)
root <- dirname(dirname(normalizePath(sub("^--file=", "", gsub("~+~", " ", args[1L], fixed = TRUE)))))
author <- "Esad Kopru"
files <- c(list.files(root, recursive = TRUE), file.path(".github", list.files(file.path(root, ".github"), recursive = TRUE)))
# The frozen record and what Git ignores; LICENSE.md names the credit of the first.
skipped <- "^(archive|docs/evidence|results|output|tmp|data/raw)/|^docs/METHODOLOGY_V[23][.]md$"
files <- files[!grepl(skipped, files)]
text_of <- function(name) paste(readLines(file.path(root, name), warn = FALSE, encoding = "UTF-8"), collapse = "\n")
has <- function(name, words) grepl(words, text_of(name), fixed = TRUE, useBytes = TRUE)
documents <- files[grepl("[.](md|html)$", files)]
stopifnot(length(documents) >= 12L)
for (name in documents) if (!has(name, author)) stop(name, " does not name the author.")
code <- files[grepl("[.](R|yml)$", files)]
stopifnot(length(code) >= 20L)
for (name in code) if (!any(startsWith(readLines(file.path(root, name), n = 3L, warn = FALSE), "# Copyright 2026 Esad Kopru")))
  stop(name, " does not begin with the notice.")
for (name in files[grepl("^docs/figures/.*[.]pdf$", files)]) {
  bytes <- readBin(file.path(root, name), "raw", file.size(file.path(root, name)))
  if (!length(grepRaw("/Author (Esad Kopru)", bytes, fixed = TRUE))) stop(name, " does not name the author in its fields.")
}
# The charts of the frozen record keep their bytes; each has a copy with the author's name below it.
charts <- list.files(file.path(root, "docs/evidence"), "[.]png$", recursive = TRUE)
stopifnot(length(charts) >= 14L)
for (name in charts) {
  version <- if (startsWith(name, "full-")) "v1" else sub("-.*", "", name)
  if (!file.exists(file.path(root, "docs/figures/labeled-evidence", version, basename(name)))) stop(name, " has no labeled copy.")
}
reference <- "Income Level Prediction Using R*, 2026, https://github.com/efkopru/income-level-prediction"
for (name in c("LICENSE.md", "README.md", "DETAILS.md")) if (!has(name, reference)) stop(name, " lacks the reference.")
if (!has("LICENSE.md", "docs/evidence/")) stop("LICENSE.md must name the credit of the frozen record.")
source(file.path(root, "R/plots.R"))
if (!startsWith(income_credit, "(c) 2026 Esad Kopru")) stop("The figure credit does not name the author.")
message("Every document, code file, figure report and PDF names ", author, ".")
