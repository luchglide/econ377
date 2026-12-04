# =======================================================================
# ECN 377 FINAL EXAM SCRIPT  (Fri 12/4, 12:30; comprehensive; open notes + open R)
# Built from exam2.R (everything from Exams I and II still works) plus Chapter 4:
#   [T1] t-test from numbers   [T2] decision from given t / c / p   [T3] confidence interval
#   [D12] t-test on real data (H0: b = a for ANY a, H1 >, <, !=, p-value, CI)   [K20] concepts
# The 4 steps for every test:  H1 from the words -> t = (b - a)/se -> c from qt() -> compare.
# INPUT LINES: every line marked '# <-- CHANGE' says REQUIRED (type it from the question) or optional
#   (leave NA / leave it if the question doesn't give it). 'ONE OF 3' = type exactly one of those lines.
#   Read the YOU TYPED box under each heading before you read an answer.
# =======================================================================
# =======================================================================
# BEFORE YOU START: DO THESE 3 THINGS ONCE (with internet)
# =======================================================================
#  1. Open setup_rstudio.R (same folder) and press Source. It installs the
#     packages, turns on RStudio's typo checks + rainbow parentheses, and adds
#     "Exam II" (NUMS, ASK) to the Addins menu. Then quit and reopen RStudio.
#     (asked "install from sources?" -> type no.  "personal library?" -> yes)
#     No setup_rstudio.R? Paste this in the Console instead:
#        install.packages(c("wooldridge", "rstudioapi", "datapasta"))
#
#  2. Check it worked. Paste this in the Console:
#        library(wooldridge); nrow(wage1)
#     It should print  [1] 526
#
#  0. Get the files: github.com/luchglide/econ377 -> green Code button ->
#     Download ZIP -> unzip -> open final.R from that folder.
#
#  3. Run the whole file: Cmd+Shift+Enter (Windows: Ctrl+Shift+Enter) or the
#     Source button. It finds its own folder, installs anything missing, and
#     prints a SETUP CHECK box: every line should say OK.
#
#  What the 2 packages do:
#    wooldridge = the course datasets (wage1, ceosal1, ...). If it won't
#                 install, the script uses the copies in data/ instead.
#    rstudioapi = lets FIND() jump your cursor to the right block.
#                 Optional: without it FIND() just prints the line number.
#    datapasta  = Addins > "Paste as vector": a copied list becomes c(...).
#
#  COPY THE QUESTION FIRST (Cmd+C / Ctrl+C), then in the Console:
#    ASK()   -> jumps to the right block; you edit the lines marked CHANGE.
#    NUMS()  -> lists every number in the question, labelled, lists as c(...).
#  Do steps 1-3 at home AND on the lab PC before the exam starts.
# =======================================================================

# =======================================================================
# ECN 377 - EXAM II SCRIPT (Wed Nov 11). Round every answer to hundredths.
# Built from EVERY question on PS8-PS11 and Quizzes 7-10 (the exam is drawn from
# them, like Exam I was drawn from PS1-PS7), plus D21-D22 t-tests.
# =======================================================================
# SETUP (before the exam; internet is off once it starts):
#   1. Pull this repo, open it as an RStudio project (so data/ is found).
#   2. Run the WHOLE file once: Ctrl+Shift+Enter (Mac: Cmd+Shift+Enter).
#      Every block prints its default answer; each comment says what it should be.
#
# DURING THE EXAM, for each question:
#   1. FIND IT. In the Console type FIND("") with words from the question, e.g.
#        FIND("log percent falls")      FIND("dollars log predicted")
#        FIND("residual row")           FIND("sd sample variance n")
#      It lists the matching block tags, best first. (Or Ctrl+F the tag.)
#   2. Each block starts with LOOKS LIKE: (a real question of that type).
#      Check it matches.
#   3. Change ONLY the lines marked  # <-- CHANGE.
#   4. RUN THE WHOLE BLOCK: click anywhere inside it and press
#        Mac: Cmd+Option+T      Windows: Ctrl+Alt+T     ("Run Current Section")
#      Never highlight just a few lines: the CHANGE lines must run too.
#      If the output shows the block's DEFAULTS numbers, your edits didn't run.
#   5. Read the ">>> ANSWER" line whose LABEL matches the question's wording.
#
# ORDER ON THE EXAM: Part 1 real data first (fast points), then Part 2,
# then Part 3 multiple choice. Never leave a blank. Stuck > 3 min: move on.
# SIGN RULE: "falls/decreases/drops" -> NEGATIVE change. Keep minus signs.
# PREDICTION keeps the intercept. CHANGE drops it.
# =======================================================================
# PART 1 - REAL DATA (wooldridge)               PART 2 - NUMBERS IN THE QUESTION
#                                                [S1]-[S7] SOLVERS: type what's given, NA the rest;
#                                                  they print EVERY related answer (twist-proof)
#  [D0] n, mean, sd, cor of columns              [U1] x rescaled -> new slope
#  [D1] simple lm: slope, prediction, change,    [U2] y rescaled -> new slope/intercept
#       R^2, residual of a row, SST/SSE/SSR      [U3] log(y) model, y rescaled -> intercept
#  [D2] rescale a column, rerun (units)          [L1] log-level  %dy = 100*b*dx
#  [D3] log-level % change from data             [L2] log-log    %dy = b*%dx
#  [D4] level-log change from data               [L3] level-log  dy = b/100*%dx
#  [D5] log-log % change from data               [L4] log-level MLR % (several x's)
#  [D6] sigma-hat, SST_x, se by hand             [M1] MLR prediction (keep intercept)
#  [D7] MLR: coef, prediction, change            [M2] MLR change (drop intercept)
#  [D8] log(y) MLR: % change, $ prediction exp() [M3] ybar from the line and the means
#  [D9] prediction at the means = mean(y)        [O1] residual of observation i (small data)
#  [D10] OVB in data: simple, multiple, delta    [O2] missing residual
#  [D11] perfect collinearity -> NA              [O3] sum of x*uhat (always 0)
#  [D12] t-test from data: any a, H1, p, CI         [O4] SSR from SSE and R^2
#  [D13] REG(): everything at once               [O5] SST from n and S^2
#                                                ** NEW WORDING? [S1]-[S7] any-input solvers **
#                                                [V1] Var(b1) = sigma^2/SST
# PART 3 - MULTIPLE CHOICE                       [V2] sd/se from sigma, n, S_X (or S_X^2)
#  [K1]-[K20] answers keyed to the question      [V3] sd from sigma and raw x values
#  wording (assumptions, OVB stories, units,     [V4] sigma^2-hat = SSR/(n-k-1)
#  log interpretation, Var direction,            [V5] se from SSR, n, SST_x
#  collinearity, t-tests ...)                    [V6] sd when sample is k times as large
#                                                [V7] MLR Var with Rj^2 (VIF)
#                                                [B1] OVB formula (3.23), solve for any
#                                                [B2] Bias = beta2 * delta1
#                                                [B3] direction of bias (sign table)
#                                                [P1] sd(aX+b) from E[X], E[X^2]
#                                                [P2] Var(aX+bY)
#                                                [P3] Cor from a joint probability table
#                                                [T1] t-test from numbers: t, c, p, decision, CI
#                                                [T2] decision from given t and c, or p
#                                                [T3] CI (also backwards)   [T4] F-stat
# =======================================================================

# START HERE: HOW TO GET TO THE RIGHT BLOCK IN 10 SECONDS ######################
#  Way 1 (fastest): run this whole file once (Cmd/Ctrl+Shift+Enter). Then
#        highlight the WHOLE question in Canvas, Cmd+C (Mac) / Ctrl+C (Windows), type ASK() in the
#        Console. It finds the block and JUMPS your cursor there. ASK() does NOT
#        solve it: you type the question's numbers into the # <-- CHANGE lines.
#        Or paste it inside QUOTES: ASK("...the whole question...")
#        (no quotes = "unexpected input" error). Type ASK in the CONSOLE, not here.
#        SHORTHAND works too: say what they GAVE and what they WANT, e.g.
#          ASK("gave SSE and R2, want SSR")      ASK("data hprice1 log price on log sqrft")
#          ASK("given sigma, n, S_x, want se")   ASK("omitted var raises y, corr with x negative, bias?")
#        Or type a few words yourself: FIND("SSE R2 find SSR"). Not it? GO("S2").
#  Way 2: open RStudio's outline (Cmd/Ctrl+Shift+O, or the list icon at the top
#        right of this script). Every block is listed there by tag. Click to jump.
#  Way 3: Cmd/Ctrl+F the tag, e.g. [S1].
#
#  OR decide by eye with this map:
#   Does it say "Data:" and name a dataset?        -> PART 1, [D0]-[D13]
#        n / mean / cor of columns ............ [D0]   simple lm anything ... [D1]
#        log in lm(...) ............ [D3] [D4] [D5]   several x's .......... [D7]
#        log(y) + several x's / "in dollars" .. [D8]   sigma-hat, se ........ [D6]
#        leave a variable out / delta ........ [D10]   t-statistic, test .. [D12]
#   Is it a concept / "which statement" question?   -> PART 3, [K1]-[K17]
#   Otherwise numbers are given. What do they talk about?
#        SST, SSE, SSR, R^2 ................... [S1]   sd/se/Var of b1 ...... [S2]
#        "measured in ... instead", x1000 ..... [S3]   log / percent ........ [S4]
#        E[X], Var(aX+bY), probability table .. [S5]   x = ( ), y = ( ) .... [S6]
#        an equation y-hat = ... .............. [S7]   formula 3.23, bias ... [B1]-[B3]
#        t = , critical value, p-value ........ [T1] [T2]
################################################################################

rm(list = ls())

# STEP 0: SETUP CHECK (installs what's missing, then reports) ##################
# Press Source (Cmd+Shift+S / Ctrl+Shift+S) or Cmd/Ctrl+Shift+Enter. This part:
#   1. points R at this script's folder (so data/ is found), no menu clicks needed
#   2. installs any missing package into a folder you can write to (lab PCs often
#      block the shared one), without asking you any questions
#   3. turns on RStudio's typo checks (yellow mark on a misspelled name)
#   4. prints a SETUP CHECK box. Every line should say OK / found.
# Packages: wooldridge (datasets; data/ CSV copies are used if it can't install),
#   rstudioapi (FIND()/GO() jump to blocks), datapasta (Addins > Paste as vector).
# No internet? It skips the installs and uses data/. Run it once at home AND once
#   on the lab PC before the exam starts, while you still have internet.
.setup <- local({
  here <- tryCatch(dirname(normalizePath(sys.frame(1)$ofile)), error = function(e) "")      # folder of this file
  if (!nzchar(here) && exists(".rs.api.getSourceEditorContext"))
    here <- tryCatch(dirname(get(".rs.api.getSourceEditorContext")()$path), error = function(e) "")
  if (nzchar(here) && dir.exists(here)) setwd(here)
  lib <- path.expand(Sys.getenv("R_LIBS_USER"))                                             # a library we can write to
  if (nzchar(lib)) dir.create(lib, recursive = TRUE, showWarnings = FALSE)
  if (!nzchar(lib) || file.access(lib, 2) != 0) { lib <- file.path(getwd(), "Rlib"); dir.create(lib, showWarnings = FALSE) }
  .libPaths(unique(c(lib, .libPaths())))
  options(repos = c(CRAN = "https://cloud.r-project.org"), install.packages.compile.from.source = "never", timeout = max(60, getOption("timeout")))
  pk <- c("wooldridge", "rstudioapi", "datapasta"); need <- pk[!vapply(pk, requireNamespace, TRUE, quietly = TRUE)]
  online <- length(need) && !inherits(try(suppressWarnings(readLines(url("https://cloud.r-project.org/"), n = 1)), silent = TRUE), "try-error")
  if (online) {
    cat("Installing:", paste(need, collapse = ", "), "(one time, about a minute) ...\n")
    suppressWarnings(try(install.packages(need, lib = lib, quiet = TRUE,
                                          type = if (.Platform$pkgType != "source") "binary" else "source"), silent = TRUE))
    if (!requireNamespace("wooldridge", quietly = TRUE))                                      # older R: the archived version
      suppressWarnings(try(install.packages("https://cloud.r-project.org/src/contrib/Archive/wooldridge/wooldridge_1.4-3.tar.gz",
                                            lib = lib, repos = NULL, type = "source", quiet = TRUE), silent = TRUE)) }
  prefs <- c("show_diagnostics_r", "background_diagnostics", "warn_if_no_such_variable_in_scope",
             "check_arguments_to_r_function_calls", "rainbow_parentheses", "highlight_selected_word")
  rs <- requireNamespace("rstudioapi", quietly = TRUE) && isTRUE(tryCatch(rstudioapi::isAvailable(), error = function(e) FALSE))
  if (rs) for (n in prefs) try(rstudioapi::writeRStudioPreference(n, TRUE), silent = TRUE)
  list(here = here, lib = lib, need = need, online = online, rs = rs)
})
.pk_ok <- function(p) requireNamespace(p, quietly = TRUE)
cat("\n---- SETUP CHECK ----\n")
cat(sprintf("  working folder     : %s\n", if (dir.exists("data")) paste("OK", getwd()) else paste("data/ not here:", getwd())))
cat(sprintf("  wooldridge package : %s\n", if (.pk_ok("wooldridge")) "OK" else if (dir.exists("data")) "not installed -> using data/ CSV copies (fine)" else "NOT installed"))
cat(sprintf("  rstudioapi package : %s\n", if (.pk_ok("rstudioapi")) "OK (FIND jumps to blocks)" else "not installed -> FIND prints line numbers (fine)"))
cat(sprintf("  datapasta package  : %s\n", if (.pk_ok("datapasta")) "OK (Addins > Paste as vector; restart RStudio once to see it)" else "not installed (optional)"))
cat(sprintf("  typo checks        : %s\n", if (.setup$rs) "ON" else "only inside RStudio"))
if (length(.setup$need) && !.setup$online) cat("  (no internet: nothing was installed. That's fine if the lines above say OK or data/.)\n")
if (!.pk_ok("wooldridge") && !dir.exists("data"))
  cat("  !! No datasets: Session > Set Working Directory > To Source File Location, then run again.\n")
cat("  RUN THE WHOLE FILE (Ctrl+Shift+Enter or the Source button), never pieces of it.\n")
cat("---------------------\n")
ans  <- function(label, x) cat(sprintf(">>> ANSWER %-50s -> %s\n", label, sprintf("%.2f", unname(x)[1])))   # always plain decimals (no 1e-04)
ans4 <- function(label, x) cat(sprintf(">>> ANSWER %-50s -> %s\n", label, sprintf("%.4f", unname(x)[1])))
pick <- function(label, x) cat(sprintf(">>> PICK   %-50s -> %s\n", label, x))
fit  <- function(formula, dname) {                                    # lm() with a plain-English check
  d <- get(dname); bad <- setdiff(all.vars(formula), names(d))
  if (length(bad)) stop(sprintf("\n  '%s' is not a column of %s.\n  The formula uses COLUMN names only: y ~ x1 + x2 (e.g. price ~ sqrft + bdrms), never the dataset name.\n  Columns in %s: %s",
                                bad[1], dname, dname, paste(head(names(d), 20), collapse = ", ")), call. = FALSE)
  lm(formula, data = d) }
nx   <- function(v, xn, what) if (length(v) != length(xn)) stop(sprintf("\n  %s needs ONE number per x, in formula order: %s (%d numbers). You typed %d.",
                                what, paste(xn, collapse = ", "), length(xn), length(v)), call. = FALSE)
same_len <- function(a, b, an, bn) if (!all(is.na(b)) && length(a) != length(b))
  info(sprintf("!! WARNING: %d numbers in %s but %d in %s.", length(a), an, length(b), bn), "Typed a comma instead of a decimal point? 0,02 must be 0.02")
blk  <- function(tag, what) cat(sprintf("\n==== [%s] %s ====\n", tag, what))     # heading printed when a block runs
info <- function(label, x) cat(sprintf("    %-45s %s\n", label, x))
part <- function(t) cat(sprintf("  ---- %s ----\n", t))                 # sub-heading inside a block
## What each block's inputs were when you downloaded the script. Every block prints what you typed
## and flags any input still equal to its EXAMPLE value (the #1 cause of wrong answers on the mocks).
.EXAMPLE_VALUES <- list(
  D0 = list(d0_data = quote("ceosal1"), d0_x = quote("roe"), d0_y = quote("salary"), d0_cut = quote(20), d0_by = quote("salary"), d0_val = quote(NA)),
  D1 = list(d1_data = quote("wage1"), d1_formula = quote(wage ~ tenure), d1_at = quote(10), d1_from = quote(3), d1_to = quote(16), d1_row = quote(12)),
  D2 = list(d2_data = quote("ceosal1"), d2_y = quote("salary"), d2_x = quote("sales"), d2_ytimes = quote(1000), d2_xtimes = quote(1)),
  D3 = list(d3_data = quote("wage1"), d3_formula = quote(log(wage) ~ exper), d3_dx = quote(10)),
  D4 = list(d4_data = quote("ceosal1"), d4_formula = quote(salary ~ log(sales)), d4_pctx = quote(10)),
  D5 = list(d5_data = quote("bwght"), d5_formula = quote(log(bwght) ~ log(faminc)), d5_pctx = quote(15)),
  D6 = list(d6_data = quote("wage1"), d6_formula = quote(wage ~ educ)),
  D7 = list(d7_data = quote("wage1"), d7_formula = quote(wage ~ educ + exper + tenure), d7_at = quote(c(16, 5, 2)), d7_dx = quote(c(0, 10, 0))),
  D8 = list(d8_data = quote("wage1"), d8_formula = quote(log(wage) ~ educ + exper + tenure), d8_dx = quote(c(0, 2, 1)), d8_at = quote(c(12, 10, 3))),
  D9 = list(d9_data = quote("gpa1"), d9_formula = quote(colGPA ~ ACT + hsGPA)),
  D10 = list(d10_data = quote("bwght"), d10_y = quote("bwght"), d10_x1 = quote("cigs"), d10_x2 = quote("faminc")),
  D12 = list(d12_data = quote("wage1"), d12_formula = quote(log(wage) ~ educ + exper + tenure), d12_var = quote("exper"), d12_h0 = quote(0), d12_alpha = quote(0.05), d12_h1 = quote("greater"), d12_level = quote(0.95)),
  D14 = list(d14_data = quote("hprice1"), d14_formula = quote(price ~ sqrft + bdrms + lotsize), d14_xj = quote("bdrms")),
  S1 = list(s1_SST = quote(NA), s1_SSE = quote(135), s1_SSR = quote(NA), s1_R2 = quote(0.18), s1_n = quote(NA), s1_S2y = quote(NA), s1_Sy = quote(NA), s1_k = quote(NA)),
  S2 = list(s2_sigma = quote(NA), s2_sigma2 = quote(NA), s2_SSR = quote(437), s2_n = quote(13), s2_k = quote(1), s2_SSTx = quote(12), s2_x = quote(NULL), s2_SX = quote(NA), s2_SX2 = quote(NA), s2_Rj2 = quote(0)),
  S3 = list(s3_model = quote("log-log"), s3_b0 = quote(3.36), s3_b1 = quote(0.44), s3_cy = quote(1000), s3_cx = quote(1)),
  S4 = list(s4_b = quote(0.083), s4_dx = quote(1), s4_pctx = quote(10), s4_old = quote(NA), s4_new = quote(NA)),
  S5 = list(s5_EX = quote(3), s5_EX2 = quote(27), s5_VarX = quote(NA), s5_a = quote(3), s5_b = quote(-2), s5_vx = quote(8), s5_vy = quote(6), s5_cov = quote(-2.9), s5_c1 = quote(2), s5_c2 = quote(-2), s5_x = quote(c(1, 4, 5, 6)), s5_y = quote(c(4, 7, 4, 2)), s5_p = quote(c(0.1, 0.4, 0.3, 0.2)), s5_v = quote(c(6, 14, 34)), s5_pv = quote(c(0.5, 0.3, 0.2)), s5_A = quote(3), s5_B = quote(4)),
  S6 = list(s6_x = quote(c(4, 6, 7, 8, 10)), s6_y = quote(c(4, 6, 7, 1, 8)), s6_i = quote(3), s6_x0 = quote(7)),
  S7 = list(s7_b0 = quote(4), s7_b = quote(c(2.9, -0.6)), s7_at = quote(c(1, 2)), s7_dx = quote(c(1, -3)), s7_xbar = quote(c(5, 2)), s7_ybar = quote(NA), s7_yhat = quote(NA), s7_dy = quote(NA)),
  S8 = list(s8_sum = quote(100), s8_n = quote(31), s8_vals = quote(c(49, 5)), s8_counts = quote(c(1, 18)), s8_dy = quote(27), s8_dx = quote(3), s8_b0 = quote(1), s8_b1 = quote(0.8), s8_x = quote(12), s8_y = quote(19), s8_cxy = quote(NA), s8_vx = quote(NA), s8_sx = quote(NA), s8_sy = quote(NA), s8_vy = quote(NA), s8_r = quote(NA), s8_ybar = quote(NA), s8_xbar = quote(NA), s8_EXY = quote(NA), s8_EX = quote(NA), s8_EY = quote(NA), s8_a = quote(NA), s8_b = quote(NA), s8_c = quote(NA)),
  U1 = list(u1_b1 = quote(0.58), u1_c = quote(1/1000)),
  U2 = list(u2_b1 = quote(2.48), u2_b0 = quote(0), u2_c = quote(1000)),
  U3 = list(u3_b0 = quote(3.36), u3_c = quote(1000)),
  L1 = list(l1_b1 = quote(0.02), l1_dx = quote(2)),
  L2 = list(l2_b1 = quote(1.22), l2_pctx = quote(18)),
  L3 = list(l3_b1 = quote(11.3), l3_pctx = quote(13)),
  L4 = list(l4_b = quote(c(0.015, -0.037)), l4_dx = quote(c(3, 4))),
  M1 = list(m1_b0 = quote(5), m1_b = quote(c(2.9, 2.2)), m1_x = quote(c(13, 12))),
  M2 = list(m2_b = quote(c(0.9, -1.9)), m2_dx = quote(c(1, 4))),
  M3 = list(m3_b0 = quote(3.6), m3_b = quote(c(0.8, -1.2)), m3_xbar = quote(c(4.6, 2.9))),
  O1 = list(o1_x = quote(c(1, 4, 6, 7, 9)), o1_y = quote(c(2, 1, 6, 5, 3)), o1_i = quote(3)),
  O2 = list(o2_known = quote(c(-1.6, 2.4, -0.2, 0.7, 1.1))),
  O4 = list(o4_SSE = quote(53), o4_R2 = quote(0.89)),
  O5 = list(o5_n = quote(54), o5_S2 = quote(20)),
  V1 = list(v1_sigma2 = quote(66), v1_SST = quote(53)),
  V2 = list(v2_n = quote(6), v2_sigma = quote(20), v2_S = quote(2), v2_is_var = quote(TRUE)),
  V3 = list(v3_sigma = quote(6), v3_x = quote(c(3, 4, 7, 8, 9))),
  V4 = list(v4_SSR = quote(268), v4_n = quote(14), v4_k = quote(1)),
  V5 = list(v5_SSR = quote(437), v5_n = quote(13), v5_SST = quote(12)),
  V6 = list(v6_sd = quote(0.34), v6_k = quote(6)),
  V7 = list(v7_sigma2 = quote(15), v7_SSTj = quote(120), v7_Rj2 = quote(0.6)),
  B1 = list(b1_b1tilde = quote(-0.36), b1_b1hat = quote(NA), b1_b2hat = quote(-1.18), b1_delta1 = quote(-0.51)),
  B2 = list(b2_beta2 = quote(-1.17), b2_delta1 = quote(-0.26), b2_beta1 = quote(NA)),
  B3 = list(b3_b2 = quote(-1), b3_corr = quote(-1)),
  P1 = list(p1_EX = quote(4), p1_EX2 = quote(20), p1_a = quote(3)),
  P2 = list(p2_vx = quote(4), p2_vy = quote(3), p2_cov = quote(-1.9), p2_a = quote(2), p2_b = quote(-3)),
  P3 = list(p3_x = quote(c(1, 5, 7, 8)), p3_y = quote(c(3, 3, 1, 3)), p3_p = quote(c(0.2, 0.3, 0.4, 0.1))),
  T1 = list(t1_b = quote(0.54), t1_se = quote(0.05), t1_h0 = quote(0), t1_df = quote(522), t1_n = quote(NA), t1_k = quote(NA), t1_alpha = quote(0.05), t1_h1 = quote("greater"), t1_t = quote(NA)),
  T2 = list(t2_t = quote(2.4), t2_c = quote(1.68), t2_c2 = quote(NA), t2_p = quote(0.03)),
  T3 = list(t3_b = quote(0.30), t3_se = quote(0.10), t3_df = quote(60), t3_n = quote(NA), t3_k = quote(NA), t3_level = quote(0.95), t3_c = quote(NA), t3_a = quote(NA), t3_lower = quote(NA), t3_upper = quote(NA)),
  T4 = list(t4_SSRr = quote(198.311), t4_SSRur = quote(183.186), t4_q = quote(3), t4_n = quote(353), t4_k = quote(5))
)
.you_typed <- function(tag) {                                # prints the block's inputs and flags leftover examples
  ex <- .EXAMPLE_VALUES[[tag]]; if (is.null(ex)) return(invisible())
  show <- function(v) if (is.null(v)) "NULL" else paste(deparse(v, width.cutoff = 200L), collapse = " ")
  cat("  ---- YOU TYPED (check every line against the question) ----\n")
  stale <- 0
  for (n in names(ex)) {
    cur <- get0(n, envir = globalenv(), inherits = FALSE); def <- tryCatch(eval(ex[[n]]), error = function(e) NULL)
    same <- identical(show(cur), show(def)); neutral <- is.null(def) || (length(def) == 1 && (is.na(def) || def %in% c(0, 1, 0.05)))
    flag <- if (!same) "" else if (neutral) "   (left as the example)" else { stale <- stale + 1; "   <<< STILL THE EXAMPLE VALUE: change it, or NA if not given" }
    cat(sprintf("    %-11s = %s%s\n", n, show(cur), flag)) }
  if (stale) cat(sprintf("  !! %d input%s still hold%s the block's example. If the question doesn't give that number, every answer that USES it is wrong.\n     (Inputs your question doesn't need can stay as they are.)\n",
                         stale, if (stale > 1) "s" else "", if (stale > 1) "" else "s"))
  invisible(stale)
}
fx <- function(a, b, v = "X") {                                        # writes aX + b as it would appear in a question
  if (is.na(a) || is.na(b)) return(paste0("(", format(a), ")", v, " + (", format(b), ")"))   # blanks left NA: no crash
  a_s <- if (a == 1) v else if (a == -1) paste0("-", v) else paste0(format(a), v)
  if (b == 0) a_s else paste0(a_s, if (b > 0) " + " else " - ", format(abs(b))) }
get_data <- function(name) {
  if (requireNamespace("wooldridge", quietly = TRUE)) {
    e <- new.env(); data(list = name, package = "wooldridge", envir = e); get(name, e)
  } else read.csv(file.path("data", paste0(name, ".csv")))
}
## Loads every dataset the course has used (all have offline copies in data/).
for (d in c("wage1", "wage2", "ceosal1", "ceosal2", "bwght", "gpa1", "gpa2", "vote1", "campus", "rdchem",
            "mlb1", "meap93", "hprice1", "k401k", "discrim", "attend", "crime1", "sleep75", "lawsch85", "jtrain",
            "charity", "hprice2", "htv"))
  assign(d, get_data(d))
## Any other dataset: name <- get_data("name")  (needs the wooldridge package if no CSV)

## ---- FIND(): type words from the question, get the block tag -----------------
CATALOG <- list(
  c("S1",  "SOLVER sums of squares: any of SST, SSE, SSR, R^2, n + S_y^2", "sst sse ssr r2 r-squared explained unexplained fraction total sum squares residual sample variance n observations adjusted adj"),
  c("S2",  "SOLVER Var/sd/se of the slope from any mix of sigma, SSR, n, SST_x, x, S_X", "variance sd se standard error standard deviation sigma ssr sst_x sample variance x n observations var(b1 vif"),
  c("S3",  "SOLVER units: rescale y and/or x in any of the 4 log models", "units measured instead multiplied divided 1000 100 dollars thousands percent decimal new slope intercept log-log log-level level-log"),
  c("S4",  "SOLVER logs: prints the answer for all 4 log models + percent vs points", "log log-log log-level level-log percent units elasticity percentage points rises falls about"),
  c("S5",  "SOLVER probability: E[X], Var, sd(aX+b), Var(aX+bY), tables, Cor", "e[x] e[x^2] expected var(x) var(y) cov(x,y) sd(ax+b) joint distribution probability table cor(x,y) takes values with probabilities"),
  c("S6",  "SOLVER small sample: type x and y, get slope, intercept, residuals, R^2, cor ...", "sample x= y= regress by hand slope intercept residual observation predict sum sample standard deviation covariance correlation"),
  c("S8",  "SOLVER quick formulas: mean from sum/n, slope dy/dx, a GIVEN line's fitted/residual/SSR, cov/var slope, intercept from means, Cov from E[XY], E[aX+bY+c]", "sum numbers mean first element remaining slope rises line fitted residual actual given line cov var intercept means e[xy] linear expectation constant"),
  c("S7",  "SOLVER equation: prediction, change, ybar, % change, exp() for logged y", "yhat equation predicted value change rises falls sample mean ybar means intercept percent dollars"),
  c("D0",  "Data: n, mean, sd, correlation of columns", "data how many sample n rows mean average correlation cor sd standard deviation columns min max minimum maximum largest smallest median fraction share proportion women dummy covariance variance"),
  c("D1",  "Data, simple lm: slope, prediction, change, R^2, residual of row, SSE/SSR/SST", "data run lm regress ols slope predicted prediction change rises from to r-squared percentage variation explained residual row sse ssr sst explained sum of squares"),
  c("D2",  "Data: measure y or x in other units, new slope", "data units measured instead dollars thousands slope rescale percent decimal"),
  c("D3",  "Data: log-level, % change in y", "data log-level log percent change rises points"),
  c("D4",  "Data: level-log, change in y units", "data level-log log sales rise percent thousand dollars"),
  c("D5",  "Data: log-log, % change (elasticity)", "data log-log log percent elasticity rises"),
  c("D6",  "Data: sigma-hat, SST_x, standard error by hand", "data sigma standard error regression sst_x total sum squares explanatory se hand"),
  c("D7",  "Data, multiple regression: coefficient, predicted value, change holding fixed", "data multiple educ exper tenure predicted hourly wage worker years holding fixed change coefficient"),
  c("D8",  "Data, log(y) multiple regression: % change or predicted $ with exp()", "data log multiple percent predicted dollars exp hourly wage holding fixed"),
  c("D9",  "Data: predicted y at the means = mean of y", "data means mean predicted at sample means same why"),
  c("D10", "Data: omitted-variable bias, simple vs multiple, delta1, b2*delta1", "data omitted left out simple multiple delta slope regress on compute b2 bias add cigs faminc"),
  c("D11", "Data: perfect collinearity, R reports NA", "data na reports coefficient total exact linear function collinearity"),
  c("D12", "Data: t-test (any H0 value), c, p-value, decision, CI", "data t statistic test reject h0 null positive significant critical p-value confidence interval confint proportional h1 reduces increases"),
  c("D13", "Data: REG() prints everything for one regression", "data regression everything all report"),
  c("D14", "Data: se of a multiple-regression coefficient by hand (sigma-hat, SST_j, R_j^2)", "data standard error by hand coefficient sigma-hat sst_j r_j^2 r2_j degrees of freedom df residual standard error other independent variables multiple"),
  c("K20", "MC chapter 4: t distribution, alpha, choosing H1, critical values, p-values, CIs", "mlr6 normality theorem 4.1 4.2 t distribution se instead of sd standard normal simulation significance level alpha means h1 alternative reduces increases two-sided larger critical fail to reject means p-value smallest confidence interval wider 99 95 contains inside t value column statistically significant"),
  c("K19", "MC before Exam I: data types, population/sample, ceteris paribus, correlation vs causation, E/Var/Cov rules, SLR parts, fitted/residual, R commands", "cross-section time series panel population sample ceteris paribus correlation causation confounding expected value variance covariance constant dependent variable fitted residual over under predicted r command summary hist percentage point n-1"),
  c("K18", "MC: pieces of se(b_j): x_j, R_j^2 regression, sigma-hat, multicollinearity, NA rows", "x_j r_j^2 which regression gives sigma-hat estimate standard deviation of the error residual standard error matches missing values na grows without bound"),
  c("U1",  "x multiplied/divided by c: new slope", "x divided multiplied 1000 100 new slope percent decimal units"),
  c("U2",  "y multiplied by c: new slope/intercept", "y multiplied 1000 dollars cents new slope intercept units"),
  c("U3",  "log(y) model, y rescaled: new intercept", "log intercept new measured dollars thousands log(1000)"),
  c("L1",  "log-level: %dy = 100*b*dx", "log-level log percent change rises falls by about months year"),
  c("L2",  "log-log: %dy = b*%dx (elasticity)", "log-log log percent elasticity rises falls"),
  c("L3",  "level-log: dy = (b/100)*%dx", "level-log log units how many percent rises"),
  c("L4",  "log-level multiple regression: % change with several x's", "log multiple percent x1 x2 rises falls both"),
  c("M1",  "multiple regression prediction (keep intercept)", "multiple predicted value yhat at x1 x2 plug"),
  c("M2",  "multiple regression change (drop intercept)", "multiple change rises falls by how much x1 x2 intercept"),
  c("M3",  "ybar from the fitted line and the means", "sample mean ybar means intercept slope passes through point"),
  c("O1",  "OLS residual of one observation (small sample)", "sample residual observation third fourth regress by hand"),
  c("O2",  "missing residual (residuals sum to 0)", "residuals one more missing fifth sixth"),
  c("O3",  "sum of x_i * uhat_i (always 0)", "sum x residuals compute property"),
  c("O4",  "SSR from SSE and R^2", "explained sum squares sse r2 r-squared find ssr residuals"),
  c("O5",  "SST from n and sample variance", "total sum squares sst sample variance n observations"),
  c("V1",  "Var(b1) = sigma^2 / SST_x", "variance error variance sst var theorem 2.2"),
  c("V2",  "sd/se of b1 from sigma (or sigma-hat), n, S_X or S_X^2", "sd se standard error standard deviation sample variance x n observations sigma"),
  c("V3",  "sd of b1 from sigma and raw x values", "sd standard deviation x values sigma five"),
  c("V4",  "sigma^2-hat = SSR / (n-k-1)", "estimate error variance sigma2 ssr n observations"),
  c("V5",  "se(b1) from SSR, n, SST_x", "standard error se ssr sst_x n observations"),
  c("V6",  "what-if: sd/Var of b1 when the sample is k times as large, sigma doubles, x more spread, R_j^2 rises", "times as large sample sd spread same way half halve doubles triples how many times larger must new variance sigma doubles"),
  c("V7",  "multiple regression Var(bj) with Rj^2 / VIF", "variance inflation vif multicollinearity rj2 r-squared other"),
  c("B1",  "OVB formula (3.23): solve for any piece", "formula 3.23 simple multiple slope delta b1tilde b1hat b2hat b2 find coefficient"),
  c("B2",  "Bias = beta2 * delta1 (or expected simple slope)", "bias beta2 delta1 omit e[b1tilde] expected value of the simple slope true beta1"),
  c("B3",  "direction of omitted-variable bias (sign table)", "biased upward downward overstates understates omitted direction sign"),
  c("P1",  "sd(aX+b) from E[X] and E[X^2]", "e[x] e[x^2] standard deviation 3x"),
  c("P2",  "Var(aX+bY) with a covariance", "var(x) var(y) cov(x,y) var(2x"),
  c("P3",  "correlation from a joint probability table", "joint distribution p(x=x cor(x,y) table probability"),
  c("T1",  "t-test from numbers: t (H0: b = a), critical values, p-values, decisions, CIs", "t statistic se estimate reject critical value alpha df h0 h1 one-sided two-sided p-value degrees of freedom df n-k-1 critical value given"),
  c("T2",  "decision from a given t and c (or two c's), or a p-value", "given t critical value reject fail p-value alpha conclude significant at which level both alternatives"),
  c("T3",  "confidence interval (also backwards: b-hat and se from a CI; is a inside?)", "confidence interval ci 95 99 90 lower upper wider inside contains"),
  c("T4",  "F-statistic", "f statistic joint restricted unrestricted"),
  c("K1",  "MC: which candidate line is OLS (sum u, sum |u|, sum u^2)", "candidate lines four ols line sum residuals absolute squared"),
  c("K2",  "MC: zero conditional mean / MLR.4 holds or fails (something in U moves with x)", "part of u zero conditional mean e[u assumption fails holds endogenous exogenous tend to"),
  c("K3",  "MC: which variable causes omitted-variable bias", "most likely contribute omitted-variable bias ability family income id random"),
  c("K4",  "MC: what unbiased means", "unbiased theorem 2.1 e[b1 averaged many samples researchers"),
  c("K5",  "MC: x has no variation (SLR.3)", "every worker exactly same value goes wrong no variation"),
  c("K6",  "MC: heteroskedasticity (spread grows with x)", "spread grows heteroskedasticity homoskedasticity slr5 mlr5 var(u|x) fans out spread variance of the error grows"),
  c("K7",  "MC: what makes Var / se of b1 larger or smaller", "makes var larger smaller se spread out bunched sample error variance correlated other regressors"),
  c("K8",  "MC: what happens to b0, b1, R^2 when units change", "multiplied measured instead happens slope intercept r2 divided units cents months"),
  c("K9",  "MC: what does the slope mean in a log model", "what does mean 1% rise associated log elasticity interpretation constant elasticity constant percentage functional form interpret"),
  c("K10", "MC: properties always true after OLS", "always true residuals average sample means covariance select all properties"),
  c("K11", "MC: perfect collinearity / MLR.3 violations", "perfect collinearity mlr3 violate cannot estimate dollars cents exact total"),
  c("K12", "MC: what makes MLR.4 fail", "mlr4 fail endogenous left out functional form"),
  c("K13", "MC: why not add every variable", "add every variable why not too many"),
  c("K14", "MC: reading simple vs multiple slopes", "simple multiple slope reading holding fixed riding along"),
  c("K15", "MC: when omitting x2 causes no bias", "no bias when omitting uncorrelated no effect"),
  c("K16", "MC: assumptions (BLUE, Gauss-Markov), t-test and p-value concepts", "blue gauss-markov best linear unbiased assumptions mlr1 mlr5 normality p-value meaning significant"),
  c("K17", "MC: OVB stories (ability, land, motivation, income, tutoring...)", "story scenario omitted overstates understates direction")
)
EXAM2_PATH <- tryCatch(if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable())
  rstudioapi::getSourceEditorContext()$path else "", error = function(e) "")
if (!nzchar(EXAM2_PATH) || !file.exists(EXAM2_PATH)) EXAM2_PATH <- "final.R"
GO <- function(tag) {
  tag <- toupper(gsub("[][ ]", "", tag))
  if (!file.exists(EXAM2_PATH)) { cat("Ctrl+F [", tag, "] in the script.\n", sep = ""); return(invisible()) }
  n <- grep(paste0("^## \\[", tag, "\\]"), readLines(EXAM2_PATH, warn = FALSE))[1]
  if (is.na(n)) { cat("No block [", tag, "].\n", sep = ""); return(invisible()) }
  ok <- tryCatch({ rstudioapi::navigateToFile(EXAM2_PATH, line = n, column = 1); TRUE }, error = function(e) FALSE)
  cat(sprintf("  [%s] is at line %d%s\n", tag, n, if (ok) " -> cursor moved there" else " (Cmd/Ctrl+F the tag)"))
  cat("  Edit the # <-- CHANGE lines, then run the WHOLE block: Cmd+Option+T (Mac) / Ctrl+Alt+T (Win)\n")
  invisible(n)
}
## ---- matcher used by FIND() and ASK(): keywords + similarity to real past questions
##      + "question shape" rules (dataset named? log( where? x = (...) list? sigma? H0?)
.norm <- function(s) {                                   # Greek / Canvas symbols -> words
  s <- paste(s, collapse = " ")
  sub <- list(c("\u2080", "0"), c("\u2081", "1"), c("\u2082", "2"), c("\u2083", "3"), c("\u2c7c", "j"), c("\u2096", "k"))
  for (p in sub) s <- gsub(p[1], p[2], s, fixed = TRUE, useBytes = TRUE)
  s <- gsub("\\(\\s*_([0-9jk])\\s*\\)", " b\\1 ", s)            # Canvas copy: ( _1 ) -> b1
  s <- gsub("\\(\\s*_\\s*\\)\\s*\\^?\\s*2", " sigma^2 ", s)                # Canvas copy: ( _ )^2 -> sigma^2
  rep <- list(c("\u03b2\u0302", " beta hat "), c("\u03b2\u0303", " beta tilde "), c("\u03b4\u0303", " delta tilde "),
           c("\u03c3\u0302", " sigma hat "), c("\u03b2", " beta "), c("\u03b4", " delta "), c("\u03c3", " sigma "),
           c("\u00b2", "^2"), c("\u00fb", " uhat "), c("\u0177", " yhat "), c("\u2212", "-"), c("\u00b7", " * "),
           c("\u2260", " != "), c("\u03a3", " sum "), c("\u0302", " hat "), c("\u0303", " tilde "), c("\u2265", ">="), c("\u2264", "<="))
  for (p in rep) s <- gsub(p[1], p[2], s, fixed = TRUE, useBytes = TRUE)
  s <- gsub("[^ -~]", " ", s, useBytes = TRUE)                  # any other symbol -> space (works in every locale)
  s <- gsub("\\(\\s*\\)", " ", s)
  s <- gsub("(hat|tilde|beta|delta|sigma) ([0-9jk])\\b", "\\1\\2", s)
  tolower(gsub("\\s+", " ", s))
}
.DSNAMES <- local({ nm <- c("wage1", "wage2", "ceosal1", "ceosal2", "bwght", "gpa1", "gpa2", "vote1", "campus", "rdchem",
  "mlb1", "meap93", "hprice1", "k401k", "discrim", "attend", "crime1", "sleep75", "lawsch85", "jtrain", "charity", "hprice2", "htv")
  if (requireNamespace("wooldridge", quietly = TRUE)) { p <- tryCatch(data(package = "wooldridge")$results[, "Item"], error = function(e) c())
    nm <- unique(c(nm, grep("[0-9]", tolower(p), value = TRUE))) }
  nm })
.dataset_in <- function(s) {                                # which wooldridge dataset does the question name?
  for (d in .DSNAMES) {
    if (grepl("[0-9]", d) && grepl(paste0("\\b", d, "\\b"), s)) return(d)
    if (grepl(paste0("(data:?|using|load|data set|dataset|in the)\\s*\\(?", d, "\\b|\\b", d, "\\s+(data|dataset)\\b"), s)) return(d)
  }
  if (grepl("^data:|\\bdata set\\b|\\bdataset\\b|\\blm\\(|wooldridge|^same regression|using the same regression", s)) return("?")
  NA }
.strip_desc <- function(s, d) {                             # drop "salary = CEO pay in $1000s;" definitions
  cols <- tryCatch(tolower(names(get(d, envir = globalenv()))), error = function(e) c())
  s <- gsub("(?<!lm)\\([^()]*=[^()]*\\)", " ", s, perl = TRUE)
  if (length(cols)) s <- gsub(paste0("\\b(", paste(cols, collapse = "|"), ")\\s*=\\s*(?!b0|beta)[a-z=][^;.()]*[;.]?"), " ", s, perl = TRUE)
  sub("^.*variables:", "", s)
}
.rules <- function(raw) {                                   # bonus per tag from the question's shape
  s <- .norm(raw); b <- c(); add <- function(tags, v = 1) for (t in tags) b[t] <<- max(c(b[t], 0), na.rm = TRUE) + v
  has <- function(p) grepl(p, s, perl = TRUE)
  if (has("which regression gives|r\\W{0,3}_\\W{0,2}j\\W{0,4}2? measures|what is \\W{0,3}x\\W{0,3}_\\W{0,2}j|residual standard error.*which of your answers|warning about missing data"))
    return(list(bonus = c(K18 = 2.5), gate = "concept"))
  if (has("what does the \\$ do|\\$ do\\?|quick snapshot|which r command") && !has("critical value|p-value|confidence|qt\\(|pt\\(")) return(list(bonus = c(K19 = 2.5), gate = "concept"))
  if (has("simple (\\w+ )?slope") && has("lm\\(\\w+ ~ \\w+\\) gives -?[0-9.]|what'?s the simple")) return(list(bonus = c(B1 = 2.5, B2 = 0.8), gate = "numbers"))
  ds <- .dataset_in(s)
  if (!is.na(ds)) {                                          # ---------- PART III: real data ----------
    q <- if (ds != "?") .strip_desc(s, ds) else s
    h <- function(p) grepl(p, q, perl = TRUE)
    logy <- h("(regress|lm\\(|estimate|of|with)\\s*(the\\s*)?(natural\\s*)?log\\s*(\\(|of\\s)\\s*\\w+\\)?\\s*(~|on|as the dependent|=)|log\\(\\w+\\)\\s*(~|as the dependent|=)|natural log of \\w+ as the dependent|log\\(\\w+\\) as the dependent")
    logx <- h("(~|\\bon\\b|\\+)\\s*[^.?~]*\\blog\\(\\w+\\)|elasticity|\\bon log\\s+\\w+")
    if (h("^(data:?\\s*)?\\w*\\s*log\\s+\\w+\\s+on\\b|\\blog\\s+\\w+\\s+on\\b|\\blog\\(\\w+\\)\\s+on\\b|same percentage effect|constant percentage|log\\(\\w+\\)\\s*=\\s*b\\s?0")) logy <- TRUE
    if (h("log-log|constant[- ]elasticity|elasticity of")) { logy <- TRUE; logx <- TRUE } else if (h("log-level")) { logy <- TRUE; logx <- FALSE } else if (h("level-log")) { logy <- FALSE; logx <- TRUE }
    vin <- regmatches(q, regexpr("variation in (the )?\\w+", q, perl = TRUE)); rhs <- regmatches(q, regexpr("~[^)?]*", q, perl = TRUE))
    if (length(vin) && length(rhs) && h("explained by|explain") && grepl(paste0("\\b", sub("^variation in (the )?", "", vin), "\\b"), rhs, perl = TRUE))
      return(list(bonus = c(D14 = 2.5), gate = "data"))
    two  <- h("~[^?\\n]*\\+|\\bon \\w+(\\(\\w+\\))?(, \\w+(\\(\\w+\\))?)*,? and \\w+|~\\s*[^)]*\\+|\\w+, \\w+ as regressors|holding \\w+ (fixed|constant)|and \\w+ as regressors|\\bb\\s?2\\b|beta\\s?2|with and without|explained by [^.?]* and |\\w+ and \\w+ explain")
    if (h("t\\W{0,4}-?\\s?stat|\\bt value|t ratio|\\bh_?\\{?0\\b|h_0|critical value|p-value|confidence interval|confint|significan|\\breject|null hypothesis|one-sided|two-sided"))
      return(list(bonus = c(D12 = 2.5), gate = "data"))
    if (h("\\bna\\b|totexpend|their sum|equals \\w+ \\+ \\w+|= \\w+ \\+ \\w+ and regress|collinear")) add("D11", 1.6)
    else if (h("t[ -]?stat|t ratio|significan|reject|p-value|critical value|h0|null hypothesis|one-sided|two-sided|h1:")) add("D12", 1.6)
    else if (h("\\balone\\b|with and without|leaving out|leave out|delta|3\\.23|when \\w+ is added|slope when|omitted|left out|simple regression slope .* (with|larger|smaller)|regress \\w+ on \\w+\\. what is the slope \\(delta")) add("D10", 1.6)
    else if (h("sst\\W{0,3}_?\\W{0,2}j\\b|\\br\\W{0,3}_\\W{0,2}j|x\\W{0,3}_\\W{0,2}j\\b|\\bdf\\b|degrees of freedom|for the \\w+ coefficient|coefficient by hand|other independent variables") ||
             ((two || h("~[^.?]*\\+")) && h("by hand|standard error of the regression|sigma"))) add(c("D14"), 1.8)
    else if (h("standard error of the regression|sigma|error variance|sst_?x|total variation in|total sum of squares of|se\\(|standard error of the slope|standard error of b|by hand")) add(c("D6"), 1.6)
    else if (h("sample means|their (sample )?means|at the means|averages of .* into|means of .* into|passes through the means|at their (sample )?(means|averages)|at the (sample )?mean of") || grepl("=\\s*mean\\s*\\(", s)) add("D9", 1.6)
    else if (h("instead of|divided by|multipl(y|ied|ying|ication)|in cents|re-express|/\\s*100|/\\s*1000|rescal|in dollars rather|measured in")) add("D2", 1.6)
    else if (logy && logx && two && !h("elasticity|by [0-9.]+\\s*(%|percent(?!age))")) { add("D8", 1.6); add("D5", 0.6) }
    else if (logy && logx) { add("D5", 1.6); if (two) add("D8", 0.8) }
    else if (logy && two) add(c("D8"), 1.6)
    else if (logy) add(c("D3"), 1.6)
    else if (logx && two) { add("D7", 1.6); add("D4", 0.6) }
    else if (logx) add(c("D4"), 1.6)
    else if (two) add(c("D7"), 1.6)
    else if (!h("regress|\\blm\\(|ols|fitted|predicted|slope|residual|r-squared|r\\^2|explained|explain|estimate|sum of squared")) add("D0", 1.6)
    else add("D1", 1.6)
    if (h("adjusted r|everything|all the output")) add("D13", 0.8)
    return(list(bonus = b, gate = "data"))
  }
  logeq <- has("\\b(log|ln)\\s*\\(|\\blog \\w+ on\\b|\\bon log\\b|\\blog y\\b|\\blog x\\b|log-log|log-level|level-log|constant[- ]elasticity|elasticity")
  short <- has("\\bgiven\\b|\\bgave\\b|\\bwant\\b|\\bknow\\b|\\bneed\\b|\\bfind\\b")
  num <- short || grepl("(?<![a-z_^0-9.])-?[0-9]+(\\.[0-9]+)?(?![a-z_])", gsub("(!=|=|<|>)\\s*0(?![.0-9])", " ", s, perl = TRUE), perl = TRUE)
  if (has("ols criterion|criterion for fitting|interpretation of a slope coefficient|correlation (coefficient )?between x and y is -?0?\\.[0-9]+\\. what does")) return(list(bonus = c(K19 = 2.5), gate = "concept"))
  if (has("(ols|regression|fitted) line is|y-hat = -?[0-9]") && has("residual") && has("one observation|an observation|observation has|has x = |x = -?[0-9.]+ and y = ")) return(list(bonus = c(S8 = 2.5), gate = "numbers"))
  if (has("slope") && has("measured|rescaled|each value (of x )?is|multiplied by|divided by") && !has("sd\\(|standard deviation|standard error|se\\(|variance|log|data:|which (statement )?is correct|what happens")) return(list(bonus = c(U1 = 2.5, S3 = 1.5, U2 = 1), gate = "numbers"))
  if (has("e\\W{0,3}\\[\\W{0,3}x\\W{0,3}\\^\\W{0,3}2|e\\W{0,3}\\(\\W{0,3}x\\W{0,3}\\^\\W{0,3}2") && has("equals|is:|=\\s*$") && !has("-?[0-9]+\\.?[0-9]*\\s*(and|,)")) return(list(bonus = c(K19 = 2.5, S5 = 1), gate = "concept"))
  # >> recurring real-question patterns (leave-one-out review, Dec 3)
  if (has("add up to|adds up to|the mean \\(average\\) of these|mean \\(average\\) of these|what is the mean of these") && !has("probabilit")) return(list(bonus = c(S6 = 2.5, S8 = 0.8), gate = "numbers"))
  if (has("(sample )?(sd|standard deviation|variance|covariance|correlation|mean)[^.?]{0,40}(for|of) \\W{0,3}x\\W{0,3}=\\W{0,3}\\(") && !has("probabilit|e\\W{0,3}\\[")) return(list(bonus = c(S6 = 2.5, S2 = 0.5), gate = "numbers"))
  if (has("e\\W{0,3}\\[\\W{0,3}a\\W{0,3}x|e\\W{0,3}\\[\\W{0,3}xy\\W{0,3}\\]|cov\\W{0,10}\\(\\W{0,3}a_?\\W{0,3}1|cov\\w*\\W{0,10}\\(\\W{0,3}[0-9]+\\W{0,3}x|e\\[ay\\+b|e\\W{0,3}\\[\\W{0,3}a\\W{0,3}y")) return(list(bonus = c(S8 = 2.5, S5 = 1), gate = "numbers"))
  if (has("fitted (regression )?line is|for the fitted line|a fitted line is|fitted value") && has("find|compute|determine|what is") && !has("observations? lies|r\\^2|r-squared|bar|sample mean|means? of")) return(list(bonus = c(S8 = 2.5, S7 = 1), gate = "numbers"))
  if (has("^\\W*r\\W{0,3}\\^?\\W{0,3}2\\W{0,3} is:?|r\\W{0,3}\\^?\\W{0,3}2\\W{0,3} close to 0|an? r\\W{0,3}\\^?2 of")) return(list(bonus = c(K19 = 2.5, K10 = 1), gate = "concept"))
  if (has("what type of data|is an example of:?|is called the _+|^true or false: in r|in r, mean\\(|coefficient \\W{0,3}beta_?\\W{0,3}1\\W{0,3} is:?|e\\W{0,3}\\[\\W{0,3}y\\W{0,3}(\\||mid)\\W{0,3}x\\W{0,3}=\\W{0,3}x\\W{0,3}\\]\\W{0,3} equals")) return(list(bonus = c(K19 = 2.5), gate = "concept"))
  if (has("cause (the )?(ols )?(estimators?|estimates?|slope) to be biased|which of the following (can )?causes? (ols )?bias|sources? of bias")) return(list(bonus = c(K12 = 2.5, K2 = 1), gate = "concept"))
  if (has("what does \\W{0,4}(beta|b)\\W{0,6}(hat)?\\W{0,6}_?1\\W{0,6} measure|what does the (slope )?coefficient on \\w+ measure")) return(list(bonus = c(K14 = 2.5, K19 = 1), gate = "concept"))
  if (has("what does \\W{0,4}(sigma hat|sigma-hat|hat\\W{0,3}sigma)\\W{0,4} estimate|what does the standard error of the regression estimate")) return(list(bonus = c(K18 = 2.5), gate = "concept"))
  if (has("theorem 2\\.1|e\\W{0,3}\\[[^\\]]*hat[^\\]]*\\]\\W{0,3}=.{0,20}what does this mean|unbiased[^.?]*what does (this|it) mean")) return(list(bonus = c(K4 = 2.5), gate = "concept"))
  if (has("add(s|ing)? (another|one more|an extra) (x|variable|regressor|explanatory)") && has("r\\W{0,3}\\^?\\W{0,3}2|r-squared")) return(list(bonus = c(K10 = 2.5, K13 = 1), gate = "concept"))
  if (has("hat\\W{0,3}sigma|sigma.hat|sigma-hat") && has("sst\\W{0,4}_?\\W{0,3}j") && has("r\\W{0,3}_?\\W{0,3}j\\W{0,4}\\^?\\W{0,3}2") && num) return(list(bonus = c(S2 = 2.5, V7 = 1), gate = "numbers"))
  # >> concept wordings (no calculation): Chapter 4 logic, heteroskedasticity, units
  if (has("what does (this|that|the|a) (number|p-value|value|interval|result)? ?mean|what does (it|that|this) mean|what can you conclude about|which statement (is correct|best describes)|best describes the p-value|interpretation of a \\d+% confidence|interpret (a|the) (\\d+% )?confidence|not a correct statement|about the p-value|what is a p-value|meaning of (the )?p-value") &&
      has("p-value|confidence interval|significan|fail to reject|reject|h0|h_0|null|alpha") && !has("\\bt\\W{0,4}=\\s*-?[0-9].*\\bc\\W{0,4}=\\s*-?[0-9]|\\bc\\W{0,4}=\\s*-?[0-9].*\\bt\\W{0,4}=\\s*-?[0-9]|find the|compute|calculate"))
    return(list(bonus = c(K20 = 2.5, K16 = 1, T2 = 0.5), gate = "concept"))
  if (has("probability that (the|a) .*test rejects|chance (that )?(the|a) test rejects|if h_?0 is true, what|differs? from zero in either|in either direction|which (alternative|h1|h_1)|which h\\W{0,3}1 fits|classical linear model|normally distributed|normality|theorem 4\\.[12]|t statistics? (behave|pile|drift)|how do the t|histogram of t|r (function|command) (gives|computes|for)|function computes a p-value|confidence interval for each coefficient in r|confint"))
    return(list(bonus = c(K20 = 2.5, K16 = 1), gate = "concept"))
  if (has("variance of the (error|u)( term)? (changes|depends|grows|is not constant)|spread .* (grows|changes) with|heteroskedastic")) return(list(bonus = c(K6 = 2.5), gate = "concept"))
  if (has("measured in [^.?]* instead of|re-?measured") && has("slope and|r-?squared|r\\^?2|intercept and") && !has("[0-9]+\\.[0-9]+|data:")) return(list(bonus = c(K8 = 2.5, S3 = 1), gate = "concept"))
  if (has("correlation (coefficient )?(of|between [^.?]* is) -?0?\\.[0-9]+") && has("means? what|what does (this|it) (imply|mean)|imply about")) return(list(bonus = c(K19 = 2.5), gate = "concept"))
  # >> chapter 4 (t-tests, p-values, CIs) wordings: PS13-PS15, final study guide
  t4 <- has("t\\W{0,4}-?\\s?stat|\\bh_?\\{?0\\b|h_0|\\bh_?\\{?1\\b|h_1|null|reject|significan|alpha|critical value|p-value|confidence interval|\\bdf\\b|degrees of freedom|one-sided|two-sided|alternative")
  if (t4 && has("what do you conclude|which conclusions? (is|are) correct|which statement is correct|conclude at") && has("\\bt\\W{0,4}=\\s*-?[0-9]") && has("\\bc\\W{0,4}=\\s*-?[0-9]"))
    return(list(bonus = c(T2 = 2.5, T1 = 0.8), gate = "numbers"))
  if (has("mlr ?6|normality|n\\W{0,3}\\(0,\\s?1\\)") || (has("simulation|histogram") && has("\\bt\\b|t\\W{0,4}-?\\s?stat|standard error|\\bse\\b|normal"))) return(list(bonus = c(K20 = 2.5), gate = "concept"))
  if (has("p-value\\W{0,5}(is|=|of)\\s*0?\\.[0-9]")) return(list(bonus = c(T2 = 2.5, T1 = 1), gate = "numbers"))
  if (t4 && has("significance level of|what does a significance level|simulation|histogram|which alternative|alternative hypothesis fits|which r command|why is the two-sided|why\\?|t value|what does this mean|what happens at the|mlr ?6|normality|n\\W{0,3}\\(0,\\s?1\\)|has a \\W{0,3}t\\W{0,3} distribution|what is (a|the) p-value|p-value (means|is the)|wider|interpret"))
    return(list(bonus = c(K20 = 2.5, K16 = 0.8), gate = "concept"))
  if (t4 && has("confidence interval|\\bci\\b") && num) return(list(bonus = c(T3 = 2.5, T1 = 0.8), gate = "numbers"))
  if (t4 && num && has("find the (positive )?(critical value|\\W{0,3}t\\W{0,3}-?\\s?stat|p-value)|how many degrees of freedom|degrees of freedom does"))
    return(list(bonus = c(T1 = 2.5, T2 = 0.8), gate = "numbers"))
  if (has("what does the -?[0-9.]+ mean") && length(gregexpr("[+-]\\s*-?[0-9.]+\\s*(\\\\,)?\\s*\\\\?(text\\{)?[a-z]", s)[[1]]) >= 2 && !has("log")) return(list(bonus = c(K14 = 2.5, K9 = 0.5), gate = "concept"))
  # >> concept wordings from the Exam II concept-notes page (study guide, Exam I, PS, quizzes)
  if (has("predict\\w*\\s+(a\\s+)?(natural\\s+)?log\\s*\\(?\\w*\\)?\\s*(=|of|is)\\s*-?[0-9.]+|predicted log\\s*\\(?\\w*\\)?\\s*(=|of|is)\\s*-?[0-9.]+")) return(list(bonus = c(S8 = 2.5, S7 = 0.8), gate = "numbers"))
  if (has("what is (the )?delta|find (the )?delta|solve for delta|what is \\W{0,3}delta") && num) return(list(bonus = c(B1 = 2.5, B2 = 1), gate = "numbers"))
  if (has("police|ice[- ]cream|drown") && has("correlat") && !has("error term|part of u|omitted|exogenous|bias|left out")) return(list(bonus = c(K19 = 2.5, K17 = 1), gate = "concept"))
  if (has("\\bmu\\b|mu-y|population (mean|quantity|parameter)") && has("y-bar|ybar|sample|random")) return(list(bonus = c(K19 = 2.5, K18 = 1), gate = "concept"))
  if (has("sample variance (divides|is computed)|divides? the sum of squared deviations")) return(list(bonus = c(K19 = 2.5), gate = "concept"))
  if (has("var\\w*\\s*\\(?\\s*(annual )?income\\s*\\|\\s*age")) return(list(bonus = c(K19 = 2.5), gate = "concept"))
  if (has("what goes wrong|every (worker|observation|person) (in the sample )?has exactly")) return(list(bonus = c(K5 = 2.5), gate = "concept"))
  if (has("which changes? (would )?make|why (do we )?prefer")) return(list(bonus = c(K7 = 2.5), gate = "concept"))
  if (has("times its (ols )?residual|each x value times")) return(list(bonus = c(K10 = 2.5), gate = "concept"))
  if (has("(is|are) (part of|in) \\(?u\\b") && !has("which assumption|direction|biased (up|down)|overstat|understat")) return(list(bonus = c(K2 = 2.5, K17 = 0.8), gate = "concept"))
  if (has("lies? exactly on the (ols )?line|every observation lies")) return(list(bonus = c(K19 = 2.5), gate = "concept"))
  if (has("r\\^?2\\s*=\\s*0?\\.[0-9]+") && has("which (statement )?is correct") && !has("sst|ssr|sse")) return(list(bonus = c(K19 = 2.5), gate = "concept"))
  if (has("when (is there|does this cause|does omitting) no|no omitted-variable bias")) return(list(bonus = c(K15 = 2.5), gate = "concept"))
  if (has("which reading|holding \\w+ fixed it'?s")) return(list(bonus = c(K14 = 2.5), gate = "concept"))
  if (has("r\\W{0,3}_?\\W{0,2}j\\W{0,3}\\^?2? (gets close to|approaches|->|goes to)?\\s*1\\b|as r\\w*\\^?2\\s*(->)?\\s*1")) return(list(bonus = c(K18 = 2.5), gate = "concept"))
  if (has("what'?s df|why subtract more|df.*why")) return(list(bonus = c(K18 = 2.5, S2 = 0.5), gate = "concept"))
  if (has("sigma hat unbiased|unbiased for sigma\\b")) return(list(bonus = c(K18 = 2.5), gate = "concept"))
  if (has("does .?best.? mean|best means|what does best")) return(list(bonus = c(K16 = 2.5), gate = "concept"))
  if (has("which (statement )?is correct|what happens") && has("multiplied by|re-measured|measured in \\w+ instead|instead of") && !has("log")) return(list(bonus = c(K8 = 2.5, U1 = 0.8), gate = "concept"))
  # >> PART II: numbers in the question
  if (has("residuals?[^.?]*-?[0-9.]+\\s*,\\s*-?[0-9.]+") && has("one more|missing|final|last|\\?\\s*[.,]|, \\?|(sixth|fifth|seventh|last) residual")) add("O2", 1.6)
  if (has("\\bx\\s*=\\s*[\\[(]\\s*-?[0-9]") && has("\\by\\s*=\\s*[\\[(]\\s*-?[0-9]|sample (standard deviation|variance|mean) of x")) add(c("S6"), 1.4)
  pts <- has("\\([0-9.-]+\\s*,\\s*[0-9.-]+\\)\\s*,\\s*\\([0-9.-]+\\s*,\\s*[0-9.-]+\\)") || (has("\\bx\\s*=\\s*[\\[(]\\s*-?[0-9]") && has("\\by\\s*=\\s*[\\[(]\\s*-?[0-9]"))
  if (has("x and y (lists?|values|data|points)|lists? of x|x list|raw x and y")) pts <- TRUE
  if (length(gregexpr("=\\s*[\\[(]\\s*-?[0-9.]+\\s*,", s)[[1]]) >= 2 || has("same (eight|\\w+) (students|observations|data points|people|firms)")) pts <- TRUE
  if (pts) { add("S6", 1.8); num <- TRUE }
  if (has("\\bx\\s*=\\s*[\\[(]|x takes the values|x values") && has("sigma|error (standard deviation|variance)|ssr")) add(c("S2"), 1.6)
  if (has("correlation") && has("covariance|cov\\s*\\(|s_?\\{?xy")) add("S5", 1.8)
  if (has("lies exactly on|all .* on the (ols )?line|perfect(ly)? fit")) add("S1", 1.6)
  if (has("var\\}\\s*\\(\\s*[xy]\\s*\\)\\s*=\\s*-?[0-9]|cov\\}\\s*\\(\\s*x\\s*,\\s*y\\s*\\)\\s*=|sd\\}\\s*\\(\\s*x") && !has("var\\}\\s*\\(\\s*x\\s*\\)\\s*\\\\?\\)?\\.?\\s*find the ols|ols slope")) add("S5", 1.4)
  if (has("e\\s*[(\\[]\\s*x|e\\s*[(\\[]\\s*y|var\\s*\\(\\s*[xy]\\b\\s*\\)\\s*=\\s*-?[0-9]|cov\\s*\\(\\s*x\\s*,\\s*y\\s*\\)\\s*=\\s*-?[0-9]|probabilit|joint (distribution|probability)|takes (the )?values|sd\\s*\\(\\s*-?[0-9]*\\s*x\\b|deviation of -?[0-9]*x|var\\[")) add(c("S5"), 1.6)
  if (has("\\bvif\\b|inflation|r_?j\\b|r_?j\\^2|regressing x_?[0-9] on (all )?the other|on all other explanatory")) add("V7", 1.8)
  if (has("times (larger|as large|smaller)|doubl|quadrupl|tripl|sample size (doubles|is|falls|is cut)|sample were|(cut|reduce)\\w* (the sample|n) in half|sample (is |gets )?(cut in half|halved)|half as (large|big)|halve the (sd|standard)|cut (the )?(sd|standard deviation|standard error) in half|how (many times|large) (larger|must)|how many observations|observations (would be |are )?needed|sample size (would be |is )?needed")) add(c("V6"), if (has("new (sd|var|variance|standard)|what is the new|by what factor|needed")) 2.2 else 1.4)
  nnum <- length(gregexpr("=\\s*-?[0-9]*\\.?[0-9]+", s)[[1]]) * grepl("=\\s*-?[0-9]*\\.?[0-9]+", s)
  if (nnum >= 2 && has("delta ?(1|tilde)|tilde|3\\.23|short regression|long regression|omit|leaving out|left out|bias|delta(?! ?(y|x|hat))")) add(c("B1", "B2"), 1.6)
  if (num && has("delta ?(y|hat ?y)\\s*=|predicted change|change in y|delta y")) add("S7", 1.6)
  if (has("confidence interval")) add("T3", 1.6)
  ttest <- has("t[ -]?stat|\\bt\\s*=|critical|degrees of freedom|\\bdf\\b|p-value|h0|null|reject|significan|one-sided|two-sided|one-tailed")
  if (num && ttest) add(c("T1", "T2"), 1.7)
  if (has("equals \\w+ \\+ \\w+|= \\w+ \\+ \\w+ (to|and)|their sum|total of the two")) add(c("D11", "K11"), 1.6)
  if (has("sign of the bias|upward or downward|biased which way|(positive|negative)(ly)? correlated|corr\\s*\\([^)]*\\)\\s*[<>]|beta2 (is )?(positive|negative|[<>])")) add("B3", 1.6)
  ssonly <- has("\\bssr\\b") && has("observations|\\bn\\s*=") && !has("\\bsse\\b|\\bsst\\b|r\\^2|r-squared|r2\\b|explained|variance of (y|the dependent)")
  if (num && ssonly) add("S2", 1.8)
  # se of a NAMED coefficient with no numbers given (e.g. "for the educ coefficient", copied without its Data: line) -> by hand on data
  if (nnum == 0 && has("coefficient|\\bb_?\\{?j|beta\\w*\\s*_?\\s*j") && has("\\bse\\b|se\\s*\\(|standard error|sst_?\\s*j|r_?\\s*j") && has("for the [a-z]\\w* coefficient|coefficient on [a-z]\\w*|\\blm\\("))
    { add("D14", 3.2); num <- FALSE }
  if (num && !ssonly && !pts && has("\\bsse\\b|\\bssr\\b|\\bsst\\b(?!_?x)|r\\^2|r-squared|r2\\b|explained|sum of squares|sample variance of (y|the dependent)") &&
      !has("sigma|se\\s*\\(|sd\\s*\\(|standard error|sst_?x|vif")) add(c("S1"), 1.4)
  if (num && logeq && has("dollars|in levels|predicted (hourly )?(wage|price|salary|y)\\b") && has("=\\s*-?[0-9.]+\\s*[+-]") && !has("percent|%")) add("S7", 1.8)
  if (has("you add|adding|add an?|include an?") && has("no effect on y|irrelevant|has no effect")) add("K13", 2.2)
  if (num && has("tilde|simple[- ]regression slope|short regression") && has("multiple[- ]regression|beta hat|b1hat|long regression") && !has("population|true")) add("B1", 1.2)
  if (num && !logeq && !has("percent|%") && has("x_?1\\b.*x_?2\\b") && has("change|up|down|rises|falls|predict")) add("S7", 1.2)
  if (num && !ttest && !has("correlation") && has("sigma|sst_?x|sst_?[0-9j]|se\\s*\\(|sd\\s*\\(|standard error|standard deviation of the slope|variance of the (ols )?slope|error variance|var\\s*\\(\\s*b|s_?x")) add(c("S2"), 1.2)
  if (has("measured in|instead|divided by|multiplied by|re-measured|in cents|in thousands|decimals?\\b|in months|converted|units"))
    add(if (num && !has("what happens|which (statement|estimates|coefficient)|does .* change|affects")) c("S3") else c("K8"), 1.4)
  if (num && logeq && has("percent|%|how much|by how many|change") && !has("what does .* mean|interpret|in which model"))
    { if (has("x_?2\\b|, x_?[0-9]")) { add("L4", 1.8); add("S4", 1.0) } else add("S4", 1.4) }
  if (num && !logeq && has("by (about )?what percent") && has("x_?2\\b")) add("L4", 1.4)
  if (num && has("percentage[- ]point|from [0-9.]+% to [0-9.]+%|rises from [0-9.]+%|falls from [0-9.]+%")) add("S4", 1.4)
  if (num && !logeq && has("yhat|y-hat|-hat\\s*=|\\bhat\\s*=|=\\s*-?[0-9.]+\\s*[+-]\\s*[0-9.]+\\s*\\*?\\s*[a-z]|y-bar|ybar|mean of y|sample mean of y|intercept\\?")) add(c("S7"), 1.2)
  # >> PART I: concepts / multiple choice
  if (has("part of u|error term|e\\s*\\(\\s*u|zero conditional|exogenous|endogenous|mlr\\.?\\s*4|slr\\.?\\s*4|key assumption")) add(c("K2", "K12"), 1.6)
  if (has("leav(es|ing) out|left out|omit|leave out") && has("bias|overstate|understate|too (high|low)|upward|downward|direction|up or down|likely:|most likely|slope (on \\w+ )?is:|correlated")) add(c("B3", "K17"), 1.4)
  if (has("which (omitted )?(variable|factor).*(bias|left out)|most likely to (cause|contribute)|two conditions|omitted factor")) add("K3", 1.4)
  if (has("theorem 2\\.1|e\\s*\\[\\s*b1\\s*\\]\\s*=|e\\s*\\(\\s*b1\\s*\\)\\s*=")) add("K4", 1.6)
  if (has("unbiased|many (random )?samples|simulation|center of the sampling|e\\s*\\(\\s*b1\\s*\\)\\s*=|beta hat 1\\s*\\)\\s*=|e\\s*\\(\\s*\\(?\\s*b1")) add("K4", 1.2)
  if (has("same (value|number)|does not vary|no variation|everyone in the sample has|all .* have the same")) add("K5", 1.4)
  if (has("heteroskedast|homoskedast|var\\s*\\(\\s*u|spread .* (grows|fans|increases)|fans out|variance of the error grows")) add("K6", 2.0)
  if (!num && !has("which assumption|var\\s*\\(\\s*u") && has("standard error|var\\s*\\(|variance|precise|precision|sd\\s*\\(") && has("increase|reduce|decrease|larger|smaller|which|what happens|more precise|better|doubles")) add("K7", 1.2)
  if ((!num && has("elasticity|functional form|percentage effect|match the model|means:")) || (logeq && has("mean(s)?\\s*[:?]|interpret")) || has("interpret|what does (the )?-?[0-9.]+ ?(\\w+ )?mean|what does (the )?(slope|coefficient|estimate|beta\\w*|b1) .*mean|in which model|which model")) { add("K9", 1.8); if (has("means\\s*:|mean\\?|interpret")) num <- FALSE }
  if (has("constant percentage|functional form implies|elasticity of y with respect")) add("K9", 0.6)
  if (has("always (true|holds)|algebraic propert|residuals sum|pass(es)? through|average of the fitted|true or false: the (sample covariance|average)|not an algebraic")) add("K10", 1.4)
  if (has("perfect(ly)? collinear|exact linear|mlr\\.?\\s*3|(dollars|cents|thousands|years|months) and (its |the )?\\w* ?\\w* in (cents|dollars|thousands|months|years)|in dollars and .*thousands|total ad|total .*spending|more explanatory variables than|observations and [0-9]+ explanatory|squared in the same|high but not perfect")) add("K11", 2.0)
  if (has("irrelevant|every (available )?variable|too many|over-?control")) add("K13", 2.0)
  if (has("holding (\\w+ )?(other )?(\\w+ )?(fixed|constant)(?! in)") && !has("holding everything else fixed|which change makes")) add("K14", 1.0)
  if (has("ceteris paribus|partialling|partial(l)?ing-out|measure\\?|why does the coefficient .* change|controlling for|simple and multiple .* (same|equal)")) add("K14", 1.3)
  if (has("no bias|cause no|not biased|biased or not|uncorrelated with every|no effect on y") && !has("you add|adding|add an?\\b|include an?\\b")) add("K15", 1.9)
  if (!num && has("\\bblue\\b|gauss-markov|normality|mlr\\.?\\s*6|classical linear|t statistic measures|distribution of|p-value (means|is)|small p-value|statistically significant|reject h|when do you reject")) add("K16", 1.4)
  if (has("minimi[sz]e|least squares estimates|candidate lines")) add("K1", 1.6)
  if (!num || has("which statement|true or false|is best|is:|equals:|means:|always:|represents:|measures:|because:"))
    if (has("cross-section|time series|panel|population|ceteris paribus|causation|confound|\\$ do|summary\\(|r command|dividing by|is best described|independent, then|correlation (between two variables )?(is )?always|always lies|fitted value .* is:|residual .*(equals|means)|r\\^2 (is:|close)|decomposes|residuals .* always|dependent variable is|error term \\\\?\\(?u\\\\?\\)? represents|slope .* measures|estimate .* because|can be written as|ice-cream|ice cream|intercept .* affects the change|e\\[c\\]|expected value .* equals|variance of a random variable|compared with the covariance|point .*bar") && !has("exogenous|key assumption|unbiased|t statistic|e\\s*\\(\\s*u"))
      { add("K19", 2.2); num <- FALSE }
  if (has("can cause (the )?ols( estimators?)? (to be )?biased|which (of the following )?(can )?cause.* bias")) add("K12", 3)
  if (has("would you expect|expect the (simple|multiple)") && has("\\bse\\b|standard error|variance")) add("K7", 2.2)
  if (has("add up to (one|1|100)|sum to (one|1|100)|must (one of .* )?be omitted|why must one")) add("K11", 2.4)
  if (has("which regression gives r_?j|r_?j\\^?2? (measures|comes|from)|what is x_?j|sigma hat estimate|what does sigma hat|r_?j\\^?2? gets close to 1|residual standard error|missing (data|values)|\\bna\\b\\)?.*drops")) add("K18", 2.2)
  if (!num && has("r-squared|r\\^2|r2\\b")) add(c("K10", "K13"), 0.8)
  list(bonus = b, gate = if (num) "numbers" else "concept")
}
.tok <- function(s) {
  s <- .norm(s); s <- gsub("\\([^()]*=[^()]*\\)", " ", s)            # drop "(var = definition)" lists
  w <- strsplit(gsub("[^a-z0-9\\^\\-]+", " ", s), " +")[[1]]
  stop <- c("the","of","in","by","a","an","and","to","is","what","does","when","how","are","at","on","for","with",
    "its","that","this","be","as","or","if","about","run","use","give","round","hundredths","regression","regress",
    "find","value","values","which","statement","correct","it","can","you","your","than","from","then","so","into",
    "all","apply","select","each","their","they","there","these","those","one","more","has","have","gives","given")
  w[nchar(w) > 1 & !(w %in% stop) & !grepl("^[0-9.\\-]+$", w)]
}
.ask_index <- function() {
  docs <- c(EXAMPLES$text, sapply(CATALOG, function(e) paste(e[2], e[3])))
  tags <- c(EXAMPLES$tag, sapply(CATALOG, `[`, 1))
  toks <- lapply(docs, .tok); vocab <- unique(unlist(toks))
  df <- sapply(vocab, function(v) sum(vapply(toks, function(t) v %in% t, TRUE)))
  idf <- log((length(docs) + 1) / (df + 1)) + 1
  vec <- lapply(toks, function(t) { tf <- table(t); v <- (1 + log(as.numeric(tf))) * idf[names(tf)]; v / sqrt(sum(v^2)) })
  list(tags = tags, vec = vec, idf = idf)
}
.kw_scores <- function(words) {
  stop <- c("the","of","in","by","a","an","and","to","is","what","does","when","how","are","at","on",
            "for","with","its","that","this","be","as","or","if","about","run","use","give","round","hundredths",
            "regression","regress","find","value","values","x","y","which","statement","correct","happens")
  w <- unique(tolower(strsplit(gsub("[?.:;()\"']", " ", words), "[ ,]+")[[1]])); w <- w[nchar(w) > 1 & !(w %in% stop)]
  txt <- sapply(CATALOG, function(e) tolower(paste(e[1], e[2], e[3])))
  if (!length(w)) return(setNames(rep(0, length(txt)), sapply(CATALOG, `[`, 1)))
  hit <- matrix(sapply(w, function(x) grepl(x, txt, fixed = TRUE)), nrow = length(txt))
  idf <- log((length(txt) + 1) / (colSums(hit) + 0.5)); sc <- as.vector(hit %*% pmax(idf, 0))
  if ("data" %in% w) sc <- sc * ifelse(grepl("^D", sapply(CATALOG, `[`, 1)), 1.6, 1)
  setNames(sc, sapply(CATALOG, `[`, 1))
}
.knn_scores <- function(text) {
  if (!exists(".ASKIDX", envir = globalenv())) assign(".ASKIDX", .ask_index(), envir = globalenv())
  ix <- get(".ASKIDX", envir = globalenv())
  q <- .tok(text); q <- q[q %in% names(ix$idf)]
  if (!length(q)) return(c())
  tf <- table(q); qv <- (1 + log(as.numeric(tf))) * ix$idf[names(tf)]; qv <- qv / sqrt(sum(qv^2))
  sims <- sapply(ix$vec, function(v) sum(v[names(qv)] * qv, na.rm = TRUE))
  tapply(sims, ix$tags, function(s) { s <- sort(s, decreasing = TRUE); s[1] + 0.3 * ifelse(length(s) > 1, s[2], 0) })
}
FIND <- function(words, go = TRUE) {
  words <- paste(words, collapse = " "); nw <- .norm(words)
  a <- .kw_scores(nw); b <- .knn_scores(nw); r <- .rules(words)
  if (!length(b)) b <- setNames(0, names(a)[1])
  tags <- union(names(a), names(b)); A <- a[tags]; B <- b[tags]; A[is.na(A)] <- 0; B[is.na(B)] <- 0
  R <- setNames(rep(0, length(tags)), tags); R[intersect(names(r$bonus), tags)] <- r$bonus[intersect(names(r$bonus), tags)]
  if (max(A) == 0 && max(B) == 0 && max(R) == 0) { cat("No match. Try other words from the question.\n"); return(invisible()) }
  sc <- A / max(A, 1e-9) + B / max(B, 1e-9) + R
  isD <- grepl("^D", tags)
  if (r$gate == "data") sc[!isD] <- sc[!isD] * 0.35
  if (r$gate == "numbers") { sc[isD] <- sc[isD] * 0.5; sc[grepl("^K", tags)] <- sc[grepl("^K", tags)] * 0.8 }
  if (r$gate == "concept") sc[isD | grepl("^[SOVPT]", tags)] <- sc[isD | grepl("^[SOVPT]", tags)] * 0.6
  if (grepl("omit|overstat|understat|bias", nw)) { bt <- tags %in% c("B1","B2","B3","K3","K12","K15","K17"); sc[bt] <- sc[bt] * 1.15 }
  o <- names(sort(sc, decreasing = TRUE))[1:4]
  if (!go) return(invisible(o))
  title <- setNames(sapply(CATALOG, `[`, 2), sapply(CATALOG, `[`, 1))
  for (t in o) cat(sprintf("  [%s]  %-72s\n", t, title[t]))
  GO(o[1])
  cat(sprintf("  Not it? GO(\"%s\")  or  GO(\"%s\")\n", o[2], o[3]))
  invisible(o)
}
## ASK(): copy the WHOLE question (Mac: Cmd+C, Windows: Ctrl+C), then type ASK() in the Console.
ASK <- function(question = NULL) {
  # Two ways:  ASK()                -> reads the question you copied (Mac Cmd+C / Windows Ctrl+C)
  #            ASK("paste it here")  -> uses the text inside the quotes
  if (!is.null(question)) txt <- paste(question, collapse = " ") else
  txt <- tryCatch({
    if (.Platform$OS.type == "windows") paste(utils::readClipboard(), collapse = " ")
    else if (Sys.info()[["sysname"]] == "Darwin") paste(suppressWarnings(system2("pbpaste", stdout = TRUE, stderr = FALSE)), collapse = " ")
    else paste(readLines(pipe("xclip -o -selection clipboard"), warn = FALSE), collapse = " ")
  }, error = function(e) "")
  key <- if (Sys.info()[["sysname"]] == "Darwin") "Cmd+C" else "Ctrl+C"
  clean <- trimws(gsub("\\s+", " ", txt))
  if (length(strsplit(clean, " ")[[1]]) < 3 || nchar(clean) < 12) {
    cat(sprintf("ASK got only: \"%s\" (not a full question)\n", substr(clean, 1, 40)))
    cat(sprintf("Highlight the WHOLE question, press %s, then ASK() again.\n", key))
    cat("Or put it in quotes:  ASK(\"...the question...\")\n"); return(invisible()) }
  cat("Question:", substr(clean, 1, 110), "...\n")
  FIND(txt)
}

## ---- NUMS(): pull the numbers out of the question ---------------------------
## NUMS()  copy the question (Cmd+C / Ctrl+C), type NUMS() -> every number in it, labelled,
##         lists already written as c(...). Copy from there instead of retyping.
.clip_text <- function() tryCatch({
  if (.Platform$OS.type == "windows") paste(utils::readClipboard(), collapse = " ")
  else if (Sys.info()[["sysname"]] == "Darwin") paste(suppressWarnings(system2("pbpaste", stdout = TRUE, stderr = FALSE)), collapse = " ")
  else paste(readLines(pipe("xclip -o -selection clipboard"), warn = FALSE), collapse = " ")
}, error = function(e) "")
.NUM_RE <- "-?(?:\\d+(?:\\.\\d+)?|\\.\\d+)"
.lab_key <- function(l) {                                   # "\(\hat\sigma\)" / "R^2" / "SST_x" -> sigma / r2 / sstx
  l <- tolower(l); l <- gsub("\\\\(mathrm|text|operatorname)", "", l, perl = TRUE)
  l <- gsub("[\\\\{}()\\[\\] ]", "", l, perl = TRUE); l <- gsub("-squared|squared", "^2", l)
  hat <- grepl("hat", l); til <- grepl("tilde", l); l <- gsub("hat|tilde", "", l)
  l <- gsub("[_^]", "", l)
  l <- sub("^sigma2$", "sigma2", l); l <- sub("^(var|variance)\\(?u\\)?$", "sigma2", l)
  if (grepl("^beta[0-9]$", l)) l <- paste0("b", substring(l, 5), if (til) "tilde" else if (hat) "hat" else "")
  if (grepl("^delta[0-9]?$", l)) l <- "delta1"
  sub("^s?st([xj0-9])$", "sst\\1", l)
}
.lab_show <- function(l) .lab_show0(gsub("\\\\(hat|tilde)\\s*\\\\?([a-z]+)", "\\2-\\1", l, perl = TRUE))
.lab_show0 <- function(l) gsub("[\\\\{}]", "", gsub("\\\\(mathrm|text|operatorname)\\{([^}]*)\\}", "\\2", l, perl = TRUE), perl = TRUE)
.asciify <- function(s) {                                   # Canvas symbols -> LaTeX-style ASCII (any locale)
  s <- paste(s, collapse = " ")
  rp <- list(c("\u03c3\u0302", "\\hat\\sigma"), c("\u03b2\u0302", "\\hat\\beta"), c("\u03b2\u0303", "\\tilde\\beta"),
             c("\u03b4\u0303", "\\tilde\\delta"), c("\u03c3", "\\sigma"), c("\u03b2", "\\beta"), c("\u03b4", "\\delta"),
             c("\u00b2", "^2"), c("\u2080", "_0"), c("\u2081", "_1"), c("\u2082", "_2"), c("\u2083", "_3"), c("\u2c7c", "_j"),
             c("\u2212", "-"), c("\u0177", "yhat"), c("\u00fb", "uhat"), c("\u00b7", "*"), c("\u0302", ""), c("\u0303", ""))
  for (p in rp) s <- gsub(p[1], p[2], s, fixed = TRUE, useBytes = TRUE)
  gsub("[^ -~]", " ", s, useBytes = TRUE)
}
.qnums <- function(txt) {                                   # numbers in a question, labelled where possible
  s <- gsub("\\s+", " ", .asciify(txt))
  lists <- list(); lab <- data.frame(label = character(), key = character(), value = character(), stringsAsFactors = FALSE)
  lre <- paste0("([A-Za-z\\\\_^{}]+)\\s*\\)?\\s*=\\s*\\\\?\\(?\\s*\\\\?[\\[(]\\s*(", .NUM_RE, "(?:\\s*,\\s*", .NUM_RE, "){2,})\\s*\\\\?[\\])]")
  m <- gregexpr(lre, s, perl = TRUE)[[1]]
  if (m[1] > 0) { for (i in seq_along(m)) { hit <- substr(s, m[i], m[i] + attr(m, "match.length")[i] - 1)
      g <- regmatches(hit, regexec(lre, hit, perl = TRUE))[[1]]
      lists[[length(lists) + 1]] <- list(label = .lab_show(g[2]), key = .lab_key(g[2]), values = gsub("\\s*,\\s*", ", ", g[3])) }
    s <- gsub(lre, " [list] ", s, perl = TRUE) }
  s <- gsub("(\\d{1,3}),(\\d{3})(?![\\d,])", "\\1\\2", s, perl = TRUE)   # 1,050 -> 1050 (outside lists)
  sre <- paste0("([A-Za-z\\\\][A-Za-z0-9\\\\_^{}]*(?:\\s*[_^]\\s*\\{?\\w+\\}?)?)\\s*\\\\?\\)?\\s*(?:=|\\bis\\b|\\bequals\\b)\\s*\\\\?\\(?\\s*(", .NUM_RE, ")(%?)")
  m <- gregexpr(sre, s, perl = TRUE)[[1]]
  if (m[1] > 0) for (i in seq_along(m)) { hit <- substr(s, m[i], m[i] + attr(m, "match.length")[i] - 1)
    g <- regmatches(hit, regexec(sre, hit, perl = TRUE))[[1]]
    if (tolower(g[2]) %in% c("and", "of", "the", "that", "it", "which", "this", "slope", "value", "hat", "yhat", "y-hat")) next
    lab[nrow(lab) + 1, ] <- c(.lab_show(g[2]), .lab_key(g[2]), paste0(g[3], g[4])) }
  g <- regmatches(s, regexec(paste0("\\bfrom\\s+\\$?(", .NUM_RE, "%?)\\s+to\\s+\\$?(", .NUM_RE, "%?)"), s, perl = TRUE))[[1]]
  if (length(g)) { lab[nrow(lab) + 1, ] <- c("from", "from", g[2]); lab[nrow(lab) + 1, ] <- c("to", "to", g[3]) }
  for (p in list(c("(\\d+) observations", "n"), c("sample of (\\d+)", "n"), c("\\bn\\s*=\\s*(\\d+)", "n"))) {
    g <- regmatches(s, regexec(p[1], s, perl = TRUE))[[1]]
    if (length(g) && !(p[2] %in% lab$key)) lab[nrow(lab) + 1, ] <- c("n", p[2], g[2]) }
  eq <- NULL                                                # "y-hat = 4 + 2.9 x1 - 0.6 x2" -> b0 and slopes
  ere <- paste0("=\\s*(", .NUM_RE, ")((?:\\s*[-+]\\s*", "(?:\\d+(?:\\.\\d+)?|\\.\\d+)", "\\s*\\\\?,?\\s*\\*?\\s*(?:log\\s*\\(?\\s*)?[A-Za-z][\\w]*\\)?)+)")
  g <- regmatches(s, regexec(ere, s, perl = TRUE))[[1]]
  if (length(g)) { tm <- regmatches(g[3], gregexpr("[-+]\\s*(?:\\d+(?:\\.\\d+)?|\\.\\d+)", g[3], perl = TRUE))[[1]]
    eq <- list(b0 = g[2], b = paste(gsub("\\s|\\+", "", tm), collapse = ", ")) }
  allnum <- regmatches(s, gregexpr(paste0("(?<![\\w.^_])", .NUM_RE, "%?"), s, perl = TRUE))[[1]]
  list(lab = lab, lists = lists, eq = eq, all = allnum)
}
NUMS <- function(question = NULL) {
  q <- if (is.null(question)) .clip_text() else paste(question, collapse = " ")
  if (nchar(trimws(q)) < 5) { cat("Nothing on the clipboard. Copy the question first, or NUMS(\"...\").\n"); return(invisible()) }
  r <- .qnums(q)
  cat("Numbers in the question (copy these, don't retype):\n")
  for (i in seq_len(nrow(r$lab))) cat(sprintf("  %-12s = %s%s\n", r$lab$label[i], r$lab$value[i],
      if (grepl("%", r$lab$value[i])) "   <- a percent: check if the box wants 0.xx or xx" else ""))
  for (l in r$lists) cat(sprintf("  %-12s = c(%s)\n", l$label, l$values))
  if (!is.null(r$eq)) cat(sprintf("  equation:    intercept = %s   slopes = c(%s)\n", r$eq$b0, r$eq$b))
  if (length(r$all)) cat("  every number:", paste(r$all, collapse = "  "), "\n")
  if (!nrow(r$lab) && !length(r$lists) && !length(r$all)) cat("  (none)\n")
  invisible(r)
}

## ---- STATS(), REG(), OVB(), FTEST(): one-call reports --------------------------
STATS <- function(data, vars) {
  cat(sprintf("\n--- STATS: dataset has n = %d rows ---\n", nrow(data)))
  for (v in vars) { x <- data[[v]]
    cat(sprintf(">>> ANSWER %-14s n=%d  mean=%.2f  sd=%.2f  var=%.2f\n", v, sum(!is.na(x)),
                mean(x, na.rm = TRUE), sd(x, na.rm = TRUE), var(x, na.rm = TRUE))) }
  if (length(vars) > 1) { cat("    correlation matrix:\n"); print(round(cor(data[vars], use = "complete.obs"), 4)) }
}
REG <- function(formula, data, at = NULL, from = NULL, to = NULL, row = NULL,
                test = NULL, h0 = 0, alpha = 0.05, level = 0.95) {
  fit <- lm(formula, data = data); s <- summary(fit); ct <- coef(s)
  n <- nobs(fit); df <- fit$df.residual; k <- length(coef(fit)) - 1
  yname <- deparse(formula[[2]]); logy <- grepl("^log\\(", yname)
  ci <- confint(fit, level = level)
  cat(sprintf("\n===== REG: %s   (n = %d, k = %d, df = n-k-1 = %d) =====\n", deparse(formula), n, k, df))
  tab <- cbind(estimate = ct[, 1], se = ct[, 2], t = ct[, 3], p = ct[, 4], ci)
  colnames(tab)[5:6] <- paste0(c("CI_low_", "CI_high_"), level * 100); print(round(tab, 4))
  yv <- model.response(model.frame(fit)); SSR <- sum(resid(fit)^2); SST <- sum((yv - mean(yv))^2)
  ans("R^2", s$r.squared); ans("R^2 in percent", 100 * s$r.squared); ans("adjusted R^2", s$adj.r.squared)
  ans("SST (total)", SST); ans("SSE (EXPLAINED)", SST - SSR); ans("SSR (RESIDUAL)", SSR)
  ans("sigma-hat = sqrt(SSR/(n-k-1))", s$sigma)
  vars <- all.vars(formula)[-1]
  base <- lapply(model.frame(lm(reformulate(vars, yname), data = data))[vars], mean)
  pred <- function(vals) { nd <- base; nd[names(vals)] <- vals; predict(fit, as.data.frame(nd)) }
  nm <- function(v, what) {                       # at = 10 / c(14, 10, 5) also work: matched to x's in formula order
    if (is.null(v) || !is.null(names(v))) return(v)
    if (length(v) != length(vars)) stop(sprintf("REG: %s needs one number per x (%s), e.g. %s = list(%s = 10)",
                                               what, paste(vars, collapse = ", "), what, vars[1]), call. = FALSE)
    v <- setNames(as.list(v), vars); info(paste0(what, " used:"), paste(vars, unlist(v), sep = " = ", collapse = ", ")); v }
  at <- nm(at, "at"); from <- nm(from, "from"); to <- nm(to, "to")
  if (!is.null(at)) { miss <- setdiff(vars, names(at))
    if (length(miss)) info("WARNING: set to their mean:", paste(miss, collapse = ", "))
    p <- pred(at); ans(paste0("prediction of ", yname), p); if (logy) ans("prediction in levels = exp(above)", exp(p)) }
  if (!is.null(from) && !is.null(to)) { dd <- pred(to) - pred(from); ans(paste0("change in ", yname), dd)
    if (logy) { ans("% change in y (approx 100*change)", 100 * dd); ans("% change in y (exact)", 100 * (exp(dd) - 1)) } }
  if (!is.null(row)) { r <- as.character(row); ans(paste0("row ", row, " actual"), yv[r])
    ans(paste0("row ", row, " fitted"), fitted(fit)[r]); ans(paste0("row ", row, " residual"), resid(fit)[r]) }
  if (!is.null(test)) { b <- ct[test, 1]; se <- ct[test, 2]; t <- (b - h0) / se
    c2 <- qt(1 - alpha / 2, df); c1 <- qt(1 - alpha, df)
    cat(sprintf("--- t-test on %s:  H0: b = %g,  alpha = %g ---\n", test, h0, alpha))
    ans("t = (b - h0)/se", t); ans("critical c two-sided", c2); ans("critical c one-sided", c1)
    ans("p-value two-sided", 2 * pt(-abs(t), df)); ans("p-value one-sided H1: b > h0", pt(t, df, lower.tail = FALSE))
    pick("H1: b != h0", ifelse(abs(t) > c2, "REJECT H0", "fail to reject H0"))
    pick("H1: b >  h0", ifelse(t > c1, "REJECT H0", "fail to reject H0"))
    pick("H1: b <  h0", ifelse(t < -c1, "REJECT H0", "fail to reject H0")) }
  invisible(fit)
}
FTEST <- function(unrestricted, restricted, data, alpha = 0.05) {
  dat <- data[complete.cases(data[all.vars(unrestricted)]), ]
  fu <- lm(unrestricted, data = dat); fr <- lm(restricted, data = dat)
  SSRu <- sum(resid(fu)^2); SSRr <- sum(resid(fr)^2); q <- fr$df.residual - fu$df.residual; dfu <- fu$df.residual
  Fs <- ((SSRr - SSRu) / q) / (SSRu / dfu); cF <- qf(1 - alpha, q, dfu)
  ans("F-statistic", Fs); ans("critical value c", cF); ans("p-value", pf(Fs, q, dfu, lower.tail = FALSE))
  pick("decision", ifelse(Fs > cF, "REJECT H0 (jointly significant)", "fail to reject H0"))
}

# PART 1 - REAL DATA ########################################################
cat("\n#################### PART 1 - REAL DATA ####################\n")
## Every block below works the same way:
##   1. Change ONLY the lines that end in  # <-- CHANGE   (names go in "quotes").
##   2. Run the WHOLE block: click inside it, Cmd+Option+T (Mac) / Ctrl+Alt+T (Windows).
##   3. Read the >>> ANSWER line whose label matches the question's wording.
##   If you see the block's DEFAULTS numbers, your changes didn't run.

## ======================================================================
## [D0] DATA SUMMARY: n, mean, sd, variance, correlation, min, max, counts ----
## LOOKS LIKE: "Data: ceosal1. How many CEOs are in the sample?" / "sample mean of roe?"
##   / "sample correlation between salary and roe?" / "what share of wage1 is female?"  (Exam I Q29-31)
## A correlation NEVER comes from lm() and is always between -1 and 1.
## A 0/1 column (female, smoker): its MEAN is the SHARE that are 1 (0.48 -> 48% women).
## GROUP mean ("average wage of women"): d0_x <- "wage", d0_by <- "female", d0_val <- 1
## COUNT or PERCENT equal to a value ("how many have ceoten = 0?" / "% with gift = 0"): d0_by <- that column, d0_val <- the value
##   = mean(wage1$wage[wage1$female == 1])   (study guide, section 0)
## DEFAULTS: n 209 | mean of roe 17.18 | sd of roe 8.52 | correlation 0.11
# >> YOUR NUMBERS: change these lines
d0_data <- "ceosal1"     # <-- CHANGE  REQUIRED  dataset name in quotes, e.g. "wage1"
d0_x    <- "roe"         # <-- CHANGE  REQUIRED  the column the question asks about, spelled exactly as in the data (lowercase), in quotes
d0_y    <- "salary"      # <-- CHANGE  optional  a 2nd column, only for "correlation / covariance of A and B" (else leave it)
d0_cut  <- 20            # <-- CHANGE  optional  only for "how many have <column> above ___?"
d0_by   <- "salary"      # <-- CHANGE  optional  GROUP mean: the 0/1 column that defines the group, e.g. "female", "married"
d0_val  <- NA            # <-- CHANGE  optional  the group value: 1 (women, married...) or 0 (men, unmarried...). NA = not a group question
# >> ANSWERS: nothing to change below
blk("D0", sprintf("summary of %s in %s", d0_x, d0_data))
.you_typed("D0")
d0_df <- get(d0_data); d0_v <- d0_df[[d0_x]]; d0_w <- d0_df[[d0_y]]
if (is.null(d0_v)) stop(sprintf("\n  d0_x: '%s' is not a column of %s. Columns: %s", d0_x, d0_data, paste(head(names(d0_df), 20), collapse = ", ")), call. = FALSE)
ans(sprintf("n = number of rows in %s", d0_data), nrow(d0_df))
ans(sprintf("mean of %s", d0_x), mean(d0_v, na.rm = TRUE))
ans(sprintf("sd of %s", d0_x), sd(d0_v, na.rm = TRUE))
ans(sprintf("variance of %s", d0_x), var(d0_v, na.rm = TRUE))
ans(sprintf("min of %s", d0_x), min(d0_v, na.rm = TRUE)); ans(sprintf("max of %s", d0_x), max(d0_v, na.rm = TRUE))
ans(sprintf("median of %s", d0_x), median(d0_v, na.rm = TRUE))
ans(sprintf("how many rows with %s > %g", d0_x, d0_cut), sum(d0_v > d0_cut, na.rm = TRUE))
if (is.null(d0_w)) info(sprintf("(no correlation: d0_y '%s' is not a column of %s)", d0_y, d0_data), "only matters for a correlation question") else {
  ans(sprintf("correlation of %s and %s", d0_y, d0_x), cor(d0_w, d0_v, use = "complete.obs"))
  ans(sprintf("covariance of %s and %s", d0_y, d0_x), cov(d0_w, d0_v, use = "complete.obs")) }
if (!is.na(d0_val) && is.null(d0_df[[d0_by]])) info(sprintf("!! d0_by '%s' is not a column of %s.", d0_by, d0_data), paste("Columns:", paste(head(names(d0_df), 12), collapse = ", ")))
if (!is.na(d0_val) && !is.null(d0_df[[d0_by]])) { d0_g <- d0_df[[d0_by]] == d0_val
  ans(sprintf("GROUP mean of %s where %s == %g", d0_x, d0_by, d0_val), mean(d0_v[d0_g], na.rm = TRUE))
  ans(sprintf("GROUP sd of %s where %s == %g", d0_x, d0_by, d0_val), sd(d0_v[d0_g], na.rm = TRUE))
  ans(sprintf("how many rows with %s == %g", d0_by, d0_val), sum(d0_g, na.rm = TRUE))
  ans(sprintf("PERCENT of rows with %s == %g", d0_by, d0_val), 100 * mean(d0_g, na.rm = TRUE))
  if (all(d0_df[[d0_by]] %in% c(0, 1, NA))) {                      # 0/1 group: the other group and the gap too
    d0_o <- 1 - d0_val
    ans(sprintf("OTHER GROUP mean of %s where %s == %g", d0_x, d0_by, d0_o), mean(d0_v[d0_df[[d0_by]] == d0_o], na.rm = TRUE))
    ans(sprintf("GAP = mean(%s == %g) - mean(%s == %g)", d0_by, d0_val, d0_by, d0_o),
        mean(d0_v[d0_g], na.rm = TRUE) - mean(d0_v[d0_df[[d0_by]] == d0_o], na.rm = TRUE)) } }

## ======================================================================
## [D1] SIMPLE REGRESSION ON DATA: slope, prediction, change, R^2, residual, SSE/SSR/SST ----
## LOOKS LIKE: "Data: wage1. Regress wage on tenure. What is the OLS slope? / predicted wage
##   at 10 years of tenure? / change from 3 to 16 years? / % of variation explained? /
##   residual of the worker in row 12?"   (Exam I Q32-38, PS8 #11)
## PREDICTION = a level ("has 10 years"): keeps the intercept.
## CHANGE = "rises by" / "from 3 to 16": no intercept. "Rises by 13" = from 0 to 13.
## "FALLS by 300" = from 300 to 0 (NOT from -300 to 0, which is a rise).
## DEFAULTS: slope 0.18 | prediction 6.76 | change 2.31 | R^2 12.03% | row 12 residual 3.14
# >> YOUR NUMBERS: change these lines
d1_data    <- "wage1"          # <-- CHANGE  REQUIRED  dataset name in quotes
d1_formula <- wage ~ tenure    # <-- CHANGE  REQUIRED  y ~ x, exactly as in the question (no lm(), no data =)
d1_at      <- 10               # <-- CHANGE  optional  "predicted y when x = ___": that x value
d1_from    <- 3                # <-- CHANGE  optional  "change when x goes from ___ to ___": the FROM value ...
d1_to      <- 16               # <-- CHANGE  optional  ... and the TO value
d1_row     <- 12               # <-- CHANGE  optional  "residual of the worker in row ___": that row number
# >> ANSWERS: nothing to change below
d1_reg <- fit(d1_formula, d1_data); d1_b <- coef(d1_reg)
d1_yn <- all.vars(d1_formula)[1]; d1_xn <- all.vars(d1_formula)[2]
blk("D1", sprintf("%s regressed on %s (%s)", d1_yn, d1_xn, d1_data))
.you_typed("D1")
ans4(sprintf("slope on %s", d1_xn), d1_b[2]); ans4("intercept", d1_b[1])
ans(sprintf("predicted %s at %s = %g", d1_yn, d1_xn, d1_at), d1_b[1] + d1_b[2] * d1_at)
ans(sprintf("change in %s when %s goes %g -> %g", d1_yn, d1_xn, d1_from, d1_to), d1_b[2] * (d1_to - d1_from))
ans("R^2 (share explained)", summary(d1_reg)$r.squared); ans("R^2 in percent", 100 * summary(d1_reg)$r.squared)
if (!is.na(d1_row)) {
  ans(sprintf("row %d: actual %s", d1_row, d1_yn), model.response(model.frame(d1_reg))[d1_row])
  ans(sprintf("row %d: fitted (predicted) %s", d1_row, d1_yn), fitted(d1_reg)[d1_row])
  ans(sprintf("row %d: residual = actual - fitted", d1_row), resid(d1_reg)[d1_row]) }
d1_y <- model.response(model.frame(d1_reg))
ans("SSE (EXPLAINED sum of squares)", sum((fitted(d1_reg) - mean(d1_y))^2))
ans("SSR (RESIDUAL sum of squares)", sum(resid(d1_reg)^2))
ans("SST (TOTAL sum of squares)", sum((d1_y - mean(d1_y))^2))
ans("n (observations used)", nobs(d1_reg))

## ======================================================================
## [D2] DATA, CHANGE UNITS: measure y or x in other units, rerun -> new slope ----
## LOOKS LIKE: "Data: ceosal1. Run lm(salary ~ sales). If salary is measured in dollars
##   instead of thousands of dollars, what is the OLS slope?"   (PS8 #16)
## Thousands -> dollars: x 1000.  Percent -> decimal: x 1/100.  Years -> months: x 12.
## y times c -> slope times c.  x times c -> slope divided by c.  R^2 never changes.
## DEFAULT: new slope 15.47
# >> YOUR NUMBERS: change these lines
d2_data   <- "ceosal1"   # <-- CHANGE  REQUIRED  dataset name in quotes
d2_y      <- "salary"    # <-- CHANGE  REQUIRED  y column name in quotes
d2_x      <- "sales"     # <-- CHANGE  REQUIRED  x column name in quotes
d2_ytimes <- 1000        # <-- CHANGE  REQUIRED  what every y is MULTIPLIED by (thousands -> dollars: 1000; unchanged: 1)
d2_xtimes <- 1           # <-- CHANGE  REQUIRED  what every x is MULTIPLIED by (dollars -> thousands: 1/1000; unchanged: 1)
# >> ANSWERS: nothing to change below
blk("D2", sprintf("%s on %s (%s), y x %g, x x %g", d2_y, d2_x, d2_data, d2_ytimes, d2_xtimes))
.you_typed("D2")
d2_df <- get(d2_data)
d2_old <- coef(lm(d2_df[[d2_y]] ~ d2_df[[d2_x]]))
d2_new <- coef(lm(I(d2_df[[d2_y]] * d2_ytimes) ~ I(d2_df[[d2_x]] * d2_xtimes)))
ans4("ORIGINAL slope", d2_old[2]); ans4("NEW slope (after rescaling)", d2_new[2])
ans4("ORIGINAL intercept", d2_old[1]); ans4("NEW intercept", d2_new[1])
pick("R^2", "unchanged (rescaling never changes R^2)")

## ======================================================================
## [D3] DATA, LOG-LEVEL: lm(log(y) ~ x) -> % change in y = 100 x slope x change in x ----
## LOOKS LIKE: "Data: wage1. Run lm(log(wage) ~ exper). By about what percent does
##   predicted wage change with 10 more years of experience?"   (PS8 #21, PS9 #6)
## DEFAULT: 4.36%
# >> YOUR NUMBERS: change these lines
d3_data    <- "wage1"              # <-- CHANGE  REQUIRED  dataset name in quotes
d3_formula <- log(wage) ~ exper    # <-- CHANGE  REQUIRED  log(y) ~ x (log on the LEFT only)
d3_dx      <- 10                   # <-- CHANGE  REQUIRED  how much x changes, in x's own units (falls = negative)
# >> ANSWERS: nothing to change below
d3_reg <- fit(d3_formula, d3_data); d3_b <- coef(d3_reg)[2]
d3_yn <- all.vars(d3_formula)[1]; d3_xn <- all.vars(d3_formula)[2]
blk("D3", sprintf("log(%s) on %s (%s)", d3_yn, d3_xn, d3_data))
.you_typed("D3")
ans4(sprintf("slope on %s", d3_xn), d3_b)
ans(sprintf("%% change in %s when %s %+g  (about)", d3_yn, d3_xn, d3_dx), 100 * d3_b * d3_dx)
ans(sprintf("  EXACT version (ONLY if the question says exact)"), 100 * (exp(d3_b * d3_dx) - 1))

## ======================================================================
## [D4] DATA, LEVEL-LOG: lm(y ~ log(x)) -> change in y = (slope / 100) x % change in x ----
## LOOKS LIKE: "Data: ceosal1. Run lm(salary ~ log(sales)). By about how many thousand
##   dollars does predicted salary change when sales rise by 10%?"   (PS9 #7)
## DEFAULT: 26.29 (in y's units: $1000s)
# >> YOUR NUMBERS: change these lines
d4_data    <- "ceosal1"              # <-- CHANGE  REQUIRED  dataset name in quotes
d4_formula <- salary ~ log(sales)    # <-- CHANGE  REQUIRED  y ~ log(x) (log on the RIGHT only)
d4_pctx    <- 10                     # <-- CHANGE  REQUIRED  the PERCENT change in x: "rise 10%" -> 10, "fall 5%" -> -5
# >> ANSWERS: nothing to change below
d4_reg <- fit(d4_formula, d4_data); d4_b <- coef(d4_reg)[2]
d4_yn <- all.vars(d4_formula)[1]; d4_xn <- all.vars(d4_formula)[2]
blk("D4", sprintf("%s on log(%s) (%s)", d4_yn, d4_xn, d4_data))
.you_typed("D4")
ans4(sprintf("slope on log(%s)", d4_xn), d4_b)
ans(sprintf("change in %s (its units) when %s %+g%%", d4_yn, d4_xn, d4_pctx), d4_b / 100 * d4_pctx)

## ======================================================================
## [D5] DATA, LOG-LOG: lm(log(y) ~ log(x)) -> % change in y = slope x % change in x ----
## LOOKS LIKE: "Data: bwght. Run the log-log regression of bwght on faminc. By about what
##   percent does birth weight change when income rises by 15%?"   (Q9 #3, PS10 #3)
## "Constant elasticity model" also means log-log. The slope IS the elasticity.
## DEFAULT: 0.31%
# >> YOUR NUMBERS: change these lines
d5_data    <- "bwght"                     # <-- CHANGE  REQUIRED  dataset name in quotes
d5_formula <- log(bwght) ~ log(faminc)    # <-- CHANGE  REQUIRED  log(y) ~ log(x) (logs on BOTH sides)
d5_pctx    <- 15                          # <-- CHANGE  REQUIRED  the PERCENT change in x: "rise 10%" -> 10
# >> ANSWERS: nothing to change below
d5_reg <- fit(d5_formula, d5_data); d5_b <- coef(d5_reg)[2]
d5_yn <- all.vars(d5_formula)[1]; d5_xn <- all.vars(d5_formula)[2]
blk("D5", sprintf("log(%s) on log(%s) (%s)", d5_yn, d5_xn, d5_data))
.you_typed("D5")
ans4(sprintf("slope = elasticity of %s w.r.t. %s", d5_yn, d5_xn), d5_b)
ans(sprintf("%% change in %s when %s %+g%%", d5_yn, d5_xn, d5_pctx), d5_b * d5_pctx)

## ======================================================================
## [D6] DATA, BY HAND: sigma-hat, SSR, SST_x, standard error of the slope ----
## ONE x only. Several x's and you need the se of ONE coefficient by hand? use [D14] (it adds R_j^2).
## LOOKS LIKE: "Data: wage1. Run lm(wage ~ educ). What is sigma-hat (the standard error of
##   the regression)?" / "SST_X for educ?" / "compute se(b1) by hand"   (PS9 #18-19, PS10 #10)
## DEFAULTS: sigma-hat 3.38 | SST_x 4025.43 | se 0.05
# >> YOUR NUMBERS: change these lines
d6_data    <- "wage1"        # <-- CHANGE  REQUIRED  dataset name in quotes
d6_formula <- wage ~ educ    # <-- CHANGE  REQUIRED  y ~ x (ONE x only; several x's -> use [D14])
# >> ANSWERS: nothing to change below
if (length(attr(terms(d6_formula), "term.labels")) > 1)
  stop("\n  [D6] is for ONE x (simple regression). Your formula has several x's.\n  For the se of one coefficient in a MULTIPLE regression use [D14]: GO(\"D14\").\n  (D6 would leave out the (1 - R_j^2) part and give the wrong se.)", call. = FALSE)
d6_reg <- fit(d6_formula, d6_data); d6_xn <- all.vars(d6_formula)[2]
d6_x <- model.frame(d6_reg)[[2]]; d6_SSR <- sum(resid(d6_reg)^2); d6_df <- d6_reg$df.residual
d6_SST <- sum((d6_x - mean(d6_x))^2)
blk("D6", sprintf("%s by hand (%s)", deparse(d6_formula), d6_data))
.you_typed("D6")
ans("n", nobs(d6_reg)); ans("df = n - k - 1", d6_df)
ans("SSR (sum of squared residuals)", d6_SSR)
ans("sigma^2-hat = SSR / df", d6_SSR / d6_df)
ans("sigma-hat = sqrt(SSR / df)  (= Residual standard error)", sqrt(d6_SSR / d6_df))
ans(sprintf("SST_x = total variation in %s", d6_xn), d6_SST)
ans4("se(slope) = sigma-hat / sqrt(SST_x)", sqrt(d6_SSR / d6_df) / sqrt(d6_SST))
ans4("check: R's Std. Error for the slope", summary(d6_reg)$coefficients[2, 2])

## ======================================================================
## [D7] DATA, MULTIPLE REGRESSION: coefficients, prediction, change holding others fixed ----
## LOOKS LIKE: "Data: wage1. Regress wage on educ, exper and tenure. Predicted hourly wage of
##   a worker with 16 educ, 5 exper, 2 tenure?" / "change when exper rises by 10, holding
##   educ and tenure fixed?"   (Q9 #10-11, PS10 #14-15)
## Values go in the SAME ORDER as the x's in the formula. "Holding fixed" = change of 0.
## DEFAULTS: prediction 7.16 | change 0.22
# >> YOUR NUMBERS: change these lines
d7_data    <- "wage1"                      # <-- CHANGE  REQUIRED  dataset name in quotes
d7_formula <- wage ~ educ + exper + tenure # <-- CHANGE  REQUIRED  y ~ x1 + x2 + ... in the order the question lists them
d7_at      <- c(16, 5, 2)                  # <-- CHANGE  optional  prediction: one VALUE per x, in the SAME order as the formula
d7_dx      <- c(0, 10, 0)                  # <-- CHANGE  optional  change: how much EACH x changes, formula order; "holding fixed" -> 0
# >> ANSWERS: nothing to change below
d7_reg <- fit(d7_formula, d7_data); d7_b <- coef(d7_reg)
d7_xn <- names(d7_b)[-1]; d7_yn <- all.vars(d7_formula)[1]
nx(d7_at, d7_xn, "d7_at"); nx(d7_dx, d7_xn, "d7_dx")
blk("D7", sprintf("%s (%s)", deparse(d7_formula), d7_data))
.you_typed("D7")
for (i in seq_along(d7_b)) ans4(sprintf("coefficient on %s", names(d7_b)[i]), d7_b[i])
ans(sprintf("predicted %s at %s", d7_yn, paste(d7_xn, d7_at, sep = " = ", collapse = ", ")), d7_b[1] + sum(d7_b[-1] * d7_at))
ans(sprintf("change in %s when %s", d7_yn, paste(sprintf("%s %+g", d7_xn, d7_dx)[d7_dx != 0], collapse = ", ")), sum(d7_b[-1] * d7_dx))
ans("R^2", summary(d7_reg)$r.squared)

## ======================================================================
## [D8] DATA, log(y) MULTIPLE REGRESSION: % change, or predicted DOLLARS with exp() ----
## LOOKS LIKE: "Run lm(log(wage) ~ educ + exper + tenure). By about what percent does wage
##   change when exper rises 2 and tenure rises 1?" / "predicted hourly wage, in dollars,
##   at 12 educ, 10 exper, 3 tenure?"   (PS11 #2-3, PS10 #16-17)
## "In dollars" with log(y) -> exp() of the predicted log. That's the DOLLARS line.
## DEFAULTS: 3.03% | predicted log(wage) 1.50 | $4.46
# >> YOUR NUMBERS: change these lines
d8_data    <- "wage1"                           # <-- CHANGE  REQUIRED  dataset name in quotes
d8_formula <- log(wage) ~ educ + exper + tenure # <-- CHANGE  REQUIRED  log(y) ~ x1 + x2 + ... in the question's order
d8_dx      <- c(0, 2, 1)                        # <-- CHANGE  optional  % question: how much EACH x changes, formula order (fixed -> 0)
d8_at      <- c(12, 10, 3)                      # <-- CHANGE  optional  dollars question: one VALUE per x, formula order
# >> ANSWERS: nothing to change below
d8_reg <- fit(d8_formula, d8_data); d8_b <- coef(d8_reg)
d8_xn <- names(d8_b)[-1]; d8_yn <- all.vars(d8_formula)[1]
nx(d8_at, d8_xn, "d8_at"); nx(d8_dx, d8_xn, "d8_dx")
blk("D8", sprintf("%s (%s)", deparse(d8_formula), d8_data))
.you_typed("D8")
for (i in seq_along(d8_b)) ans4(sprintf("coefficient on %s", names(d8_b)[i]), d8_b[i])
ans(sprintf("%% change in %s when %s", d8_yn, paste(sprintf("%s %+g", d8_xn, d8_dx)[d8_dx != 0], collapse = ", ")), 100 * sum(d8_b[-1] * d8_dx))
d8_lp <- d8_b[1] + sum(d8_b[-1] * d8_at)
ans(sprintf("predicted log(%s) (NOT dollars)", d8_yn), d8_lp)
ans(sprintf("predicted %s in DOLLARS = exp(%.3f)", d8_yn, d8_lp), exp(d8_lp))

## ======================================================================
## [D9] DATA: predicted y at the sample means = mean of y ----
## LOOKS LIKE: "Run lm(colGPA ~ ACT + hsGPA). Compute predicted colGPA at ACT = mean(ACT)
##   and hsGPA = mean(hsGPA). Why is it the same as mean(colGPA)?"   (PS11 #5)
## Why: the OLS line always passes through the point of means.   DEFAULT: 3.06
# >> YOUR NUMBERS: change these lines
d9_data    <- "gpa1"                 # <-- CHANGE  REQUIRED  dataset name, in quotes
d9_formula <- colGPA ~ ACT + hsGPA   # <-- CHANGE  REQUIRED  y ~ x1 + x2 + ...  (formula only: no lm(), no dataset name)
# >> ANSWERS: nothing to change below
d9_reg <- fit(d9_formula, d9_data); d9_mf <- model.frame(d9_reg)
d9_xbar <- colMeans(d9_mf[-1]); d9_yn <- all.vars(d9_formula)[1]
blk("D9", sprintf("%s at the means (%s)", deparse(d9_formula), d9_data))
.you_typed("D9")
for (v in names(d9_xbar)) ans(sprintf("mean of %s", v), d9_xbar[v])
ans(sprintf("predicted %s at the means", d9_yn), coef(d9_reg)[1] + sum(coef(d9_reg)[-1] * d9_xbar))
ans(sprintf("mean of %s (always the same number)", d9_yn), mean(d9_mf[[1]]))

## ======================================================================
## [D10] DATA, OMITTED-VARIABLE BIAS: simple vs multiple slope, delta1, b2-hat x delta1 ----
## LOOKS LIKE: "Data: bwght. lm(bwght ~ cigs) slope?" / "add faminc: slope on cigs?" /
##   "regress faminc on cigs; compute b2-hat x delta1"   (PS11 #12-14, PS10 #21)
## x1 = the variable in BOTH regressions. x2 = the one left out of the simple regression.
## DEFAULTS: simple -0.51 | multiple -0.46 | b2 0.09 | delta1 -0.54 | b2 x delta1 -0.05
# >> YOUR NUMBERS: change these lines
## Each line is ONE column name in quotes (no ~, no lm()). Capitals matter: "colGPA", "ACT".
## Reading delta1 = "slope from lm(hsGPA ~ ACT)": the LEFT name (hsGPA) is x2, the RIGHT name (ACT) is x1.
d10_data <- "bwght"     # <-- CHANGE  REQUIRED  dataset name in quotes
d10_y    <- "bwght"     # <-- CHANGE  REQUIRED  y: the dependent variable (left side of the MAIN regression)
d10_x1   <- "cigs"      # <-- CHANGE  REQUIRED  x1: the variable in BOTH regressions (the one whose slope they ask about)
d10_x2   <- "faminc"    # <-- CHANGE  REQUIRED  x2: the variable added / left out (on the LEFT of the delta regression)
# >> ANSWERS: nothing to change below
d10_df <- get(d10_data)
for (d10_v in c(d10_y, d10_x1, d10_x2)) if (!grepl("^log\\(\\w+\\)$", d10_v) && !(d10_v %in% names(d10_df)))
  stop(sprintf("\n  [D10] '%s' is not a column of %s. Each of d10_y, d10_x1, d10_x2 is ONE column name in quotes,\n  e.g. d10_y <- \"colGPA\"; d10_x1 <- \"ACT\"; d10_x2 <- \"hsGPA\".  Columns: %s",
               d10_v, d10_data, paste(head(names(d10_df), 20), collapse = ", ")), call. = FALSE)
d10_s <- coef(lm(reformulate(d10_x1, d10_y), data = d10_df))
d10_m <- coef(lm(reformulate(c(d10_x1, d10_x2), d10_y), data = d10_df))
d10_d <- coef(lm(reformulate(d10_x1, d10_x2), data = d10_df))
blk("D10", sprintf("leaving %s out of %s ~ %s (%s)", d10_x2, d10_y, d10_x1, d10_data))
.you_typed("D10")
ans4(sprintf("SIMPLE slope on %s (b1-tilde)", d10_x1), d10_s[2])
ans4(sprintf("MULTIPLE slope on %s, with %s (b1-hat)", d10_x1, d10_x2), d10_m[2])
ans4(sprintf("coefficient on %s in multiple (b2-hat)", d10_x2), d10_m[3])
ans4(sprintf("delta1 = slope of %s ~ %s", d10_x2, d10_x1), d10_d[2])
ans4("b2-hat x delta1 (the omitted-variable part)", d10_m[3] * d10_d[2])
ans4("check: simple - multiple (same number)", d10_s[2] - d10_m[2])
pick(sprintf("leaving %s out pushes the %s slope", d10_x2, d10_x1),
     ifelse(d10_m[3] * d10_d[2] > 0, "UP (simple slope too big)", "DOWN (simple slope too small / too negative)"))

## ======================================================================
## [D11] DATA, PERFECT COLLINEARITY: R reports NA ----
## LOOKS LIKE: "vote1: totexpend <- expendA + expendB; lm(voteA ~ expendA + expendB +
##   totexpend). What does R report for totexpend?"   (PS11 #8)
## ANSWER: NA. R drops it because it's an exact linear function of the others (MLR.3 fails).
d11_v <- vote1; d11_v$totexpend <- d11_v$expendA + d11_v$expendB
blk("D11", "voteA ~ expendA + expendB + totexpend (vote1)")
print(coef(lm(voteA ~ expendA + expendB + totexpend, data = d11_v)))
pick("coefficient on the exact combination", "NA (dropped: perfect collinearity, MLR.3)")

## ======================================================================
## [D12] DATA, t-TEST: t (any H0 value a), critical value, p-value, decision, CI  (PS13-PS15, Ex 4.1-4.5) ----
## LOOKS LIKE: "Run lm(log(wage) ~ educ + exper + tenure). Test H0: b_exper = 0 vs H1: b_exper > 0 at 5%."
##   / "lm(bwght ~ cigs + faminc): test H1: b_cigs < 0 at 1%" / "lm(log(price) ~ log(assess)): t for H0: b = 1"
##   / "p-value for H0: b = -1" / "95% CI for the educ coefficient" / "is it significant at 1%?"
## H1 from the words: "increases" -> "greater", "reduces" -> "less", "any effect / differs" -> "two".
## R's "t value" column ONLY tests a = 0. For H0: b = a, use the t = (b - a) / se line below.
## DEFAULTS (Example 4.1): t 2.39 | c 1.65 -> reject for H1: b_exper > 0
# >> YOUR NUMBERS: change these lines
d12_data    <- "wage1"                           # <-- CHANGE  REQUIRED  dataset name in quotes
d12_formula <- log(wage) ~ educ + exper + tenure # <-- CHANGE  REQUIRED  the regression, e.g. log(wage) ~ educ + exper (no lm(), no data =)
d12_var     <- "exper"                           # <-- CHANGE  REQUIRED  the variable being tested, in quotes, as in the formula ("log(sales)" if logged)
d12_h0      <- 0                                 # <-- CHANGE  REQUIRED  a = the number in H0. "H0: beta = 0" -> 0; "= 1" or "proportional" -> 1; "= -1" -> -1
d12_alpha   <- 0.05                              # <-- CHANGE  REQUIRED  significance level: 5% -> 0.05, 1% -> 0.01, 10% -> 0.10
d12_h1      <- "greater"                         # <-- CHANGE  REQUIRED  "greater" (increases / raises / positive), "less" (reduces / lowers), "two" (any effect / differs)
d12_level   <- 0.95                              # <-- CHANGE  optional  confidence level for the CI: 95% -> 0.95, 99% -> 0.99
# >> ANSWERS: nothing to change below
d12_reg <- fit(d12_formula, d12_data); d12_s <- summary(d12_reg)$coefficients
if (!d12_var %in% rownames(d12_s)) stop(sprintf("[D12] '%s' is not a row of the coefficient table. Rows are: %s", d12_var, paste(rownames(d12_s), collapse = ", ")), call. = FALSE)
d12_b <- d12_s[d12_var, "Estimate"]; d12_se <- d12_s[d12_var, "Std. Error"]
d12_t <- (d12_b - d12_h0) / d12_se; d12_df <- d12_reg$df.residual
d12_cR <- qt(1 - d12_alpha, d12_df); d12_cL <- qt(d12_alpha, d12_df); d12_c2 <- qt(1 - d12_alpha / 2, d12_df)
blk("D12", sprintf("t-test on %s in %s (%s)", d12_var, deparse(d12_formula), d12_data))
.you_typed("D12")
ans4(sprintf("estimate on %s", d12_var), d12_b); ans4(sprintf("se of the %s estimate (NOT sigma-hat)", d12_var), d12_se)
ans(sprintf("t = (%.4f - (%g)) / %.4f", d12_b, d12_h0, d12_se), d12_t)
if (d12_h0 != 0) ans("R's t value column (tests b = 0 ONLY: not your t)", d12_s[d12_var, "t value"])
ans(sprintf("df = n - K - 1 = %d - %d - 1  (= reg$df.residual)", nobs(d12_reg), length(coef(d12_reg)) - 1), d12_df)
part("critical values c (use the one for YOUR H1)")
ans(sprintf("H1: b > a   c = qt(1 - %g, df)", d12_alpha), d12_cR)
ans(sprintf("H1: b < a   c = qt(%g, df)  (NEGATIVE)", d12_alpha), d12_cL)
ans(sprintf("H1: b != a  c = qt(1 - %g/2, df)", d12_alpha), d12_c2)
part("p-values: TWO-SIDED (!=, 'any effect', 'differs') -> the  p, H1: b != a  line")
ans4("p, H1: b > a   ONE-sided RIGHT p-value ('increases')", pt(d12_t, d12_df, lower.tail = FALSE))
ans4("p, H1: b < a   ONE-sided LEFT p-value ('reduces')", pt(d12_t, d12_df))
ans4("p, H1: b != a  TWO-SIDED p-value (!=, any effect)", 2 * pt(-abs(d12_t), d12_df))
part("decisions")
d12_dec <- c(greater = ifelse(d12_t > d12_cR, "REJECT H0 (t > c)", "fail to reject H0"),
             less    = ifelse(d12_t < d12_cL, "REJECT H0 (t < c)", "fail to reject H0"),
             two     = ifelse(abs(d12_t) > d12_c2, "REJECT H0 (|t| > c)", "fail to reject H0"))
for (h in names(d12_dec)) pick(sprintf("%s H1: %s %s %g", if (identical(h, d12_h1)) "YOUR" else "    ", d12_var, c(greater = ">", less = "<", two = "!=")[h], d12_h0), d12_dec[h])
for (a in c(0.10, 0.05, 0.01)) pick(sprintf("two-sided: significant at %g%%?", 100 * a), ifelse(abs(d12_t) > qt(1 - a / 2, d12_df), "YES", "no"))
d12_ci <- confint(d12_reg, d12_var, level = d12_level)
info(sprintf("%g%% CI for %s  = confint(reg, level = %g)", 100 * d12_level, d12_var, d12_level), sprintf("[%.4f, %.4f]", d12_ci[1], d12_ci[2]))
ans("sigma-hat = standard error of the REGRESSION", summary(d12_reg)$sigma)

## ======================================================================
## [D14] DATA, se OF A MULTIPLE-REGRESSION COEFFICIENT BY HAND (PS12 #8-14) ----
## LOOKS LIKE: "Data: hprice1. reg <- lm(price ~ sqrft + bdrms + lotsize). Find the standard error
##   of the bdrms coefficient by hand: df? sigma-hat? SST_j? R_j^2? se?"   (PS12 #8-14; exam: #9, #12)
## se(b_j) = sigma-hat / sqrt( SST_j x (1 - R_j^2) )
##   x_j    = the x whose coefficient you want the se of
##   R_j^2  = R^2 from regressing x_j on the OTHER x's (y is NOT in it)
##   SST_j  = sum((x_j - mean(x_j))^2), on the SAME rows the regression used (NA rows dropped)
## DEFAULTS (PS12): df 84 | sigma-hat 59.83 | SST_j 61.59 | R_j^2 0.28 | se 9.01
# >> YOUR NUMBERS: change these lines
d14_data    <- "hprice1"                       # <-- CHANGE  REQUIRED  dataset name in quotes
d14_formula <- price ~ sqrft + bdrms + lotsize # <-- CHANGE  REQUIRED  the FULL regression with all x's (no lm(), no data =)
d14_xj      <- "bdrms"                         # <-- CHANGE  REQUIRED  x_j = the variable whose se / R_j^2 / SST_j they want, in quotes
# >> ANSWERS: nothing to change below
d14_reg <- fit(d14_formula, d14_data); d14_mf <- model.frame(d14_reg)   # rows actually used
d14_others <- setdiff(names(d14_mf)[-1], d14_xj)
d14_SSR <- sum(resid(d14_reg)^2); d14_df <- d14_reg$df.residual; d14_sig <- sqrt(d14_SSR / d14_df)
d14_X <- model.matrix(d14_reg)                                          # the regression's own columns (log(sales) etc.)
if (!d14_xj %in% colnames(d14_X)) stop(sprintf("[D14] d14_xj = '%s' is not one of the regression's variables: %s", d14_xj, paste(colnames(d14_X)[-1], collapse = ", ")), call. = FALSE)
d14_others <- setdiff(colnames(d14_X), c("(Intercept)", d14_xj))
d14_x <- d14_X[, d14_xj]; d14_SST <- sum((d14_x - mean(d14_x))^2)
d14_R2 <- if (length(d14_others)) summary(lm(d14_x ~ d14_X[, d14_others]))$r.squared else 0
blk("D14", sprintf("se of the %s coefficient in %s (%s)", d14_xj, deparse(d14_formula), d14_data))
.you_typed("D14")
ans(sprintf("n (rows used) = %d,  K = %d slopes", nobs(d14_reg), length(coef(d14_reg)) - 1), nobs(d14_reg))
ans(sprintf("df = n - K - 1 = %d - %d - 1", nobs(d14_reg), length(coef(d14_reg)) - 1), d14_df)
ans("SSR = sum(residuals^2)", d14_SSR)
ans("sigma-hat = sqrt(SSR / df)  (= Residual standard error)", d14_sig)
ans(sprintf("SST_j = total variation of %s", d14_xj), d14_SST)
ans(sprintf("R_j^2 = R^2 of %s ~ %s", d14_xj, paste(d14_others, collapse = " + ")), d14_R2)
ans("VIF = 1 / (1 - R_j^2)", 1 / (1 - d14_R2))
ans(sprintf("se(b_%s) = sigma-hat / sqrt(SST_j x (1 - R_j^2))", d14_xj), d14_sig / sqrt(d14_SST * (1 - d14_R2)))
ans(sprintf("check: summary(reg) Std. Error for %s", d14_xj), summary(d14_reg)$coefficients[d14_xj, "Std. Error"])

## ======================================================================
## [D13] REG(): EVERYTHING for one regression in one line ----
## Prints coefficients, se, t, p, CIs, R^2, SST/SSE/SSR, sigma-hat, and (if you give them)
## a prediction, a change, the residual of a row and a t-test. Delete what you don't need.
##   at   = list(educ = 16, exper = 4, tenure = 2)  or  c(16, 4, 2)   (formula order)
##   from = list(educ = 12), to = list(educ = 13)   (a change in educ only)
##   row  = 2      test = "exper"      alpha = 0.05
blk("D13", "REG() example")
REG(log(wage) ~ educ + exper + tenure, data = wage1,          # <-- CHANGE formula, data
    at = list(educ = 16, exper = 4, tenure = 2),              # <-- CHANGE (or delete)
    from = list(educ = 12), to = list(educ = 13),             # <-- CHANGE (or delete)
    row = 2, test = "exper")                                  # <-- CHANGE (or delete)

# PART 2 - NUMBERS IN THE QUESTION ##########################################
cat("\n#################### PART 2 - NUMBERS IN THE QUESTION ####################\n")

## ######################################################################
## UNIVERSAL SOLVERS [S1]-[S7]: USE THESE WHEN THE QUESTION IS WORDED NEW
## Type EVERY number the question gives; leave the rest NA. Each solver fills in
## everything it can and prints ALL related answers, so a flipped direction or a
## merged step still lands on a printed line.
## TRIAGE every question (20 seconds):
##   1. ASKED: what number do they want? (sd? SSR? % change? residual?)
##   2. GIVEN: list the numbers they hand you.
##   3. CONNECT: ASK() or pick the solver that links given -> asked.
##   4. CHECK: correlation in [-1, 1]? % vs units? dollars from log(y) need exp()?
## ######################################################################

## ======================================================================
## [S1] SUMS-OF-SQUARES SOLVER: SST, SSE, SSR, R^2 (any direction) ----
## LOOKS LIKE: "SSE = 135, R^2 = 0.18. Find SSR." / "SST = 241, SSR = 113. Find SSE."
##   / "n = 44, S_y^2 = 7. Find SST." / "What fraction is UNEXPLAINED?"   (Exam I Q24-25, PS8 #9-10)
## SST = SSE + SSR      R^2 = SSE / SST      SST = (n - 1) x (sample variance of y)
## SSE = EXPLAINED.  SSR = RESIDUAL (unexplained).   DEFAULT (Exam I Q25): SSR 615.00
# >> YOUR NUMBERS: give exactly ONE of sigma / sigma^2 / SSR, and ONE of SST_x / x values / S_x / S_x^2. The rest NA.
s1_SST <- NA     # <-- CHANGE  optional  SST, total sum of squares (type only what the question gives)
s1_SSE <- 135    # <-- CHANGE  optional  SSE, the EXPLAINED sum of squares
s1_SSR <- NA     # <-- CHANGE  optional  SSR, the RESIDUAL (unexplained) sum of squares
s1_R2  <- 0.18   # <-- CHANGE  optional  R^2 as a decimal (18% -> 0.18)
s1_n   <- NA     # <-- CHANGE  optional  n, number of observations
s1_S2y <- NA     # <-- CHANGE  optional  sample VARIANCE of y, S_y^2
s1_Sy  <- NA     # <-- CHANGE  optional  OR the sample SD of y, S_y (squared for you)
s1_k   <- NA     # <-- CHANGE  optional  number of slopes k (only for ADJUSTED R^2)
# >> ANSWERS: nothing to change below
if (is.na(s1_S2y) && !is.na(s1_Sy)) s1_S2y <- s1_Sy^2
s1_given <- c(SST = !is.na(s1_SST), SSE = !is.na(s1_SSE), SSR = !is.na(s1_SSR), R2 = !is.na(s1_R2))
for (s1_i in 1:4) {
  if (is.na(s1_SST) && !is.na(s1_n) && !is.na(s1_S2y)) s1_SST <- (s1_n - 1) * s1_S2y
  if (is.na(s1_SST) && !is.na(s1_SSE) && !is.na(s1_SSR)) s1_SST <- s1_SSE + s1_SSR
  if (is.na(s1_SST) && !is.na(s1_SSE) && !is.na(s1_R2))  s1_SST <- s1_SSE / s1_R2
  if (is.na(s1_SST) && !is.na(s1_SSR) && !is.na(s1_R2))  s1_SST <- s1_SSR / (1 - s1_R2)
  if (is.na(s1_SSE) && !is.na(s1_SST) && !is.na(s1_SSR)) s1_SSE <- s1_SST - s1_SSR
  if (is.na(s1_SSE) && !is.na(s1_SST) && !is.na(s1_R2))  s1_SSE <- s1_R2 * s1_SST
  if (is.na(s1_SSR) && !is.na(s1_SST) && !is.na(s1_SSE)) s1_SSR <- s1_SST - s1_SSE
  if (is.na(s1_R2)  && !is.na(s1_SST) && !is.na(s1_SSE)) s1_R2  <- s1_SSE / s1_SST
}
s1_tag <- function(k) if (s1_given[k]) "(given)" else "(computed)"
blk("S1", "sums of squares")
.you_typed("S1")
ans(paste("SST, TOTAL", s1_tag("SST")), s1_SST)
ans(paste("SSE, EXPLAINED", s1_tag("SSE")), s1_SSE)
ans(paste("SSR, RESIDUAL / unexplained", s1_tag("SSR")), s1_SSR)
ans(paste("R^2, share EXPLAINED", s1_tag("R2")), s1_R2); ans("R^2 in percent", 100 * s1_R2)
ans("1 - R^2, share UNEXPLAINED", 1 - s1_R2)
if (!is.na(s1_n)) ans("sample variance of y = SST / (n - 1)", s1_SST / (s1_n - 1))
if (!is.na(s1_n) && !is.na(s1_k)) ans("ADJUSTED R^2 = 1 - (1-R^2)(n-1)/(n-k-1)", 1 - (1 - s1_R2) * (s1_n - 1) / (s1_n - s1_k - 1))

## ======================================================================
## [S2] VARIANCE / SD / SE SOLVER for the OLS slope ----
## LOOKS LIKE: "sigma = 20, n = 6, S_X^2 = 2: sd(b1)?" / "SSR = 437, n = 13, SST_X = 12: se?"
##   / "sigma-hat = 9.4, n = 23, S_X = 0.7: se?" / "sigma^2 = 66, SST = 53: Var?"   (PS9, PS10, Q8, Q9)
## Var(b1) = sigma^2 / SST_x        sigma^2-hat = SSR / (n - k - 1)       SST_x = (n - 1) x S_x^2
## !! SST_x WINS: if s2_SSTx has a number, S_x / S_x^2 / x are ignored. Not given SST_x? s2_SSTx <- NA.
## !! Multiple regression with R_j^2? Type it in s2_Rj2, or the (1 - R_j^2) part is skipped.
## DEFAULT (PS9 #16): se 1.82
# >> YOUR NUMBERS: type what's GIVEN, leave the rest NA
s2_sigma  <- NA     # <-- CHANGE  ONE OF 3: sigma or sigma-hat (the error SD / 'standard error of the regression')
s2_sigma2 <- NA     # <-- CHANGE  ONE OF 3: OR sigma^2 (the error VARIANCE)
s2_SSR    <- 437    # <-- CHANGE  ONE OF 3: OR SSR (then sigma^2-hat = SSR / (n - k - 1)). Not given? NA
s2_n      <- 13     # <-- CHANGE  REQUIRED with SSR, S_x or S_x^2: n = number of observations
s2_k      <- 1      # <-- CHANGE  REQUIRED with SSR: k = number of x's (slopes), NOT counting the intercept. Simple regression: 1
s2_SSTx   <- 12     # <-- CHANGE  ONE OF 4: SST_x (or SST_j) if given. Not given? NA
s2_x      <- NULL   # <-- CHANGE  ONE OF 4: OR the raw x values, e.g. c(3, 4, 7, 8, 9) (else NULL)
s2_SX     <- NA     # <-- CHANGE  ONE OF 4: OR the sample SD of x, S_x (squared for you)
s2_SX2    <- NA     # <-- CHANGE  ONE OF 4: OR the sample VARIANCE of x, S_x^2
s2_Rj2    <- 0      # <-- CHANGE  optional  multiple regression: R_j^2 (R^2 of x_j on the OTHER x's). Simple regression: 0
# >> ANSWERS: nothing to change below
blk("S2", "variance / sd / se of the slope")
.you_typed("S2")
if (!is.na(s2_SSTx) && (!is.null(s2_x) || !is.na(s2_SX) || !is.na(s2_SX2)))
  info("!! WARNING: you typed SST_x AND x / S_x.", "Set the one the question didn't give to NA.")
if (sum(!is.na(c(s2_sigma, s2_sigma2, s2_SSR))) > 1)
  info("!! WARNING: more than one of sigma / sigma^2 / SSR typed.", "Keep only the one the question gives.")
if (!is.na(s2_SSTx) && is.null(s2_x)) ans("SST_x (typed in)", s2_SSTx)
if (!is.null(s2_x)) { s2_SSTx <- sum((s2_x - mean(s2_x))^2); if (is.na(s2_n)) s2_n <- length(s2_x)
  ans("SST_x from the x values", s2_SSTx) }
if (is.na(s2_SSTx) && !is.na(s2_SX2)) { s2_SSTx <- (s2_n - 1) * s2_SX2; ans(sprintf("SST_x = (%g - 1) x %g", s2_n, s2_SX2), s2_SSTx) }
if (is.na(s2_SSTx) && !is.na(s2_SX))  { s2_SSTx <- (s2_n - 1) * s2_SX^2; ans(sprintf("SST_x = (%g - 1) x %g^2", s2_n, s2_SX), s2_SSTx) }
if (is.na(s2_sigma2) && !is.na(s2_sigma)) s2_sigma2 <- s2_sigma^2
s2_df <- s2_n - s2_k - 1
if (is.na(s2_sigma2) && !is.na(s2_SSR)) { s2_sigma2 <- s2_SSR / s2_df
  ans(sprintf("df = n - k - 1 = %g - %g - 1", s2_n, s2_k), s2_df)
  ans(sprintf("sigma^2-hat = SSR / df = %g / %g", s2_SSR, s2_df), s2_sigma2) } else ans("sigma^2", s2_sigma2)
ans("sigma (or sigma-hat) = sqrt(sigma^2)", sqrt(s2_sigma2))
if (s2_Rj2 != 0) ans(sprintf("VIF = 1 / (1 - %g)", s2_Rj2), 1 / (1 - s2_Rj2))
s2_var <- s2_sigma2 / (s2_SSTx * (1 - s2_Rj2))
ans(sprintf("Var(b1) = %.4g / %.4g%s", s2_sigma2, s2_SSTx, if (s2_Rj2 != 0) sprintf(" x (1 - %g)", s2_Rj2) else ""), s2_var)
ans("sd(b1) = se(b1) = sqrt(Var)", sqrt(s2_var))

## ======================================================================
## [S3] UNITS SOLVER: rescale y and/or x in ANY of the 4 models -> new intercept, slope ----
## LOOKS LIKE: "slope 0.58; x divided by 1,000: new slope?" / "y times 1,000" /
##   "log(salary) = 3.36 + 0.44 log(sales); salary in dollars: new intercept?"  (PS8 #13-16, PS9 #1,#3)
## Thousands -> dollars: 1000.  Dollars -> thousands: 1/1000.  Percent -> decimal: 1/100.  Years -> months: 12.
## HOW TO TELL: write ONE value both ways. $30,000 in thousands is 30, so x is MULTIPLIED by 1/1000 -> s3_cx <- 1/1000.
## s3_cy / s3_cx = 1 means "this variable is not rescaled".
## R^2 NEVER changes.   DEFAULT (PS9 #3): intercept 10.27, slope 0.44
# >> YOUR NUMBERS: change these lines
s3_model <- "log-log"  # <-- CHANGE  REQUIRED  where the logs are: "level-level", "log-level" (log y), "level-log" (log x), "log-log"
s3_b0    <- 3.36       # <-- CHANGE  REQUIRED  the original intercept (0 if not given)
s3_b1    <- 0.44       # <-- CHANGE  REQUIRED  the original slope
s3_cy    <- 1000       # <-- CHANGE  REQUIRED  what every y is MULTIPLIED by (1 = y not rescaled)
s3_cx    <- 1          # <-- CHANGE  REQUIRED  what every x is MULTIPLIED by (1 = x not rescaled; dollars -> thousands = 1/1000)
# >> ANSWERS: nothing to change below
s3_new <- switch(s3_model,
  "level-level" = c(s3_cy * s3_b0, s3_cy * s3_b1 / s3_cx),
  "log-level"   = c(s3_b0 + log(s3_cy), s3_b1 / s3_cx),
  "level-log"   = c(s3_cy * (s3_b0 - s3_b1 * log(s3_cx)), s3_cy * s3_b1),
  "log-log"     = c(s3_b0 + log(s3_cy) - s3_b1 * log(s3_cx), s3_b1))
blk("S3", sprintf("%s model, y x %g, x x %g", s3_model, s3_cy, s3_cx))
.you_typed("S3")
ans4(sprintf("NEW intercept (was %g)", s3_b0), s3_new[1]); ans4(sprintf("NEW slope (was %g)", s3_b1), s3_new[2])
pick("what changed", paste(ifelse(abs(s3_new[1] - s3_b0) > 1e-9, "intercept CHANGES", "intercept same"),
                           ifelse(abs(s3_new[2] - s3_b1) > 1e-9, "slope CHANGES", "slope same"), "R^2 same", sep = "; "))

## ======================================================================
## [S4] LOG / PERCENT READER (Table 2.3): prints all 4 models, you pick by WHERE the log is ----
## LOOKS LIKE: any "by about what percent / how many units" question with logs; also
##   "the rate rises from 5.6% to 6.6%: percent change? percentage-point change?"
## log on y -> answer in PERCENT.  log on x -> x moves in PERCENT.
## DEFAULTS (slope 0.083): level 0.08 | log-level 8.30% | level-log 0.01 | log-log 0.83%
# >> YOUR NUMBERS: change these lines
s4_b    <- 0.083   # <-- CHANGE  REQUIRED  the slope from the question (keep its sign)
s4_dx   <- 1       # <-- CHANGE  REQUIRED for x in UNITS (log-level / level-level): how much x changes (falls = negative)
s4_pctx <- 10      # <-- CHANGE  REQUIRED for log(x) models: the PERCENT change in x ("rises 10%" -> 10, "falls 8%" -> -8)
s4_old  <- NA      # <-- CHANGE  optional  ONLY for "a rate went from 5.6% to 6.6%": the rate BEFORE
s4_new  <- NA      # <-- CHANGE  optional  ... and the rate AFTER
# >> ANSWERS: nothing to change below
blk("S4", sprintf("reading a slope of %g", s4_b))
.you_typed("S4")
part("pick the model by where the log is")
ans(sprintf("y = ... + b x        Dy = %g x %g", s4_b, s4_dx), s4_b * s4_dx)
ans(sprintf("log(y) = ... + b x   %%Dy = 100 x %g x %g", s4_b, s4_dx), 100 * s4_b * s4_dx)
ans("log(y) = ... + b x   %Dy EXACT", 100 * (exp(s4_b * s4_dx) - 1))
ans(sprintf("y = ... + b log(x)   Dy = %g/100 x %g%%", s4_b, s4_pctx), s4_b / 100 * s4_pctx)
ans(sprintf("log(y) = ... + b log(x)  %%Dy = %g x %g%%", s4_b, s4_pctx), s4_b * s4_pctx)
if (!is.na(s4_old) && !is.na(s4_new)) {
  part(sprintf("a rate going from %g%% to %g%%", s4_old, s4_new))
  ans(sprintf("PERCENT change = 100 x (%g - %g) / %g", s4_new, s4_old, s4_old), 100 * (s4_new - s4_old) / s4_old)
  ans(sprintf("PERCENTAGE-POINT change = %g - %g", s4_new, s4_old), s4_new - s4_old) }

## ======================================================================
## [S5] PROBABILITY SOLVER: moments, transforms, Var of sums, probability tables ----
## LOOKS LIKE: "E[X]=3, E[X^2]=27: sd of 3X-2?" / "Var(X)=8, Var(Y)=6, Cov=-2.9: Var(2X-2Y)?"
##   / "joint distribution below: Cor(X,Y)?" / "Y takes 6, 14, 34 w.p. .5 .3 .2: E[3Y+4]?"  (Exam I Q18-21, PS8 #3-5)
## "4 - 2X" means a = -2, b = 4 (the number in front of X is a). Unknown things stay NA.
## Four PARTS below; change only the part your question is about.
## DEFAULTS (Exam I): sd(3X - 2) 12.73 | Var(2X - 2Y) 79.20 | Cor -0.43 | E[3Y + 4] 46.00
# >> PART A: one variable X and a transform aX + b
s5_EX   <- 3     # <-- CHANGE  PART A  E[X] (the mean of X)
s5_EX2  <- 27    # <-- CHANGE  PART A  E[X^2] (NOT Var)
s5_VarX <- NA    # <-- CHANGE  PART A  OR Var(X) if they give the variance directly (then E[X^2] is ignored)
s5_a    <- 3     # <-- CHANGE  PART A  a in aX + b: the number in front of X, sign included ("4 - 2X" -> -2)
s5_b    <- -2    # <-- CHANGE  PART A  b in aX + b: the added constant ("4 - 2X" -> 4)
blk("S5", "probability")
.you_typed("S5")
part(sprintf("PART A: one variable X, transform %s", fx(s5_a, s5_b)))
if (is.na(s5_VarX)) { s5_VarX <- s5_EX2 - s5_EX^2
  ans(sprintf("Var(X) = %g - %g^2", s5_EX2, s5_EX), s5_VarX) } else ans("Var(X) (given)", s5_VarX)
ans("sd(X)", sqrt(s5_VarX))
ans(sprintf("E[%s]", fx(s5_a, s5_b)), s5_a * s5_EX + s5_b)
ans(sprintf("Var(%s) = (%g)^2 x Var(X)", fx(s5_a, s5_b), s5_a), s5_a^2 * s5_VarX)
ans(sprintf("sd(%s) = |%g| x sd(X)", fx(s5_a, s5_b), s5_a), abs(s5_a) * sqrt(s5_VarX))
# >> PART B: two variables, Var(c1 X + c2 Y)
s5_vx  <- 8      # <-- CHANGE  PART B  Var(X)
s5_vy  <- 6      # <-- CHANGE  PART B  Var(Y)
s5_cov <- -2.9   # <-- CHANGE  PART B  Cov(X, Y), keep its sign
s5_c1  <- 2      # <-- CHANGE  PART B  c1, the number in front of X in Var(c1 X + c2 Y)
s5_c2  <- -2     # <-- CHANGE  PART B  c2, the number in front of Y ("2X - 3Y" -> -3: the minus goes INTO c2)
part(sprintf("PART B: two variables, Var(X)=%g Var(Y)=%g Cov=%g", s5_vx, s5_vy, s5_cov))
ans(sprintf("Var(%s%s%s)", fx(s5_c1, 0), if (isTRUE(s5_c2 < 0)) " - " else " + ", fx(abs(s5_c2), 0, "Y")),
    s5_c1^2 * s5_vx + s5_c2^2 * s5_vy + 2 * s5_c1 * s5_c2 * s5_cov)
ans("Cor(X,Y) = Cov / (sd(X) sd(Y))", s5_cov / sqrt(s5_vx * s5_vy))
pick("CHECK the sign", sprintf("this is Var(%s%s%s). Question says MINUS? then s5_c2 must be negative", fx(s5_c1, 0), if (isTRUE(s5_c2 < 0)) " - " else " + ", fx(abs(s5_c2), 0, "Y")))
# >> PART C: a JOINT probability table of X and Y (one row per cell)
s5_x <- c(1, 4, 5, 6)            # <-- CHANGE  PART C  joint table: the x column, row by row
s5_y <- c(4, 7, 4, 2)            # <-- CHANGE  PART C  ... the y column, same rows
s5_p <- c(0.1, 0.4, 0.3, 0.2)    # <-- CHANGE  PART C  ... the probability column, same rows
part("PART C: joint probability table of X and Y")
s5_EXt <- sum(s5_x * s5_p); s5_EYt <- sum(s5_y * s5_p)
s5_Vx <- sum(s5_x^2 * s5_p) - s5_EXt^2; s5_Vy <- sum(s5_y^2 * s5_p) - s5_EYt^2
s5_C <- sum(s5_x * s5_y * s5_p) - s5_EXt * s5_EYt
ans("table E[X]", s5_EXt); ans("table E[Y]", s5_EYt); ans("table E[XY]", sum(s5_x * s5_y * s5_p))
ans("table Var(X)", s5_Vx); ans("table Var(Y)", s5_Vy)
ans("table Cov(X,Y) = E[XY] - E[X]E[Y]", s5_C); ans("table Cor(X,Y)", s5_C / sqrt(s5_Vx * s5_Vy))
ans("table E[X^2]", sum(s5_x^2 * s5_p)); ans("population slope beta1 = Cov(X,Y) / Var(X)", s5_C / s5_Vx)
# >> PART D: ONE variable Y with values and probabilities
s5_v  <- c(6, 14, 34)        # <-- CHANGE  PART D  ONE variable: the values it takes
s5_pv <- c(0.5, 0.3, 0.2)    # <-- CHANGE  PART D  ... their probabilities, same order (one missing? leave it off: it fills in 1 - others)
s5_A  <- 3                   # <-- CHANGE  PART D  A in AY + B (1 if they just want E[Y] / Var(Y))
s5_B  <- 4                   # <-- CHANGE  PART D  B in AY + B (0 if none). Only change the PART your question is about.
if (length(s5_pv) == length(s5_v) - 1) { s5_pv <- c(s5_pv, 1 - sum(s5_pv))
  cat(sprintf("  !! one probability missing: filled in the LAST one as 1 - (the others) = %g. If a different one is missing, type all of them in order.\n", tail(s5_pv, 1))) }
same_len(s5_v, s5_pv, "s5_v", "s5_pv")
part(sprintf("PART D: Y takes %s with probabilities %s", paste(s5_v, collapse = ", "), paste(s5_pv, collapse = ", ")))
s5_E <- sum(s5_v * s5_pv)
ans("E[Y]", s5_E); ans("E[Y^2]", sum(s5_v^2 * s5_pv)); ans("Var(Y)", sum(s5_v^2 * s5_pv) - s5_E^2)
ans(sprintf("E[%s]", fx(s5_A, s5_B, "Y")), s5_A * s5_E + s5_B)
ans(sprintf("Var(%s) = %g^2 x Var(Y)  (the + B drops out)", fx(s5_A, s5_B, "Y"), s5_A), s5_A^2 * (sum(s5_v^2 * s5_pv) - s5_E^2))
ans(sprintf("sd(%s) = |%g| x sd(Y)", fx(s5_A, s5_B, "Y"), s5_A), abs(s5_A) * sqrt(sum(s5_v^2 * s5_pv) - s5_E^2))
if (abs(sum(s5_pv) - 1) > 1e-9) cat(sprintf("  !! probabilities add to %g, not 1. A missing one is 1 - (the others) = %g. Add it to s5_v / s5_pv.\n", sum(s5_pv), 1 - sum(s5_pv)))

## ======================================================================
## [S6] SMALL-SAMPLE OLS SOLVER: type x and y, get EVERYTHING ----
## LOOKS LIKE: "For x = (...), y = (...): slope? intercept? residual of obs 3? predict at x = 5?
##   sum x*uhat? R^2? sample sd / cov / cor?"   (Exam I Q16-17, 22-23, 28; PS8 #6, #8)
## ONLY x given ("sample sd of x = (5, 5, 2, 12)", "sum of x", "mean of x")? Put NA in s6_y.
## DEFAULT (Exam I Q23): residual of observation 3 = 1.80
# >> YOUR NUMBERS: change these lines
s6_x  <- c(4, 6, 7, 8, 10)   # <-- CHANGE  REQUIRED  the x values from the question, e.g. c(4, 6, 7)
s6_y  <- c(4, 6, 7, 1, 8)    # <-- CHANGE  optional  the y values, same order (NA if the question only gives x)
s6_i  <- 3                   # <-- CHANGE  optional  which observation (for "residual of the 3rd observation" -> 3)
s6_x0 <- 7                   # <-- CHANGE  optional  an x to predict at
# >> ANSWERS: nothing to change below
s6_hasy <- length(s6_y) == length(s6_x) && !anyNA(s6_y)
if (!s6_hasy) {
  if (!all(is.na(s6_y))) cat(sprintf("!! s6_y has %d numbers but s6_x has %d: showing x only. Comma instead of a decimal point?\n", length(s6_y), length(s6_x)))
  blk("S6", sprintf("x only: x = (%s)", paste(s6_x, collapse = ", "))); .you_typed("S6")
  ans("n (how many x's)", length(s6_x)); ans("sum of x", sum(s6_x)); ans("mean of x", mean(s6_x))
  ans("sample variance of x (divide by n - 1)", var(s6_x)); ans("sample sd of x", sd(s6_x))
} else {
s6_reg <- lm(s6_y ~ s6_x); s6_b <- coef(s6_reg)
blk("S6", sprintf("x = (%s), y = (%s)", paste(s6_x, collapse = ", "), paste(s6_y, collapse = ", ")))
.you_typed("S6")
part("the sample")
ans("sum of x", sum(s6_x)); ans("sum of y", sum(s6_y))
ans("mean of x", mean(s6_x)); ans("mean of y", mean(s6_y))
ans("sd of x", sd(s6_x)); ans("sd of y", sd(s6_y)); ans("variance of x", var(s6_x)); ans("variance of y", var(s6_y))
ans("covariance of x and y", cov(s6_x, s6_y)); ans("correlation of x and y", cor(s6_x, s6_y))
part("the OLS line")
ans4("slope b1", s6_b[2]); ans4("intercept b0", s6_b[1])
ans(sprintf("predicted y at x = %g", s6_x0), s6_b[1] + s6_b[2] * s6_x0)
if (!is.na(s6_i)) {
  part(sprintf("observation %d: x = %g, y = %g", s6_i, s6_x[s6_i], s6_y[s6_i]))
  ans(sprintf("fitted y for observation %d", s6_i), fitted(s6_reg)[s6_i])
  ans(sprintf("residual of observation %d = y - fitted", s6_i), resid(s6_reg)[s6_i]) }
part("always-true properties and sums of squares")
ans("sum of residuals (always 0)", sum(resid(s6_reg))); ans("sum of x * residual (always 0)", sum(s6_x * resid(s6_reg)))
ans("SST (total)", sum((s6_y - mean(s6_y))^2)); ans("SSE (explained)", sum((fitted(s6_reg) - mean(s6_y))^2))
ans("SSR (residual)", sum(resid(s6_reg)^2)); ans("R^2", summary(s6_reg)$r.squared)
}

## ======================================================================
## [S7] EQUATION SOLVER: prediction, change, y-bar, and the log(y) versions ----
## LOOKS LIKE: any "y-hat = b0 + b1 x1 + b2 x2 ..." question: predicted value / change /
##   sample mean of y / % change / predicted $ when y is logged    (Q9 #8-9, PS11 #1, #6)
## PREDICTION keeps b0.  CHANGE drops b0.  y-bar = b0 + b1 x1-bar + ...
## BACKWARDS (they give the y-hat or the change and want an x): use s7_yhat / s7_dy below.
## DEFAULTS (y-hat = 4 + 2.9 x1 - 0.6 x2): prediction 5.70 | change 4.70 | y-bar 17.30
# >> YOUR NUMBERS: change these lines (one number per x, same order)
s7_b0   <- 4             # <-- CHANGE  REQUIRED  the intercept of y-hat = b0 + b1 x1 + ...
s7_b    <- c(2.9, -0.6)  # <-- CHANGE  REQUIRED  the slopes in order, signs included, e.g. c(2.9, -0.6)
s7_at   <- c(1, 2)       # <-- CHANGE  optional  prediction: the x VALUES, same order as the slopes
s7_dx   <- c(1, -3)      # <-- CHANGE  optional  change: how much EACH x changes (falls = negative, fixed = 0)
s7_xbar <- c(5, 2)       # <-- CHANGE  optional  y-bar question: the MEANS of the x's
s7_ybar <- NA            # <-- CHANGE  optional  FLIPPED "y-bar is 20, find x1-bar": type y-bar here, NA in s7_xbar for the asked mean
                         #             in s7_xbar for the mean they ask for, e.g. s7_xbar <- c(NA, 4)
s7_yhat <- NA            # <-- CHANGE  optional  BACKWARDS "what x1 gives y-hat = 125?": type 125, NA in s7_at for that x
s7_dy   <- NA            # <-- CHANGE  optional  BACKWARDS "how much must x1 change to move y-hat by 0.50?": type 0.50, NA in s7_dx for that x
# >> ANSWERS: nothing to change below
same_len(s7_b, s7_at, "s7_b", "s7_at"); same_len(s7_b, s7_dx, "s7_b", "s7_dx")
s7_pred <- s7_b0 + sum(s7_b * s7_at); s7_chg <- sum(s7_b * s7_dx)
s7_eq <- paste0("y-hat = ", s7_b0, paste(sprintf(" %s %g x%d", ifelse(s7_b < 0, "-", "+"), abs(s7_b), seq_along(s7_b)), collapse = ""))
blk("S7", s7_eq)
.you_typed("S7")
if (!is.na(s7_yhat) && sum(is.na(s7_at)) == 1) {
  j <- which(is.na(s7_at)); s7_known <- s7_b0 + sum(s7_b[-j] * s7_at[-j])
  ans(sprintf("BACKWARDS: x%d needed for y-hat = %g -> (%g - %g) / %g", j, s7_yhat, s7_yhat, s7_known, s7_b[j]), (s7_yhat - s7_known) / s7_b[j])
} else ans(sprintf("PREDICTION at %s", paste(sprintf("x%d = %g", seq_along(s7_at), s7_at), collapse = ", ")), s7_pred)
if (!is.na(s7_dy) && sum(is.na(s7_dx)) == 1) {
  j <- which(is.na(s7_dx)); s7_known <- sum(s7_b[-j] * s7_dx[-j])
  ans(sprintf("BACKWARDS: change in x%d for a y-hat change of %g -> (%g - %g) / %g", j, s7_dy, s7_dy, s7_known, s7_b[j]), (s7_dy - s7_known) / s7_b[j])
} else ans(sprintf("CHANGE when %s", paste(sprintf("x%d %+g", seq_along(s7_dx), s7_dx), collapse = ", ")), s7_chg)
if (!is.na(s7_ybar) && length(s7_xbar) == length(s7_b) && sum(is.na(s7_xbar)) == 1) {
  j <- which(is.na(s7_xbar)); s7_known <- s7_b0 + sum(s7_b[-j] * s7_xbar[-j])
  ans(sprintf("MISSING x%d-bar = (%g - %g) / %g", j, s7_ybar, s7_known, s7_b[j]), (s7_ybar - s7_known) / s7_b[j])
} else ans(sprintf("y-bar at %s", paste(sprintf("x%d-bar = %g", seq_along(s7_xbar), s7_xbar), collapse = ", ")), s7_b0 + sum(s7_b * s7_xbar))
part("ONLY if the left side is log(y)")
ans("% change in y = 100 x CHANGE", 100 * s7_chg)
ans("predicted y in levels/$ = exp(PREDICTION)", exp(s7_pred))

## ======================================================================
## ======================================================================
## [S8] QUICK FORMULAS FROM BEFORE EXAM I: means, slopes, a GIVEN line, Cov/Cor, E[ ] rules ----
## LOOKS LIKE: "31 numbers sum to 100: mean?" / "19 numbers: first is 49, the rest are 5: mean?"
##   / "x rises by 3, y rises by 27: slope?" / "y-hat = 1 + 0.8x, x = 12, actual y = 19: residual?"
##   / "cov(x,y) = 4, var(x) = 7: OLS slope?" / "y-bar = 10, x-bar = 8, slope 0.7: intercept?"
##   / "E[XY] = 17, E[X] = 1, E[Y] = 3: Cov?" / "Cov = -1: Cov(3X + 2, 5Y - 1)?" / "E[aX + bY - c]?"
##   / "cov = 11, S_x = 3, S_y^2 = 64: correlation?" / "r = 0.6, S_x = 2, S_y = 5: OLS slope?"
##   / "fitted value 12, residual -3: actual y?" (Exam I Q6) / "predicts log(wage) = 1.50: wage in dollars?"
##   (PS2-PS6, Quizzes 2-6, Exam I Q13, Q17)   Type what's GIVEN, leave the rest NA. Only lines it can compute print.
## Lists of x and y -> [S6]. E[X], Var, probability tables -> [S5]. % change, percentage points -> [S4].
# >> YOUR NUMBERS: type what's GIVEN, leave the rest NA
s8_sum    <- 100       # <-- CHANGE  optional  MEAN: the sum of the numbers ...
s8_n      <- 31        # <-- CHANGE  optional  ... and how many there are
s8_vals   <- c(49, 5)  # <-- CHANGE  optional  MEAN with repeats: the distinct values ...
s8_counts <- c(1, 18)  # <-- CHANGE  optional  ... and how many times each appears (same order)
s8_dy     <- 27        # <-- CHANGE  optional  SLOPE of a line: change in y ...
s8_dx     <- 3         # <-- CHANGE  optional  ... for this change in x
s8_b0     <- 1         # <-- CHANGE  optional  a GIVEN line y-hat = b0 + b1 x: intercept
s8_b1     <- 0.8       # <-- CHANGE  optional  ... slope
s8_x      <- 12        # <-- CHANGE  optional  ... x value(s), e.g. c(3, 5, 9)
s8_y      <- 19        # <-- CHANGE  optional  ... actual y value(s) (for residuals / SSR), or NA
s8_cxy    <- NA        # <-- CHANGE  optional  OLS slope / correlation: cov(x, y) ...
s8_vx     <- NA        # <-- CHANGE  optional  ... var(x)   (slope = cov / var)
s8_sx     <- NA        # <-- CHANGE  optional  ... OR sd(x) and
s8_sy     <- NA        # <-- CHANGE  optional  ... sd(y)    (correlation = cov / (sd x * sd y))
s8_vy     <- NA        # <-- CHANGE  optional  ... OR var(y) instead of sd(y) (Exam I Q17 gives S_x AND S_y^2: mixed is fine)
s8_r      <- NA        # <-- CHANGE  optional  SLOPE FROM CORRELATION: r (with s8_sx and s8_sy): b1 = r x sd(y) / sd(x)
s8_ybar   <- NA        # <-- CHANGE  optional  OLS intercept = y-bar - slope x x-bar: y-bar ...
s8_xbar   <- NA        # <-- CHANGE  optional  ... x-bar (slope: s8_b1, or computed from cov / var)
s8_EXY    <- NA        # <-- CHANGE  optional  Cov = E[XY] - E[X]E[Y]: E[XY] ...
s8_EX     <- NA        # <-- CHANGE  optional  ... E[X]
s8_EY     <- NA        # <-- CHANGE  optional  ... E[Y]
s8_a      <- NA        # <-- CHANGE  optional  E[aX + bY + c] and Cov(aX + .., bY + ..): a (number in front of X)
s8_b      <- NA        # <-- CHANGE  optional  ... b (number in front of Y; a minus goes INTO it)
s8_c      <- NA        # <-- CHANGE  optional  ... c (the constant; "- 7" -> -7; 0 if none)
s8_fitted <- NA        # <-- CHANGE  optional  ACTUAL y = fitted + residual: the fitted value y-hat ...
s8_resid  <- NA        # <-- CHANGE  optional  ... and the residual u-hat (keep its sign)
s8_logy   <- NA        # <-- CHANGE  optional  DOLLARS from a predicted log(y): the predicted log, e.g. 1.50 -> exp(1.50)
# >> ANSWERS: nothing to change below
blk("S8", "quick formulas (only what you typed prints)")
.you_typed("S8")
s8_ok <- function(...) all(!is.na(c(...)))
if (s8_ok(s8_sum, s8_n)) ans(sprintf("mean = sum / n = %g / %g", s8_sum, s8_n), s8_sum / s8_n)
if (s8_ok(s8_vals, s8_counts) && length(s8_vals) == length(s8_counts))
  ans(sprintf("mean of %s (counts %s)", paste(s8_vals, collapse = ", "), paste(s8_counts, collapse = ", ")), sum(s8_vals * s8_counts) / sum(s8_counts))
if (s8_ok(s8_dy, s8_dx)) ans(sprintf("slope = change in y / change in x = %g / %g", s8_dy, s8_dx), s8_dy / s8_dx)
s8_slope <- if (s8_ok(s8_cxy, s8_vx)) s8_cxy / s8_vx else s8_b1
if (s8_ok(s8_cxy, s8_vx)) ans(sprintf("OLS slope = cov / var(x) = %g / %g", s8_cxy, s8_vx), s8_slope)
if (is.na(s8_sy) && s8_ok(s8_vy)) s8_sy <- sqrt(s8_vy)
if (is.na(s8_sx) && s8_ok(s8_vx)) s8_sx <- sqrt(s8_vx)
if (s8_ok(s8_cxy, s8_sx, s8_sy)) ans(sprintf("correlation = cov / (sd(x) sd(y)) = %g / (%.4g x %.4g)", s8_cxy, s8_sx, s8_sy), s8_cxy / (s8_sx * s8_sy))
if (s8_ok(s8_r, s8_sx, s8_sy)) ans(sprintf("OLS slope from correlation = r x sd(y) / sd(x) = %g x %.4g / %.4g", s8_r, s8_sy, s8_sx), s8_r * s8_sy / s8_sx)
if (s8_ok(s8_ybar, s8_xbar, s8_slope)) ans(sprintf("OLS intercept = %g - %g x %g", s8_ybar, s8_slope, s8_xbar), s8_ybar - s8_slope * s8_xbar)
if (s8_ok(s8_b0, s8_b1, s8_x)) {
  s8_fit <- s8_b0 + s8_b1 * s8_x
  for (k in seq_along(s8_x)) ans(sprintf("fitted y-hat at x = %g", s8_x[k]), s8_fit[k])
  if (s8_ok(s8_y) && length(s8_y) == length(s8_x)) {
    for (k in seq_along(s8_x)) ans(sprintf("residual at x = %g: y - y-hat = %g - %g", s8_x[k], s8_y[k], s8_fit[k]), s8_y[k] - s8_fit[k])
    if (length(s8_x) > 1) ans("SSR for this line = sum of squared residuals", sum((s8_y - s8_fit)^2)) } }
if (s8_ok(s8_b1, s8_dx)) ans(sprintf("change in y-hat = b1 x change in x = %g x %g (no b0)", s8_b1, s8_dx), s8_b1 * s8_dx)
if (s8_ok(s8_EXY, s8_EX, s8_EY)) ans(sprintf("Cov = E[XY] - E[X]E[Y] = %g - %g x %g", s8_EXY, s8_EX, s8_EY), s8_EXY - s8_EX * s8_EY)
if (s8_ok(s8_a, s8_EX)) ans(sprintf("E[aX + bY + c] = %g E[X] + %g E[Y] + %g", s8_a, if (is.na(s8_b)) 0 else s8_b, if (is.na(s8_c)) 0 else s8_c),
                            s8_a * s8_EX + (if (s8_ok(s8_b, s8_EY)) s8_b * s8_EY else 0) + (if (is.na(s8_c)) 0 else s8_c))
if (s8_ok(s8_fitted, s8_resid)) ans(sprintf("actual y = fitted + residual = %g + (%g)  (residual < 0 -> line OVER-predicted)", s8_fitted, s8_resid), s8_fitted + s8_resid)
if (s8_ok(s8_logy)) ans(sprintf("y in levels/dollars = exp(predicted log) = exp(%g)", s8_logy), exp(s8_logy))
if (s8_ok(s8_a, s8_b, s8_cxy)) ans(sprintf("Cov(%gX + .., %gY + ..) = %g x %g x Cov  (added constants drop out)", s8_a, s8_b, s8_a, s8_b), s8_a * s8_b * s8_cxy)

## SPECIALIZED BLOCKS: one formula each. The solvers above do all of these too.

## ======================================================================
## [U1] x MULTIPLIED or DIVIDED by c -> new slope ----
## LOOKS LIKE: "The OLS slope is 0.58. Every value of x is divided by 1,000. New slope?"  (PS8 #14, Q8 #2)
## x times c -> slope DIVIDED by c. Intercept and R^2 unchanged.   DEFAULT: 580.00
u1_b1 <- 0.58      # <-- CHANGE  REQUIRED  the original slope
u1_c  <- 1/1000    # <-- CHANGE  REQUIRED  what every x is MULTIPLIED by. Dollars -> thousands: 30000 becomes 30, so 1/1000. Percent -> decimal: 1/100
blk("U1", "x rescaled")
.you_typed("U1")
ans(sprintf("new slope = %g / %g", u1_b1, u1_c), u1_b1 / u1_c)

## ======================================================================
## [U2] y MULTIPLIED by c -> slope and intercept times c ----
## LOOKS LIKE: "The OLS slope is 2.48. Every value of y is multiplied by 1,000. New slope?"  (PS8 #13)
## DEFAULT: 2480.00
u2_b1 <- 2.48   # <-- CHANGE  REQUIRED  the original slope
u2_b0 <- 0      # <-- CHANGE  optional  the original intercept (only if they ask for the new intercept)
u2_c  <- 1000   # <-- CHANGE  REQUIRED  what every y is multiplied by (thousands -> dollars: 1000)
blk("U2", "y rescaled")
.you_typed("U2")
ans(sprintf("new slope = %g x %g", u2_c, u2_b1), u2_c * u2_b1)
ans(sprintf("new intercept = %g x %g", u2_c, u2_b0), u2_c * u2_b0)

## ======================================================================
## [U3] log(y) MODEL, y rescaled -> slope same, intercept + log(c) ----
## LOOKS LIKE: "log(salary)-hat = 3.36 + 0.44 log(sales). Salary in dollars instead (times 1000):
##   new intercept?"  (PS9 #3)   DEFAULT: 10.27
u3_b0 <- 3.36   # <-- CHANGE  REQUIRED  original intercept
u3_c  <- 1000   # <-- CHANGE  REQUIRED  what y is multiplied by
blk("U3", "log(y) model, y rescaled")
.you_typed("U3")
ans(sprintf("new intercept = %g + log(%g)", u3_b0, u3_c), u3_b0 + log(u3_c))
pick("slope", "unchanged")

## ======================================================================
## [L1] LOG-LEVEL (log on the LEFT only): % change in y = 100 x b1 x change in x ----
## LOOKS LIKE: "log(y)-hat = 1.5 + 0.02x. By about what percent does y change when x rises by 2?"
##   (PS8 #17, Q8 #3, Q9 #2)   DEFAULT: 4.00
## Units trap (PS9 #2): x in MONTHS but asked per YEAR -> change in x = 12.
l1_b1 <- 0.02   # <-- CHANGE  REQUIRED  slope
l1_dx <- 2      # <-- CHANGE  REQUIRED  change in x (falls = negative)
blk("L1", "log-level")
.you_typed("L1")
ans(sprintf("%% change in y = 100 x %g x %g", l1_b1, l1_dx), 100 * l1_b1 * l1_dx)
ans("% change in y, EXACT", 100 * (exp(l1_b1 * l1_dx) - 1))

## ======================================================================
## [L2] LOG-LOG (log on BOTH sides): % change in y = b1 x % change in x (elasticity) ----
## LOOKS LIKE: "log(y)-hat = 3.5 + 1.22 log(x). By about what percent does y change when x rises
##   by 18%?"  (PS8 #18, PS9 #5, Q8 #4)   DEFAULT: 21.96
l2_b1   <- 1.22   # <-- CHANGE  REQUIRED  slope (the elasticity)
l2_pctx <- 18     # <-- CHANGE  REQUIRED  % change in x (falls = negative)
blk("L2", "log-log")
.you_typed("L2")
ans(sprintf("%% change in y = %g x %g%%", l2_b1, l2_pctx), l2_b1 * l2_pctx)

## ======================================================================
## [L3] LEVEL-LOG (log on the RIGHT only): change in y = (b1 / 100) x % change in x ----
## LOOKS LIKE: "y-hat = 87 + 11.3 log(x). By about how many units does y change when x rises
##   by 13%?"  (PS8 #19, Q8 #5)   DEFAULT: 1.47
l3_b1   <- 11.3   # <-- CHANGE  REQUIRED  slope
l3_pctx <- 13     # <-- CHANGE  REQUIRED  % change in x (falls = negative)
blk("L3", "level-log")
.you_typed("L3")
ans(sprintf("change in y (units) = %g/100 x %g%%", l3_b1, l3_pctx), l3_b1 / 100 * l3_pctx)

## ======================================================================
## [L4] LOG-LEVEL with several x's: % change in y = 100 x (b1 dx1 + b2 dx2 + ...) ----
## LOOKS LIKE: "log(y)-hat = 2.4 + 0.015x1 - 0.037x2. If x1 rises by 3 and x2 rises by 4,
##   about what percent does y change?"  (PS11 #1)   DEFAULT: -10.30
l4_b  <- c(0.015, -0.037)   # <-- CHANGE  REQUIRED  slopes, keep minus signs, NO intercept
l4_dx <- c(3, 4)            # <-- CHANGE  REQUIRED  changes in each x: "FALLS by 4" -> -4 (fixed = 0)
blk("L4", "log-level, several x's"); same_len(l4_b, l4_dx, "l4_b", "l4_dx")
.you_typed("L4")
ans(sprintf("%% change in y = 100 x (%s)", paste(sprintf("%g x %g", l4_b, l4_dx), collapse = " + ")), 100 * sum(l4_b * l4_dx))

## ======================================================================
## [M1] MULTIPLE REGRESSION PREDICTION (keep the intercept) ----
## LOOKS LIKE: "y-hat = 5 + 2.9x1 + 2.2x2. Predicted value at x1 = 13 and x2 = 12?" (Q9 #8)
## DEFAULT: 69.10
m1_b0 <- 5            # <-- CHANGE  REQUIRED  intercept
m1_b  <- c(2.9, 2.2)  # <-- CHANGE  REQUIRED  slopes, keep signs
m1_x  <- c(13, 12)    # <-- CHANGE  REQUIRED  x VALUES
blk("M1", "prediction"); same_len(m1_b, m1_x, "m1_b", "m1_x")
.you_typed("M1")
ans(sprintf("predicted y = %g + %s", m1_b0, paste(sprintf("%g x %g", m1_b, m1_x), collapse = " + ")), m1_b0 + sum(m1_b * m1_x))

## ======================================================================
## [M2] MULTIPLE REGRESSION CHANGE (drop the intercept) ----
## LOOKS LIKE: "y-hat = 4 + 0.9x1 - 1.9x2. If x1 rises by 1 and x2 rises by 4, by how much does
##   y-hat change?"  (Q9 #9, Exam I Q14)   DEFAULT: -6.70
m2_b  <- c(0.9, -1.9)   # <-- CHANGE  REQUIRED  slopes, keep signs
m2_dx <- c(1, 4)        # <-- CHANGE  REQUIRED  changes (falls = negative, fixed = 0)
blk("M2", "change"); same_len(m2_b, m2_dx, "m2_b", "m2_dx")
.you_typed("M2")
ans(sprintf("change in y-hat = %s", paste(sprintf("%g x %g", m2_b, m2_dx), collapse = " + ")), sum(m2_b * m2_dx))

## ======================================================================
## [M3] y-bar FROM THE LINE AND THE MEANS (the line passes through the means) ----
## LOOKS LIKE: "y-hat = 3.6 + 0.8x1 - 1.2x2, x1-bar = 4.6, x2-bar = 2.9. What is y-bar?"
##   (PS11 #6, PS8 #12, Exam I Q26)   DEFAULT: 3.80
m3_b0   <- 3.6           # <-- CHANGE  REQUIRED  intercept
m3_b    <- c(0.8, -1.2)  # <-- CHANGE  REQUIRED  slopes
m3_xbar <- c(4.6, 2.9)   # <-- CHANGE  REQUIRED  means of the x's
blk("M3", "y-bar")
.you_typed("M3")
ans(sprintf("y-bar = %g + %s", m3_b0, paste(sprintf("%g x %g", m3_b, m3_xbar), collapse = " + ")), m3_b0 + sum(m3_b * m3_xbar))

## ======================================================================
## [O1] OLS RESIDUAL of ONE observation (small sample) ----
## LOOKS LIKE: "For x = (1,4,6,7,9), y = (2,1,6,5,3), regress y on x. Find the residual of the
##   third observation."  (PS8 #6, Q7 #7, Exam I Q23)   DEFAULT: 2.40
o1_x <- c(1, 4, 6, 7, 9)   # <-- CHANGE  REQUIRED  x values
o1_y <- c(2, 1, 6, 5, 3)   # <-- CHANGE  REQUIRED  y values
o1_i <- 3                  # <-- CHANGE  REQUIRED  which observation
o1_reg <- lm(o1_y ~ o1_x)
blk("O1", "residual of one observation")
.you_typed("O1")
ans4("slope", coef(o1_reg)[2]); ans4("intercept", coef(o1_reg)[1])
ans(sprintf("fitted y for observation %d (x = %g)", o1_i, o1_x[o1_i]), fitted(o1_reg)[o1_i])
ans(sprintf("residual of observation %d = %g - fitted", o1_i, o1_y[o1_i]), resid(o1_reg)[o1_i])

## ======================================================================
## [O2] MISSING RESIDUAL (OLS residuals always sum to 0) ----
## LOOKS LIKE: "Residuals -1.6, 2.4, -0.2, 0.7, 1.1, and one more. The sixth?" (PS8 #7, Q7 #8)
## DEFAULT: -2.40
o2_known <- c(-1.6, 2.4, -0.2, 0.7, 1.1)   # <-- CHANGE  REQUIRED  the residuals you are given, e.g. c(-1.6, 2.4, -0.2)
blk("O2", "missing residual")
.you_typed("O2")
ans(sprintf("missing residual = -(sum of the %d given)", length(o2_known)), -sum(o2_known))

## ======================================================================
## [O3] sum of x_i x uhat_i -> ALWAYS 0 (just type 0) ----
## LOOKS LIKE: "For x = (...), y = (...), compute the sum of x_i times uhat_i."  (PS8 #8, Exam I Q28)
o3_x <- c(3, 6, 7, 9, 10, 15); o3_y <- c(12, 12, 8, 15, 8, 10)   # (optional check)
blk("O3", "sum of x times residual")
ans("sum of x x residual (always 0)", sum(o3_x * resid(lm(o3_y ~ o3_x))))

## ======================================================================
## [O4] SSR FROM SSE AND R^2: SST = SSE / R^2, SSR = SST - SSE ----
## LOOKS LIKE: "SSE = 53 and R^2 = 0.89. Find SSR."  (PS8 #9, Q7 #9)   DEFAULT: 6.55
o4_SSE <- 53     # <-- CHANGE  REQUIRED  explained sum of squares
o4_R2  <- 0.89   # <-- CHANGE  REQUIRED  R^2 (decimal)
blk("O4", "SSR from SSE and R^2")
.you_typed("O4")
ans(sprintf("SST = %g / %g", o4_SSE, o4_R2), o4_SSE / o4_R2)
ans("SSR = SST - SSE", o4_SSE / o4_R2 - o4_SSE)

## ======================================================================
## [O5] SST FROM n AND THE SAMPLE VARIANCE: SST = (n - 1) x S_y^2 ----
## LOOKS LIKE: "n = 54 observations, sample variance S_y^2 = 20. Find SST." (PS8 #10, Q7 #10)
## DEFAULT: 1060.00
o5_n  <- 54   # <-- CHANGE  REQUIRED  n
o5_S2 <- 20   # <-- CHANGE  REQUIRED  sample VARIANCE of y (given the SD? square it)
blk("O5", "SST from n and variance")
.you_typed("O5")
ans(sprintf("SST = (%g - 1) x %g", o5_n, o5_S2), (o5_n - 1) * o5_S2)

## ======================================================================
## [V1] Var(b1) = sigma^2 / SST_x ----
## LOOKS LIKE: "sigma^2 = 66 and SST_X = 53. Find Var(b1-hat)."  (PS9 #11)   DEFAULT: 1.25
v1_sigma2 <- 66   # <-- CHANGE  REQUIRED  sigma^2 (given sigma = 4? type 4^2)
v1_SST    <- 53   # <-- CHANGE  REQUIRED  SST_x
blk("V1", "Var(b1)")
.you_typed("V1")
ans(sprintf("Var(b1) = %g / %g", v1_sigma2, v1_SST), v1_sigma2 / v1_SST)

## ======================================================================
## [V2] sd(b1) or se(b1) FROM sigma (or sigma-hat), n, and S_X or S_X^2 ----
## LOOKS LIKE: "sigma = 20, n = 6, sample variance S_X^2 = 2. Find sd(b1-hat)." (PS9 #12)
##   "n = 23, sigma-hat = 9.4, sample SD S_X = 0.7. Find se(b1-hat)." (Q9 #6, PS10 #7)
## SST_X = (n - 1) x S_X^2.   DEFAULT: 6.32   (the Q9 #6 numbers give 2.86)
v2_n      <- 6      # <-- CHANGE  REQUIRED  n
v2_sigma  <- 20     # <-- CHANGE  REQUIRED  sigma or sigma-hat
v2_S      <- 2      # <-- CHANGE  REQUIRED  the S_X number given
v2_is_var <- TRUE   # <-- CHANGE  REQUIRED  TRUE if they gave S_X^2 (variance), FALSE if S_X (sd)
v2_SST <- (v2_n - 1) * if (v2_is_var) v2_S else v2_S^2
blk("V2", "sd/se of the slope")
.you_typed("V2")
ans(sprintf("SST_x = (%g - 1) x %s", v2_n, if (v2_is_var) format(v2_S) else paste0(v2_S, "^2")), v2_SST)
ans(sprintf("sd(b1) = %g / sqrt(%g)", v2_sigma, v2_SST), v2_sigma / sqrt(v2_SST))

## ======================================================================
## [V3] sd(b1) FROM sigma AND THE RAW x VALUES ----
## LOOKS LIKE: "sigma = 6. The five X values are x = (3,4,7,8,9). Find sd(b1-hat)."  (PS9 #14, Q8 #9)
## DEFAULT: 1.16
v3_sigma <- 6                 # <-- CHANGE  REQUIRED  sigma
v3_x     <- c(3, 4, 7, 8, 9)  # <-- CHANGE  REQUIRED  the x values
blk("V3", "sd of the slope from raw x")
.you_typed("V3")
ans("SST_x = sum of (x - mean)^2", sum((v3_x - mean(v3_x))^2))
ans(sprintf("sd(b1) = %g / sqrt(SST_x)", v3_sigma), v3_sigma / sqrt(sum((v3_x - mean(v3_x))^2)))

## ======================================================================
## [V4] sigma^2-hat = SSR / (n - k - 1)   (simple regression: k = 1 -> n - 2) ----
## LOOKS LIKE: "Simple regression, n = 14, SSR = 268. Estimate of the error variance?"  (PS9 #15, Q8 #10)
## DEFAULT: 22.33
v4_SSR <- 268   # <-- CHANGE  REQUIRED  SSR
v4_n   <- 14    # <-- CHANGE  REQUIRED  n
v4_k   <- 1     # <-- CHANGE  REQUIRED  number of slopes
blk("V4", "estimated error variance")
.you_typed("V4")
ans(sprintf("sigma^2-hat = %g / (%g - %g - 1)", v4_SSR, v4_n, v4_k), v4_SSR / (v4_n - v4_k - 1))
ans("sigma-hat = sqrt of that", sqrt(v4_SSR / (v4_n - v4_k - 1)))

## ======================================================================
## [V5] se(b1) FROM SSR, n AND SST_x ----
## LOOKS LIKE: "n = 13, SSR = 437, SST_X = 12. Find se(b1-hat)."  (PS9 #16, Q8 #11)   DEFAULT: 1.82
v5_SSR <- 437   # <-- CHANGE  REQUIRED  SSR
v5_n   <- 13    # <-- CHANGE  REQUIRED  n
v5_SST <- 12    # <-- CHANGE  REQUIRED  SST_x
blk("V5", "se of the slope")
.you_typed("V5")
ans(sprintf("sigma-hat = sqrt(%g / (%g - 2))", v5_SSR, v5_n), sqrt(v5_SSR / (v5_n - 2)))
ans(sprintf("se(b1) = sigma-hat / sqrt(%g)", v5_SST), sqrt(v5_SSR / (v5_n - 2)) / sqrt(v5_SST))

## ======================================================================
## [V6] WHAT-IF: sample k times as large, sigma doubles, x more spread, R_j^2 rises, target sd ... ----
## LOOKS LIKE: "sd(b1-hat) = 0.34. Sample 6 times as large (SST_X also 6x). New sd?"  (Q9 #7, PS10 #9)
##   / "sample cut in half" / "sigma doubles" / "how many times larger must the sample be to halve the sd?"
##   / "S_X doubles" / "Var(b1-hat) = 0.09, sample 4x: new Var?" / "R_j^2 goes from 0.5 to 0.8: new se?"
## THE LOGIC (every version is this one formula):   Var(b1) = sigma^2 / SST_x,   SST_x = (n - 1) * S_x^2
##   (multiple regression: Var(bj) = sigma^2 / [SST_j (1 - R_j^2)];  sd = se = sqrt(Var))
##   change                       -> SST_x          -> Var(b1)        -> sd / se(b1)
##   sample k times as large      -> x k            -> / k            -> / sqrt(k)
##   sample k times SMALLER       -> / k            -> x k            -> x sqrt(k)
##   sigma (sd of u) times c      -> (no change)    -> x c^2          -> x c
##   sigma^2 times c              -> (no change)    -> x c            -> x sqrt(c)
##   S_x (spread of x) times c    -> x c^2          -> / c^2          -> / c
##   x bunched together           -> smaller        -> larger         -> larger
##   R_j^2 up (x_j more correlated with the other x's) -> (1 - R_j^2) down -> larger -> larger
##   WANT sd cut to 1/m           -> need a sample m^2 times as large (halve sd -> 4x the data)
## sigma^2 is about the ERROR u: it never changes SST_x. n and the spread of x never change sigma^2.
## DEFAULT: 0.14      Type the multipliers that apply; leave the others at 1 (or NA).
v6_sd     <- 0.34   # <-- CHANGE  REQUIRED  the sd (or se) of beta-hat NOW (NA if they give the variance instead)
v6_var    <- NA     # <-- CHANGE  optional  the Var(beta-hat) NOW, only if they give a VARIANCE
v6_k      <- 6      # <-- CHANGE  REQUIRED  sample is k TIMES AS LARGE (half -> 0.5; not changing -> 1)
v6_sig    <- 1      # <-- CHANGE  REQUIRED  sigma (sd of the error) is multiplied by this (doubles -> 2; unchanged -> 1; sigma^2 doubles -> sqrt(2))
v6_spread <- 1      # <-- CHANGE  REQUIRED  S_x (sd of x) is multiplied by this (x twice as spread out -> 2; unchanged -> 1)
v6_rj2    <- c(NA, NA)  # <-- CHANGE  optional  multiple regression: R_j^2 from OLD to NEW, e.g. c(0.5, 0.8)
v6_target <- NA     # <-- CHANGE  optional  FLIPPED: the sd they WANT -> how many times as large must the sample be
# >> ANSWERS: nothing to change below
blk("V6", "what-if: sample size, sigma, spread of x, R_j^2")
.you_typed("V6")
if (is.na(v6_sd) && !is.na(v6_var)) v6_sd <- sqrt(v6_var)
v6_rf <- if (all(!is.na(v6_rj2))) (1 - v6_rj2[1]) / (1 - v6_rj2[2]) else 1      # Var multiplier from R_j^2
v6_vm <- v6_sig^2 * v6_rf / (v6_k * v6_spread^2)                                   # total Var multiplier
ans(sprintf("Var multiplier = sigma^2 x %g / (SST_x x %g)  [k = %g, S_x x %g%s]", v6_sig^2 * v6_rf, v6_k * v6_spread^2, v6_k, v6_spread,
            if (v6_rf != 1) sprintf(", (1 - Rj2) %g -> %g", 1 - v6_rj2[1], 1 - v6_rj2[2]) else ""), v6_vm)
ans("sd/se multiplier = sqrt(Var multiplier)", sqrt(v6_vm))
if (!is.na(v6_sd)) { ans(sprintf("NEW sd (se) = %g x %.4g", v6_sd, sqrt(v6_vm)), v6_sd * sqrt(v6_vm))
                     ans(sprintf("NEW Var = %.4g x %.4g = %.5f", v6_sd^2, v6_vm, v6_sd^2 * v6_vm), v6_sd^2 * v6_vm) }
if (!is.na(v6_target) && !is.na(v6_sd)) ans(sprintf("FLIPPED: sample must be (%g / %g)^2 times as large", v6_sd, v6_target), (v6_sd / v6_target)^2)

## ======================================================================
## [V7] MULTIPLE REGRESSION: Var(bj) = sigma^2 / [SST_j (1 - Rj^2)],  VIF = 1 / (1 - Rj^2) ----
## LOOKS LIKE: "sigma^2 = 15, SST_1 = 120, R_1^2 = 0.6. Var(b1-hat)? VIF?"   DEFAULTS: VIF 2.50, Var 0.31
v7_sigma2 <- 15    # <-- CHANGE  REQUIRED  sigma^2
v7_SSTj   <- 120   # <-- CHANGE  REQUIRED  SST_j
v7_Rj2    <- 0.6   # <-- CHANGE  REQUIRED  R_j^2 (x_j regressed on the other x's)
blk("V7", "multicollinearity")
.you_typed("V7")
ans(sprintf("VIF = 1 / (1 - %g)", v7_Rj2), 1 / (1 - v7_Rj2))
ans(sprintf("Var(bj) = %g / (%g x (1 - %g))", v7_sigma2, v7_SSTj, v7_Rj2), v7_sigma2 / (v7_SSTj * (1 - v7_Rj2)))
ans("sd(bj) = sqrt of that", sqrt(v7_sigma2 / (v7_SSTj * (1 - v7_Rj2))))

## ======================================================================
## [B1] OVB FORMULA (3.23): b1-tilde = b1-hat + b2-hat x delta1. Type 3 pieces, NA on the asked one ----
## LOOKS LIKE: "Simple regression gives b1-tilde = -0.36. Multiple gives b2-hat = -1.18; slope of
##   X2 on X1 is delta1 = -0.51. Find b1-hat."  (PS11 #11, PS10 #18)   DEFAULT: b1-hat -0.96
## "short regression" = simple (b1-tilde). "long regression" = multiple (b1-hat, b2-hat).
## READ THE SYMBOLS: wavy ~ on top (tilde) = SIMPLE regression.  ^ on top (hat) = MULTIPLE regression.
##   the number next to "simple-regression slope"        -> b1_b1tilde
##   the number next to "multiple-regression slope" / x1 -> b1_b1hat
##   the coefficient on x2 in the multiple regression    -> b1_b2hat
##   the slope from regressing x2 on x1 (delta)          -> b1_delta1     The one they ASK for -> NA
b1_b1tilde <- -0.36   # <-- CHANGE  tilde ~ = SIMPLE-regression slope on x1 (NA if that is what they ask for)
b1_b1hat   <- NA      # <-- CHANGE  hat ^ = MULTIPLE-regression slope on x1 (NA if asked). "true beta1" goes here too
b1_b2hat   <- -1.18   # <-- CHANGE  coefficient on x2 in the MULTIPLE regression ("true beta2" goes here too) (NA if asked)
b1_delta1  <- -0.51   # <-- CHANGE  delta-tilde1 = slope from regressing x2 on x1 (NA if asked)
blk("B1", "formula (3.23)")
.you_typed("B1")
if (is.na(b1_b1hat))   ans(sprintf("b1-hat = %g - (%g x %g)", b1_b1tilde, b1_b2hat, b1_delta1), b1_b1tilde - b1_b2hat * b1_delta1)
if (is.na(b1_b1tilde)) ans(sprintf("b1-tilde = %g + %g x %g", b1_b1hat, b1_b2hat, b1_delta1), b1_b1hat + b1_b2hat * b1_delta1)
if (is.na(b1_b2hat))   ans(sprintf("b2-hat = (%g - %g) / %g", b1_b1tilde, b1_b1hat, b1_delta1), (b1_b1tilde - b1_b1hat) / b1_delta1)
if (is.na(b1_delta1))  ans(sprintf("delta1 = (%g - %g) / %g", b1_b1tilde, b1_b1hat, b1_b2hat), (b1_b1tilde - b1_b1hat) / b1_b2hat)

## ======================================================================
## [B2] BIAS = beta2 x delta1 (and the expected simple slope) ----
## LOOKS LIKE: "beta2 = -1.17. Omit X2; slope of X2 on X1 is delta1 = -0.26. Bias?"  (PS10 #19)
##   / "beta1 = 2, beta2 = 0.9, delta1 = -0.3: E[b1-tilde]?"   DEFAULT: bias 0.30 (biased UP)
b2_beta2  <- -1.17   # <-- CHANGE  REQUIRED  beta2 = the true effect of the OMITTED x2 on y (keep its sign)
b2_delta1 <- -0.26   # <-- CHANGE  REQUIRED  delta1 = slope from regressing x2 on x1 (keep its sign)
b2_beta1  <- NA      # <-- CHANGE  optional  the true beta1, only if they ask for E[beta-tilde1] (bias + beta1)
blk("B2", "bias from leaving x2 out")
.you_typed("B2")
ans(sprintf("bias = %g x %g", b2_beta2, b2_delta1), b2_beta2 * b2_delta1)
pick("direction", ifelse(b2_beta2 * b2_delta1 > 0, "UPWARD (estimate too big)", "DOWNWARD (estimate too small)"))
if (!is.na(b2_beta1)) ans(sprintf("E[b1-tilde] = %g + bias", b2_beta1), b2_beta1 + b2_beta2 * b2_delta1)

## ======================================================================
## [B3] DIRECTION OF BIAS (Table 3.2): sign of beta2 x sign of corr(x1, x2) ----
## LOOKS LIKE: "An omitted X2 lowers Y and is negatively correlated with X1. The simple slope
##   is..." / fertilizer and land quality / tutoring and ability  (PS11 #16-18, PS10 #20)
## Same signs -> UPWARD (overstates). Opposite signs -> DOWNWARD (understates).
b3_b2   <- -1   # <-- CHANGE  REQUIRED  +1 if the omitted x2 RAISES y, -1 if it LOWERS y
b3_corr <- -1   # <-- CHANGE  REQUIRED  +1 if x2 is usually HIGH when x1 is high, -1 if LOW
blk("B3", sprintf("x2 %s y, x2 %s with x1", ifelse(b3_b2 > 0, "raises", "lowers"), ifelse(b3_corr > 0, "moves together", "moves opposite")))
.you_typed("B3")
pick("bias", ifelse(b3_b2 * b3_corr > 0, "UPWARD (overstates the effect)", "DOWNWARD (understates the effect)"))

## ======================================================================
## [P1] sd(aX + b) FROM E[X] AND E[X^2] ----
## LOOKS LIKE: "E[X] = 4 and E[X^2] = 20. Find the sd of 3X - 4."  (PS8 #3, Q7 #4)   DEFAULT: 6.00
p1_EX  <- 4    # <-- CHANGE  REQUIRED  E[X]
p1_EX2 <- 20   # <-- CHANGE  REQUIRED  E[X^2]
p1_a   <- 3    # <-- CHANGE  REQUIRED  a, the number in front of X (b doesn't matter for sd)
blk("P1", "sd of aX + b")
.you_typed("P1")
ans(sprintf("Var(X) = %g - %g^2", p1_EX2, p1_EX), p1_EX2 - p1_EX^2)
ans(sprintf("sd(%gX + b) = |%g| x sd(X)", p1_a, p1_a), abs(p1_a) * sqrt(p1_EX2 - p1_EX^2))

## ======================================================================
## [P2] Var(aX + bY) = a^2 Var(X) + b^2 Var(Y) + 2ab Cov(X, Y)   (a minus sign goes INTO b) ----
## LOOKS LIKE: "Var(X) = 4, Var(Y) = 3, Cov = -1.9. Find Var(2X - 3Y)."  (PS8 #4, Q7 #5)   DEFAULT: 65.80
p2_vx  <- 4      # <-- CHANGE  REQUIRED  Var(X)
p2_vy  <- 3      # <-- CHANGE  REQUIRED  Var(Y)
p2_cov <- -1.9   # <-- CHANGE  REQUIRED  Cov(X, Y)
p2_a   <- 2      # <-- CHANGE  REQUIRED  a, in front of X
p2_b   <- -3     # <-- CHANGE  REQUIRED  b, in front of Y WITH ITS SIGN: "2X - 3Y" -> -3
blk("P2", "variance of a sum")
.you_typed("P2")
ans(sprintf("Var(%gX %s %gY)", p2_a, ifelse(p2_b < 0, "-", "+"), abs(p2_b)), p2_a^2 * p2_vx + p2_b^2 * p2_vy + 2 * p2_a * p2_b * p2_cov)
pick("CHECK the sign", sprintf("this is Var(%gX %s %gY). Question says MINUS? then p2_b must be negative", p2_a, ifelse(p2_b < 0, "-", "+"), abs(p2_b)))

## ======================================================================
## [P3] CORRELATION FROM A JOINT PROBABILITY TABLE (weight by p; never cor()) ----
## LOOKS LIKE: "X and Y have the joint distribution below. Find Cor(X, Y)."  (PS8 #5, Q7 #6)   DEFAULT: -0.59
p3_x <- c(1, 5, 7, 8)             # <-- CHANGE  REQUIRED  x column
p3_y <- c(3, 3, 1, 3)             # <-- CHANGE  REQUIRED  y column
p3_p <- c(0.2, 0.3, 0.4, 0.1)     # <-- CHANGE  REQUIRED  probability column
p3_EX <- sum(p3_x * p3_p); p3_EY <- sum(p3_y * p3_p)
p3_cov <- sum(p3_x * p3_y * p3_p) - p3_EX * p3_EY
blk("P3", "joint probability table")
.you_typed("P3")
ans("E[X]", p3_EX); ans("E[Y]", p3_EY)
ans("Cov(X,Y) = E[XY] - E[X]E[Y]", p3_cov)
ans("Cor(X,Y) = Cov / (sd(X) sd(Y))", p3_cov / sqrt((sum(p3_x^2 * p3_p) - p3_EX^2) * (sum(p3_y^2 * p3_p) - p3_EY^2)))

## ======================================================================
## [T1] t-TEST FROM NUMBERS: t, critical values, p-values, decision, CI  (PS13-PS15, Days 22-26) ----
## LOOKS LIKE: "b-hat = -2.31, se = 1.09: t for H0: b = 0?" / "b-hat = 0.19, se = 0.57: t for H0: b = -1?"
##   / "H0: b = 0 vs H1: b > 0 at 5%, df = 28: c?" / "K = 5, n = 99: df?" / "p-value?" / "95% CI?"
## THE 4 STEPS (same every time):
##   1. H1 from the words: "increases / raises / positive" -> "greater";  "reduces / lowers" -> "less";
##      "any effect / differs / either direction / is it equal to" -> "two"
##   2. t = (b-hat - a) / se, where a = the number in H0 (R's t value column only does a = 0)
##   3. c: greater qt(1 - alpha, df) | less qt(alpha, df) (NEGATIVE) | two qt(1 - alpha/2, df). NOT 1.64 / 1.96.
##   4. reject if: greater t > c | less t < c | two |t| > c.  p-value: reject if p < alpha.
## df = n - K - 1 (K = slopes, not counting the intercept). Data question? -> [D12].   DEFAULT: t 10.80
## QUESTION GIVES t ITSELF (e.g. "the t-statistic is 1.85, df = 60: p-value?")  ->  type it in t1_t below.
# >> YOUR NUMBERS: change these lines (unknown -> NA)
t1_b     <- 0.54      # <-- CHANGE  REQUIRED  the estimate beta-hat (keep its sign)
t1_se    <- 0.05      # <-- CHANGE  REQUIRED  its standard error se(beta-hat)   [given beta-hat and t but no se? se = beta-hat / t]
t1_h0    <- 0         # <-- CHANGE  REQUIRED  a = the number in H0. "H0: beta = 0" -> 0; "H0: beta = -1" -> -1
t1_df    <- 522       # <-- CHANGE  REQUIRED* df if the question gives it ...
t1_n     <- NA        # <-- CHANGE  REQUIRED* ... OR n (observations) ...
t1_k     <- NA        # <-- CHANGE  REQUIRED* ... and K (number of x's / slopes, NOT counting the intercept) -> df = n - K - 1
t1_alpha <- 0.05      # <-- CHANGE  REQUIRED  significance level: 5% -> 0.05, 1% -> 0.01, 10% -> 0.10
t1_h1    <- "greater" # <-- CHANGE  REQUIRED  "greater" (increases / raises / positive), "less" (reduces / lowers), "two" (any effect / differs / !=)
t1_t     <- NA        # <-- CHANGE  optional  THEY GIVE YOU t? Type it HERE (t1_b / t1_se are then ignored). Still fill df (or n and K)
# >> ANSWERS: nothing to change below
if (!is.na(t1_n) && !is.na(t1_k)) t1_df <- t1_n - t1_k - 1
t1_tt <- if (!is.na(t1_t)) t1_t else (t1_b - t1_h0) / t1_se
t1_cR <- qt(1 - t1_alpha, t1_df); t1_cL <- qt(t1_alpha, t1_df); t1_c2 <- qt(1 - t1_alpha / 2, t1_df)
t1_pR <- pt(t1_tt, t1_df, lower.tail = FALSE); t1_pL <- pt(t1_tt, t1_df); t1_p2 <- 2 * pt(-abs(t1_tt), t1_df)
blk("T1", sprintf("t-test: H0: b = %g, H1 = %s, alpha = %g, df = %g", t1_h0, t1_h1, t1_alpha, t1_df))
.you_typed("T1")
if (!is.na(t1_n) && !is.na(t1_k)) ans(sprintf("df = n - K - 1 = %g - %g - 1", t1_n, t1_k), t1_df) else ans("df (given)", t1_df)
if (is.na(t1_t)) ans(sprintf("t = (b - a) / se = (%g - (%g)) / %g", t1_b, t1_h0, t1_se), t1_tt) else ans("t (given)", t1_tt)
part("critical values c (use the one for YOUR H1)")
ans(sprintf("H1: b > a   c = qt(1 - %g, %g)  (right tail)", t1_alpha, t1_df), t1_cR)
ans(sprintf("H1: b < a   c = qt(%g, %g)  (left tail, NEGATIVE)", t1_alpha, t1_df), t1_cL)
ans(sprintf("H1: b != a  c = qt(1 - %g/2, %g)  (two-sided, +/-)", t1_alpha, t1_df), t1_c2)
part("p-values: TWO-SIDED (!=, 'any effect', 'differs') -> the  p, H1: b != a  line")
ans4("p, H1: b > a   ONE-sided RIGHT p-value ('increases')", t1_pR)
ans4("p, H1: b < a   ONE-sided LEFT p-value ('reduces')", t1_pL)
ans4("p, H1: b != a  TWO-SIDED p-value (!=, any effect)", t1_p2)
part("decisions")
t1_dec <- c(greater = if (t1_tt > t1_cR) sprintf("REJECT H0: t = %.2f > c = %.2f", t1_tt, t1_cR) else sprintf("fail to reject H0: t = %.2f is not > c = %.2f", t1_tt, t1_cR),
            less    = if (t1_tt < t1_cL) sprintf("REJECT H0: t = %.2f < c = %.2f", t1_tt, t1_cL) else sprintf("fail to reject H0: t = %.2f is not < c = %.2f", t1_tt, t1_cL),
            two     = if (abs(t1_tt) > t1_c2) sprintf("REJECT H0: |t| = %.2f > c = %.2f", abs(t1_tt), t1_c2) else sprintf("fail to reject H0: |t| = %.2f is not > c = %.2f", abs(t1_tt), t1_c2))
for (h in names(t1_dec)) pick(sprintf("%s H1: b %s %g", if (identical(h, t1_h1)) "YOUR" else "    ", c(greater = ">", less = "<", two = "!=")[h], t1_h0), t1_dec[h])
for (a in c(0.10, 0.05, 0.01)) pick(sprintf("two-sided: significant at %g%%?", 100 * a), ifelse(abs(t1_tt) > qt(1 - a / 2, t1_df), "YES", "no"))
if (is.na(t1_t)) { part("confidence intervals  b +/- c x se,  c = qt(1 - alpha/2, df)")
  for (lv in c(0.90, 0.95, 0.99)) { cc <- qt(1 - (1 - lv) / 2, t1_df)
    info(sprintf("%g%% CI = %g +/- %.4f x %g", 100 * lv, t1_b, cc, t1_se), sprintf("[%.4f, %.4f]", t1_b - cc * t1_se, t1_b + cc * t1_se)) } }

## ======================================================================
## [T2] DECISION FROM A GIVEN t AND c, OR FROM A p-VALUE ----
## LOOKS LIKE: "H1: b > 0, c = 1.71, t = 1.52: conclude?" / "H1: b < 0, c = -1.70, t = -2.10 and -1.20"
##   / "c = 1.98 at 5% and 2.63 at 1% (two-sided), t = 2.30: significant at which level?" / "p = 0.03 at 5%?"
## Rules: H1 b > a -> reject if t > c.  H1 b < a -> reject if t < c (c negative).  H1 b != a -> reject if |t| > c.
##        p-value -> reject if p < alpha.  Reject at 1% -> also reject at 5% and 10% (smaller c). Not the reverse.
t2_t  <- 2.4    # <-- CHANGE  REQUIRED  the t-statistic they give (keep its sign)
t2_c  <- 1.68   # <-- CHANGE  REQUIRED  the critical value they give (left-tail c is negative, e.g. -1.70)
t2_c2 <- NA     # <-- CHANGE  optional  a SECOND critical value if they give one (two-sided, or the 1% one)
t2_p  <- 0.03   # <-- CHANGE  optional  a p-value, for "p = 0.03: reject at 5%?" questions
blk("T2", sprintf("t = %g, c = %g%s, p = %g", t2_t, t2_c, if (!is.na(t2_c2)) sprintf(" and %g", t2_c2) else "", t2_p))
.you_typed("T2")
for (cc in na.omit(c(t2_c, t2_c2))) {
  if (cc < 0) pick(sprintf("H1: b <  a  (is %g < %g?)", t2_t, cc), ifelse(t2_t < cc, "REJECT H0", "fail to reject H0")) else {
  pick(sprintf("H1: b >  a  (is %g > %g?)", t2_t, cc), ifelse(t2_t > cc, "REJECT H0", "fail to reject H0"))
  pick(sprintf("H1: b <  a  (is %g < -%g?)", t2_t, cc), ifelse(t2_t < -cc, "REJECT H0", "fail to reject H0"))
  pick(sprintf("H1: b != a  (is |%g| > %g?)", t2_t, cc), ifelse(abs(t2_t) > cc, "REJECT H0", "fail to reject H0")) } }
if (!is.na(t2_p)) for (a in c(0.10, 0.05, 0.01)) pick(sprintf("p = %g at alpha = %g (reject if p < alpha)", t2_p, a), ifelse(t2_p < a, "REJECT H0", "fail to reject H0"))

## ======================================================================
## [T3] CONFIDENCE INTERVAL: b +/- c x se, c = qt(1 - alpha/2, df). Also BACKWARDS from a CI ----
## LOOKS LIKE: "b-hat = 0.30, se = 0.10, df = 60: 95% CI?" / "Is 1 in the 95% CI? Reject H0: b = 1?"
##   / "The 95% CI is [0.12, 0.48], df = 40: what are b-hat and se?" / "Why is a 99% CI wider?"
## a INSIDE the (1 - alpha) CI <=> fail to reject H0: b = a (two-sided, level alpha). Outside <=> reject.
## 99% CI is WIDER: c is larger (more confidence needs a wider net).      DEFAULT: [0.10, 0.50] at 95%, df 60
t3_b     <- 0.30   # <-- CHANGE  REQUIRED  beta-hat (NA if they give the CI and ask for beta-hat / se)
t3_se    <- 0.10   # <-- CHANGE  REQUIRED  se(beta-hat) (NA if they give the CI instead)
t3_df    <- 60     # <-- CHANGE  REQUIRED* df (or n and K below)
t3_n     <- NA     # <-- CHANGE  REQUIRED* OR n ...
t3_k     <- NA     # <-- CHANGE  REQUIRED* ... and K (slopes)  -> df = n - K - 1
t3_level <- 0.95   # <-- CHANGE  REQUIRED  confidence level: 95% -> 0.95, 99% -> 0.99, 90% -> 0.90
t3_c     <- NA     # <-- CHANGE  optional  ONLY if the question GIVES c (otherwise qt() computes it)
t3_a     <- NA     # <-- CHANGE  optional  a value to check: "is 1 in the CI? / reject H0: beta = 1?" -> 1
t3_lower <- NA     # <-- CHANGE  optional  BACKWARDS: the CI's lower end ...
t3_upper <- NA     # <-- CHANGE  optional  ... and upper end  -> beta-hat = midpoint, se = half-width / c
if (!is.na(t3_n) && !is.na(t3_k)) t3_df <- t3_n - t3_k - 1
t3_cc <- if (!is.na(t3_c)) t3_c else qt(1 - (1 - t3_level) / 2, t3_df)
blk("T3", sprintf("%g%% confidence interval, df = %g", 100 * t3_level, t3_df))
.you_typed("T3")
ans(sprintf("c = qt(1 - (1 - %g)/2, %g)%s", t3_level, t3_df, if (!is.na(t3_c)) "  (given)" else ""), t3_cc)
if (!is.na(t3_lower) && !is.na(t3_upper)) {
  t3_b <- (t3_lower + t3_upper) / 2; t3_se <- (t3_upper - t3_lower) / (2 * t3_cc)
  ans(sprintf("BACKWARDS: b-hat = midpoint = (%g + %g) / 2", t3_lower, t3_upper), t3_b)
  ans(sprintf("BACKWARDS: se = (upper - lower) / (2 x c) = (%g - %g) / (2 x %.4f)", t3_upper, t3_lower, t3_cc), t3_se) }
ans(sprintf("lower = %g - %.4f x %g", t3_b, t3_cc, t3_se), t3_b - t3_cc * t3_se)
ans(sprintf("upper = %g + %.4f x %g", t3_b, t3_cc, t3_se), t3_b + t3_cc * t3_se)
for (lv in c(0.90, 0.95, 0.99)) { cc <- qt(1 - (1 - lv) / 2, t3_df)
  info(sprintf("%g%% CI (c = %.3f)", 100 * lv, cc), sprintf("[%.4f, %.4f]", t3_b - cc * t3_se, t3_b + cc * t3_se)) }
if (!is.na(t3_a)) { inside <- t3_a >= t3_b - t3_cc * t3_se && t3_a <= t3_b + t3_cc * t3_se
  pick(sprintf("is %g inside the %g%% CI?", t3_a, 100 * t3_level), if (inside) "YES -> FAIL TO REJECT H0: b = a (two-sided)" else "NO -> REJECT H0: b = a (two-sided)")
  ans(sprintf("t for H0: b = %g", t3_a), (t3_b - t3_a) / t3_se) }

## ======================================================================
## [T4] F-STATISTIC: F = ((SSR_r - SSR_ur) / q) / (SSR_ur / (n - k - 1)) ----
t4_SSRr  <- 198.311   # <-- CHANGE  REQUIRED  SSR of the RESTRICTED model (fewer x's)
t4_SSRur <- 183.186   # <-- CHANGE  REQUIRED  SSR of the UNRESTRICTED model (all x's)
t4_q     <- 3         # <-- CHANGE  REQUIRED  number of restrictions (x's dropped)
t4_n     <- 353       # <-- CHANGE  REQUIRED  n
t4_k     <- 5         # <-- CHANGE  REQUIRED  slopes in the unrestricted model   DEFAULT: F 9.55
blk("T4", "F-test")
.you_typed("T4")
ans(sprintf("F = ((%g - %g)/%g) / (%g/%g)", t4_SSRr, t4_SSRur, t4_q, t4_SSRur, t4_n - t4_k - 1), ((t4_SSRr - t4_SSRur) / t4_q) / (t4_SSRur / (t4_n - t4_k - 1)))

# PART 3 - MULTIPLE CHOICE ##################################################
cat("\n#################### PART 3 - MULTIPLE CHOICE ####################\n")
## Find the [K] whose LOOKS LIKE matches; the PICK line is the answer to click.

## [K1] "Four candidate lines... sum u, sum |u|, sum u^2. Which is OLS?" (PS8 #2, Q7 #2) ----
pick("[K1] OLS line", "the one with sum(u) = 0 AND the SMALLEST sum(u^2)")
## [K2] "...X is part of U. Workers with more motivation take more training / richer ----
##   districts have smaller classes / more fertilizer on better land. Which is correct?"
pick("[K2] zero conditional mean", "FAILS: the average of U changes with x (something in U is correlated with x)")
## [K3] "Which is most likely to contribute omitted-variable bias?" (PS9 #9, Q8 #7) ----
pick("[K3] OVB candidate", "the one that AFFECTS y AND is RELATED to x (ability; family income). Not IDs/random/weather")
## [K4] "Theorem 2.1 / 1,000 researchers... unbiased means?" (PS9 #8, Q9 #4) ----
pick("[K4] unbiased", "AVERAGED over many samples, b-hat = b (not every sample)")
## [K5] "Every worker has exactly 12 years of education. What goes wrong?" (PS9 #10) ----
pick("[K5] no variation in x", "SLR3 fails: x values all the same, slope can't be computed")
## [K6] "Spread of food spending around the line grows with income." (PS9 #17) ----
pick("[K6] heteroskedasticity", "SLR5 fails: Var formula no longer applies; OLS still UNBIASED")
## [K7] "Which change makes Var(b1-hat) smaller / larger?" (PS9 #13, Q8 #8, Q9 #5) ----
pick("[K7] SMALLER Var", "smaller sigma^2, larger sample, MORE spread-out x (bigger SST_X)")
pick("[K7] LARGER Var", "larger sigma^2, smaller sample, x bunched together. NOT b0 or b1")
## K7 LOGIC: Var(b1) = sigma^2 / SST_x, SST_x = (n - 1) S_x^2. Bigger numerator -> worse; bigger denominator -> better.
##   Multiple regression adds (1 - R_j^2) to the denominator. Same directions for sd and se (square roots).
pick("[K7] SST_x LARGER", "more observations, x MORE spread out (bigger S_x). sigma^2 does NOT change SST_x")
pick("[K7] SST_x SMALLER", "fewer observations, x bunched together. All x the same -> SST_x = 0 (SLR.3 fails)")
pick("[K7] sigma^2 (error variance) larger", "more noise in u (other factors matter more). n and spread of x do NOT change it")
pick("[K7] MLR Var(bj) / se LARGER", "SELECT ALL: larger sigma^2, smaller SST_j (less variation in x_j), HIGHER R_j^2 (x_j more related to the other x's). NOT a larger beta_j, NOT a larger sample")
pick("[K7] MLR Var(bj) / se SMALLER", "smaller sigma^2, bigger sample / more spread in x_j, LOWER R_j^2")
pick("[K7] why prefer SMALLER Var", "estimates cluster tighter around beta, so any ONE sample is more likely to be close")
## [K8] units questions (PS8 #15, PS9 #1, Q8 #1) ----
pick("[K8] x times 10 (level model)", "slope DIVIDED by 10, intercept same, R^2 same")
pick("[K8] log(y), y in $ not $000s", "b1 does NOT change; only b0 changes (by log(1000))")
pick("[K8] log-log, x times 1000", "b1 does NOT change; only b0 changes")
## [K9] "What does the 0.45 / 20 / 8 mean?" (PS8 #20, Q9 #1, PS10 #1) ----
pick("[K9] log-log  log(y) ~ log(x)", "1% rise in x -> about b% change in y (elasticity)")
pick("[K9] level-log  y ~ log(x)", "1% rise in x -> about b/100 UNITS of y (20 -> 0.20 units)")
pick("[K9] log-level  log(y) ~ x", "1 unit rise in x -> about 100*b % change in y")
## [K10] "After OLS multiple regression, which are always true? Select all" (PS11 #4) ----
pick("[K10] TRUE (3)", "passes through the means; residuals average 0; cov(each Xj, residuals) = 0")
pick("[K10] FALSE", "cov(Y, residuals) = 0; every residual 0 in big samples")
pick("[K10] sum of x * residual", "always 0 (each x uncorrelated with the residuals in the sample)")
pick("[K10] add an x, R^2", "NEVER falls (OLS could set the new beta to 0). High R^2 says nothing about bias")
## [K11] "Which violate MLR3 (no perfect collinearity)? Select all" (PS11 #7) ----
pick("[K11] VIOLATE", "n < k + 1 (e.g. 3 x's on 3 observations); x3 = x1 + x2 exactly (total = parts); same variable in 2 units; shares that add to 1")
pick("[K11] FINE", "highly but NOT perfectly correlated x's (0.95 is fine); educ AND educ^2 (not LINEAR, so fine)")
## [K12] "Which makes MLR4 fail / X endogenous?" (PS11 #9) ----
pick("[K12] what causes BIAS", "omitting a variable that affects y AND is correlated with x; wrong functional form. NOT heteroskedasticity, NOT high (imperfect) multicollinearity, NOT a small sample")
pick("[K12] MLR4 fails", "a variable that affects Y AND is correlated with X1 is left out (or wrong functional form)")
## [K13] "Why not add every variable we can find?" (PS11 #10) ----
pick("[K13] too many variables", "can INCREASE the variance of the estimates and can even violate MLR3")
pick("[K13] irrelevant x (beta = 0) added", "still UNBIASED; variance of the other b-hats goes UP if it is correlated with them")
## [K14] "cigs slope -0.51 simple, -0.46 holding income fixed. Which reading?" (PS11 #15) ----
pick("[K14] what a MULTIPLE-regression slope means", "change in predicted y for one more unit of THAT x, HOLDING the other x's FIXED (ceteris paribus). Never 'letting the others change'")
pick("[K14] simple vs multiple", "-0.46 = smoking's effect holding income fixed; the other -0.05 is income riding along")
## [K15] "When does omitting X2 cause NO bias? Select all" (PS11 #19) ----
pick("[K15] no bias when", "beta2 = 0 (X2 has no effect on Y)  OR  X2 uncorrelated with X1")
## [K16] assumptions and testing ----
pick("[K16] MLR.1-4", "UNBIASED.   MLR.1-5 (Gauss-Markov) -> BLUE.   MLR.6 normal errors -> t-tests exact")
pick("[K16] t-stat", "(b-hat - a)/se: how many se's the estimate is from the null value")
pick("[K16] one-sided >", "reject H0 if t > c;  two-sided: reject if |t| > c")
pick("[K16] p-value", "reject H0 if p < alpha; small p = evidence AGAINST H0")
pick("[K16] high corr (not perfect)", "allowed; just raises Var(bj) (multicollinearity)")
pick("[K16] BLUE: BEST means", "SMALLEST variance among all LINEAR UNBIASED estimators (not highest R^2). Needs MLR.1-5")
pick("[K16] Gauss-Markov assumptions", "MLR.1-5. Unbiased needs only MLR.1-4; MLR.5 fails -> still unbiased, se wrong, not BLUE")

## [K18] se OF A COEFFICIENT, the pieces (PS12 #1, #2, #3, #7, #14, #15) ----
pick("[K18] x_j is", "the independent variable whose coefficient's se you want")
pick("[K18] R_j^2 comes from", "regressing x_j on the OTHER x's, e.g. lm(exper ~ educ + tenure). y is NOT in it")
pick("[K18] sigma-hat estimates", "sigma, the standard deviation of the error U (= 'Residual standard error' in summary)")
pick("[K18] R_j^2 -> 1", "se grows without bound (multicollinearity)")
pick("[K18] missing data (NA)", "compute every piece on the rows the regression used, or the hand se won't match summary()")
pick("[K18] Var(X + b), population vs sample", "Var(X + b) = Var(X). mu_Y is a fixed number; Y-bar is a random variable")
pick("[K18] df = n - k - 1, why", "one df used per estimated beta: k slopes + 1 intercept (n = 88, k = 3 -> 84)")
pick("[K18] sigma-hat^2 vs sigma-hat", "sigma-hat^2 = SSR/(n-k-1) is UNBIASED for sigma^2 (Thm 3.3); sigma-hat is NOT unbiased for sigma")

## [K19] BEFORE EXAM I: definitions, rules, R commands (PS1-PS6, Quizzes 1-6) ----
pick("[K19] econometrics combines", "data + economics + STATISTICS")
pick("[K19] ceteris paribus", "holding all other factors fixed")
pick("[K19] correlation vs causation", "correlation = move together; causation = changing one CHANGES the other. Correlation never proves causation (False)")
pick("[K19] ice cream & drownings / police & crime", "a confounding third variable (summer / city size) drives both")
pick("[K19] data types", "one time, many units = CROSS-SECTION; one unit, many times = TIME SERIES; many units x many times = PANEL")
pick("[K19] population / sample", "POPULATION = whole group we care about; SAMPLE = the part we observe. We use the sample to learn about the population (True)")
pick("[K19] parameter vs statistic", "mu_Y, beta_1 = fixed population numbers (unknown, so we ESTIMATE them); Y-bar, b1-hat = random sample statistics")
pick("[K19] percent vs percentage point", "4% -> 6%: +2 percentage POINTS, which is a 50% increase")
pick("[K19] sample variance divides by", "n - 1  (R: var(x); sd(x) = sqrt, also n - 1: True)")
pick("[K19] covariance sign", "rise and fall together -> POSITIVE; opposite -> negative")
pick("[K19] correlation", "always between -1 and 1; unitless; cor(x, y) in R; Cor = Cov / (sd x sd y)")
pick("[K19] E[X] (discrete)", "sum of each value x its probability; E[X^2] = sum of each SQUARED value x its probability")
pick("[K19] E[c], E[aX + b]", "E[c] = c; E[aX + b] = a E[X] + b; E[aX + bY] = a E[X] + b E[Y]")
pick("[K19] Var(X)", "E[X^2] - (E[X])^2;  Var(aX + b) = a^2 Var(X);  Var(X + b) = Var(X);  sd = sqrt(Var)")
pick("[K19] independent X, Y", "Cov(X,Y) = 0 and Var(X + Y) = Var(X) + Var(Y)")
pick("[K19] E[Y | X = x]", "the average of Y among observations with X = x")
pick("[K19] E[price | Rolls-Royce] vs Toyota", "E[Y | group] differs by group: the group with higher values (Rolls-Royce) has the larger conditional mean")
pick("[K19] Y = b0 + b1 X + U", "Y = DEPENDENT; X = independent; U = factors OTHER than X; b1 = ceteris paribus effect of X on Y; b0 + b1X = part of Y explained by X (E[Y|X])")
pick("[K19] zero conditional mean E[U|X] = 0", "the average of U does not depend on X  -> E[Y|X=x] = b0 + b1 x")
pick("[K19] why ESTIMATE b0, b1", "they are population quantities; we only observe a sample")
pick("[K19] OLS slope / intercept", "b1-hat = cov(x,y) / var(x);  b0-hat = y-bar - b1-hat x-bar")
pick("[K19] fitted / residual", "y-hat = PREDICTION at X_i;  residual = y - y-hat (actual - fitted). Positive residual = UNDER-predicted; negative = OVER-predicted")
pick("[K19] OLS criterion", "minimize the SUM OF SQUARED differences between actual y and fitted y (not plain sum, not absolute values)")
pick("[K19] slope interpretation", "average (expected) CHANGE in y for a one-unit change in x (not the value of y)")
pick("[K19] correlation -0.90", "strong INVERSE (negative) linear relationship. NOT a 90% drop, NOT a slope of -0.90, NOT causal")
pick("[K19] OLS facts", "residuals sum to 0; (x-bar, y-bar) is ON the line; SST = SSE + SSR; R^2 = share of variation explained")
pick("[K19] R^2 near 0", "the line explains little of the variation in y: common, and the regression is still valid")
pick("[K19] R^2 = 0.62", "x explains 62% of the VARIATION in y (not the slope, not % predicted right)")
pick("[K19] every point ON the line", "every residual 0 -> SSR = 0 -> R^2 = 1")
pick("[K19] actual from fitted + residual", "y = y-hat + u-hat: fitted 12, residual -3 -> actual 9, line OVER-predicted")
pick("[K19] Var(income | age 10 vs 40)", "age 40 is larger: almost every 10-year-old earns 0 (no spread)")
pick("[K19] intercept and a change", "b0 does NOT affect the change in y (False): change in y = b1 x change in x")
pick("[K19] beta1 in y = b0 + b1 X1 + b2 X2", "the effect of X1 on y, holding X2 fixed")
pick("[K19] R commands", "wage1$wage = the column wage from wage1; summary() = snapshot of every variable; mean(x) = sum(x)/length(x) (True); center, spread, shape = mean(), sd(), hist()")
pick("[K19] AI rule", "AI writes, you VERIFY")

## [K20] CHAPTER 4: SAMPLING DISTRIBUTION, t-TESTS, p-VALUES, CIs (PS13-PS15, Days 22-26) ----
## The test in one line: t = (b-hat - a) / se; compare with c from qt(); or compare p with alpha.
pick("[K20] MLR6 (normality)", "U ~ N(0, sigma^2), independent of the x's. MLR1-6 = classical linear model (CLM) assumptions")
pick("[K20] Theorem 4.1", "under MLR1-6, b-hat_j ~ Normal(b_j, Var(b-hat_j)), so (b-hat - b)/sd(b-hat) ~ N(0, 1)")
pick("[K20] Theorem 4.2 / why t, not normal", "(b-hat - b)/se(b-hat) ~ t with n - K - 1 df: se uses sigma-HAT, which varies from sample to sample")
pick("[K20] why use se, not sd", "sd(b-hat) needs sigma, which we don't know; se plugs in sigma-hat")
pick("[K20] simulation as n grows", "histogram of b-hat concentrates around the true b; histogram of t keeps its width and looks more like N(0,1)")
pick("[K20] demos: under H0 vs under H1", "under H0 the t's pile up around 0; under an alternative they drift away from 0, more so as n grows")
pick("[K20] df of the t-statistic", "n - K - 1 (one per slope, one for the intercept); in R: reg$df.residual")
pick("[K20] t-statistic meaning", "how many standard errors b-hat is from the H0 value a (from 0 when a = 0); same sign as b-hat - a")
pick("[K20] significance level alpha", "P(reject H0 | H0 true): if H0 is true, a 5% test rejects it 5% of the time. NOT P(H0 true)")
pick("[K20] H1 from the words", "'reduces / lowers' -> b < 0;  'increases / raises' -> b > 0;  'any effect / either direction / differs' -> b != 0")
pick("[K20] critical value in R", "b > a: qt(1 - alpha, df);  b < a: qt(alpha, df) (negative);  b != a: qt(1 - alpha/2, df)")
pick("[K20] why two-sided c is larger", "alpha is SPLIT, alpha/2 in each tail, so c cuts off only 2.5% on the right: farther out")
pick("[K20] one-sided > with negative t", "only a large POSITIVE t is evidence for b > 0: a negative t never rejects (fail to reject)")
pick("[K20] same t, both alternatives", "t = -1.80, c = -1.67 (b<0) and 2.00 (two): reject for b < 0, NOT for b != 0. t = -2.50: two-sided rejects, b > 0 does not")
pick("[K20] reject at 1% -> at 5%?", "YES: the 5% c is smaller, so t > c(1%) implies t > c(5%). Reject at 5% does NOT imply reject at 1%")
pick("[K20] R's t value column", "tests b = 0 ONLY (b-hat / se). For H0: b = a use t = (b-hat - a) / se")
pick("[K20] 'fail to reject' means", "not strong enough evidence at that level that b != a; b could still differ. It does NOT prove H0")
pick("[K20] 'statistically significant at 1%'", "H0: b = 0 rejected (two-sided) at alpha = 0.01; the size of b-hat alone never decides a test")
pick("[K20] p-value", "the smallest alpha at which you'd reject H0. Reject if p < alpha. Small p = evidence AGAINST H0")
pick("[K20] significant at which levels (p given)", "at every level LARGER than p: p = 0.001 -> 1%, 5%, 10%; p = 0.025 -> 5%, 10%, 25% but NOT 1%. Select-all: tick every true pair")
pick("[K20] p-value in R", "a = 0: Pr(>|t|) column. Else: t = (b - a)/se, p = 2 * (1 - pt(abs(t), df = reg$df.residual))")
pick("[K20] p is NOT", "the probability that H0 is true, and not the probability the estimate is right")
pick("[K20] confidence interval", "b-hat +/- c x se, c = qt(1 - alpha/2, df); R: confint(reg, level = 0.95)")
pick("[K20] 99% CI vs 95% CI", "99% is WIDER: its c is larger (more confidence needs a wider interval)")
pick("[K20] a inside the 95% CI", "fail to reject H0: b = a at 5% (two-sided); outside -> reject. One CI gives the test for EVERY a")
pick("[K20] p-value and 0 in the CI", "p < 0.05 <=> 0 is OUTSIDE the 95% CI; p > 0.05 <=> 0 is inside")
pick("[K20] CI meaning", "in repeated samples, 95% of such intervals contain the true b. NOT a 95% chance this one does")

## [K17] SCENARIO BANK: the exam re-tells the same idea with new stories. Match the PATTERN. ----
## OVB direction = sign(omitted affects y) x sign(omitted moves with x). Same -> UP, opposite -> DOWN.
pick("[K17] ability, wage ~ educ", "ability raises wage (+), more able get more educ (+) -> UP")
pick("[K17] land quality, yield ~ fertilizer", "(+) yield, more fertilizer on good land (+) -> UP")
pick("[K17] motivation, wage ~ training", "(+) wage, motivated take more training (+) -> UP")
pick("[K17] family income, score ~ class size", "(+) score, richer -> SMALLER classes (-) -> DOWN")
pick("[K17] prior ability, score ~ tutoring", "(+) score, low-ability take MORE tutoring (-) -> DOWN")
pick("[K17] exper, wage ~ educ (wage1)", "(+) wage, more educ -> less exper (-) -> DOWN (0.54 < 0.64)")
pick("[K17] hsGPA, colGPA ~ ACT (gpa1)", "(+) colGPA, corr with ACT (+) -> UP (0.027 > 0.009)")
pick("[K17] family income, bwght ~ cigs", "(+) bwght, smokers have lower income (-) -> DOWN (more negative)")
pick("[K17] city size, crime ~ police", "correlation, not causation: big cities have more of both")
## ZERO CONDITIONAL MEAN (MLR.4) story: "Z is part of U and Z moves with X" -> FAILS (X endogenous).
## "Z is part of U but unrelated to X" (weather, random ID) -> still holds.

# ASK()/FIND() TRAINING EXAMPLES (leave alone) ###############################
## Real PS8-PS11, Exam I and Mock II questions with the block that solves each.
## ASK()/FIND() compare a new question against these to pick the block.
EXAMPLES <- data.frame(stringsAsFactors = FALSE, tag = c(
  "K2",
  "K1",
  "S5",
  "S5",
  "S5",
  "S6",
  "O2",
  "S6",
  "S1",
  "S1",
  "D1",
  "S7",
  "S3",
  "S3",
  "K8",
  "D2",
  "L1",
  "L2",
  "L3",
  "K9",
  "D3",
  "K8",
  "L1",
  "S3",
  "K9",
  "L2",
  "D3",
  "D4",
  "K4",
  "K3",
  "K5",
  "S2",
  "S2",
  "K7",
  "S2",
  "S2",
  "S2",
  "K6",
  "D6",
  "D6",
  "L1",
  "D5",
  "K4",
  "K7",
  "K7",
  "S2",
  "S2",
  "V6",
  "D6",
  "K14",
  "S7",
  "S7",
  "D7",
  "D7",
  "D8",
  "D8",
  "B1",
  "B2",
  "B3",
  "D10",
  "L4",
  "D8",
  "D8",
  "K10",
  "D9",
  "S7",
  "K11",
  "D11",
  "K12",
  "K13",
  "B1",
  "D10",
  "D10",
  "D10",
  "K14",
  "B3",
  "B3",
  "B3",
  "K15",
  "S4",
  "K2",
  "S1",
  "K1",
  "S7",
  "S4",
  "S6",
  "S5",
  "S5",
  "S5",
  "S5",
  "S5",
  "S6",
  "S6",
  "S1",
  "S1",
  "S7",
  "O2",
  "S6",
  "D0",
  "D0",
  "D0",
  "D1",
  "D1",
  "D1",
  "D1",
  "D1",
  "D1",
  "D1",
  "K2",
  "B3",
  "S3",
  "K7",
  "S4",
  "K11",
  "K16",
  "T2",
  "L4",
  "S5",
  "S1",
  "S1",
  "B1",
  "S2",
  "L1",
  "L3",
  "S7",
  "M3",
  "B2",
  "T1",
  "D0",
  "D0",
  "D7",
  "D7",
  "D5",
  "D10",
  "D1",
  "D8",
  "D6",
  "D12",
  "K18",
  "K18",
  "K18",
  "S2",
  "S2",
  "S2",
  "K18",
  "D14",
  "D14",
  "D14",
  "D14",
  "D14",
  "D14",
  "K18",
  "K18",
  # Wooldridge Ch2-3 problems and computer exercises
  "S6",
  "S6",
  "S6",
  "S6",
  "S7",
  "S7",
  "S7",
  "K9",
  "K6",
  "K2",
  "D0",
  "D0",
  "D1",
  "D1",
  "D1",
  "D0",
  "D0",
  "D0",
  "D3",
  "D1",
  "D1",
  "D0",
  "D1",
  "D3",
  "D5",
  "D4",
  "D0",
  "D0",
  "D1",
  "S7",
  "S7",
  "S7",
  "S7",
  "S7",
  "S7",
  "S4",
  "S4",
  "K9",
  "K11",
  "K12",
  "B3",
  "B3",
  "D10",
  "K7",
  "K11",
  "D10",
  "D7",
  "D7",
  "D7",
  "D7",
  "D13",
  "D8",
  "D5",
  "D0",
  "D7",
  "D7",
  "D10",
  "D10",
  "D10",
  "D0",
  "D7",
  "D8",
  "D0",
  "D7",
  # Wooldridge Ch2-3 in-chapter worked examples
  "D1",
  "D1",
  "D1",
  "D1",
  "D1",
  "D1",
  "D9",
  "D1",
  "B3",
  "D7",
  "D7",
  "D7",
  "D10",
  "D7",
  "D8",
  "D8",
  "D7",
  "D10",
  "D10",
  "D7",
  "D7",
  "D7",
  "D7",
  "D7",
  "D7",
  "D7",
  "D7",
  "B3",
  "B3",
  # Before Exam I: PS1-PS7, Quizzes 1-6, rest of Exam I
  "K19",
  "K19",
  "K19",
  "K19",
  "K19",
  "K19",
  "K19",
  "S5",
  "S8",
  "D0",
  "K19",
  "K19",
  "K19",
  "K19",
  "K19",
  "K19",
  "K19",
  "K19",
  "K19",
  "K19",
  "S6",
  "S6",
  "S8",
  "K19",
  "K19",
  "K19",
  "K19",
  "K19",
  "K19",
  "K19",
  "K19",
  "K19",
  "S4",
  "K19",
  "K19",
  "K19",
  "S6",
  "S6",
  "S8",
  "S7",
  "S7",
  "S7",
  "S7",
  "S8",
  "S4",
  "S4",
  "S6",
  "S6",
  "S6",
  "K19",
  "K19",
  "K19",
  "K19",
  "K19",
  "K19",
  "K19",
  "S6",
  "S6",
  "S6",
  "S6",
  "S5",
  "S6",
  "S5",
  "S5",
  "S5",
  "S5",
  "S5",
  "S5",
  "S5",
  "S5",
  "K19",
  "K19",
  "K19",
  "K19",
  "K19",
  "K19",
  "K19",
  "S5",
  "S8",
  "S8",
  "S5",
  "S5",
  "S5",
  "S5",
  "S8",
  "S5",
  "S8",
  "S5",
  "S5",
  "S5",
  "S5",
  "S5",
  "K19",
  "K19",
  "K19",
  "K2",
  "K19",
  "K19",
  "K19",
  "K19",
  "S8",
  "S8",
  "S6",
  "S6",
  "S7",
  "S6",
  "S5",
  "S7",
  "S5",
  "S5",
  "S5",
  "S6",
  "K19",
  "K19",
  "K19",
  "K19",
  "K19",
  "K19",
  "K19",
  "K19",
  "S6",
  "S6",
  "S6",
  "S7",
  "S8",
  "S7",
  "S8",
  "S1",
  "S1",
  "S1",
  "S1",
  "S1",
  "D0",
  "D0",
  "D0",
  "D1",
  "D1",
  "D1",
  "D1",
  "D1",
  "D1",
  "D0",
  "S6",
  "S6",
  "S8",
  "S6",
  "S7",
  "S7",
  "S7",
  "S4",
  "S6",
  "S6",
  "S6",
  "K19",
  "S6",
  "S6",
  "S6",
  "S6",
  "S5",
  "S5",
  "S5",
  "S5",
  "S8",
  "S5",
  "S5",
  "S8",
  "S5",
  "S5",
  "S5",
  "S5",
  "S8",
  "S8",
  "S6",
  "S6",
  "S5",
  "S7",
  "S5",
  "S5",
  "K19",
  "S6",
  "S6",
  "S6",
  "S7",
  "S8",
  "S7",
  "S8",
  "S1",
  # Exam II concept notes page (Exam I, PS, quizzes, study guide), Nov 10
  "K19",
  "K19",
  "K1",
  "K19",
  "K19",
  "K19",
  "S5",
  "S5",
  "K19",
  "K19",
  "D0",
  "K19",
  "K9",
  "K9",
  "K9",
  "K9",
  "K9",
  "K8",
  "K8",
  "K8",
  "S4",
  "S8",
  "K4",
  "K7",
  "K7",
  "V6",
  "K5",
  "K6",
  "K14",
  "K10",
  "K10",
  "K11",
  "D11",
  "K12",
  "K2",
  "K2",
  "K2",
  "K13",
  "K19",
  "K19",
  "K10",
  "B3",
  "B3",
  "B3",
  "K17",
  "K17",
  "K17",
  "K15",
  "K3",
  "K14",
  "B1",
  "B1",
  "K13",
  "K18",
  "K18",
  "K18",
  "S2",
  "S2",
  "S2",
  "K18",
  "D14",
  "D14",
  "D14",
  "D14",
  "K18",
  "K18",
  "K18",
  "K18",
  "K16",
  "K16",
  "V6",
  "V6",
  "V6",
  "V6",
  "V6",
  "V6",
  "K7",
  "K7",
  "K7",
  "K7",
  "K7",
  # Exam II, PS13, PS14 (final exam prep, Nov 30)
  "K19",
  "K9",
  "K9",
  "K4",
  "K7",
  "K14",
  "K11",
  "K2",
  "K17",
  "K16",
  "K18",
  "S5",
  "S6",
  "U1",
  "S4",
  "S4",
  "S2",
  "V6",
  "S7",
  "S7",
  "S7",
  "S7",
  "B1",
  "B2",
  "S2",
  "S2",
  "D0",
  "D0",
  "D0",
  "D5",
  "D7",
  "D14",
  "D8",
  "D8",
  "D10",
  "D14",
  "D14",
  "K20",
  "K20",
  "T1",
  "T1",
  "D12",
  "T1",
  "T2",
  "T1",
  "T2",
  "K20",
  "D12",
  "D12",
  "D12",
  "D12",
  "D12",
  "D12",
  "U1",
  "V6",
  "D14",
  "D8",
  "B2",
  "K2",
  "K20",
  "K20",
  "K20",
  "K20",
  "T1",
  "T1",
  "T1",
  "T2",
  "T2",
  "T2",
  "K20",
  "K20",
  "K20",
  "D12",
  "D12",
  "D12",
  "D12",
  "D12",
  "D12",
  "D12",
  "D12",
  # Final Exam: Extra credit (Dec 3)
  "K19",
  "K19",
  "K19",
  "T2",
  "K6"),
text = c(
  "In ( {test score}= _0+ _1 , {class size}+U ), family income is part of (U ). Richer school districts tend to have smaller classes. Which statement is correct?",
  "The OLS estimates ( _0, _1 ) are called least squares estimates. A researcher fits four candidate lines to the same sample and records three sums for each. Exactly one is the OLS line. Which one? Line ( _i u_i ) ( _i| u_i| ) ( _i u_i^{2} ) A 0.00 7.30 9.71 B -1.00 5.80 9.00 C 0.00 6.40 8.13 D 0.50 6.70 8.35",
  "(E[X]=4 ) and (E[X^2]=20 ). Find the standard deviation of (3X-4 ). (round to the hundredths)",
  "( {Var}(X)=4 ), ( {Var}(Y)=3 ), and ( {Cov}(X,Y)=-1.9 ). Find ( {Var}(2X-3Y) ). (round to the hundredths)",
  "(X ) and (Y ) have the joint distribution below. Find ( {Cor}(X,Y) ). (round to the hundredths) (x ) (y ) (P(X=x, ,Y=y) ) 1 3 0.2 5 3 0.3 7 1 0.4 8 3 0.1",
  "For the sample (x=(1,4,6,7,9) ), (y=(2,1,6,5,3) ), regress (y ) on (x ) by OLS. Find the residual of the third observation, ((x_3,y_3)=(6,6) ). (round to the hundredths)",
  "An OLS regression on six observations has residuals -1.6, 2.4, -0.2, 0.7, 1.1, and one more. What is the sixth residual? (round to the hundredths)",
  "For the sample (x=(3,6,7,9,10,15) ), (y=(12,12,8,15,8,10) ), regress (y ) on (x ) by OLS. Compute ( _{i=1}^{6}x_i u_i ). (round to the hundredths)",
  "A regression has explained sum of squares ( {SSE}=53 ) and (R^2=0.89 ). Find the sum of squared residuals ( {SSR} ). (round to the hundredths)",
  "A sample of (n=54 ) observations has sample variance (S_y^2=20 ). Find the total sum of squares ( {SST} ). (round to the hundredths)",
  "Data: wage1 ( wage = average hourly earnings in dollars; tenure = years with the current employer). Run reg <- lm(wage ~ tenure, data = wage1) . What is the OLS residual of the worker in row 12? (round to the hundredths)",
  "An OLS regression line has intercept ( _0=-5 ) and slope ( _1=2.8 ). The sample mean of (x ) is 4. What is the sample mean of (y )? (round to the hundredths)",
  "In a regression of (y ) on (x ), the OLS slope is ( _1=2.48 ). Every value of (y ) is then multiplied by 1,000 (for example, dollars to cents when the multiplier is 100). What is the new OLS slope? (round to the hundredths)",
  "In a regression of (y ) on (x ), the OLS slope is ( _1=0.58 ). Every value of (x ) is then divided by 1,000 (for example, percent to decimal when the divisor is 100). What is the new OLS slope? (round to the hundredths)",
  "In a regression of (y ) on (x ), every value of (x ) is multiplied by 10. Which statement is correct?",
  "Data: ceosal1 ( salary = a CEO's salary in thousands of dollars; sales = firm sales in millions of dollars). Run lm(salary ~ sales, data = ceosal1) . If salary is measured in dollars instead of thousands of dollars, what is the OLS slope? (Use the unrounded slope.) (round to the hundredths)",
  "A log-level regression gives ( { (y)}=1.5+0.02 ,x ). By about what percent does (y ) change when (x ) rises by 2? (Give a percent, e.g. 12.34 for 12.34%.) (round to the hundredths)",
  "A log-log regression gives ( { (y)}=3.5+1.22 (x) ). By about what percent does (y ) change when (x ) rises by 18%? (Give a percent.) (round to the hundredths)",
  "A level-log regression gives ( y=87+11.3 (x) ). By about how many units does (y ) change when (x ) rises by 13%? (round to the hundredths)",
  "A study estimates ( { ( {rent})}=2.1+0.45 ( {income}) ). What does the 0.45 mean?",
  "Data: wage1 ( wage = average hourly earnings in dollars; exper = years of potential work experience). Run the log-level regression lm(log(wage) ~ exper, data = wage1) . By about what percent does predicted wage change with 10 more years of experience? (Give a percent, e.g. 12.34 for 12.34%. Use the unrounded slope.) (round to the hundredths)",
  "A log-log regression of CEO salary on firm sales gives ( { ( {salary})}= _0+ _1 ( {sales}) ), with salary in thousands of dollars. Salary is then measured in dollars instead. What happens?",
  "A log-level regression of ( ( {wage}) ) on tenure, with tenure measured in months , gives a slope of 0.0062. By about what percent does wage rise with one more year of tenure? (Give a percent, e.g. 12.34 for 12.34%.) (round to the hundredths)",
  "A regression gives ( { ( {salary})}=3.36+0.44 ( {sales}) ), with salary in thousands of dollars. If salary is measured in dollars instead (every salary times 1000), what is the new intercept? (round to the hundredths)",
  "In which model is the slope read as ( % y 100 _1 x )?",
  "A log-log regression gives ( { (y)}=2.9+0.94 (x) ). By about what percent does (y ) change when (x ) falls by 8%? (Give a percent; it can be negative.) (round to the hundredths)",
  "Data: ceosal1 ( salary = a CEO's 1990 salary in thousands of dollars; roe = the firm's return on equity, in percent; sales = firm sales in millions of dollars). Run the log-level regression lm(log(salary) ~ roe, data = ceosal1) . By about what percent does predicted salary change when return on equity rises by 5 points? (Give a percent. Use the unrounded slope.) (round to the hundredths)",
  "Data: ceosal1 ( salary = a CEO's 1990 salary in thousands of dollars; roe = the firm's return on equity, in percent; sales = firm sales in millions of dollars). Run the level-log regression lm(salary ~ log(sales), data = ceosal1) . By about how many thousand dollars does predicted salary change when sales rise by 10%? (Use the unrounded slope.) (round to the hundredths)",
  "Theorem 2.1 says that under SLR1–SLR4, (E[ _1]= _1 ). What does this mean?",
  "In ( {wage}= _0+ _1 , {educ}+U ), which of the following is the most likely to contribute omitted-variable bias to the OLS slope on educ?",
  "In a sample of workers, every worker has exactly 12 years of education. You regress wage on education. What goes wrong?",
  "Under SLR1–SLR5, the error variance is ( ^2=66 ) and ( {SST}_X=53 ). Find ( {Var}( _1) ). (round to the hundredths)",
  "Under SLR1–SLR5, the error standard deviation is ( =20 ). A sample has (n=6 ) observations, and the sample variance of (X ) is (S_X^2=2 ). Find ( {sd}( _1) ). (round to the hundredths)",
  "Holding everything else fixed, which change makes ( {Var}( _1) ) smaller ?",
  "Under SLR1–SLR5, the error standard deviation is ( =6 ). A sample has the five (X ) values (x=(3,4,7,8,9) ). Find ( {sd}( _1) ). (round to the hundredths)",
  "A simple regression on (n=14 ) observations has ( {SSR}=268 ). Find the estimate of the error variance, ( ^2 ). (round to the hundredths)",
  "A simple regression on (n=13 ) observations has ( {SSR}=437 ), and ( {SST}_X=12 ). Find the standard error ( {se}( _1) ). (round to the hundredths)",
  "In a regression of food spending on income, the spread of food spending around the regression line grows as income grows. Which statement is correct?",
  "Data: wage1 ( wage = average hourly earnings in dollars; educ = years of education). Run reg <- lm(wage ~ educ, data = wage1) . What is ( ), the standard error of the regression? (round to the hundredths)",
  "Data: wage1 ( wage = average hourly earnings in dollars; educ = years of education). What is ( {SST}_X ) for educ, the total sum of squares of the explanatory variable? (round to the hundredths)",
  "A log-level regression gives ( { (y)}=2.5+0.01 ,x ). By about what percent does (y ) change when (x ) falls by 1? (Give a percent; it can be negative.) (round to the hundredths)",
  "Data: bwght ( bwght = a baby's birth weight in ounces; faminc = the family's income in thousands of dollars). Run the log-log regression lm(log(bwght) ~ log(faminc), data = bwght) . By about what percent does predicted birth weight change when family income rises by 20%? (Give a percent.) (round to the hundredths)",
  "Suppose you could draw 1,000 different random samples from the same population and compute ( _1 ) in each one. If OLS is unbiased (SLR1–SLR4 hold), which statement is correct?",
  "Why do we prefer an unbiased estimator with a smaller variance ( {Var}( _1) )?",
  "Under SLR1–SLR5, ( {Var}( _1)= ^2/ {SST}_X ). Holding everything else fixed, which changes would make ( {Var}( _1) ) larger ? Select all that apply.",
  "A simple regression on (n=11 ) observations has ( =8.6 ), and the sample standard deviation of (X ) is (S_X=1.7 ). Find the standard error ( {se}( _1) ). (round to the hundredths)",
  "A simple regression uses the five (X ) values (x=(2,3,4,5,9) ) and has ( {SSR}=62 ). Find the standard error ( {se}( _1) ). (round to the hundredths)",
  "Under SLR1–SLR5, a regression has ( {sd}( _1)=0.32 ). If the sample were 2 times as large, with the (X ) values spread out in the same way (so ( {SST}_X ) is also 2 times as large), what would ( {sd}( _1) ) be? (round to the hundredths)",
  "Data: ceosal1 ( salary = a CEO's 1990 salary in thousands of dollars; roe = the firm's return on equity, in percent; sales = firm sales in millions of dollars). Run reg <- lm(salary ~ roe, data = ceosal1) . Compute the standard error ( {se}( _1) ) by hand from ( ) and ( {SST}_X ). (round to the hundredths)",
  "In ( { {wage}}= _0+ _1 , {educ}+ _2 , {exper} ), what does ( _1 ) measure?",
  "A multiple regression gives ( y=10+2.4x_1+1.7x_2 ). Find the predicted value ( y ) at (x_1=2 ) and (x_2=10 ). (round to the hundredths)",
  "A multiple regression gives ( y=2+3.8x_1-0.7x_2 ). If (x_1 ) rises by 1 and (x_2 ) rises by 4, by how much does ( y ) change? (round to the hundredths)",
  "Data: wage1 ( wage = average hourly earnings in dollars; educ = years of education; exper = years of experience; tenure = years with the current employer). Run reg <- lm(wage ~ educ + exper + tenure, data = wage1) . What is the predicted hourly wage of a worker with 14 years of education, 10 years of experience and 5 years of tenure? (round to the hundredths)",
  "Data: wage1 ( wage = average hourly earnings in dollars; educ = years of education; exper = years of experience; tenure = years with the current employer). Using the same regression of wage on educ, exper and tenure, by how much does the predicted hourly wage change when tenure rises by 3 years, holding education and experience fixed? (round to the hundredths)",
  "Data: ceosal1 ( salary = a CEO's 1990 salary in thousands of dollars; roe = the firm's return on equity, in percent; sales = firm sales in millions of dollars). Run reg <- lm(log(salary) ~ log(sales) + roe, data = ceosal1) . By about what percent does predicted salary change when return on equity rises by 10 points, holding sales fixed? (Give a percent. Use the unrounded coefficient.) (round to the hundredths)",
  "Data: ceosal1 ( salary = a CEO's 1990 salary in thousands of dollars; roe = the firm's return on equity, in percent; sales = firm sales in millions of dollars). Using the same regression of log(salary) on log(sales) and roe, what is the predicted salary, in thousands of dollars, of a CEO whose firm has sales of 5,000 (that is, $5 billion) and a return on equity of 15? (Use the unrounded coefficients.) (round to the hundredths)",
  "Formula (3.23) links the simple and multiple regression slopes: ( _1= _1+ _2 _1 ). The multiple regression of (Y ) on (X_1 ) and (X_2 ) gives ( _1=0.25 ) and ( _2=1.44 ), and the slope from regressing (X_2 ) on (X_1 ) is ( _1=0.11 ). Find the simple-regression slope ( _1 ) from regressing (Y ) on (X_1 ) alone. (round to the hundredths)",
  "In the population, (Y= _0+ _1X_1+ _2X_2+U ) with ( _2=-1.17 ). You omit (X_2 ) and regress (Y ) on (X_1 ) alone, and the slope from regressing (X_2 ) on (X_1 ) is ( _1=-0.26 ). What is the bias of the simple-regression slope, ( {Bias}( _1)=E[ _1]- _1 )? (round to the hundredths)",
  "An omitted variable (X_2 ) lowers (Y ) ( ( _2<0 )), and (X_2 ) is positively correlated with (X_1 ). The simple-regression slope on (X_1 ) is:",
  "Data: wage1 ( wage = average hourly earnings in dollars; educ = years of education; exper = years of experience; tenure = years with the current employer). Run the multiple regression lm(wage ~ educ + exper, data = wage1) and the regression of the omitted variable on the included one, lm(exper ~ educ, data = wage1) . Compute ( _2 _1 ), the exper coefficient from the first regression times the educ slope from the second. (round to the hundredths)",
  "A regression gives ( { (y)}=2.4+0.015 ,x_1-0.037 ,x_2 ). If (x_1 ) rises by 3 and (x_2 ) rises by 4, by about what percent does predicted (y ) change? (Give a percent; it can be negative.) (round to the hundredths)",
  "Data: wage1 ( wage = average hourly earnings in dollars; educ = years of education; exper = years of experience; tenure = years with the current employer). Run reg <- lm(log(wage) ~ educ + exper + tenure, data = wage1) . By about what percent does predicted wage change when experience rises by 2 years and tenure rises by 1 year, holding education fixed? (Give a percent. Use the unrounded coefficients.) (round to the hundredths)",
  "Data: wage1 ( wage = average hourly earnings in dollars; educ = years of education; exper = years of experience; tenure = years with the current employer). Using the same regression of log(wage) on educ, exper and tenure, what is the predicted hourly wage, in dollars, of a worker with 12 years of education, 10 years of experience and 3 years of tenure? (round to the hundredths)",
  "After an OLS multiple regression of (Y ) on (X_1, ,X_K ) (with an intercept) and residuals ( U_i=Y_i- Y_i ), which statements are always true? Select all that apply.",
  "Data: gpa1 ( colGPA = college GPA; ACT = ACT score; hsGPA = high-school GPA). Run reg <- lm(colGPA ~ ACT + hsGPA, data = gpa1) . Compute the predicted colGPA at ACT = mean(gpa1$ACT) and hsGPA = mean(gpa1$hsGPA) . (round to the hundredths)",
  "A multiple regression gives ( y=3.6+0.8x_1-1.2x_2 ). The sample means of the independent variables are ( x_1=4.6 ) and ( x_2=2.9 ). What is the sample mean ( y )? (round to the hundredths)",
  "Which of these regressions violate MLR3 (no perfect collinearity), so that OLS cannot estimate them? Select all that apply.",
  "Data: vote1 ( voteA = percent of the vote won by candidate A; expendA and expendB = campaign spending by candidates A and B, in thousands of dollars). Create total spending with vote1$totexpend <- vote1$expendA + vote1$expendB , then run lm(voteA ~ expendA + expendB + totexpend, data = vote1) . What does R report for the coefficient on totexpend?",
  "Which situation makes MLR4, (E[U X_1, ,X_K]=0 ), fail (so that the (X ) variables are endogenous )?",
  "Unbiasedness only needs MLR1-MLR4. Why not simply add every variable we can find to the regression?",
  "Formula (3.23): ( _1= _1+ _2 _1 ). The simple regression of (Y ) on (X_1 ) gives ( _1=-0.36 ). The multiple regression of (Y ) on (X_1 ) and (X_2 ) gives ( _2=-1.18 ), and the slope from regressing (X_2 ) on (X_1 ) is ( _1=-0.51 ). Find the multiple-regression slope ( _1 ). (round to the hundredths)",
  "Data: bwght ( bwght = a baby's birth weight in ounces; cigs = cigarettes the mother smoked per day during pregnancy; faminc = the family's income in thousands of dollars). Run the simple regression lm(bwght ~ cigs, data = bwght) . What is the slope on cigs (the predicted change in birth weight, in ounces, from one more cigarette per day)? (round to the hundredths)",
  "Data: bwght ( bwght = a baby's birth weight in ounces; cigs = cigarettes the mother smoked per day during pregnancy; faminc = the family's income in thousands of dollars). Now add family income: reg <- lm(bwght ~ cigs + faminc, data = bwght) . What is the slope on cigs, holding faminc fixed? (round to the hundredths)",
  "Data: bwght ( bwght = a baby's birth weight in ounces; cigs = cigarettes the mother smoked per day during pregnancy; faminc = the family's income in thousands of dollars). Regress faminc (the variable left out of the simple regression in problem 12) on cigs, lm(faminc ~ cigs, data = bwght) , to get ( _1 ). Compute ( _2 _1 ), the faminc coefficient from the multiple regression times this slope. (round to the hundredths)",
  "In the birth-weight regressions, the simple-regression cigs slope is about (-0.51 ) and the multiple-regression slope (holding faminc fixed) is about (-0.46 ). Which reading is correct?",
  "An omitted variable (X_2 ) lowers (Y ) ( ( _2<0 )), and (X_2 ) is negatively correlated with the included (X_1 ). The simple-regression slope on (X_1 ) is:",
  "A researcher regresses crop yield on fertilizer use across farms, leaving out land quality. Better land raises yield, and farmers tend to use more fertilizer on better land. The simple-regression fertilizer slope most likely:",
  "A school regresses exam scores on hours of tutoring, leaving out prior ability. Higher ability raises exam scores, but the students who sign up for the most tutoring tend to be the ones with lower prior ability. The simple-regression tutoring slope most likely:",
  "You regress (Y ) on (X_1 ) alone, leaving out (X_2 ). When does this cause no omitted-variable bias in the slope on (X_1 )? Select all that apply.",
  "The unemployment rate falls from 5% to 4%. Select all statements that are correct.",
  "In ( {yield}= _0+ _1 , {fertilizer}+U ), land quality is part of (U ). Suppose farmers put more fertilizer on better-quality land. Then:",
  "In a sample where the (y ) values are not all equal, every observation lies exactly on the OLS line. Then:",
  "A researcher fits four candidate lines to the same sample. For each line she records the sum of the residuals, the sum of their absolute values, and the sum of squared residuals. Exactly one of the four lines is the ordinary least squares (OLS) regression line, the line that gives ( _0 ) and ( _1 ). Which one? Line ( _i u_i ) ( _i| u_i| ) ( _i u_i^{2} ) A 0.00 3.80 3.30 B 0.00 3.20 2.40 C -0.50 3.30 2.55 D 1.00 3.00 3.00",
  "Suppose (y=4+2.9X_1-0.6X_2 ). If (X_1 ) rises by 1 and (X_2 ) falls by 3, by how much does (y ) change? (round to the hundredths)",
  "The unemployment rate rises from 5.6% to 6.6%. By what percent does the unemployment rate change? Give a percent rounded to the hundredths, e.g. 12.34 for 12.34%.",
  "Find the sample standard deviation of (x=(5,5,2,12) ). (round to the hundredths)",
  "A sample has sample covariance (S_{xy}=11 ), sample standard deviation (S_x=3 ), and sample variance (S_y^2=64 ). Find the sample correlation between (x ) and (y ). (round to the hundredths)",
  "(E[X]=3 ) and (E[X^2]=27 ). Find the standard deviation of (3X-2 ). (round to the hundredths)",
  "Given (X=x ), (Y ) takes the values 6, 14, and 34 with probabilities 0.5, 0.3, and 0.2. Find (E[3Y+4 X=x] ). (round to the hundredths)",
  "( {Var}(X)=8 ), ( {Var}(Y)=6 ), and ( {Cov}(X,Y)=-2.9 ). Find ( {Var}(2X-2Y) ). (round to the hundredths)",
  "(X ) and (Y ) have the joint distribution below. Find ( {Cor}(X,Y) ). (round to the hundredths) (x ) (y ) (P(X=x, ,Y=y) ) 1 4 0.1 4 7 0.4 5 4 0.3 6 2 0.2",
  "For the sample (x=(1,2,4,9,10) ), (y=(1,1,10,5,9) ), find the OLS slope ( _1 ) from regressing (y ) on (x ). (round to the hundredths)",
  "For the sample (x=(4,6,7,8,10) ), (y=(4,6,7,1,8) ), regress (y ) on (x ) by OLS. Find the OLS residual of the third observation, ((x_3,y_3)=(7,7) ). (round to the hundredths)",
  "A sample of (n=44 ) observations has sample variance (S_y^2=7 ). Find the total sum of squares, ( {SST} ). (round to the hundredths)",
  "A regression has explained sum of squares ( {SSE}=135 ) and (R^2=0.18 ). Find the sum of squared residuals, ( {SSR} ). (round to the hundredths)",
  "An OLS regression line has intercept ( _0=4 ) and slope ( _1=1.2 ). The sample mean of (x ) is 10. What is the sample mean of (y )? (round to the hundredths)",
  "An OLS regression on five observations has residuals -0.7, 2.3, 2.3, 1.8, and one more. What is the fifth residual? (round to the hundredths)",
  "For the sample (x=(1,2,5,10,11,15) ), (y=(5,8,6,10,8,14) ), regress (y ) on (x ) by OLS. Compute ( _{i=1}^{6}x_i u_i ), where ( u_i ) are the OLS residuals. (round to the hundredths)",
  "Data: ceosal1 ( salary = a CEO's 1990 salary in thousands of dollars; roe = the firm's return on equity, in percent). How many CEOs are in the sample?",
  "Data: ceosal1 ( salary = a CEO's 1990 salary in thousands of dollars; roe = the firm's return on equity, in percent). What is the sample mean of return on equity? (round to the hundredths)",
  "Data: ceosal1 ( salary = a CEO's 1990 salary in thousands of dollars; roe = the firm's return on equity, in percent). What is the sample correlation between salary and return on equity? (round to the hundredths)",
  "Data: wage1 ( wage = average hourly earnings in dollars; tenure = years with the current employer). Run the OLS regression of wage on tenure. What is the OLS slope? (round to the hundredths)",
  "Data: wage1 ( wage = average hourly earnings in dollars; tenure = years with the current employer). Using the OLS regression of wage on tenure, what is the predicted hourly wage of a worker with 10 years of tenure? (round to the hundredths)",
  "Data: wage1 ( wage = average hourly earnings in dollars; tenure = years with the current employer). Using the OLS regression of wage on tenure, by how much does the predicted hourly wage change when tenure rises from 3 to 16 years? (round to the hundredths)",
  "Data: wage1 ( wage = average hourly earnings in dollars; tenure = years with the current employer). What percentage of the sample variation in wage is explained by tenure? Give a percent rounded to the hundredths, e.g. 12.34 for 12.34%.",
  "Data: wage1 ( wage = average hourly earnings in dollars; tenure = years with the current employer). Using the OLS regression of wage on tenure, what is the OLS residual of the worker in the second row of wage1? (round to the hundredths)",
  "Data: bwght ( bwght = a baby's birth weight in ounces; faminc = the family's income in thousands of dollars). Run the OLS regression of birth weight on family income. What is the explained sum of squares, ( {SSE} )? (round to the hundredths)",
  "Data: bwght ( bwght = a baby's birth weight in ounces; faminc = the family's income in thousands of dollars). Using the OLS regression of birth weight on family income, by how many ounces does predicted birth weight change when family income rises by 17, that is, by $17,000? (round to the hundredths)",
  "In price = β₀ + β₁·sqrft + U, neighborhood quality is part of U, and bigger houses tend to be in better neighborhoods. Which statement is correct?",
  "A researcher regresses crop yield on rainfall, leaving out irrigation. Irrigation raises yield, and farms that get less rain irrigate more. The rainfall slope most likely:",
  "In log(wage) = β₀ + β₁·educ + U, educ is re-measured in MONTHS instead of years (every value multiplied by 12). What happens?",
  "Holding everything else fixed, which change makes se(β̂₁) LARGER in a multiple regression?",
  "A study estimates log(rent) = 0.8 + 0.03·dist, where dist is miles from campus. What does the 0.03 mean?",
  "A regression of sales on the product's price in dollars AND its price in cents is estimated. What happens?",
  "Which assumptions make OLS the Best Linear Unbiased Estimator (BLUE)?",
  "Test H₀: β₁ = 0 against H₁: β₁ > 0 at 5% with critical value c = 1.65. The t-statistic is −2.50. Conclusion?",
  "log(ŷ) = 1.2 + 0.04x₁ − 0.015x₂. If x₁ FALLS by 2 and x₂ FALLS by 10, by about what percent does predicted y change?",
  "E[X] = 5 and E[X²] = 34. Find Var(4 − 2X).",
  "A regression has SSR = 420 and R² = 0.30. Find the EXPLAINED sum of squares, SSE.",
  "A sample of n = 25 has sample variance of y equal to 12, and the regression has SSR = 168. Find R².",
  "The simple regression of y on x₁ gives a slope of 0.80. The multiple regression on x₁ and x₂ gives 0.62 on x₁, and regressing x₂ on x₁ gives δ̃₁ = 0.45. Find β̂₂, the coefficient on x₂.",
  "A simple regression on n = 30 observations has σ̂² = 16, and the sample standard deviation of x is 2. Find se(β̂₁).",
  "log(wage) = 0.5 + 0.0062·tenure, with tenure measured in MONTHS. By about what percent does wage rise with two more YEARS of tenure?",
  "ŷ = 40 + 15·log(x). By about how many units does y change when x FALLS by 6%?",
  "log(price) = 4.2 + 0.0003·sqrft + 0.02·bdrms, with price in $1000s. What is the predicted price, in $1000s, of a 2,000 sq ft home with 3 bedrooms?",
  "ŷ = 12 − 0.5x₁ + 3x₂. The sample mean of y is 20 and the sample mean of x₂ is 4. What is the sample mean of x₁?",
  "In the population, β₁ = 2 and β₂ = 0.9. You omit x₂, and the slope from regressing x₂ on x₁ is δ̃₁ = −0.3. What is the expected value of the simple-regression slope, E[β̃₁]?",
  "A regression on n = 88 observations with k = 3 slopes gives β̂₁ = −0.042 and se(β̂₁) = 0.018. What is the t-statistic for H₀: β₁ = 0?",
  "Data: hprice1 (price = house price in $1000s; sqrft = square footage; bdrms = bedrooms; lotsize = lot size in sq ft). How many houses are in the sample?",
  "Data: hprice1. What is the sample correlation between price and sqrft?",
  "Data: hprice1. Regress price on sqrft and bdrms. What is the predicted price (in $1000s) of a 2,000 sq ft house with 4 bedrooms?",
  "Same regression. By how much does predicted price change (in $1000s) when square footage rises by 100, holding bedrooms fixed?",
  "Data: hprice1. Run lm(log(price) ~ log(lotsize) + sqrft). By about what percent does predicted price change when lot size rises by 10%, holding sqrft fixed?",
  "Data: meap93 (math10 = % passing a math test; lnchprg = % of students in the lunch program; expend = spending per student). Regress math10 on lnchprg and log(expend). What is the coefficient on lnchprg?",
  "Data: wage1. Regress wage on educ and exper. What is the explained sum of squares, SSE?",
  "Data: ceosal2 (salary = CEO salary in $1000s; sales = firm sales; ceoten = years as CEO). Run lm(log(salary) ~ log(sales) + ceoten). By about what percent does predicted salary change with one more year as CEO, holding sales fixed?",
  "Data: hprice1. For the regression of price on sqrft and bdrms, what is σ̂ (the standard error of the regression)?",
  "Same regression. What is the t-statistic on bdrms?",
  "In the formula \\(\\mathrm{se}(\\hat\\beta_j)=\\hat\\sigma/\\sqrt{\\mathrm{SST}_j\\,(1-R_j^2)}\\), what is \\(X_j\\)? The dependent variable \\(Y\\). The residuals from the regression. The independent variable whose coefficient \\(\\hat\\beta_j\\) we want the standard error of. Whichever independent variable has the largest coefficient.",
  "In \\(\\mathrm{wage}=\\beta_0+\\beta_1\\,\\mathrm{educ}+\\beta_2\\,\\mathrm{exper}+\\beta_3\\,\\mathrm{tenure}+U\\), you want \\(\\mathrm{se}(\\hat\\beta_2)\\), the standard error of the exper coefficient. Which regression gives \\(R_j^2\\)? The regression of wage on exper alone: lm(wage ~ exper) The regression of exper on wage: lm(exper ~ wage) The regression of exper on educ and tenure: lm(exper ~ educ + tenure) The regression of wage on educ, exper and tenure (its own \\(R^2\\))",
  "The standard error of the regression is \\(\\hat\\sigma=\\sqrt{\\mathrm{SSR}/(n-K-1)}\\). What does \\(\\hat\\sigma\\) estimate? The standard deviation of \\(\\hat\\beta_j\\) The \\(R^2\\) of the regression \\(\\sigma\\), the standard deviation of the error \\(U\\) The standard deviation of \\(Y\\)",
  "A multiple regression with \\(K=2\\) independent variables, estimated on \\(n=42\\) observations, has \\(\\mathrm{SSR}=2,857\\). Find the standard error of the regression, \\(\\hat\\sigma\\). (round to the hundredths)",
  "In a sample of \\(n=62\\) observations, the independent variable \\(X_j\\) has sample standard deviation \\(S_{X_j}=3.1\\). Find \\(\\mathrm{SST}_j\\). (round to the hundredths)",
  "A multiple regression has \\(\\hat\\sigma=5.1\\). For the independent variable \\(X_j\\), \\(\\mathrm{SST}_j=363\\), and regressing \\(X_j\\) on the other independent variables gives \\(R_j^2=0.74\\). Find \\(\\mathrm{se}(\\hat\\beta_j)\\). (round to the hundredths)",
  "Holding \\(\\hat\\sigma\\) and \\(\\mathrm{SST}_j\\) fixed, what happens to \\(\\mathrm{se}(\\hat\\beta_j)\\) as \\(R_j^2\\) gets close to 1 (that is, as \\(X_j\\) becomes nearly a linear function of the other independent variables)? It approaches \\(\\hat\\sigma\\). It shrinks toward 0. It does not change. It grows without bound (multicollinearity).",
  "Data: hprice1 (price = house price in thousands of dollars; sqrft = size of the house in square feet; bdrms = number of bedrooms; lotsize = size of the lot in square feet). Run reg <- lm(price ~ sqrft + bdrms + lotsize, data = hprice1). You will find the standard error of the bdrms coefficient by hand, so here \\(X_j\\) = bdrms. First, how many degrees of freedom does the regression have, \\(\\mathrm{df}=n-K-1\\)?",
  "Data: hprice1 (price = house price in thousands of dollars; sqrft = size of the house in square feet; bdrms = number of bedrooms; lotsize = size of the lot in square feet). Using the same regression reg, compute the standard error of the regression, \\(\\hat\\sigma=\\sqrt{\\mathrm{SSR}/\\mathrm{df}}\\). (round to the hundredths)",
  "Data: hprice1 (price = house price in thousands of dollars; sqrft = size of the house in square feet; bdrms = number of bedrooms; lotsize = size of the lot in square feet). Compute \\(\\mathrm{SST}_j\\) for \\(X_j\\) = bdrms, the total variation of bdrms around its mean. (round to the hundredths)",
  "Data: hprice1 (price = house price in thousands of dollars; sqrft = size of the house in square feet; bdrms = number of bedrooms; lotsize = size of the lot in square feet). Compute \\(R_j^2\\) for \\(X_j\\) = bdrms: the \\(R^2\\) from regressing bdrms on the other independent variables. (round to the hundredths)",
  "Data: hprice1 (price = house price in thousands of dollars; sqrft = size of the house in square feet; bdrms = number of bedrooms; lotsize = size of the lot in square feet). Put the pieces together: compute \\(\\mathrm{se}(\\hat\\beta_j)=\\hat\\sigma/\\sqrt{\\mathrm{SST}_j\\,(1-R_j^2)}\\) for the bdrms coefficient. (round to the hundredths)",
  "Data: hprice1 (price = house price in thousands of dollars; sqrft = size of the house in square feet; bdrms = number of bedrooms; lotsize = size of the lot in square feet). Now the quick way. In summary(reg)$coefficients, the \"Std. Error\" column holds every standard error. What is the standard error of the bdrms coefficient there? (It should match problem 12.) (round to the hundredths)",
  "Print summary(reg). Near the bottom is a line \"Residual standard error: ... on 84 degrees of freedom\". Which of your answers does it match? None of them Problem 9 (\\(\\hat\\sigma\\)), and its degrees of freedom match problem 8 Problem 12 (the standard error of the bdrms coefficient) Problem 10 (\\(\\mathrm{SST}_j\\))",
  "A warning about missing data. Some datasets have missing values (NA). lm() silently drops every row with an NA in any variable of the regression. Suppose \\(Y\\) (or another independent variable) has missing values but \\(X_j\\) does not, and you compute \\(\\mathrm{SST}_j\\) by hand from all the rows of \\(X_j\\). What happens? Your hand-computed standard error can differ from summary(reg), because \\(\\mathrm{SST}_j\\) uses rows the regression dropped. Compute every piece on the same rows the regression used. Only \\(R^2\\) is affected, never the standard errors. R stops with an error, so you notice right away. Nothing: missing values never change any statistic.",
  # Wooldridge Ch2-3 problems and computer exercises
  "For eight students, GPA = (2.8, 3.4, 3.0, 3.5, 3.6, 3.0, 2.7, 3.7) and ACT = (21, 24, 26, 27, 29, 25, 25, 30). Estimate GPA = b0 + b1 ACT by OLS. What is the slope?",
  "Same eight students. How much higher is the predicted GPA if the ACT score is increased by five points?",
  "Same eight students. What is the predicted value of GPA when ACT = 20?",
  "Same eight students. How much of the variation in GPA is explained by ACT (R-squared)?",
  "bwght-hat = 119.77 - 0.514 cigs. What is the predicted birth weight when cigs = 20 (one pack per day)?",
  "bwght-hat = 119.77 - 0.514 cigs. To predict a birth weight of 125 ounces, what would cigs have to be?",
  "cons-hat = -124.84 + 0.853 inc, with both in dollars. What is the predicted consumption when family income is $30,000?",
  "log(price) = 9.40 + 0.312 log(dist), where dist is distance from a garbage incinerator. What does the coefficient 0.312 mean?",
  "sav = b0 + b1 inc + u, where u = sqrt(inc)*e and e is independent of inc. Var(u|inc) grows with inc. Which assumption fails, and is OLS still unbiased?",
  "sat = b0 + b1 hours + u, where students choose their hours in an SAT prep course. Which factors in u (like ability or motivation) are likely correlated with hours, and what does that mean for the zero conditional mean assumption?",
  "Data: k401k. Find the average participation rate prate in the sample of plans.",
  "Data: k401k. Find the average match rate mrate in the sample.",
  "Data: k401k. Estimate prate = b0 + b1 mrate by OLS. What is the slope on mrate?",
  "Data: k401k. Using the regression of prate on mrate, find the predicted prate when mrate = 3.5.",
  "Data: k401k. How much of the variation in prate is explained by mrate? Give a percent.",
  "Data: ceosal2 (salary = annual compensation in thousands of dollars; ceoten = prior years as company CEO). Find the average salary in the sample.",
  "Data: ceosal2. How many CEOs are in their first year as CEO (that is, ceoten = 0)?",
  "Data: ceosal2. What is the longest tenure as a CEO (the maximum of ceoten)?",
  "Data: ceosal2. Estimate log(salary) = b0 + b1 ceoten + u. What is the approximate predicted percentage increase in salary given one more year as a CEO?",
  "Data: sleep75 (sleep = minutes of sleep per week; totwrk = minutes worked per week). Estimate sleep = b0 + b1 totwrk + u. What is the intercept?",
  "Data: sleep75. Using the regression of sleep on totwrk, if totwrk increases by 2 hours, by how much is sleep estimated to change (in minutes)?",
  "Data: wage2 (wage = monthly salary; IQ = IQ score). What is the sample standard deviation of IQ?",
  "Data: wage2. Estimate a simple regression where a one-point increase in IQ changes wage by a constant dollar amount. What is the predicted increase in wage for an increase in IQ of 15 points?",
  "Data: wage2. Estimate a model where each one-point increase in IQ has the same percentage effect on wage. If IQ increases by 15 points, what is the approximate percentage increase in predicted wage?",
  "Data: rdchem (rd = R&D expenditures; sales = annual sales, both in millions). Estimate a constant elasticity model of rd on sales. What is the estimated elasticity of rd with respect to sales?",
  "Data: meap93 (math10 = math pass rate; expend = spending per student). Estimate math10 = b0 + b1 log(expend) + u. If spending increases by 10%, what is the estimated percentage point increase in math10?",
  "Data: charity. What is the average gift in the sample (in Dutch guilders)?",
  "Data: charity. What percentage of people gave no gift (gift = 0)?",
  "Data: charity. Estimate gift = b0 + b1 mailsyear + u by OLS. What is the slope on mailsyear?",
  "colgpa-hat = 1.392 - 0.0135 hsperc + 0.00148 sat. What is the predicted college GPA when hsperc = 20 and sat = 1,050?",
  "colgpa-hat = 1.392 - 0.0135 hsperc + 0.00148 sat. Students A and B graduated in the same percentile, but A's SAT score was 140 points higher. What is the predicted difference in college GPA?",
  "colgpa-hat = 1.392 - 0.0135 hsperc + 0.00148 sat. Holding hsperc fixed, what difference in SAT scores leads to a predicted colgpa difference of 0.50?",
  "educ-hat = 10.36 - 0.094 sibs + 0.131 meduc + 0.210 feduc. Holding meduc and feduc fixed, by how much does sibs have to increase to reduce predicted years of education by one year?",
  "educ-hat = 10.36 - 0.094 sibs + 0.131 meduc + 0.210 feduc. Man A has no siblings and his parents each have 12 years of education; Man B has no siblings and his parents each have 16. What is the predicted difference in years of education between B and A?",
  "sleep-hat = 3638.25 - 0.148 totwrk - 11.13 educ + 2.20 age, with sleep and totwrk in minutes per week. If someone works five more hours per week, by how many minutes is sleep predicted to change?",
  "log(salary)-hat = 8.34 + 0.0047 LSAT + 0.248 GPA + 0.095 log(libvol) + 0.038 log(cost) - 0.0033 rank. What is the predicted ceteris paribus difference in salary for schools with a median GPA different by one point? (Report a percentage.)",
  "log(salary)-hat = 8.34 + 0.0047 LSAT + 0.248 GPA + 0.095 log(libvol) + 0.038 log(cost) - 0.0033 rank. How much is a difference in ranking of 20 worth in terms of predicted starting salary? (Report a percentage.)",
  "In the law school salary equation, log(salary) includes 0.095 log(libvol). How do you interpret the coefficient on log(libvol)?",
  "GPA = b0 + b1 study + b2 sleep + b3 work + b4 leisure + u, where for every student study + sleep + work + leisure = 168 hours. Why does this model violate MLR.3?",
  "Which of the following can cause OLS estimators to be biased: heteroskedasticity, omitting an important variable, or a sample correlation of .95 between two included independent variables?",
  "avgprod = b0 + b1 avgtrain + b2 avgabil + u. Grants went to firms whose workers have less than average ability, so avgtrain and avgabil are negatively correlated. What is the likely bias in the simple-regression slope of avgprod on avgtrain?",
  "log(price) = b0 + b1 log(nox) + b2 rooms + u. Rooms raise price, and log(nox) and rooms are negatively correlated. Does the simple regression of log(price) on log(nox) produce an upward or a downward biased estimator of b1?",
  "Data: hprice2. Regress log(price) on log(nox) alone, then on log(nox) and rooms. What is the simple-regression slope on log(nox)?",
  "You regress y on x1 alone and on x1, x2, x3. x1 is highly correlated with x2 and x3, and x2 and x3 have small partial effects on y. Would you expect the simple or the multiple regression se of the x1 slope to be smaller?",
  "growth = b0 + b1 shareP + b2 shareI + b3 shareS + b4 shareF + u, where the four tax shares add up to one. Why must one of the tax share variables be omitted?",
  "Data: bwght. Estimate bwght on cigs with and without faminc. What is the slope on cigs in the regression that includes faminc?",
  "Data: hprice1. Estimate price = b0 + b1 sqrft + b2 bdrms + u. What is the estimated increase in price for a house with one more bedroom, holding square footage constant?",
  "Data: hprice1. Using price on sqrft and bdrms, what is the estimated increase in price for a house with an additional bedroom that is 140 square feet in size?",
  "Data: hprice1. What percentage of the variation in price is explained by square footage and number of bedrooms?",
  "Data: hprice1. The first house in the sample has sqrft = 2,438 and bdrms = 4. Find the predicted selling price for this house from the regression of price on sqrft and bdrms.",
  "Data: hprice1. The actual selling price of the first house was $300,000 (price = 300). Using price on sqrft and bdrms, find the residual for this house.",
  "Data: ceosal2. Estimate log(salary) on log(sales), log(mktval), profits and ceoten. What is the estimated percentage return for another year of CEO tenure, holding other factors fixed?",
  "Data: ceosal2. Estimate a constant elasticity model of salary on sales and market value (log(salary) on log(sales) and log(mktval)). What is the coefficient on log(sales)?",
  "Data: attend (atndrte = percent of classes attended; priGPA = prior GPA; ACT = ACT score). What is the minimum value of atndrte?",
  "Data: attend. Estimate atndrte = b0 + b1 priGPA + b2 ACT + u. What is the predicted atndrte if priGPA = 3.65 and ACT = 20?",
  "Data: attend. Using atndrte on priGPA and ACT: Student A has priGPA = 3.1 and ACT = 21; Student B has priGPA = 2.1 and ACT = 26. What is the predicted difference in their attendance rates (A minus B)?",
  "Data: wage2. Run a simple regression of IQ on educ. What is the slope coefficient (delta-tilde)?",
  "Data: wage2. Run the multiple regression of log(wage) on educ and IQ. What is the slope on educ?",
  "Data: meap93. Run the simple regression of math10 on log(expend) and compare with math10 on log(expend) and lnchprg. What is the simple-regression slope on log(expend)?",
  "Data: discrim (prpblck = proportion black; income = median family income). Find the average value of prpblck in the sample.",
  "Data: discrim. Estimate psoda = b0 + b1 prpblck + b2 income + u. What is the coefficient on prpblck?",
  "Data: discrim. Estimate log(psoda) = b0 + b1 prpblck + b2 log(income) + u. If prpblck increases by .20 (20 percentage points), what is the estimated percentage change in psoda?",
  "Data: htv. What percentage of men completed 12th grade but no higher grade (educ = 12)?",
  "Data: htv. Estimate educ = b0 + b1 motheduc + b2 fatheduc + u. How much sample variation in educ is explained by parents' education (R-squared)?",
  # Wooldridge Ch2-3 in-chapter worked examples
  "Data: vote1 (voteA = percent of the vote received by Candidate A; shareA = Candidate A's percentage of total campaign spending). Regress voteA on shareA. What is the OLS slope?",
  "Data: vote1. Using the regression of voteA on shareA, what is the predicted vote share of Candidate A when shareA = 60?",
  "Data: vote1. What percentage of the variation in voteA is explained by shareA in the simple regression?",
  "Data: ceosal1 (salary = CEO salary in thousands of dollars; roe = return on equity, in percent). Using the OLS regression of salary on roe, what is the residual for the first CEO in the data set (row 1)?",
  "Data: ceosal1. Using the regression of salary on roe, what is the fitted value (salaryhat) for the fifth CEO (row 5)?",
  "Data: ceosal1. In the regression of salary on roe, what percentage of the variation in salary is left unexplained?",
  "Data: wage1 (wage = hourly wage in dollars; educ = years of education). Run the regression of wage on educ. What is the predicted wage at the sample mean of educ?",
  "Data: meap93 (math10 = percent of students passing a math test; lnchprg = percent of students eligible for the school lunch program). Regress math10 on lnchprg. What is the slope on lnchprg?",
  "math10 = b0 + b1 lnchprg + u, where lnchprg measures poverty. Poverty rate is left out. School quality and family resources in u are negatively correlated with lnchprg and raise math scores. Is the simple-regression slope on lnchprg likely biased upward or downward?",
  "Data: gpa1 (colGPA = college GPA; hsGPA = high school GPA; ACT = achievement test score). Estimate colGPA = b0 + b1 hsGPA + b2 ACT + u. What is the coefficient on hsGPA?",
  "Data: gpa1. Using colGPA on hsGPA and ACT, what is the predicted college GPA for a student with hsGPA = 3.4 and ACT = 24?",
  "Data: gpa1. Using colGPA on hsGPA and ACT, holding hsGPA fixed, how much higher is predicted colGPA for a student whose ACT score is 10 points higher?",
  "Data: gpa1. Regress colGPA on ACT alone. What is the simple-regression slope on ACT, and is it larger than the slope on ACT when hsGPA is included?",
  "Data: gpa1. What percentage of the variation in colGPA do hsGPA and ACT explain together?",
  "Data: wage1 (wage = hourly wage; educ = years of education; exper = years of experience; tenure = years with current employer). Run lm(log(wage) ~ educ + exper + tenure, data = wage1). Holding exper and tenure fixed, by about what percent does one more year of education raise predicted wage?",
  "Data: wage1. Using log(wage) on educ, exper and tenure: a worker stays at the same firm for one more year, so exper and tenure both increase by one year. By about what percent does predicted wage change?",
  "Data: k401k (prate = percent of eligible workers participating in the 401(k) plan; mrate = the firm's match rate; age = age of the plan in years). Run lm(prate ~ mrate + age, data = k401k). What is the coefficient on mrate?",
  "Data: k401k. Run the simple regression of prate on mrate, leaving out age. What is the simple-regression slope on mrate?",
  "Data: k401k. Regress age on mrate. What is the slope (delta-tilde) used in formula (3.23) to link the simple and multiple regression slopes on mrate?",
  "Data: k401k. Using prate on mrate and age, what is the predicted participation rate for a plan with mrate = 0.75 and age = 10?",
  "Data: crime1 (narr86 = number of times arrested in 1986; pcnv = proportion of prior arrests that led to conviction; ptime86 = months in prison in 1986; qemp86 = quarters employed in 1986). Run lm(narr86 ~ pcnv + ptime86 + qemp86, data = crime1). What is the coefficient on pcnv?",
  "Data: crime1. Using narr86 on pcnv, ptime86 and qemp86: if pcnv increases by 0.50, holding the other variables fixed, by how much does the predicted number of arrests change?",
  "Data: crime1. Using narr86 on pcnv, ptime86 and qemp86: for a group of 100 men, if pcnv increases by 0.50, by how many arrests does the predicted total change?",
  "Data: crime1. Using narr86 on pcnv, ptime86 and qemp86: if ptime86 increases from 0 to 12 months, by how much does predicted narr86 change?",
  "Data: crime1. Using narr86 on pcnv, ptime86 and qemp86: if a man is employed for 4 more quarters, by how much does predicted narr86 change?",
  "Data: crime1. What percentage of the variation in narr86 is explained by pcnv, ptime86 and qemp86?",
  "Data: crime1. Add avgsen (average sentence length from prior convictions): run lm(narr86 ~ pcnv + avgsen + ptime86 + qemp86, data = crime1). What is the coefficient on avgsen?",
  "log(wage) = b0 + b1 educ + b2 abil + u, but ability is not in the data, so we estimate the simple regression of log(wage) on educ. Ability raises wages and is positively correlated with education. Is the simple-regression slope on educ likely too high or too low?",
  "avgscore = b0 + b1 expend + b2 povrate + u. The poverty rate is not observed, so we regress avgscore on expend alone. Poverty lowers scores, and expend is negatively correlated with povrate. What is the likely direction of the bias in the simple-regression slope on expend?",
  # Before Exam I: PS1-PS7, Quizzes 1-6, rest of Exam I
  "The closing price of one company's stock, recorded every trading day from 2015 to 2024, is an example of:",
  "Across U.S. cities, the number of police officers is positively correlated with the number of crimes. Which statement is best?",
  "Match each part of the simple linear regression model \\(Y=\\beta_0+\\beta_1X+U\\) to its name. (One name is not used.)",
  "In an OLS regression, observation \\(i\\) has fitted value \\(\\hat Y_i=12\\) and residual \\(\\hat U_i=-3\\). Which statement is correct?",
  "Consider the population of new cars sold in the U.S. Which is larger: \\(E[\\text{price}\\mid\\text{make}=\\text{Toyota}]\\) or \\(E[\\text{price}\\mid\\text{make}=\\text{Rolls-Royce}]\\)?",
  "Consider the population of U.S. residents. Which is larger: \\(\\mathrm{Var}(\\text{annual income}\\mid\\text{age}=10)\\) or \\(\\mathrm{Var}(\\text{annual income}\\mid\\text{age}=40)\\)?",
  "A regression of house price on square footage has \\(R^2=0.62\\). Which statement is correct?",
  "The sample covariance between annual income (in dollars) and years of education is 3,200, and their sample correlation is 0.45. If income is measured in thousands of dollars instead, what is the sample correlation between income and education? (round to the hundredths) Hint: properties of correlation.",
  "A vector of 19 numbers has first element 49, and each of the remaining elements equals 5. Find the sample mean. (round to the hundredths)",
  "Data: ceosal1 ( salary = a CEO's 1990 salary in thousands of dollars; roe = the firm's return on equity, in percent). How many CEOs are in the sample?",
  "Econometrics combines data, economics, and which of the following?",
  "Ice-cream sales and drownings both rise in the summer, so they are positively correlated. What is the best explanation?",
  "In economics, \"ceteris paribus\" means:",
  "True or False: a strong correlation between education and wages proves that more education causes higher wages.",
  "What type of data is this: the U.S. unemployment rate recorded each year from 2000 to 2024?",
  "What type of data is this: wages and years of education for 526 workers, all measured in 1976?",
  "What type of data is this: GDP for all 50 states, recorded every year from 2015 to 2020?",
  "The whole group we care about, but usually cannot fully observe, is called the ______. (one word)",
  "The part of that group we actually collect data on is called the ______. (one word)",
  "True or False: we use the sample we have in order to learn about the larger population we care about.",
  "The three numbers 3, 7, and 5 add up to what total?",
  "What is the mean (average) of these four numbers: 2, 5, 7, and 10?",
  "A set of 5 numbers adds up to 90. What is their mean (average)?",
  "True or False: in R, mean(x) gives the same result as sum(x)/length(x).",
  "In the R expression wage1$wage, what does the $ do?",
  "Which R command gives a quick snapshot (minimum, mean, maximum, and so on) of every variable in a dataset?",
  "Complete the course's rule for using AI: \"AI writes, you ______.\" (one word)",
  "Which of the following compute the mean of a numeric vector x in R? (Select all that apply.)",
  "Which statement is correct?",
  "In R, which set of commands describes a variable's center, spread, and shape (in that order)?",
  "In economics, ceteris paribus means:",
  "For \\(y=\\beta_0+\\beta_1 X_1+\\beta_2 X_2\\), the coefficient \\(\\beta_1\\) is:",
  "An interest rate rises from 4% to 6%. Which statement is correct?",
  "When we compute the SAMPLE variance, we divide the sum of squared deviations from the mean by:",
  "If two variables tend to rise and fall together, their sample covariance \\(S_{xy}\\) is:",
  "True or False: in \\(y=\\beta_0+\\beta_1 x\\), the intercept \\(\\beta_0\\) affects the change \\(\\Delta y\\) when \\(x\\) changes.",
  "Find \\(\\sum_{i=1}^{3} x_i\\) for \\(x=(5, 1, 4)\\).",
  "The sample mean is \\(\\bar{x}=\\frac{1}{n}\\sum_{i=1}^{n}x_i\\). Find \\(\\bar{x}\\) for \\(x=(7, 11, 4)\\).",
  "A set of \\(31\\) numbers sums to \\(100\\). Using \\(\\bar{x}=\\frac{1}{n}\\sum x_i\\), find the mean.",
  "For \\(y=\\beta_0+\\beta_1 x\\), a change gives \\(\\Delta y=\\beta_1\\,\\Delta x\\). With \\(\\beta_0=7\\), \\(\\beta_1=8\\), and \\(\\Delta x=4\\), find \\(\\Delta y\\).",
  "For \\(y=\\beta_0+\\beta_1 x\\) with \\(\\beta_0=1\\) and \\(\\beta_1=7\\), predict \\(y\\) at \\(x=1\\).",
  "For \\(y=\\beta_0+\\beta_1 X_1+\\beta_2 X_2\\), \\(\\Delta y=\\beta_1\\Delta X_1+\\beta_2\\Delta X_2\\). With \\(\\beta_0=9\\), \\(\\beta_1=8\\), \\(\\beta_2=8\\), \\(\\Delta X_1=4\\), \\(\\Delta X_2=-1\\), find \\(\\Delta y\\).",
  "For \\(y=\\beta_0+\\beta_1 X_1+\\beta_2 X_2+\\beta_3 X_3\\), \\(\\Delta y=\\beta_1\\Delta X_1+\\beta_2\\Delta X_2+\\beta_3\\Delta X_3\\). With \\(\\beta_1=6\\), \\(\\beta_2=3\\), \\(\\beta_3=4\\), \\(\\Delta X_1=-1\\), \\(\\Delta X_2=-3\\), \\(\\Delta X_3=-1\\), find \\(\\Delta y\\).",
  "On a line, when \\(x\\) increases by \\(3\\), \\(y\\) increases by \\(27\\). Find the slope \\(\\beta_1=\\dfrac{\\Delta y}{\\Delta x}\\). (round to the hundredths)",
  "Percent change is \\(\\%\\Delta x=100\\cdot\\dfrac{x_{\\text{new}}-x_{\\text{old}}}{x_{\\text{old}}}\\). Find it when \\(x\\) goes from \\(53\\) to \\(79\\). (round to the hundredths)",
  "A rate goes from \\(3\\)% to \\(15\\)%. What is the change in percentage POINTS?",
  "Sample variance is \\(S_x^2=\\frac{1}{n-1}\\sum(x_i-\\bar{x})^2\\). Compute it for \\(x=(3, 4, 5)\\). (round to the hundredths)",
  "Sample sd is \\(S_x=\\sqrt{S_x^2}\\). Compute it for \\(x=(9, 2, 2)\\). (round to the hundredths)",
  "Sample covariance is \\(S_{xy}=\\frac{1}{n-1}\\sum(x_i-\\bar{x})(y_i-\\bar{y})\\). Compute it for \\(x=(2, 2, 0)\\) and \\(y=(4, 4, 2)\\). (round to the hundredths)",
  "The SAMPLE variance divides the sum of squared deviations from the mean by:",
  "Which R command computes the SAMPLE variance of a numeric vector x?",
  "Which R command computes the correlation between numeric vectors x and y?",
  "The correlation between two variables is always:",
  "For a discrete random variable \\(X\\), the expected value \\(E[X]\\) equals:",
  "For a discrete random variable \\(X\\), \\(E[X^2]\\) equals:",
  "True or False: in R, sd(x) gives the SAMPLE standard deviation (dividing by \\(n-1\\)).",
  "The sample mean is \\(\\bar{x}=\\frac{1}{n}\\sum x_i\\). Find \\(\\bar{x}\\) for \\(x=(7, 8, 6)\\). (round to the hundredths)",
  "The sample variance is \\(S_x^2=\\frac{1}{n-1}\\sum(x_i-\\bar{x})^2\\). Compute it for \\(x=(8, 6, 7)\\). (round to the hundredths)",
  "The sample standard deviation is \\(S_x=\\sqrt{S_x^2}\\). Compute it for \\(x=(5, 6, 6)\\). (round to the hundredths)",
  "The sample covariance is \\(S_{xy}=\\frac{1}{n-1}\\sum(x_i-\\bar{x})(y_i-\\bar{y})\\). Compute it for \\(x=(2, 4, 1)\\), \\(y=(6, 6, 3)\\). (round to the hundredths)",
  "Sample correlation is \\(\\rho=\\dfrac{S_{xy}}{S_x\\,S_y}\\). With \\(S_{xy}=4\\), \\(S_x=3\\), \\(S_y=2\\), find \\(\\rho\\). (round to the hundredths)",
  "Compute the sample correlation \\(\\rho=\\dfrac{S_{xy}}{S_x S_y}\\) directly from the data \\(x=(3, 4, 7)\\), \\(y=(3, 6, 7)\\). (In R: cor(x, y). Round to the hundredths)",
  "A fair coin gives value \\(9\\) on heads and \\(10\\) on tails (each with probability \\(\\tfrac12\\)). Find \\(E[X]\\). (round to the hundredths)",
  "For the fair coin with values \\(8\\) (heads) and \\(2\\) (tails), find \\(E[X^2]\\). (round to the hundredths)",
  "A random variable \\(X\\) takes the values \\(2\\), \\(1\\), \\(1\\), each with probability \\(\\tfrac13\\). Find \\(E[X]\\). (round to the hundredths)",
  "For \\(X\\) taking values \\(6\\), \\(2\\), \\(5\\), each with probability \\(\\tfrac13\\), find \\(E[X^2]\\). (round to the hundredths)",
  "A random variable \\(X\\) equals \\(2\\) with probability \\(\\frac{5}{10}\\), and equals \\(3\\) with probability \\(\\frac{10-5}{10}\\). Find \\(E[X]\\). (round to the hundredths)",
  "For the same \\(X\\) -- value \\(0\\) with probability \\(\\frac{5}{10}\\), value \\(4\\) with probability \\(\\frac{10-5}{10}\\) -- find \\(E[X^2]\\). (round to the hundredths)",
  "A random variable \\(X\\) takes values \\(6\\), \\(7\\), \\(6\\) with probabilities \\(0.2,\\,0.5,\\,0.3\\). Find \\(E[X]\\). (round to the hundredths)",
  "For \\(X\\) taking values \\(2\\), \\(2\\), \\(7\\) with probabilities \\(0.2,\\,0.5,\\,0.3\\), find \\(E[X^2]\\). (round to the hundredths)",
  "For any constant \\(c\\), the expected value \\(E[c]\\) equals:",
  "If \\(X\\) and \\(Y\\) are independent, then \\(\\mathrm{Cov}(X,Y)\\) equals:",
  "The correlation \\(\\mathrm{Cor}(X,Y)\\) always lies:",
  "The variance of a random variable \\(X\\) equals:",
  "Compared with the covariance, the correlation is:",
  "\\(E[Y \\mid X = x]\\) is best described as:",
  "If \\(X\\) and \\(Y\\) are independent, then \\(\\mathrm{Var}(X+Y)\\) equals:",
  "Expectation is linear: \\(E[aX+b]=a\\,E[X]+b\\). Given \\(E[X]=5\\), \\(a=5\\), and \\(b=4\\), find \\(E[aX+b]\\). (round to the hundredths)",
  "Given \\(E[X]=8\\), \\(E[Y]=3\\), \\(a=2\\), and \\(b=2\\), find \\(E[aX+bY]=a\\,E[X]+b\\,E[Y]\\). (round to the hundredths)",
  "Given \\(E[X]=3\\), \\(E[Y]=4\\), find \\(E[aX+bY-c]=a\\,E[X]+b\\,E[Y]-c\\) with \\(a=4\\), \\(b=5\\), \\(c=7\\). (round to the hundredths)",
  "Given \\(E[X]=4\\) and \\(E[X^2]=83\\), find \\(\\mathrm{Var}(X)=E[X^2]-(E[X])^2\\). (round to the hundredths)",
  "A variance property: \\(\\mathrm{Var}(aX+b)=a^2\\,\\mathrm{Var}(X)\\). Given \\(\\mathrm{Var}(X)=4\\) and \\(a=2\\), find \\(\\mathrm{Var}(aX+b)\\). (round to the hundredths)",
  "The standard deviation is \\(\\mathrm{sd}(X)=\\sqrt{\\mathrm{Var}(X)}\\). Given \\(\\mathrm{Var}(X)=10\\), find \\(\\mathrm{sd}(X)\\). (round to the hundredths)",
  "If \\(X\\) and \\(Y\\) are independent, \\(\\mathrm{Var}(X+Y)=\\mathrm{Var}(X)+\\mathrm{Var}(Y)\\). Given \\(\\mathrm{Var}(X)=6\\) and \\(\\mathrm{Var}(Y)=6\\), find \\(\\mathrm{Var}(X+Y)\\). (round to the hundredths)",
  "Covariance is \\(\\mathrm{Cov}(X,Y)=E[XY]-E[X]\\,E[Y]\\). Given \\(E[XY]=17\\), \\(E[X]=1\\), \\(E[Y]=3\\), find \\(\\mathrm{Cov}(X,Y)\\). (round to the hundredths)",
  "\\(X\\) and \\(Y\\) take the paired values \\((1,2), (0,2), (0,1)\\), each pair equally likely (probability \\(\\tfrac13\\)). Find \\(\\mathrm{Cov}(X,Y)=E[XY]-E[X]\\,E[Y]\\). (round to the hundredths)",
  "A covariance property: \\(\\mathrm{Cov}(a_1 X+b_1,\\; a_2 Y+b_2)=a_1 a_2\\,\\mathrm{Cov}(X,Y)\\). Given \\(\\mathrm{Cov}(X,Y)=-1\\), \\(a_1=3\\), \\(a_2=5\\) (and any constants \\(b_1,b_2\\)), find \\(\\mathrm{Cov}(a_1 X+b_1,\\,a_2 Y+b_2)\\). (round to the hundredths)",
  "Correlation is \\(\\mathrm{Cor}(X,Y)=\\dfrac{\\mathrm{Cov}(X,Y)}{\\mathrm{sd}(X)\\,\\mathrm{sd}(Y)}\\). Given \\(\\mathrm{Cov}(X,Y)=3\\), \\(\\mathrm{sd}(X)=3\\), \\(\\mathrm{sd}(Y)=3\\), find \\(\\mathrm{Cor}(X,Y)\\). (round to the hundredths)",
  "Variance and covariance combine as \\(\\mathrm{Var}(aX+bY)=a^2\\mathrm{Var}(X)+b^2\\mathrm{Var}(Y)+2ab\\,\\mathrm{Cov}(X,Y)\\). Given \\(\\mathrm{Var}(X)=6\\), \\(\\mathrm{Var}(Y)=5\\), \\(\\mathrm{Cov}(X,Y)=0\\), \\(a=3\\), \\(b=3\\), find \\(\\mathrm{Var}(aX+bY)\\). (round to the hundredths)",
  "Among the observations with \\(X=x\\), the \\(Y\\) values are \\(1, 3, 5, 10\\). Find \\(E[Y\\mid X=x]\\) (the subgroup average). (round to the hundredths)",
  "Given \\(X=x\\), \\(Y\\) takes values \\(9, 9, 9\\) with probabilities \\(0.2,\\,0.3,\\,0.5\\). Find \\(E[Y\\mid X=x]\\). (round to the hundredths)",
  "Conditional expectation is also linear: \\(E[aY+b\\mid X=x]=a\\,E[Y\\mid X=x]+b\\). Given \\(E[Y\\mid X=x]=2\\), \\(a=3\\), \\(b=9\\), find \\(E[aY+b\\mid X=x]\\). (round to the hundredths)",
  "In the simple linear regression model \\(Y=\\beta_0+\\beta_1 X+U\\), the DEPENDENT variable is:",
  "In \\(Y=\\beta_0+\\beta_1 X+U\\), the error term \\(U\\) represents:",
  "In \\(Y=\\beta_0+\\beta_1 X+U\\), the slope \\(\\beta_1\\) measures:",
  "The zero conditional mean assumption \\(E[U\\mid X]=0\\) says:",
  "Under the SLR model with \\(E[U\\mid X]=0\\), the conditional mean \\(E[Y\\mid X=x]\\) equals:",
  "The OLS slope estimate \\(\\hat\\beta_1\\) can be written as:",
  "We must ESTIMATE \\(\\beta_0,\\beta_1\\) (rather than compute them exactly) because:",
  "In \\(Y=(\\beta_0+\\beta_1 X)+U\\), the term \\(\\beta_0+\\beta_1 X\\) is:",
  "The OLS slope is \\(\\hat\\beta_1=\\dfrac{\\mathrm{cov}(x,y)}{\\mathrm{var}(x)}\\). Given \\(\\mathrm{cov}(x,y)=4\\) and \\(\\mathrm{var}(x)=7\\), find \\(\\hat\\beta_1\\). (round to the hundredths)",
  "The OLS intercept is \\(\\hat\\beta_0=\\bar y-\\hat\\beta_1\\bar x\\). Given \\(\\bar y=10\\), \\(\\bar x=8\\), and slope \\(\\hat\\beta_1=7/10\\), find \\(\\hat\\beta_0\\). (round to the hundredths)",
  "For the sample \\(x=(5,7,2)\\), \\(y=(12,7,12)\\), find the OLS slope \\(\\hat\\beta_1=\\dfrac{\\sum(x_i-\\bar x)(y_i-\\bar y)}{\\sum(x_i-\\bar x)^2}\\). (round to the hundredths)",
  "For that same sample \\(x=(4,6,6)\\), \\(y=(5,8,2)\\), find the OLS intercept \\(\\hat\\beta_0=\\bar y-\\hat\\beta_1\\bar x\\). (round to the hundredths)",
  "A fitted regression line is \\(\\hat y=\\hat\\beta_0+\\hat\\beta_1 x\\). With \\(\\hat\\beta_0=3\\) and \\(\\hat\\beta_1=4/10\\), find the predicted \\(\\hat y\\) at \\(x=12\\). (round to the hundredths)",
  "For the sample \\(x=(6,8,6)\\), \\(y=(2,0,5)\\), fit the OLS line and predict \\(\\hat y\\) at \\(x=7\\). (round to the hundredths)",
  "The notes' example is \\(E[\\text{colGPA}\\mid\\text{hsGPA}]=\\dfrac{15}{10}+\\dfrac{3}{10}\\cdot\\text{hsGPA}\\). Find the expected colGPA at \\(\\text{hsGPA}=36/10\\). (round to the hundredths)",
  "In \\(\\text{wage}=\\beta_0+\\beta_1\\text{educ}+U\\) the estimated slope is \\(\\hat\\beta_1=6/10\\). Ceteris paribus, if educ rises by \\(2\\) year(s), by how much does predicted wage change? (round to the hundredths)",
  "\\(X\\) and \\(Y\\) have the joint probability distribution below. x y P(X=x, Y=y) 1 6 0.2 5 4 0.3 1 3 0.5 Find \\(E[X]\\). (round to the hundredths)",
  "\\(X\\) and \\(Y\\) have the joint probability distribution below. x y P(X=x, Y=y) 5 5 0.2 6 6 0.3 5 2 0.5 Find \\(\\mathrm{Cov}(X,Y)=E[XY]-E[X]E[Y]\\). (round to the hundredths)",
  "\\(X\\) and \\(Y\\) have the joint probability distribution below. x y P(X=x, Y=y) 3 7 0.2 1 0 0.3 6 0 0.5 The population regression slope is \\(\\beta_1=\\dfrac{\\mathrm{Cov}(X,Y)}{\\mathrm{Var}(X)}\\). Find \\(\\beta_1\\). (round to the hundredths)",
  "Review (sample). For \\(x=(6,2,0)\\), \\(y=(5,6,2)\\), find the SAMPLE covariance \\(S_{xy}=\\frac{1}{n-1}\\sum(x_i-\\bar x)(y_i-\\bar y)\\). (round to the hundredths)",
  "In OLS, the fitted value \\(\\hat Y_i = \\hat\\beta_0 + \\hat\\beta_1 X_i\\) is:",
  "The OLS residual \\(\\hat U_i\\) equals:",
  "A POSITIVE residual \\((\\hat U_i>0)\\) means OLS:",
  "\\(R^2\\) is:",
  "The total sum of squares decomposes as \\(\\mathrm{SST}=\\)",
  "The sum of the OLS residuals \\(\\sum_i\\hat U_i\\) is always:",
  "An \\(R^2\\) close to 0 means:",
  "The point \\((\\bar X, \\bar Y)\\):",
  "For the sample \\(x=(2,2,3)\\), \\(y=(2,2,4)\\), find the OLS slope \\(\\hat\\beta_1=\\dfrac{\\sum(X_i-\\bar X)(Y_i-\\bar Y)}{\\sum(X_i-\\bar X)^2}\\). (round to the hundredths)",
  "For that same sample \\(x=(3,2,3)\\), \\(y=(7,0,10)\\), find the OLS intercept \\(\\hat\\beta_0=\\bar Y-\\hat\\beta_1\\bar X\\). (round to the hundredths)",
  "For the sample \\(x=(5,6,8)\\), \\(y=(0,6,8)\\), fit the OLS line \\(\\hat y=\\hat\\beta_0+\\hat\\beta_1 x\\) and predict \\(\\hat y\\) at \\(x=3\\). (round to the hundredths)",
  "A fitted line is \\(\\hat y=-3+\\dfrac{2}{10}\\,x\\). Find the fitted value \\(\\hat y\\) at \\(x=12\\). (round to the hundredths)",
  "A fitted line is \\(\\hat y=1+\\dfrac{8}{10}\\,x\\). A person has \\(x=12\\) and actual \\(y=19\\). Find the residual \\(\\hat u=y-\\hat y\\). (round to the hundredths)",
  "A fitted slope is \\(\\hat\\beta_1=\\dfrac{7}{10}\\). Using \\(\\Delta\\hat y=\\hat\\beta_1\\,\\Delta x\\), find the predicted change in \\(y\\) when \\(x\\) rises by \\(1\\). (round to the hundredths)",
  "For the fitted line \\(\\hat y=2+\\dfrac{4}{10}\\,x\\) and the three points \\((3,10),(5,14),(9,11)\\), find \\(\\mathrm{SSR}=\\sum(Y_i-\\hat Y_i)^2\\). (round to the hundredths)",
  "A regression has \\(\\mathrm{SST}=241\\) and \\(\\mathrm{SSR}=113\\). Find the explained sum of squares \\(\\mathrm{SSE}\\). (round to the hundredths)",
  "A regression has \\(\\mathrm{SST}=206\\) and \\(\\mathrm{SSR}=70\\). Find \\(R^2\\). (round to the hundredths)",
  "A regression has \\(\\mathrm{SSE}=60\\) and \\(\\mathrm{SST}=315\\). Find \\(R^2\\). (round to the hundredths)",
  "A regression has \\(\\mathrm{SST}=357\\) and \\(\\mathrm{SSR}=176\\). What fraction of the variation in \\(Y\\) is UNEXPLAINED? (round to the hundredths)",
  "A regression has \\(\\mathrm{SST}=358\\) and \\(R^2=\\dfrac{50}{100}\\). Find \\(\\mathrm{SSR}\\). (round to the hundredths)",
  "How many workers are in the wage1 sample? (Hint: nrow(wage1) )",
  "What is the sample mean of hourly wage, wage1$wage ? (Hint: mean() ) (round to the hundredths)",
  "What is the sample standard deviation of years of education, wage1$educ ? (Hint: sd() ) (round to the hundredths)",
  "Run the OLS regression of wage on educ: reg <- lm(wage ~ educ, data = wage1) . Save the slope as b1 <- reg$coefficients[2] . What is the OLS slope \\(\\hat\\beta_1\\)? (R prints the label educ above the number. The label carries over to calculations that use b1 and can be ignored.) (round to the hundredths)",
  "Save the intercept of the regression from Question 4 as b0 <- reg$coefficients[1] . What is the OLS intercept \\(\\hat\\beta_0\\)? (It can be negative.) (round to the hundredths)",
  "Using your saved b0 and b1 from Questions 4 and 5, what is the predicted hourly wage \\(\\widehat{\\text{wage}}=\\hat\\beta_0+\\hat\\beta_1\\cdot\\text{educ}\\) for a worker with \\(\\text{educ}=14\\) years of education? (round to the hundredths)",
  "Using your saved b1 from Question 4, by how much does the predicted hourly wage change when education rises by 2 years? Use \\(\\Delta\\widehat{\\text{wage}}=\\hat\\beta_1\\cdot\\Delta\\text{educ}\\). (round to the hundredths)",
  "What is the sum of squared residuals \\(\\mathrm{SSR}=\\sum_i\\hat u_i^{\\,2}\\) for the regression of wage on educ from Question 4? Save it with SSR <- sum(reg$residuals^2) , then type SSR to see it. (round to the hundredths)",
  "What is \\(R^2\\) for the regression of wage on educ from Question 4? Use \\(R^2=1-\\mathrm{SSR}/\\mathrm{SST}\\), with SSR from Question 8 and SST <- sum((wage1$wage - mean(wage1$wage))^2) . Check your answer with summary(reg)$r.squared . Give it as a decimal, not a percent. (round to the hundredths)",
  "Now use bwght : bwght is a baby's birth weight in ounces, and cigs is the number of cigarettes the mother smoked per day during pregnancy. Run reg2 <- lm(bwght ~ cigs, data = bwght) (a new name, so reg is not overwritten). By how many ounces does predicted birth weight change when the mother smokes 5 more cigarettes per day? (It can be negative.) (round to the hundredths)",
  "The three numbers 2, 4, and 8 add up to what total?",
  "What is the mean (average) of these four numbers: 3, 7, 5, and 9?",
  "A set of 6 numbers adds up to 150. What is their mean (average)?",
  "The sample mean is \\(\\bar{x}=\\frac{1}{n}\\sum_{i=1}^{n}x_i\\). Find \\(\\bar{x}\\) for \\(x=(1, 6, 5)\\).",
  "For \\(y=\\beta_0+\\beta_1 x\\), a change gives \\(\\Delta y=\\beta_1\\,\\Delta x\\). With \\(\\beta_0=14\\), \\(\\beta_1=3\\), and \\(\\Delta x=4\\), find \\(\\Delta y\\).",
  "For \\(y=\\beta_0+\\beta_1 x\\) with \\(\\beta_0=15\\) and \\(\\beta_1=3\\), predict \\(y\\) at \\(x=4\\).",
  "For \\(y=\\beta_0+\\beta_1 X_1+\\beta_2 X_2\\), \\(\\Delta y=\\beta_1\\Delta X_1+\\beta_2\\Delta X_2\\). With \\(\\beta_0=19\\), \\(\\beta_1=3\\), \\(\\beta_2=9\\), \\(\\Delta X_1=1\\), \\(\\Delta X_2=3\\), find \\(\\Delta y\\).",
  "Percent change is \\(\\%\\Delta x=100\\cdot\\dfrac{x_{\\text{new}}-x_{\\text{old}}}{x_{\\text{old}}}\\). Find it when \\(x\\) goes from \\(52\\) to \\(78\\). (round to the hundredths)",
  "Sample variance is \\(S_x^2=\\frac{1}{n-1}\\sum(x_i-\\bar{x})^2\\). Compute it for \\(x=(2, 0, 4)\\). (round to the hundredths)",
  "Sample sd is \\(S_x=\\sqrt{S_x^2}\\). Compute it for \\(x=(7, 2, 1)\\). (round to the hundredths)",
  "Sample covariance is \\(S_{xy}=\\frac{1}{n-1}\\sum(x_i-\\bar{x})(y_i-\\bar{y})\\). Compute it for \\(x=(4, 4, 0)\\) and \\(y=(1, 1, 6)\\). (round to the hundredths)",
  "The sample variance divides the sum of squared deviations from the mean by:",
  "Find the sample variance of \\(x=(7, 7, 6)\\). (round to the hundredths)",
  "Find the sample standard deviation of \\(x=(1, 1, 0)\\). (round to the hundredths)",
  "Find the sample covariance of \\(x=(4, 4, 4)\\) and \\(y=(2, 3, 0)\\). (round to the hundredths)",
  "Find the sample correlation between \\(x=(2, 7, 7)\\) and \\(y=(5, 2, 3)\\). (round to the hundredths)",
  "A fair coin gives value \\(8\\) on heads and \\(7\\) on tails (each with probability \\(\\tfrac12\\)). Find \\(E[X]\\). (round to the hundredths)",
  "A fair coin gives value \\(7\\) (heads) and \\(7\\) (tails), each with probability \\(\\tfrac12\\). Find \\(E[X^2]\\). (round to the hundredths)",
  "\\(X\\) equals \\(4\\) with probability \\(\\frac{9}{10}\\) and \\(3\\) with probability \\(\\frac{10-9}{10}\\). Find \\(E[X]\\). (round to the hundredths)",
  "\\(X\\) takes values \\(8\\), \\(8\\), \\(5\\) with probabilities \\(0.2,\\,0.5,\\,0.3\\). Find \\(E[X^2]\\). (round to the hundredths)",
  "Given \\(E[X]=8\\), \\(E[Y]=1\\), \\(a=5\\), and \\(b=3\\), find \\(E[aX+bY]\\). (round to the hundredths)",
  "Given \\(E[X]=6\\) and \\(E[X^2]=48\\), find \\(\\mathrm{Var}(X)\\). (round to the hundredths)",
  "Given \\(\\mathrm{Var}(X)=2\\) and \\(a=2\\), find \\(\\mathrm{Var}(aX+b)\\) (for any constant \\(b\\)). (round to the hundredths)",
  "Given \\(E[XY]=5\\), \\(E[X]=4\\), and \\(E[Y]=3\\), find \\(\\mathrm{Cov}(X,Y)\\). (round to the hundredths)",
  "\\(X\\) and \\(Y\\) take the paired values \\((1,2), (2,5), (5,5)\\), each pair equally likely (probability \\(\\tfrac13\\)). Find \\(\\mathrm{Cov}(X,Y)\\). (round to the hundredths)",
  "Given \\(\\mathrm{Cov}(X,Y)=4\\), \\(\\mathrm{sd}(X)=5\\), and \\(\\mathrm{sd}(Y)=2\\), find \\(\\mathrm{Cor}(X,Y)\\). (round to the hundredths)",
  "Given \\(\\mathrm{Var}(X)=2\\), \\(\\mathrm{Var}(Y)=4\\), \\(\\mathrm{Cov}(X,Y)=1\\), \\(a=2\\), and \\(b=1\\), find \\(\\mathrm{Var}(aX+bY)\\). (round to the hundredths)",
  "Given \\(X=x\\), \\(Y\\) takes values \\(2, 4, 3\\) with probabilities \\(0.2,\\,0.3,\\,0.5\\). Find \\(E[Y\\mid X=x]\\). (round to the hundredths)",
  "Given \\(\\mathrm{cov}(x,y)=7\\) and \\(\\mathrm{var}(x)=1\\), find the OLS slope \\(\\hat\\beta_1\\). (round to the hundredths)",
  "Given \\(\\bar y=12\\), \\(\\bar x=8\\), and slope \\(\\hat\\beta_1=9/10\\), find the OLS intercept \\(\\hat\\beta_0\\). (round to the hundredths)",
  "For the sample \\(x=(8,7,7)\\), \\(y=(7,10,4)\\), find the OLS slope \\(\\hat\\beta_1\\). (round to the hundredths)",
  "For the sample \\(x=(7,2,6)\\), \\(y=(0,6,2)\\), fit the OLS line and predict \\(\\hat y\\) at \\(x=7\\). (round to the hundredths)",
  "A fitted line is \\(E[\\text{colGPA}\\mid\\text{hsGPA}]=\\dfrac{12}{10}+\\dfrac{5}{10}\\cdot\\text{hsGPA}\\). Find the expected colGPA at \\(\\text{hsGPA}=39/10\\). (round to the hundredths)",
  "In \\(\\text{wage}=\\beta_0+\\beta_1\\text{educ}+U\\) the estimated slope is \\(\\hat\\beta_1=5/10\\). Ceteris paribus, if educ rises by \\(7\\) year(s), by how much does predicted wage change? (round to the hundredths) Note: using our OLS estimates, predicted wage is \\(\\hat{\\text{wage}} = \\hat \\beta_0 + \\hat\\beta_1 \\text{educ}\\). Use your knowledge of linear functions to answer this function.",
  "\\(X\\) and \\(Y\\) have the joint probability distribution below. x y P(X=x, Y=y) 5 8 0.2 0 8 0.3 4 6 0.5 Find \\(E[X]\\). (round to the hundredths)",
  "\\(X\\) and \\(Y\\) have the joint probability distribution below. x y P(X=x, Y=y) 0 4 0.2 0 6 0.3 4 0 0.5 Find \\(\\mathrm{Cov}(X,Y)\\). (round to the hundredths)",
  "A NEGATIVE residual \\((\\hat U_i<0)\\) means OLS:",
  "For the sample \\(x=(6,2,7)\\), \\(y=(0,3,0)\\), find the OLS slope \\(\\hat\\beta_1\\). (round to the hundredths)",
  "For the sample \\(x=(4,3,4)\\), \\(y=(2,1,1)\\), find the OLS intercept \\(\\hat\\beta_0\\). (round to the hundredths)",
  "For the sample \\(x=(2,7,8)\\), \\(y=(11,10,1)\\), fit the OLS line and predict \\(\\hat y\\) at \\(x=4\\). (round to the hundredths)",
  "A fitted line is \\(\\hat y=-1+\\dfrac{4}{10}\\,x\\). Find the fitted value \\(\\hat y\\) at \\(x=9\\). (round to the hundredths)",
  "A fitted line is \\(\\hat y=1+\\dfrac{6}{10}\\,x\\). A person has \\(x=8\\) and actual \\(y=19\\). Find the OLS residual \\(\\hat u\\) for this person. (round to the hundredths)",
  "A fitted slope is \\(\\hat\\beta_1=\\dfrac{6}{10}\\). Find the predicted change in \\(y\\) when \\(x\\) rises by \\(8\\). (round to the hundredths)",
  "For the fitted line \\(\\hat y=-2+\\dfrac{6}{10}\\,x\\) and the three points \\((X_i, Y_i)\\): \\((3,15),(5,9),(10,1)\\), find \\(\\mathrm{SSR}\\). (round to the hundredths)",
  "A regression has \\(\\mathrm{SST}=353\\) and \\(\\mathrm{SSR}=176\\). Find the explained sum of squares \\(\\mathrm{SSE}\\). (round to the hundredths)",
  "In Y = beta0 + beta1X + U, the error term U represents: The residual from the OLS line All factors other than X that affect Y The intercept A mistake in the data",
  "In an OLS regression, observation i has fitted value Y-hati = 12 and residual U-hati = -3. Which is correct? The actual Yi is 15; OLS under-predicted The actual Yi is 9; OLS over-predicted The actual Yi is 12 The actual Yi is -3",
  "Four candidate lines are fit to the same sample. Which one is the OLS line? Line sum u-hat sum |u-hat| sum u-hat^2 A 0.00 3.80 3.30 B 0.00 3.20 2.40 C -0.50 3.30 2.55 D 1.00 3.00 3.00",
  "Across U.S. cities, the number of police officers is positively correlated with the number of crimes. Which statement is best? Police cause crime Correlation alone doesn't show cause: cities with more crime hire more police (and bigger cities have more of both) Police have no effect on crime The correlation must be a data error",
  "Ice-cream sales and drownings both rise in summer, so they're positively correlated. Best explanation? Ice cream causes drowning Drowning causes ice-cream sales A third factor, hot weather, raises both It's a coincidence",
  "A researcher wants mu_Y (mu-Y), the average wage of ALL U.S. workers, and computes Y-bar (Y-bar) from 526 workers. Which is true? Both are fixed numbers mu_Y is fixed; Y-bar is a random variable mu_Y is random; Y-bar is fixed They're always equal",
  "Var(X) = 9. What is Var(X + 5)? What is Var(2X + 5)?",
  "X takes values 0, 1, 2 with probabilities 0.2, 0.5, 0.3. Find E[X], E[X^2] and Var(X).",
  "If X and Y are independent, Var(X + Y) equals: Var(X) + Var(Y) Var(X) + Var(Y) + 2Cov(X, Y), which can't be simplified Var(X)*Var(Y) 0",
  "The SAMPLE variance divides the sum of squared deviations from the mean by: n n - 1 n + 1 the mean",
  "What does mean(wage1$wage[wage1$female == 1]) compute? The average wage of everyone The share of workers who are female The average wage of women only The wage of the first female worker",
  "U.S. residents: which is larger, Var(annual income | age = 10) or Var(annual income | age = 40)? age = 10 age = 40 They're equal Can't tell",
  "log(wage)-hat = 0.58 + 0.083*educ. One more year of education changes predicted wage by about: $0.083 8.3% 0.083% 83%",
  "log(rent)-hat = 2.1 + 0.45*log(income). What does 0.45 mean? A $1 income rise raises rent 0.45% A 1% income rise raises rent about 0.45% A 1% income rise raises rent 45% A 1% income rise raises rent $0.45",
  "test-score-hat = 12 + 8*log(income). What does the 8 mean? A $1 income rise adds 8 points A 1% income rise adds about 0.08 points A 1% income rise adds 8 points A 1% income rise raises scores 8%",
  "sales-hat = 50 + 20*log(advertising). What does the 20 mean?",
  "In which model is the slope read as %change in y approx 100*beta1*change in x? y on x log(y) on x y on log(x) log(y) on log(x)",
  "In a regression of y on x, every value of x is multiplied by 10. Which is correct? The slope is multiplied by 10 The slope is divided by 10; the intercept and R^2 stay the same The intercept is divided by 10 R^2 changes",
  "log(salary)-hat = beta-hat0 + beta-hat1*log(sales), salary in $1000s. Salary is re-measured in dollars. What happens? Only the intercept changes (up by log(1000) approx 6.91) Only the slope changes Both change Neither changes",
  "Same log-log model, but now SALES is re-measured: millions -> thousands (every value x 1000). What happens? Only the intercept changes Only the slope changes Both change Neither changes",
  "The unemployment rate falls from 5% to 4%. Which are correct? (Select all.) It fell 1 percentage point It fell 1 percent It fell 20 percent It fell 25 percent",
  "A model predicts log(wage) = 1.50. What's the predicted wage in dollars?",
  "You draw 1,000 random samples and compute beta-hat1 in each. If OLS is unbiased (SLR.1-4 hold), which is correct? Every beta-hat1 equals beta1 The beta-hat1's differ, but their average is (about) beta1 The beta-hat1's are all bigger than beta1 beta1 changes from sample to sample",
  "Why do we prefer an unbiased estimator with SMALLER Var(beta-hat1)? It's always exactly right Its estimates cluster more tightly around beta1, so any one sample is more likely to be close It has a higher R^2 It makes beta1 bigger",
  "Under SLR.1-5, Var(beta-hat1) = sigma^2/SSTx. Which changes make Var(beta-hat1) LARGER? (Select all.) A larger error variance sigma^2 A smaller sample x values bunched closer together A larger true slope beta1",
  "sd(beta-hat1) = 0.30. The sample becomes 4 times as large (x spread the same). New sd(beta-hat1)? What if it were 9 times as large?",
  "Every worker in the sample has exactly 12 years of education. You regress wage on education. What goes wrong? The slope is biased x doesn't vary, so SSTx = 0 and the slope can't be computed R^2 is 1 Nothing",
  "The spread of food spending around the regression line grows as income grows. Which is correct? OLS is biased Homoskedasticity fails (heteroskedasticity); OLS is still unbiased, but the usual variance formula and se's are wrong MLR.3 fails R^2 must be 0",
  "In wage-hat = beta-hat0 + beta-hat1*educ + beta-hat2*exper, what does beta-hat1 measure? The total effect of educ, including exper's The change in predicted wage from one more year of educ, holding exper fixed The correlation of wage and educ The wage at 0 education",
  "After OLS with an intercept, which are ALWAYS true? (Select all.) sum u-hati = 0 sum xiju-hati = 0 for every x y-bar = beta-hat0 + beta-hat1x-bar1 + ... + beta-hatkx-bark y is uncorrelated with u-hat The errors u are uncorrelated with the x's",
  "In any OLS regression with an intercept, sum xiu-hati (each x times its residual, summed) equals: 0 1 SSR R^2",
  "Which regressions VIOLATE MLR.3 (no perfect collinearity)? (Select all.) wage on exper (years) and expermonths = 12*exper voteA on expendA, expendB and totexpend = expendA + expendB A regression with k = 3 x's estimated on n = 3 observations wage on educ and exper, which have correlation 0.95 log(wage) on educ and educ^2",
  "In vote1, you create totexpend = expendA + expendB and run lm(voteA ~ expendA + expendB + totexpend). What does R do? Gives an error and stops Reports NA for totexpend Gives three normal estimates Drops expendA",
  "Which situation makes MLR.4, E(u | x1, ..., xk) = 0, fail (so the x's are endogenous)? Two x's are correlated 0.8 The error variance differs across x A variable that affects y and is correlated with an included x is left out The sample is small",
  "In wage = beta0 + beta1*educ + U, ability is in U. Ability raises wages and is positively correlated with education. Which assumption fails? MLR.2 (random sampling) MLR.3 (no perfect collinearity) MLR.4 (zero conditional mean) MLR.5 (homoskedasticity)",
  "In yield = beta0 + beta1*fertilizer + U, land quality is in U. Farmers put more fertilizer on better land. Then: E[U | fertilizer] = 0, so OLS is unbiased E[U | fertilizer] != 0, so the OLS slope is biased (upward) Only the intercept is affected R^2 must be low",
  "In test score = beta0 + beta1*class size + U, family income is in U. Richer districts have smaller classes. Which is correct? E[U | class size] = 0 still holds E[U | class size] != 0, so the OLS slope is biased MLR.3 fails Nothing changes; income isn't in the model",
  "Unbiasedness only needs MLR.1-4. Why not add every variable you can find? Extra variables always cause bias Irrelevant or highly correlated extra variables raise the variance (se) of the estimates you care about R^2 falls MLR.2 fails",
  "A regression of house price on square footage has R^2 = 0.62. Which is correct? 62% of houses are priced correctly Square footage explains 62% of the variation in price The slope is 0.62 The correlation is 0.62",
  "The y values aren't all equal, and every observation lies exactly on the OLS line. Then: R^2 = 0 R^2 = 1 and SSR = 0 The slope is 0 SST = 0",
  "You ADD another x to a regression (same data). R^2: Can rise or fall Never falls Always falls Becomes adjusted R^2",
  "An omitted X2 raises Y (beta2 > 0) and is POSITIVELY correlated with the included X1. The simple-regression slope on X1 is: Biased upward Biased downward Unbiased Can't tell",
  "An omitted X2 LOWERS Y (beta2 < 0) and is POSITIVELY correlated with X1. The simple-regression slope on X1 is: Biased upward Biased downward Unbiased Can't tell",
  "An omitted X2 lowers Y (beta2 < 0) and is NEGATIVELY correlated with X1. The slope on X1 is: Biased upward Biased downward Unbiased Can't tell",
  "Test scores on class size, leaving out family income. Income raises scores; richer districts have smaller classes. The class-size slope is most likely: Biased upward Biased downward (more negative than the true effect) Unbiased Can't tell",
  "Crop yield on fertilizer, leaving out land quality. Better land raises yield; farmers use more fertilizer on better land. The fertilizer slope most likely: Overstates the effect (upward bias) Understates it (downward bias) Is unbiased Can't tell",
  "Exam scores on hours of tutoring, leaving out prior ability. Ability raises scores, but students who tutor most tend to have LOWER prior ability. The tutoring slope most likely: Overstates tutoring's effect Understates tutoring's effect (downward bias) Is unbiased Can't tell",
  "You regress Y on X1 alone, leaving out X2. When is there NO omitted-variable bias? (Select all.) beta2 = 0 (X2 doesn't affect Y) X1 and X2 are uncorrelated (delta-tilde1 = 0) X2 is correlated with X1 and affects Y The sample is very large",
  "In wage = beta0 + beta1*educ + U, which omitted factor is MOST likely to bias the educ slope? Shoe size Innate ability The day of the week the survey was taken A random ID number",
  "Birth weight on cigs: the simple slope is -0.51; holding family income fixed it's -0.46. Income raises birth weight (beta-hat2 > 0), and mothers who smoke more have lower incomes (delta-tilde1 < 0). Which reading is correct? The simple regression understates smoking's harm The simple regression overstates smoking's harm (negative bias of about -0.05) There's no bias Income has no effect",
  "colGPA on ACT: the simple slope is 0.0271; adding hsGPA, the ACT slope is 0.0094 and hsGPA's is 0.453. What's delta-tilde1, and what's the direction of the bias?",
  "wage on educ and exper: educ 0.644, exper 0.070. lm(exper ~ educ) gives -1.47. What's the simple educ slope, and what's the bias?",
  "You add x3, which has NO effect on y but is highly correlated with x1. What happens to beta-hat1? It becomes biased It stays unbiased, but its variance rises Its variance falls MLR.3 fails",
  "In se(beta-hatj) = sigma-hat/[SSTj(1 - Rj^2)], what is xj? The dependent variable y The residuals The x whose coefficient's standard error you want Whichever x has the largest coefficient",
  "In wage = beta0 + beta1*educ + beta2*exper + beta3*tenure + U, you want se(beta-hat2) for exper. Which regression gives Rj^2? lm(wage ~ exper) lm(exper ~ wage) lm(exper ~ educ + tenure) lm(wage ~ educ + exper + tenure), its own R^2",
  "sigma-hat = [SSR/(n - k - 1)]. What does sigma-hat estimate? The sd of beta-hatj R^2 sigma, the sd of the error u The sd of y",
  "A regression with k = 2 x's on n = 42 observations has SSR = 2,857. Find sigma-hat (round to hundredths).",
  "n = 62 and xj has sample sd 3.1. Find SSTj.",
  "sigma-hat = 5.1, SSTj = 363, Rj^2 = 0.74. Find se(beta-hatj).",
  "Holding sigma-hat and SSTj fixed, what happens to se(beta-hatj) as Rj^2 -> 1? It approaches sigma-hat It shrinks to 0 It doesn't change It grows without bound (multicollinearity)",
  "reg <- lm(price ~ sqrft + bdrms + lotsize, data = hprice1). hprice1 has 88 rows. df?",
  "Same regression: compute sigma-hat = (SSR/df).",
  "For xj = bdrms: compute SSTj and Rj^2.",
  "Put it together: se(beta-hatj) for bdrms.",
  "summary(reg) shows \"Residual standard error: 59.83 on 84 degrees of freedom.\" What does that match? Nothing sigma-hat (sigma-hat), and 84 = df = n - k - 1 se of bdrms SSTj",
  "y has some missing values (NA) but xj doesn't. You compute SSTj from all rows of xj. What happens? Your hand se can differ from summary(reg), because lm() dropped rows your SSTj used Only R^2 is affected R stops with an error Nothing",
  "n = 88 and k = 3: what's df, and why subtract more than 1?",
  "sigma-hat^2 is unbiased for sigma^2. Is sigma-hat unbiased for sigma? Yes, always No, the square root of an unbiased estimate isn't exactly unbiased Only if n > 30 Only under heteroskedasticity",
  "Under MLR.1-5, OLS is BLUE. What does \"Best\" mean? Highest R^2 Smallest variance among all LINEAR UNBIASED estimators Smallest variance among ALL estimators Unbiased",
  "Which assumptions are the \"Gauss-Markov assumptions\"? Which are needed just for unbiasedness?",
  "sd(b1-hat) = 0.30. The sample size is cut in half. What is the new sd of the slope estimator?",
  "The standard deviation of the error doubles while the sample stays the same. sd(b1-hat) was 0.25. New sd?",
  "How many times larger must the sample be to cut the standard error of b1-hat in half?",
  "Var(b1-hat) = 0.09. The sample becomes 4 times as large with x spread the same way. What is the new variance?",
  "The x values become twice as spread out (S_x doubles). What happens to sd(b1-hat) = 0.40?",
  "R_j^2 rises from 0.5 to 0.8, holding sigma and SST_j fixed. By what factor does se(b_j) change?",
  "Which changes make SST_x smaller? Select all that apply.",
  "Which changes would make SST_x larger, holding everything else fixed? Select all that apply.",
  "Which of the following changes the error variance sigma^2? Select all that apply.",
  "In multiple regression, which changes make se(b_j-hat) larger? Select all that apply.",
  "Which change makes the standard error of the slope smaller? A larger sample, more noise in u, x bunched together, a larger intercept",
  "A researcher draws a random sample and computes the sample mean \\(\\bar Y\\) to estimate the population mean \\(\\mu_Y\\). Which statement is correct? \\(\\mu_Y\\) changes from sample to sample, while \\(\\bar Y\\) is a fixed number. \\(\\bar Y\\) always equals \\(\\mu_Y\\). Both \\(\\bar Y\\) and \\(\\mu_Y\\) are fixed numbers. \\(\\bar Y\\) is a random variable that changes from sample to sample, while \\(\\mu_Y\\) is a fixed number.",
  "A regression gives \\(\\widehat{\\text{price}}=40+15\\log(\\text{sqrft})\\), with price in thousands of dollars. What does the 15 mean? A 1% rise in square footage is associated with a rise of about 0.15 (thousand dollars) in the predicted price. A 1% rise in square footage is associated with a rise of about 15% in the predicted price. One more square foot is associated with a rise of 15 (thousand dollars) in the predicted price. A 1% rise in square footage is associated with a rise of 15 (thousand dollars) in the predicted price.",
  "A regression gives \\(\\widehat{\\log(\\text{salary})}=4.6+0.31\\log(\\text{sales})\\). What does the 0.31 mean? A 1% rise in sales is associated with a rise of about 0.31% in predicted salary. A 1% rise in sales is associated with a rise of 0.31 (thousand dollars) in predicted salary. A 1% rise in sales is associated with a rise of about 31% in predicted salary. A $1 rise in sales is associated with a rise of 0.31 in predicted salary.",
  "Under MLR1-MLR4, OLS is unbiased: \\(E[\\hat\\beta_1]=\\beta_1\\). What does this mean? If we drew many samples and computed \\(\\hat\\beta_1\\) in each, the estimates would average out to \\(\\beta_1\\). Every sample gives exactly \\(\\hat\\beta_1=\\beta_1\\). \\(\\hat\\beta_1\\) is always larger than \\(\\beta_1\\). \\(\\hat\\beta_1\\) has zero variance.",
  "Under MLR1-MLR5, and holding everything else fixed, which changes make \\(\\mathrm{Var}(\\hat\\beta_j)\\) larger ? Select all that apply. Less variation in \\(X_j\\) (a smaller \\(\\mathrm{SST}_j\\)) A larger error variance \\(\\sigma^2\\) A larger sample, with \\(X_j\\) spread the same way (a larger \\(\\mathrm{SST}_j\\)) \\(X_j\\) more strongly related to the other independent variables (\\(R_j^2\\) closer to 1) A larger true coefficient \\(\\beta_j\\)",
  "A regression gives \\(\\widehat{\\text{colGPA}}=1.29+0.0094\\,\\text{ACT}+0.453\\,\\text{hsGPA}\\). What does the 0.453 mean? One more point of high-school GPA is associated with a rise of 45.3% in predicted college GPA. One more point of high-school GPA is associated with a rise of 0.453 in predicted college GPA, holding ACT fixed. One more point of high-school GPA is associated with a rise of 0.453 in predicted college GPA, letting ACT change too. A student with a high-school GPA of 1 is predicted to have a college GPA of 0.453.",
  "Which of these regressions violates MLR3 (no perfect collinearity), so that OLS cannot estimate it? wage on educ and exper, which are negatively (but not perfectly) correlated house price on square footage and the number of bedrooms, which are positively (but not perfectly) correlated savings on food spending, nonfood spending and total spending, where total spending = food + nonfood for everyone house price on square footage alone",
  "In \\(\\text{score}=\\beta_0+\\beta_1\\,\\text{classsize}+U\\), family income is part of the error \\(U\\). Family income raises test scores and is correlated with class size. Which statement is correct? MLR4 fails (\\(E[U\\mid\\text{classsize}]\\neq0\\)), so class size is endogenous. MLR2 fails, because the sample cannot be random. MLR3 fails, because family income and class size are correlated. No assumption fails, because family income is not in the model.",
  "A researcher regresses house price on the number of bedrooms, leaving out square footage. Bigger houses sell for more, and houses with more bedrooms tend to be bigger. The simple-regression slope on bedrooms is most likely: unbiased, because bedrooms and square footage are different variables biased downward biased upward unbiased, because square footage is not in the regression",
  "Under MLR1-MLR5, the Gauss-Markov theorem says the OLS estimators are BLUE. What does \"Best\" mean here? OLS is unbiased. OLS has the highest \\(R^2\\) of any regression. OLS has the smallest variance among all linear unbiased estimators. OLS makes every residual as small as possible.",
  "In \\(\\log(\\text{wage})=\\beta_0+\\beta_1\\,\\text{educ}+\\beta_2\\,\\text{exper}+\\beta_3\\,\\text{tenure}+U\\), you want \\(\\mathrm{se}(\\hat\\beta_3)\\), the standard error of the tenure coefficient. Which regression gives \\(R_j^2\\) in \\(\\mathrm{se}(\\hat\\beta_j)=\\hat\\sigma/\\sqrt{\\mathrm{SST}_j(1-R_j^2)}\\)? The regression of tenure on log(wage): lm(tenure ~ log(wage)) The regression of log(wage) on tenure alone: lm(log(wage) ~ tenure) The regression of log(wage) on educ, exper and tenure (its own \\(R^2\\)) The regression of tenure on educ and exper: lm(tenure ~ educ + exper)",
  "A random variable \\(X\\) takes the values 5, 11 and 17 with probabilities 0.4, 0.3 and 0.3. Find \\(\\mathrm{Var}(X)\\). (round to the hundredths)",
  "Find the sample standard deviation of \\(x=(12,7,16,3,15)\\). (round to the hundredths)",
  "A regression of salary (in thousands of dollars) on return on equity, roe, measured in percent (so 15 means 15%), has slope 19.18. If roe were measured as a decimal instead (so 0.15 means 15%), what would the slope be? (round to the hundredths)",
  "A log-level regression gives \\(\\widehat{\\log(y)}=1.5+0.019\\,x\\). By about what percent does predicted \\(y\\) change when \\(x\\) rises by 3? (Give a percent.) (round to the hundredths)",
  "A log-log regression gives \\(\\widehat{\\log(y)}=4.9+0.32\\log(x)\\). By about what percent does predicted \\(y\\) change when \\(x\\) rises by 4%? (Give a percent.) (round to the hundredths)",
  "A simple regression on \\(n=11\\) observations has \\(\\hat\\sigma=8.9\\), and the sample standard deviation of \\(X\\) is \\(S_X=0.7\\). Find the standard error \\(\\mathrm{se}(\\hat\\beta_1)\\). (round to the hundredths)",
  "Under MLR1-MLR5, a regression has \\(\\mathrm{sd}(\\hat\\beta_1)=3.14\\). If the sample were approximately 6 times as large, with \\(\\mathrm{SST}_1\\) 6 times as large and \\(R_1^2\\) unchanged, what would \\(\\mathrm{sd}(\\hat\\beta_1)\\) be? (round to the hundredths)",
  "A multiple regression gives \\(\\hat y=2+1.5x_1+1.8x_2\\). Find the predicted value \\(\\hat y\\) at \\(x_1=5\\) and \\(x_2=20\\). (round to the hundredths)",
  "A multiple regression gives \\(\\hat y=1+3.4x_1-0.7x_2\\). If \\(x_1\\) rises by 1 and \\(x_2\\) rises by 3, by how much does \\(\\hat y\\) change? (round to the hundredths)",
  "A regression gives \\(\\widehat{\\log(y)}=2.1+0.088\\,x_1-0.005\\,x_2\\). If \\(x_1\\) rises by 2 and \\(x_2\\) rises by 1, by about what percent does predicted \\(y\\) change? (Give a percent; it can be negative.) (round to the hundredths)",
  "A multiple regression gives \\(\\hat y=7.3+1.6x_1-1.7x_2\\). The sample means of the independent variables are \\(\\bar x_1=13.8\\) and \\(\\bar x_2=5.1\\). What is the sample mean \\(\\bar y\\)? (round to the hundredths)",
  "The simple regression of \\(Y\\) on \\(X_1\\) gives \\(\\tilde\\beta_1=1.58\\). The multiple regression of \\(Y\\) on \\(X_1\\) and \\(X_2\\) gives \\(\\hat\\beta_2=0.76\\), and the slope from regressing \\(X_2\\) on \\(X_1\\) is \\(\\tilde\\delta_1=0.53\\). Find the multiple-regression slope \\(\\hat\\beta_1\\). (round to the hundredths)",
  "In the population, \\(\\text{wage}=\\beta_0+\\beta_1\\,\\text{educ}+\\beta_2\\,\\text{ability}+U\\), where ability is an index score, and \\(\\beta_2=9.88\\). You omit ability and regress wage on educ alone. The slope from regressing ability on educ is \\(\\tilde\\delta_1=0.94\\). What is the bias of the simple-regression slope on educ, \\(\\mathrm{Bias}(\\tilde\\beta_1)=E(\\tilde\\beta_1)-\\beta_1\\)? (round to the hundredths)",
  "A multiple regression with \\(K=3\\) independent variables, estimated on \\(n=36\\) observations, has \\(\\mathrm{SSR}=2,685\\). Find the standard error of the regression, \\(\\hat\\sigma\\). (round to the hundredths)",
  "A multiple regression has \\(\\hat\\sigma=18.6\\). For the independent variable \\(X_j\\), \\(\\mathrm{SST}_j=830\\), and regressing \\(X_j\\) on the other independent variables gives \\(R_j^2=0.22\\). Find \\(\\mathrm{se}(\\hat\\beta_j)\\). (round to the hundredths)",
  "Data: hprice1 ( price = house price in thousands of dollars; sqrft = size of the house in square feet). What is the sample mean house price? (round to the hundredths)",
  "Data: wage1 ( wage = average hourly earnings in dollars; female = 1 for women, 0 for men). What is the sample mean hourly wage among women (female = 1)? (round to the hundredths)",
  "Data: hprice1 ( price = house price in thousands of dollars; sqrft = size of the house in square feet). What is the sample standard deviation of sqrft? (round to the hundredths)",
  "Data: ceosal1 ( salary = CEO's 1990 salary in thousands of dollars; sales = firm sales in millions of dollars). Regress log(salary) on log(sales). By about what percent does predicted salary change when sales rise by 7%? (Give a percent, using the approximation from class. Use the unrounded coefficients from R, and round only your final answer to the hundredths.)",
  "Data: gpa1 ( colGPA = college GPA; ACT = ACT score; hsGPA = high-school GPA). Regress colGPA on ACT and hsGPA. What is the predicted college GPA of a student with an ACT score of 25 and a high-school GPA of 2.6? (Use the unrounded coefficients from R, and round only your final answer to the hundredths.)",
  "Data: wage1 ( wage = average hourly earnings in dollars; educ = years of education; exper = years of experience; numdep = number of dependents). Regress log(wage) on educ, exper and numdep. How many degrees of freedom does this regression have?",
  "Data: wage1 ( wage = average hourly earnings in dollars; educ = years of education; exper = years of experience; numdep = number of dependents). Using the same regression of log(wage) on educ, exper and numdep, what is the predicted hourly wage, in dollars, of a worker with educ = 16, exper = 8 and numdep = 2? (Use the unrounded coefficients from R, and round only your final answer to the hundredths.)",
  "Data: wage1 ( wage = average hourly earnings in dollars; educ = years of education; exper = years of experience; numdep = number of dependents). Using the same regression of log(wage) on educ, exper and numdep, by about what percent does predicted wage change when education rises by 4 years and experience rises by 8 years, holding numdep fixed? (Give a percent, using the approximation from class. Use the unrounded coefficients from R, and round only your final answer to the hundredths.)",
  "Data: wage2 ( wage = monthly earnings in dollars; educ = years of education; exper = years of experience; IQ = IQ score). The simple regression of wage on educ leaves out IQ. Run the multiple regression lm(wage ~ educ + IQ, data = wage2) and the regression of the omitted variable on the included one, lm(IQ ~ educ, data = wage2) . Compute \\(\\hat\\beta_2\\cdot\\tilde\\delta_1\\): the IQ coefficient from the multiple regression times the educ slope from the second regression. (round to the hundredths)",
  "Data: wage2 ( wage = monthly earnings in dollars; educ = years of education; exper = years of experience; IQ = IQ score). Run reg <- lm(wage ~ educ + exper + IQ, data = wage2) . Compute the standard error of the regression, \\(\\hat\\sigma=\\sqrt{\\mathrm{SSR}/(n-K-1)}\\). (round to the hundredths)",
  "Data: wage2 ( wage = monthly earnings in dollars; educ = years of education; exper = years of experience; IQ = IQ score). For the same regression reg with \\(X_j\\) = educ, find \\(R_j^2\\), the \\(R^2\\) that enters \\(\\mathrm{se}(\\hat\\beta_j)=\\hat\\sigma/\\sqrt{\\mathrm{SST}_j\\,(1-R_j^2)}\\). (round to the hundredths)",
  "Under MLR1-MLR6, \\((\\hat\\beta_j-\\beta_j)/\\mathrm{sd}(\\hat\\beta_j)\\) has a \\(N(0,1)\\) distribution, but \\((\\hat\\beta_j-\\beta_j)/\\mathrm{se}(\\hat\\beta_j)\\) has a \\(t\\) distribution. Why? \\(\\hat\\beta_j\\) is not normally distributed when we use the standard error. The standard error is always larger than the standard deviation. The standard error replaces the unknown \\(\\sigma\\) with the estimate \\(\\hat\\sigma\\), which varies from sample to sample. The \\(t\\) distribution applies only when the sample is small.",
  "In the Day 22 simulation, we reran the experiment with larger and larger samples. What happened as \\(n\\) grew? The histogram of \\(\\hat\\beta_1\\) spread out, while the histogram of \\(t\\) concentrated around 0. Both histograms, of \\(\\hat\\beta_1\\) and of \\(t=(\\hat\\beta_1-\\beta_1)/\\mathrm{se}(\\hat\\beta_1)\\), shrank toward a single value. Neither histogram changed. The histogram of \\(\\hat\\beta_1\\) concentrated around the true \\(\\beta_1\\), while the histogram of \\(t\\) kept its width and looked more and more like \\(N(0,1)\\).",
  "A multiple regression with \\(K=5\\) independent variables is estimated on \\(n=99\\) observations. How many degrees of freedom does the \\(t\\)-statistic for \\(\\hat\\beta_j\\) have?",
  "An estimate is \\(\\hat\\beta_j=-2.31\\) with \\(\\mathrm{se}(\\hat\\beta_j)=1.09\\). Find the \\(t\\)-statistic for \\(H_0:\\beta_j=0\\). (round to the hundredths)",
  "Data: wage1 ( wage = average hourly earnings in dollars; educ , exper and tenure = years of education, experience, and tenure with the current employer). Run reg <- lm(log(wage) ~ educ + exper + tenure, data = wage1) (Example 4.1). Find the \\(t\\)-statistic for tenure by dividing its estimate by its standard error. (round to the hundredths)",
  "For a test of \\(H_0:\\beta_j=0\\) against \\(H_1:\\beta_j>0\\) at the 5% level with \\(\\mathrm{df}=28\\), find the critical value \\(c\\). (round to the hundredths)",
  "You test \\(H_0:\\beta_j=0\\) against \\(H_1:\\beta_j>0\\) at the 5% level with \\(\\mathrm{df}=25\\), so \\(c=1.71\\). The \\(t\\)-statistic is \\(t=1.52\\). What do you conclude? Reject \\(H_0\\), because \\(t>0\\). Fail to reject \\(H_0\\), because \\(t>0\\). Reject \\(H_0\\), because \\(tc\\). Fail to reject \\(H_0\\), because \\(tc\\).",
  "For a test of \\(H_0:\\beta_j=0\\) against \\(H_1:\\beta_j<0\\) at the 5% level with \\(\\mathrm{df}=32\\), find the critical value \\(c\\). (round to the hundredths)",
  "You test \\(H_0:\\beta_j=0\\) against \\(H_1:\\beta_j<0\\) at the 5% level with \\(\\mathrm{df}=30\\), so \\(c=-1.70\\). Two researchers with different samples get \\(t=-2.10\\) and \\(t=-1.20\\). Which conclusions are correct? Fail to reject \\(H_0\\) in both cases, because a one-sided test rejects only when \\(t\\) is positive. Reject \\(H_0\\) when \\(t=-2.10\\); fail to reject when \\(t=-1.20\\). Reject \\(H_0\\) in both cases, because both \\(t\\)-statistics are negative. Fail to reject \\(H_0\\) when \\(t=-2.10\\); reject when \\(t=-1.20\\).",
  "What does a significance level of \\(\\alpha=0.05\\) mean? 95% of the observations fit the regression line. There is a 5% chance that \\(H_0\\) is true. If \\(H_0\\) is true, there is a 5% chance that the test rejects it. The estimate \\(\\hat\\beta_j\\) is within 5% of \\(\\beta_j\\).",
  "Data: ceosal1 ( salary = CEO salary in thousands of dollars; sales = firm sales in millions of dollars; roe = return on equity, in percent). Run reg <- lm(log(salary) ~ log(sales) + roe, data = ceosal1) . You want to test \\(H_0:\\beta_{\\mathrm{roe}}=0\\) against \\(H_1:\\beta_{\\mathrm{roe}}>0\\). Find the \\(t\\)-statistic for roe. (round to the hundredths)",
  "Data: ceosal1 ( salary = CEO salary in thousands of dollars; sales = firm sales in millions of dollars; roe = return on equity, in percent). For the test in problem 11, find the critical value \\(c\\) at the 5% level, using \\(\\mathrm{df}=n-K-1\\). (round to the hundredths)",
  "Data: ceosal1 ( salary = CEO salary in thousands of dollars; sales = firm sales in millions of dollars; roe = return on equity, in percent). Using problems 11 and 12, what do you conclude at the 5% level? Reject \\(H_0\\), because \\(t>c\\): a higher roe is associated with a higher salary, holding sales fixed. Reject \\(H_0\\), because the roe coefficient is positive. Fail to reject \\(H_0\\), because \\(t>c\\). Fail to reject \\(H_0\\), because the roe coefficient (about 0.018) is close to 0.",
  "Data: bwght ( bwght = birth weight in ounces; cigs = cigarettes the mother smoked per day while pregnant; faminc = family income in thousands of dollars). Run reg <- lm(bwght ~ cigs + faminc, data = bwght) . You want to test \\(H_0:\\beta_{\\mathrm{cigs}}=0\\) against \\(H_1:\\beta_{\\mathrm{cigs}}<0\\) at the 1% level. Find the \\(t\\)-statistic for cigs. (round to the hundredths)",
  "Data: bwght ( bwght = birth weight in ounces; cigs = cigarettes the mother smoked per day while pregnant; faminc = family income in thousands of dollars). For the test in problem 14, find the critical value \\(c\\) at the 1% level, using \\(\\mathrm{df}=n-K-1\\). (round to the hundredths)",
  "Data: bwght ( bwght = birth weight in ounces; cigs = cigarettes the mother smoked per day while pregnant; faminc = family income in thousands of dollars). Using problems 14 and 15, what do you conclude at the 1% level? Fail to reject \\(H_0\\), because \\(tc\\). Fail to reject \\(H_0\\), because a one-sided test rejects only when \\(t\\) is positive. Reject \\(H_0\\), because \\(tc\\): more cigarettes per day are associated with a lower birth weight, holding family income fixed. Fail to reject \\(H_0\\), because the cigs coefficient (about \\(-0.46\\) ounces per cigarette) is small.",
  "A regression of the number of hours a student studies per week on the student's financial-aid share, measured in percent (so 40 means 40%), has slope \\(0.049\\). If the aid share were measured as a decimal instead (so 0.40 means 40%), what would the slope be? (round to the hundredths)",
  "Under MLR1-MLR5, a regression has \\(\\mathrm{sd}(\\hat\\beta_1)=0.74\\). If the sample were approximately \\(4\\) times as large, with \\(\\mathrm{SST}_1\\) \\(4\\) times as large and \\(R_1^2\\) unchanged, what would \\(\\mathrm{sd}(\\hat\\beta_1)\\) be? (round to the hundredths)",
  "Data: wage1 ( wage = average hourly earnings in dollars; educ , exper and tenure = years of education, experience, and tenure with the current employer). For reg <- lm(log(wage) ~ educ + exper + tenure, data = wage1) with \\(X_j\\) = tenure, find \\(R_j^2\\), the \\(R^2\\) that enters \\(\\mathrm{se}(\\hat\\beta_j)=\\hat\\sigma/\\sqrt{\\mathrm{SST}_j(1-R_j^2)}\\). (round to the hundredths)",
  "Data: hprice1 ( price = house price in thousands of dollars; sqrft = size of the house in square feet; bdrms = number of bedrooms). Run reg <- lm(log(price) ~ log(sqrft) + bdrms, data = hprice1) . What is the predicted price of a 2,000-square-foot house with 3 bedrooms (in thousands of dollars)? (round to the hundredths)",
  "In the population, \\(\\mathrm{score}=\\beta_0+\\beta_1\\,\\mathrm{hours}+\\beta_2\\,\\mathrm{job}+U\\), where hours is weekly study hours, job is weekly hours at a paid job, and \\(\\beta_2=-2.4\\). You omit job and regress score on hours alone. The slope from regressing job on hours is \\(\\tilde\\delta_1=-0.24\\). What is \\(\\mathrm{Bias}(\\tilde\\beta_1)\\)? (round to the hundredths)",
  "In \\(\\mathrm{score}=\\beta_0+\\beta_1\\,\\mathrm{hours}+U\\), ability is part of \\(U\\). More able students study more hours (a positive but not perfect correlation). Which statement is correct? MLR3 fails, because ability and hours are correlated. No assumption fails, because ability is not in the model. MLR3 and MLR4 both hold, because the correlation is not perfect. MLR4 fails, because ability is in \\(U\\) and moves with hours, so \\(E[U\\mid\\mathrm{hours}]\\neq0\\).",
  "Using data on manufacturing firms, you regress the scrap rate (the share of products thrown away) on hours of job training per employee, plus controls. You want to know whether training reduces the scrap rate, ceteris paribus. Which alternative hypothesis fits, with \\(\\beta_1\\) the training coefficient? \\(H_1:\\beta_1=0\\) \\(H_1:\\beta_1>0\\) \\(H_1:\\beta_10\\) \\(H_1:\\beta_1\\neq0\\)",
  "You regress a school's average test score on its student-teacher ratio, plus controls. You want to know whether the ratio has any ceteris paribus effect on test scores, in either direction. Which alternative hypothesis fits, with \\(\\beta_1\\) the ratio's coefficient? \\(H_1:\\beta_1\\neq0\\) \\(H_1:\\beta_10\\) \\(H_1:\\beta_1>0\\) \\(H_1:\\beta_1=0\\)",
  "Which R command gives the critical value \\(c\\) for testing \\(H_0:\\beta_j=0\\) against \\(H_1:\\beta_j\\neq0\\) at the 5% level? qt(0.90, df = df) qt(0.95, df = df) qt(0.05, df = df) qt(0.975, df = df)",
  "With \\(\\mathrm{df}=40\\) and \\(\\alpha=0.05\\), the critical value is \\(c=1.68\\) against \\(H_1:\\beta_j>0\\) but \\(c=2.02\\) against \\(H_1:\\beta_j\\neq0\\). Why is the two-sided \\(c\\) larger? A two-sided test uses the normal distribution, because it looks at both tails of the estimate. A two-sided test has fewer degrees of freedom, because it estimates the effect in both directions. A two-sided test checks two hypotheses at once, so it needs twice as much evidence and its \\(c\\) is doubled. A two-sided test splits \\(\\alpha\\) between the tails, 2.5% in each, so \\(c\\) must cut off only 2.5% on the right, which is farther out.",
  "For a test of \\(H_0:\\beta_j=0\\) against \\(H_1:\\beta_j\\neq0\\) at the 5% level with \\(\\mathrm{df}=22\\), find the critical value \\(c\\) (the positive one). (round to the hundredths)",
  "For a test of \\(H_0:\\beta_j=0\\) against \\(H_1:\\beta_j\\neq0\\) at the 1% level with \\(\\mathrm{df}=18\\), find the critical value \\(c\\) (the positive one). (round to the hundredths)",
  "An estimate is \\(\\hat\\beta_j=0.19\\) with \\(\\mathrm{se}(\\hat\\beta_j)=0.57\\). Find the \\(t\\)-statistic for testing \\(H_0:\\beta_j=-1\\). (round to the hundredths)",
  "With \\(\\mathrm{df}=60\\) and \\(\\alpha=0.05\\), the critical value is \\(c=-1.67\\) against \\(H_1:\\beta_j<0\\) and \\(c=2.00\\) against \\(H_1:\\beta_j\\neq0\\). The \\(t\\)-statistic for \\(H_0:\\beta_j=0\\) is \\(t=-1.80\\). What do you conclude? Reject \\(H_0\\) against both alternatives. Fail to reject \\(H_0\\) against both alternatives. Reject \\(H_0\\) against \\(H_1:\\beta_j0\\), but fail to reject against \\(H_1:\\beta_j\\neq0\\). Fail to reject \\(H_0\\) against \\(H_1:\\beta_j0\\), but reject against \\(H_1:\\beta_j\\neq0\\).",
  "With \\(\\mathrm{df}=40\\) and \\(\\alpha=0.05\\), the critical value is \\(c=1.68\\) against \\(H_1:\\beta_j>0\\) and \\(c=2.02\\) against \\(H_1:\\beta_j\\neq0\\). The \\(t\\)-statistic for \\(H_0:\\beta_j=0\\) is \\(t=-2.50\\). What do you conclude? Fail to reject \\(H_0\\) against both alternatives, because \\(t\\) is negative. Fail to reject \\(H_0\\) against \\(H_1:\\beta_j>0\\), but reject against \\(H_1:\\beta_j\\neq0\\). Reject \\(H_0\\) against both alternatives, because \\(|t|\\) is large. Reject \\(H_0\\) against \\(H_1:\\beta_j>0\\), but fail to reject against \\(H_1:\\beta_j\\neq0\\).",
  "With \\(\\mathrm{df}=100\\), the two-sided critical values are \\(c=1.98\\) at the 5% level and \\(c=2.63\\) at the 1% level. The \\(t\\)-statistic for \\(H_0:\\beta_j=0\\) against \\(H_1:\\beta_j\\neq0\\) is \\(t=2.30\\). Which statement is correct? \\(\\beta_j\\) is not statistically significant at either level. \\(\\beta_j\\) is statistically significant at the 5% level but not at the 1% level. \\(\\beta_j\\) is statistically significant at the 1% level but not at the 5% level. \\(\\beta_j\\) is statistically significant at both levels.",
  "In some regression, you reject \\(H_0:\\beta_j=0\\) in favor of \\(H_1:\\beta_j>0\\) at the 1% level. Using the same \\(t\\)-statistic and df, what happens at the 5% level? You cannot tell without the \\(t\\)-statistic. You fail to reject: a test can reject at only one level. You fail to reject: the 5% critical value is larger. You also reject: the 5% critical value is smaller, so \\(t>c_{1\\%}\\) implies \\(t>c_{5\\%}\\).",
  "A classmate tests \\(H_0:\\beta_j=1\\) against \\(H_1:\\beta_j\\neq1\\) by comparing the absolute value of the \\(\\texttt{t value}\\) column of summary(reg)$coefficients with \\(c\\). What is wrong? They should compare with \\(\\texttt{qt(1 - alpha, df)}\\), because a null other than 0 makes the test one-sided. They should subtract 1 from the \\(\\texttt{t value}\\), because the null value is 1. The \\(\\texttt{t value}\\) column is \\(\\hat\\beta_j/\\mathrm{se}(\\hat\\beta_j)\\), which tests \\(\\beta_j=0\\). For \\(\\beta_j=1\\), they need \\(t=(\\hat\\beta_j-1)/\\mathrm{se}(\\hat\\beta_j)\\). Nothing: the \\(\\texttt{t value}\\) column already uses the estimate and the standard error, which is all a \\(t\\)-statistic needs.",
  "At the 5% level, you fail to reject \\(H_0:\\beta_j=0\\) against \\(H_1:\\beta_j\\neq0\\). What does this mean? The data do not give strong enough evidence, at the 5% level, that \\(\\beta_j\\neq0\\). \\(\\beta_j\\) could still be different from 0. The estimate \\(\\hat\\beta_j\\) equals 0. The data prove that \\(\\beta_j=0\\). There is a 95% chance that \\(\\beta_j=0\\).",
  "Data: sleep75 ( sleep = minutes of sleep at night per week; totwrk = minutes worked per week; educ = years of education; age = age in years). Run reg <- lm(sleep ~ totwrk + educ + age, data = sleep75) . You want to test whether more education reduces sleep, holding work and age fixed: \\(H_0:\\beta_{\\mathrm{educ}}=0\\) against \\(H_1:\\beta_{\\mathrm{educ}}<0\\). Find the \\(t\\)-statistic for educ. (round to the hundredths)",
  "Data: sleep75 ( sleep = minutes of sleep at night per week; totwrk = minutes worked per week; educ = years of education; age = age in years). For the test in problem 14, find the critical value \\(c\\) at the 5% level. (round to the hundredths)",
  "Data: sleep75 ( sleep = minutes of sleep at night per week; totwrk = minutes worked per week; educ = years of education; age = age in years). Use problems 14 and 15. The two-sided 5% critical value is qt(0.975, df = reg$df.residual) \\(=1.96\\). What do you conclude at the 5% level? Reject \\(H_0\\) in favor of \\(H_1:\\beta_{\\mathrm{educ}}0\\), but fail to reject against \\(H_1:\\beta_{\\mathrm{educ}}\\neq0\\). Fail to reject \\(H_0\\) against both, because the educ coefficient (about \\(-11\\) minutes per week) is small. Fail to reject \\(H_0\\) against \\(H_1:\\beta_{\\mathrm{educ}}0\\), but reject against \\(H_1:\\beta_{\\mathrm{educ}}\\neq0\\). Reject \\(H_0\\) against both \\(H_1:\\beta_{\\mathrm{educ}}0\\) and \\(H_1:\\beta_{\\mathrm{educ}}\\neq0\\).",
  "Data: discrim (each observation is a fast-food restaurant; psoda = price of a medium soda, in dollars; prpblck = proportion of the zip code's population that is Black; income = median family income in the zip code, in dollars; prppov = proportion of the zip code's population in poverty). Run reg <- lm(log(psoda) ~ prpblck + log(income) + prppov, data = discrim) . Find the \\(t\\)-statistic for \\(H_0:\\beta_{\\mathrm{prpblck}}=0\\). (round to the hundredths)",
  "Data: discrim (each observation is a fast-food restaurant; psoda = price of a medium soda, in dollars; prpblck = proportion of the zip code's population that is Black; income = median family income in the zip code, in dollars; prppov = proportion of the zip code's population in poverty). For \\(H_0:\\beta_{\\mathrm{prpblck}}=0\\) against \\(H_1:\\beta_{\\mathrm{prpblck}}\\neq0\\), find the critical value \\(c\\) at the 1% level. (round to the hundredths)",
  "Data: discrim (each observation is a fast-food restaurant; psoda = price of a medium soda, in dollars; prpblck = proportion of the zip code's population that is Black; income = median family income in the zip code, in dollars; prppov = proportion of the zip code's population in poverty). Use problems 17 and 18. The two-sided 5% critical value is \\(c=1.97\\). Which statement is correct? prpblck is not statistically significant at either level, because its coefficient (about 0.07) is small. prpblck is statistically significant at both the 5% and the 1% level. prpblck is statistically significant at the 1% level but not at the 5% level. prpblck is statistically significant at the 5% level but not at the 1% level.",
  "Data: hprice1 ( price = house price in thousands of dollars; assess = the house's assessed value for property tax, in thousands of dollars). Run reg <- lm(log(price) ~ log(assess), data = hprice1) . If assessments are proportional to prices, a 1% higher assessed value goes with a 1% higher price, so \\(\\beta_1=1\\). Find the \\(t\\)-statistic for \\(H_0:\\beta_1=1\\). (round to the hundredths)",
  "Data: hprice1 ( price = house price in thousands of dollars; assess = the house's assessed value for property tax, in thousands of dollars). Use problem 20 to test \\(H_0:\\beta_1=1\\) against \\(H_1:\\beta_1\\neq1\\) at the 5% level, with \\(c=1.99\\). What do you conclude? Fail to reject \\(H_0\\), because \\(|t|1.99\\): the data are consistent with assessments proportional to prices. Fail to reject \\(H_0\\), because the estimate is positive. Reject \\(H_0\\), because the \\(\\texttt{t value}\\) in R's table (16.76) is larger than 1.99. Reject \\(H_0\\), because the estimate (about 1.013) is not exactly 1.",
  "Which of the following best describes the OLS criterion for fitting a line to a set of data? Minimize the sum of the differences between the actual values of Y and fitted values of Y. Minimize the ratio of actual values of Y to the fitted values of Y. Minimize the sum of the absolute value of the differences between the actual values of Y and fitted values of Y. Minimize the sum of the squared differences between the actual values of Y and fitted values of Y",
  "Which of the following is the correct interpretation of a slope coefficient in a simple linear regression? The slope coefficient shows the average (expected) value of Y when X is at its maximum. The slope coefficient shows the average (expected) change in Y for a one-unit change in X. The slope coefficient shows the average (expected) change in X for a one-unit change in Y. The slope coefficient shows the average (expected) value of Y when X is zero.",
  "Suppose the correlation coefficient between X and Y is -0.90. What does this imply about the relationship between X and Y? There is a strong inverse relationship between X and Y. Higher than average values of X are strongly associated with higher than average values of Y. An increase in X will cause Y to decrease by 90%. If X increases by one unit, Y will decrease by 0.90.",
  "Using a random sample of 1,000 households, you estimate a linear regression model where the dependent variable is consumption spending and the independent variables are income and marital status. The p-value on the income variable is 0.001 and the p-value on the marital status variable is 0.025. Which of the following are correct? Select all that apply. Neither independent variable is statistically significant. Income is statistically significant at the 5% level and marital status is significant at the 1% level. Income is statistically significant at the 10% level and marital status is significant at the 25% level. Income is statistically significant at the 1% level and marital status is significant at the 5% level.",
  "Which of the following is the best description of heteroskedasticity? Heteroskedasticity occurs when relevant (significant) independent variables have been excluded from a regression model. Heteroskedasticity occurs when 2 or more independent variables are (linearly) related to one another. Heteroskedasticity occurs when the variance of the error term (U_i) is not constant. Heteroskedasticity occurs when the model residuals (error terms, U_i) are not independent."))
