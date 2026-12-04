args <- commandArgs(TRUE); setwd(dirname(normalizePath(args[1]))); invisible(capture.output(suppressWarnings(source(normalizePath(args[1])))))
args <- commandArgs(TRUE); L <- strsplit(readLines(args[2]), "\t"); h1 <- h2 <- 0
for (r in L) { ok <- strsplit(r[1], " ")[[1]]; o <- NULL; capture.output(o <- FIND(r[2], go = FALSE))
  h1 <- h1 + (o[1] %in% ok); h2 <- h2 + any(o[1:2] %in% ok)
  if (!(o[1] %in% ok)) cat(sprintf("  want %-8s got %-12s | %s\n", r[1], paste(o[1:2], collapse = " "), substr(r[2], 1, 90))) }
cat(sprintf("CONCEPT wordings: top1 %d/%d  top2 %d/%d\n", h1, length(L), h2, length(L)))
