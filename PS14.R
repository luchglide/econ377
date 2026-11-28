# ECN 377 PS14 — plug-and-play. Change INPUTS at the top of each block, re-run that block.
# install.packages("wooldridge")   # once
# Round to the hundredths (keep trailing zeros: 1.70 not 1.7). Keep unrounded coefficients until the last step.
#
# PS14 covers one-sided and two-sided t-tests and H0: beta_j = a_j (Days 23-25). No quiz; practice for the final.
# Calculation items first (each block has its own inputs at the top), then the concept / conclusion items.
#
# WALKTHROUGH (the same 4 steps every time)
#   1. Write H0 and H1. "reduces" -> H1: beta < 0.  "increases" -> H1: beta > 0.  "any effect" -> H1: beta != 0.
#   2. t = (bhat - a) / se, where a is the number in H0. R's "t value" column only does a = 0.
#   3. c: right tail qt(1 - alpha, df); left tail qt(alpha, df); two-sided qt(1 - alpha/2, df).
#      df = reg$df.residual (so missing values are handled), or n - K - 1.
#   4. Reject: right tail t > c; left tail t < c; two-sided |t| > c. Otherwise fail to reject.

library(wooldridge)
fmt <- function(x) format(round(x, 2), nsmall = 2, trim = TRUE)

######## CALCULATION ITEMS FIRST (#5, #6, #7, #14, #15, #17, #18, #20) ########

## ---- Q5: two-sided critical value, 5% level ----
alpha <- 0.05   # SET
df    <- 22     # SET (the quiz randomizes this between 10 and 40)
c5 <- qt(1 - alpha / 2, df = df)         # qt(0.975, df); do not use 1.96
cat("Q5 c =", fmt(c5), "\n")             # 2.07

## ---- Q6: two-sided critical value, 1% level ----
alpha <- 0.01   # SET
df    <- 18     # SET
c6 <- qt(1 - alpha / 2, df = df)         # alpha/2 = 0.005 in each tail
cat("Q6 c =", fmt(c6), "\n")             # 2.88

## ---- Q7: t-statistic for H0: beta_j = a ----
bhat <- 0.19    # SET  the estimate (the quiz variable "b")
a    <- -1      # SET  the value in H0
se   <- 0.57    # SET
t7 <- (bhat - a) / se                    # minus a negative = plus
cat("Q7 t =", fmt(t7), "\n")             # 2.09

## ---- Q14: sleep75, t-statistic for educ (H1: beta_educ < 0) ----
data(sleep75)
reg14 <- lm(sleep ~ totwrk + educ + age, data = sleep75)
s14 <- summary(reg14)$coefficients       # educ is row 3, "t value" is column 3
t14 <- s14["educ", 3]                    # same as s14[3, 1] / s14[3, 2]
cat("Q14 t =", fmt(t14), "\n")           # -1.89

## ---- Q15: left-tail critical value at 5% for the Q14 test ----
alpha <- 0.05   # SET
c15 <- qt(alpha, df = reg14$df.residual) # left tail, negative
cat("Q15 c =", fmt(c15), "  df =", reg14$df.residual, "\n")   # -1.65

## ---- Q17: discrim, t-statistic for prpblck ----
data(discrim)
reg17 <- lm(log(psoda) ~ prpblck + log(income) + prppov, data = discrim)
s17 <- summary(reg17)$coefficients       # prpblck is row 2
t17 <- s17["prpblck", 3]
cat("Q17 t =", fmt(t17), "\n")           # 2.37

## ---- Q18: two-sided critical value at 1% for the Q17 test ----
alpha <- 0.01   # SET
c18 <- qt(1 - alpha / 2, df = reg17$df.residual)   # df is not nrow(discrim): missing values dropped
cat("Q18 c =", fmt(c18), "  df =", reg17$df.residual, "\n")   # 2.59

## ---- Q20: hprice1, t-statistic for H0: beta_1 = 1 ----
a20 <- 1        # SET  the value in H0
data(hprice1)
reg20 <- lm(log(price) ~ log(assess), data = hprice1)
s20 <- summary(reg20)$coefficients
b20  <- s20["log(assess)", 1]            # keep every decimal until the end
se20 <- s20["log(assess)", 2]
t20 <- (b20 - a20) / se20
cat("Q20 bhat =", b20, " se =", se20, " t =", fmt(t20), "\n")  # 0.22, not 16.76 (that tests beta = 0)

######## CONCLUSION ITEMS THAT USE THOSE NUMBERS (#8, #9, #10, #16, #19, #21) ########

## ---- Q8: df = 60, c_left = -1.67, c_two = 2.00, t = -1.80 ----
t <- -1.80; c_left <- -1.67; c_two <- 2.00   # SET
cat("Q8: one-sided (H1: beta<0):", if (t < c_left) "reject" else "fail to reject",
    "| two-sided:", if (abs(t) > c_two) "reject" else "fail to reject", "\n")
# Reject against H1: beta<0 (t < c), fail to reject against beta != 0 (|t| < 2.00).

## ---- Q9: c_right = 1.68, c_two = 2.02, t = -2.50 ----
t <- -2.50; c_right <- 1.68; c_two <- 2.02   # SET
cat("Q9: one-sided (H1: beta>0):", if (t > c_right) "reject" else "fail to reject",
    "| two-sided:", if (abs(t) > c_two) "reject" else "fail to reject", "\n")
# Fail to reject against beta>0 (negative t), reject against beta != 0.

## ---- Q10: two-sided, t = 2.30; c = 1.98 (5%) and 2.63 (1%) ----
t <- 2.30; c5pct <- 1.98; c1pct <- 2.63      # SET
cat("Q10: 5%:", abs(t) > c5pct, " 1%:", abs(t) > c1pct, "\n")
# Significant at 5% but not at 1%.

## ---- Q16: sleep75, use Q14 t and the two-sided 5% c ----
c16_two <- qt(0.975, df = reg14$df.residual)
cat("Q16: t =", fmt(t14), " one-sided c =", fmt(c15), " two-sided c =", fmt(c16_two), "\n")
cat("Q16: H1 beta<0:", if (t14 < c15) "reject" else "fail to reject",
    "| H1 beta!=0:", if (abs(t14) > c16_two) "reject" else "fail to reject", "\n")
# Reject against H1: beta_educ < 0 (t = -1.89 < c = -1.65) but fail to reject against beta_educ != 0
# (|t| = 1.89 < 1.96). The same t can reject one-sided and not two-sided.

## ---- Q19: discrim, use Q17 t, c = 1.97 (5%) and Q18 c (1%) ----
c5pct <- 1.97   # SET
cat("Q19: |t| =", fmt(abs(t17)), " 5%:", abs(t17) > c5pct, " 1%:", abs(t17) > c18, "\n")
# |t| = 2.37 beats 1.97 (5%) but not 2.59 (1%): significant at 5% but not at 1%.

## ---- Q21: hprice1, H0: beta_1 = 1 vs beta_1 != 1 at 5%, c = 1.99 ----
c21 <- 1.99     # SET
cat("Q21: |t| =", fmt(abs(t20)), " reject?", abs(t20) > c21, "\n")
# |t| < c, so fail to reject: consistent with assessments proportional to prices.

######## CONCEPT ITEMS (#1, #2, #3, #4, #11, #12, #13) ########

cat("Q1 : H1: beta_1 < 0   (training REDUCES scrap)\n")
cat("Q2 : H1: beta_1 != 0  (any effect, either direction)\n")
cat("Q3 : qt(0.975, df = df)   (two-sided 5%: alpha/2 = 2.5% in each tail)\n")
cat("Q4 : A two-sided test splits alpha between the tails, 2.5% in each, so c must cut off only 2.5% on the right, which is farther out.\n")
cat("Q11: You also reject: the 5% critical value is smaller, so t > c(1%) implies t > c(5%).\n")
cat("Q12: The t value column is bhat/se, which tests beta_j = 0. For beta_j = 1 they need t = (bhat - 1)/se.\n")
cat("Q13: The data do not give strong enough evidence, at the 5% level, that beta_j != 0. beta_j could still be different from 0.\n")
