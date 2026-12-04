#!/usr/bin/env python3
"""Real Canvas questions -> final.R blocks -> compare with the graded answer.

Each case types the numbers from one real question (Exam I, Exam II, PS8-PS14, Quizzes 7-10) into the
block ASK() sends it to and checks the printed line against the answer Canvas marked correct. For
questions answered wrong at the time, the expected value is computed independently in Python.
Usage: python3 tests/real_questions_test.py final.R
"""
import os, re, sys, math
import numpy as np, pandas as pd
sys.argv = [sys.argv[0], sys.argv[1] if len(sys.argv) > 1 else "final.R", "0"]
_src = open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "blind_test.py")).read().split("# ---------------- generators ----------------")[0]
exec(_src)   # SCRIPT, block_code, run_blocks, grab, ols, data, col, tppf

def c(v): return "c(%s)" % ", ".join(str(x) for x in v)
def q(s): return '"%s"' % s
def olsfit(d, y, xs):
    D = data(d); F = pd.DataFrame({k: col(D, k) for k in [y] + xs}).replace([np.inf, -np.inf], np.nan).dropna()
    return ols(F[y].values, F[xs].values) + (F,)
S2 = dict(s2_sigma="NA", s2_sigma2="NA", s2_SSR="NA", s2_n="NA", s2_k=1, s2_SSTx="NA", s2_x="NULL", s2_SX="NA", s2_SX2="NA", s2_Rj2=0)
S8 = dict(s8_sum="NA", s8_n="NA", s8_vals="NA", s8_counts="NA", s8_dy="NA", s8_dx="NA", s8_b0="NA", s8_b1="NA", s8_x="NA", s8_y="NA")
CASES = [
 # ----- Exam I -----
 ("Exam I #13 mean of 49 and 18 fives", "S8", {**S8, "s8_vals": c([49, 5]), "s8_counts": c([1, 18])}, "mean of 49, 5", (49 + 18 * 5) / 19),
 ("Exam I #14 change", "S7", dict(s7_b0=4, s7_b=c([2.9, -0.6]), s7_at=c([1, 2]), s7_dx=c([1, -3]), s7_xbar=c([5, 2])), "CHANGE when", 4.7),
 ("Exam I #15 5.6% -> 6.6%", "S4", dict(s4_old=5.6, s4_new=6.6), "PERCENT change", 17.86),
 ("Exam I #16 sd of (5,5,2,12)", "S6", dict(s6_x=c([5, 5, 2, 12]), s6_y="NA"), "sd of x", 4.24),
 ("Exam I #17 correlation", "S8", {**S8, "s8_cxy": 11, "s8_sx": 3, "s8_vy": 64}, "correlation = cov", 11 / (3 * 8)),
 ("Exam I #18 sd(3X - 2)", "S5", dict(s5_EX=3, s5_EX2=27, s5_VarX="NA", s5_a=3, s5_b=-2), r"sd\(3X - 2\)", 3 * math.sqrt(27 - 9)),
 ("Exam I #19 E[3Y + 4]", "S5", dict(s5_v=c([6, 14, 34]), s5_pv=c([.5, .3, .2]), s5_A=3, s5_B=4), r"E\[3Y \+ 4\]", 3 * (3 + 4.2 + 6.8) + 4),
 ("Exam I #20 Var(2X - 2Y)", "S5", dict(s5_vx=8, s5_vy=6, s5_cov=-2.9, s5_c1=2, s5_c2=-2), r"Var\(2X - 2Y\)", 4 * 8 + 4 * 6 - 8 * -2.9),
 ("Exam I #21 table Cor", "S5", dict(s5_x=c([1, 4, 5, 6]), s5_y=c([4, 7, 4, 2]), s5_p=c([.1, .4, .3, .2])), r"table Cor\(X,Y\)", None),
 ("Exam I #22 OLS slope", "S6", dict(s6_x=c([1, 2, 4, 9, 10]), s6_y=c([1, 1, 10, 5, 9])), "slope b1", 0.64),
 ("Exam I #23 residual obs 3", "S6", dict(s6_x=c([4, 6, 7, 8, 10]), s6_y=c([4, 6, 7, 1, 8]), s6_i=3), "residual", None),
 ("Exam I #24 SST from S_y^2", "S1", dict(s1_SST="NA", s1_SSE="NA", s1_SSR="NA", s1_R2="NA", s1_n=44, s1_S2y=7), "SST", 301),
 ("Exam I #25 SSR from SSE, R2", "S1", dict(s1_SST="NA", s1_SSE=135, s1_SSR="NA", s1_R2=0.18), "SSR", 135 / 0.18 - 135),
 ("Exam I #26 ybar", "S8", {**S8, "s8_b1": 1.2, "s8_ybar": "NA", "s8_xbar": 10, "s8_b0": 4, "s8_x": 10}, "fitted y-hat at x = 10", 16),
 ("Exam I #27 5th residual", "O2", dict(o2_known=c([-0.7, 2.3, 2.3, 1.8])), "missing", -5.7),
 ("Exam I #28 sum x*uhat", "S6", dict(s6_x=c([1, 2, 5, 10, 11, 15]), s6_y=c([5, 8, 6, 10, 8, 14])), r"sum of x \* residual", 0),
 ("Exam I #29 n of ceosal1", "D0", dict(d0_data=q("ceosal1"), d0_x=q("roe"), d0_y=q("salary"), d0_val="NA"), "n = number of rows", 209),
 ("Exam I #30 mean roe", "D0", dict(d0_data=q("ceosal1"), d0_x=q("roe"), d0_y=q("salary"), d0_val="NA"), "mean of roe", None),
 ("Exam I #31 cor(salary, roe)", "D0", dict(d0_data=q("ceosal1"), d0_x=q("roe"), d0_y=q("salary"), d0_val="NA"), "correlation of salary and roe", None),
 ("Exam I #32 slope wage~tenure", "D1", dict(d1_data=q("wage1"), d1_formula="wage ~ tenure", d1_at=10, d1_from=3, d1_to=16, d1_row=2), "slope on tenure", None),
 ("Exam I #33 predicted at 10", "D1", dict(d1_data=q("wage1"), d1_formula="wage ~ tenure", d1_at=10, d1_from=3, d1_to=16, d1_row=2), "predicted wage at tenure = 10", None),
 ("Exam I #34 change 3 -> 16", "D1", dict(d1_data=q("wage1"), d1_formula="wage ~ tenure", d1_at=10, d1_from=3, d1_to=16, d1_row=2), "change in wage when tenure goes", None),
 ("Exam I #35 R2 percent", "D1", dict(d1_data=q("wage1"), d1_formula="wage ~ tenure", d1_at=10, d1_from=3, d1_to=16, d1_row=2), "R\\^2 in percent", None),
 ("Exam I #36 residual row 2", "D1", dict(d1_data=q("wage1"), d1_formula="wage ~ tenure", d1_at=10, d1_from=3, d1_to=16, d1_row=2), "row 2: residual", None),
 ("Exam I #37 SSE bwght~faminc", "D1", dict(d1_data=q("bwght"), d1_formula="bwght ~ faminc", d1_at=10, d1_from=0, d1_to=17, d1_row=1), r"SSE \(EXPLAINED", None),
 ("Exam I #38 change +17", "D1", dict(d1_data=q("bwght"), d1_formula="bwght ~ faminc", d1_at=10, d1_from=0, d1_to=17, d1_row=1), "change in bwght when faminc goes", None),
 # ----- Exam II -----
 ("Exam II #12 Var from table", "S5", dict(s5_v=c([5, 11, 17]), s5_pv=c([.4, .3, .3]), s5_A=1, s5_B=0), r"(?<=ANSWER )Var\(Y\) ", 24.84),
 ("Exam II #13 sd", "S6", dict(s6_x=c([12, 7, 16, 3, 15]), s6_y="NA"), "sd of x", 5.5),
 ("Exam II #14 roe percent -> decimal", "U1", dict(u1_b1=19.18, u1_c=0.01), "new slope", 1918),
 ("Exam II #15 log-level x +3", "S4", dict(s4_b=0.019, s4_dx=3, s4_pctx=10), r"log\(y\) = ... \+ b x   %Dy = 100", 5.7),
 ("Exam II #16 log-log +4%", "S4", dict(s4_b=0.32, s4_dx=1, s4_pctx=4), r"log\(y\) = ... \+ b log\(x\)  %Dy", 1.28),
 ("Exam II #17 se from sigma, S_X", "S2", {**S2, "s2_sigma": 8.9, "s2_n": 11, "s2_SX": 0.7}, r"sd\(b1\) = se\(b1\)", 4.02),
 ("Exam II #18 sd x6 sample", "V6", dict(v6_sd=3.14, v6_k=6, v6_sig=1), r"NEW sd \(se\)", 1.28),
 ("Exam II #19 prediction", "S7", dict(s7_b0=2, s7_b=c([1.5, 1.8]), s7_at=c([5, 20]), s7_dx=c([0, 0]), s7_xbar=c([0, 0])), "PREDICTION at", 45.5),
 ("Exam II #20 change", "S7", dict(s7_b0=1, s7_b=c([3.4, -0.7]), s7_at=c([0, 0]), s7_dx=c([1, 3]), s7_xbar=c([0, 0])), "CHANGE when", 1.3),
 ("Exam II #21 log % change", "S7", dict(s7_b0=2.1, s7_b=c([0.088, -0.005]), s7_at=c([0, 0]), s7_dx=c([2, 1]), s7_xbar=c([0, 0])), "% change in y = 100", 17.1),
 ("Exam II #22 ybar", "S7", dict(s7_b0=7.3, s7_b=c([1.6, -1.7]), s7_at=c([0, 0]), s7_dx=c([0, 0]), s7_xbar=c([13.8, 5.1])), "y-bar at", 20.71),
 ("Exam II #23 b1-hat from (3.23)", "B1", dict(b1_b1tilde=1.58, b1_b1hat="NA", b1_b2hat=0.76, b1_delta1=0.53), "b1-hat =", 1.18),
 ("Exam II #24 bias", "B2", dict(b2_beta2=9.88, b2_delta1=0.94, b2_beta1="NA"), "bias =", 9.29),
 ("Exam II #25 sigma-hat from SSR", "S2", {**S2, "s2_SSR": 2685, "s2_n": 36, "s2_k": 3, "s2_SSTx": 100}, r"sigma \(or sigma-hat\)", math.sqrt(2685 / 32)),
 ("Exam II #26 se with Rj2", "S2", {**S2, "s2_sigma": 18.6, "s2_SSTx": 830, "s2_Rj2": 0.22}, r"sd\(b1\) = se\(b1\)", 0.73),
 ("Exam II #27 mean price", "D0", dict(d0_data=q("hprice1"), d0_x=q("price"), d0_y=q("sqrft"), d0_val="NA"), "mean of price", 293.55),
 ("Exam II #28 mean wage women", "D0", dict(d0_data=q("wage1"), d0_x=q("wage"), d0_y=q("educ"), d0_by=q("female"), d0_val=1), "GROUP mean of wage", 4.59),
 ("Exam II #29 sd sqrft", "D0", dict(d0_data=q("hprice1"), d0_x=q("sqrft"), d0_y=q("price"), d0_val="NA"), "sd of sqrft", 577.19),
 ("Exam II #30 log-log +7%", "D5", dict(d5_data=q("ceosal1"), d5_formula="log(salary) ~ log(sales)", d5_pctx=7), r"% change in salary", 1.8),
 ("Exam II #31 predicted colGPA", "D7", dict(d7_data=q("gpa1"), d7_formula="colGPA ~ ACT + hsGPA", d7_at=c([25, 2.6]), d7_dx=c([0, 0])), "predicted colGPA at", 2.7),
 ("Exam II #32 df", "D14", dict(d14_data=q("wage1"), d14_formula="log(wage) ~ educ + exper + numdep", d14_xj=q("educ")), "df = n - K - 1", 522),
 ("Exam II #33 predicted dollars", "D8", dict(d8_data=q("wage1"), d8_formula="log(wage) ~ educ + exper + numdep", d8_dx=c([4, 8, 0]), d8_at=c([16, 8, 2])), "DOLLARS", 6.57),
 ("Exam II #34 % change", "D8", dict(d8_data=q("wage1"), d8_formula="log(wage) ~ educ + exper + numdep", d8_dx=c([4, 8, 0]), d8_at=c([16, 8, 2])), r"% change in wage when", 48.2),
 ("Exam II #35 b2-hat x delta1", "D10", dict(d10_data=q("wage2"), d10_y=q("wage"), d10_x1=q("educ"), d10_x2=q("IQ")), r"b2-hat x delta1|bias", 18.16),
 ("Exam II #36 sigma-hat wage2", "D14", dict(d14_data=q("wage2"), d14_formula="wage ~ educ + exper + IQ", d14_xj=q("educ")), "sigma-hat = sqrt", 370.76),
 ("Exam II #37 Rj2 educ", "D14", dict(d14_data=q("wage2"), d14_formula="wage ~ educ + exper + IQ", d14_xj=q("educ")), r"R_j\^2 = R\^2", 0.39),
 # ----- PS8 - PS11, Quizzes 7 - 10 -----
 ("PS8 #3 sd(3X - 4)", "S5", dict(s5_EX=4, s5_EX2=20, s5_VarX="NA", s5_a=3, s5_b=-4), r"sd\(3X - 4\)", 6),
 ("PS8 #4 Var(2X - 3Y)", "S5", dict(s5_vx=4, s5_vy=3, s5_cov=-1.9, s5_c1=2, s5_c2=-3), r"Var\(2X - 3Y\)", 65.8),
 ("PS8 #5 table Cor", "S5", dict(s5_x=c([1, 5, 7, 8]), s5_y=c([3, 3, 1, 3]), s5_p=c([.2, .3, .4, .1])), r"table Cor\(X,Y\)", -0.59),
 ("PS8 #6 residual obs 3", "S6", dict(s6_x=c([1, 4, 6, 7, 9]), s6_y=c([2, 1, 6, 5, 3]), s6_i=3), "residual", 2.4),
 ("PS8 #7 6th residual", "O2", dict(o2_known=c([-1.6, 2.4, -0.2, 0.7, 1.1])), "missing", -2.4),
 ("PS8 #9 SSR", "S1", dict(s1_SST="NA", s1_SSE=53, s1_SSR="NA", s1_R2=0.89), "SSR", 6.55),
 ("PS8 #10 SST", "S1", dict(s1_SST="NA", s1_SSE="NA", s1_SSR="NA", s1_R2="NA", s1_n=54, s1_S2y=20), "SST", 1060),
 ("PS8 #11 residual row 12", "D1", dict(d1_data=q("wage1"), d1_formula="wage ~ tenure", d1_at=10, d1_from=3, d1_to=16, d1_row=12), "row 12: residual", 3.14),
 ("PS8 #13 y x 1000", "U2", dict(u2_b1=2.48, u2_b0=0, u2_c=1000), "new slope", 2480),
 ("PS8 #14 x / 1000", "U1", dict(u1_b1=0.58, u1_c=0.001), "new slope", 580),
 ("PS8 #16 salary in dollars", "D2", dict(d2_data=q("ceosal1"), d2_y=q("salary"), d2_x=q("sales"), d2_ytimes=1000, d2_xtimes=1), "NEW slope", 15.47),
 ("PS8 #18 log-log +18%", "S4", dict(s4_b=1.22, s4_dx=1, s4_pctx=18), r"log\(y\) = ... \+ b log\(x\)  %Dy", 21.96),
 ("PS8 #19 level-log +13%", "S4", dict(s4_b=11.3, s4_dx=1, s4_pctx=13), r"y = ... \+ b log\(x\)", 1.47),
 ("PS8 #21 log-level data +10", "D3", dict(d3_data=q("wage1"), d3_formula="log(wage) ~ exper", d3_dx=10), r"% change in wage when exper \+10", 4.36),
 ("PS9 #3 new intercept", "S3", dict(s3_model=q("log-log"), s3_b0=3.36, s3_b1=0.44, s3_cy=1000, s3_cx=1), "intercept", 10.27),
 ("PS9 #5 log-log -8%", "S4", dict(s4_b=0.94, s4_dx=1, s4_pctx=-8), r"log\(y\) = ... \+ b log\(x\)  %Dy", -7.52),
 ("PS9 #7 level-log data +10%", "D4", dict(d4_data=q("ceosal1"), d4_formula="salary ~ log(sales)", d4_pctx=10), "change in salary", 26.29),
 ("PS9 #11 Var", "S2", {**S2, "s2_sigma2": 66, "s2_SSTx": 53}, r"Var\(b1\)", 1.25),
 ("PS9 #12 sd from S_X^2", "S2", {**S2, "s2_sigma": 20, "s2_n": 6, "s2_SX2": 2}, r"sd\(b1\) = se\(b1\)", 6.32),
 ("PS9 #14 sd from x values", "S2", {**S2, "s2_sigma": 6, "s2_x": c([3, 4, 7, 8, 9])}, r"sd\(b1\) = se\(b1\)", 1.16),
 ("PS9 #15 sigma2-hat", "S2", {**S2, "s2_SSR": 268, "s2_n": 14, "s2_k": 1, "s2_SSTx": 10}, r"sigma\^2-hat = SSR", 22.33),
 ("PS9 #16 se", "S2", {**S2, "s2_SSR": 437, "s2_n": 13, "s2_k": 1, "s2_SSTx": 12}, r"sd\(b1\) = se\(b1\)", 1.82),
 ("PS9 #18 sigma-hat wage~educ", "D6", dict(d6_data=q("wage1"), d6_formula="wage ~ educ"), "sigma-hat", 3.38),
 ("PS9 #19 SST_X educ", "D6", dict(d6_data=q("wage1"), d6_formula="wage ~ educ"), "SST", 4025.43),
 ("PS10 #2 log-level x -1", "S4", dict(s4_b=0.01, s4_dx=-1, s4_pctx=10), r"log\(y\) = ... \+ b x   %Dy = 100", -1.0),
 ("PS10 #3 log-log data +20%", "D5", dict(d5_data=q("bwght"), d5_formula="log(bwght) ~ log(faminc)", d5_pctx=20), r"% change in bwght", 0.41),
 ("PS10 #7 se", "S2", {**S2, "s2_sigma": 8.6, "s2_n": 11, "s2_SX": 1.7}, r"sd\(b1\) = se\(b1\)", 1.6),
 ("PS10 #8 se from x and SSR", "S2", {**S2, "s2_SSR": 62, "s2_x": c([2, 3, 4, 5, 9]), "s2_n": 5}, r"sd\(b1\) = se\(b1\)", 0.84),
 ("PS10 #9 sd x2", "V6", dict(v6_sd=0.32, v6_k=2, v6_sig=1), r"NEW sd \(se\)", 0.23),
 ("PS10 #10 se by hand", "D6", dict(d6_data=q("ceosal1"), d6_formula="salary ~ roe"), r"se", 11.12),
 ("PS10 #14 predicted wage", "D7", dict(d7_data=q("wage1"), d7_formula="wage ~ educ + exper + tenure", d7_at=c([14, 10, 5]), d7_dx=c([0, 0, 3])), "predicted wage at", 6.58),
 ("PS10 #15 change tenure +3", "D7", dict(d7_data=q("wage1"), d7_formula="wage ~ educ + exper + tenure", d7_at=c([14, 10, 2]), d7_dx=c([0, 0, 3])), "change in wage when", 0.51),
 ("PS10 #18 b1-tilde", "B1", dict(b1_b1tilde="NA", b1_b1hat=0.25, b1_b2hat=1.44, b1_delta1=0.11), "b1-tilde =", None),
 ("PS10 #19 bias", "B2", dict(b2_beta2=-1.17, b2_delta1=-0.26, b2_beta1="NA"), "bias =", 0.3),
 ("PS10 #21 b2 x delta1", "D10", dict(d10_data=q("wage1"), d10_y=q("wage"), d10_x1=q("educ"), d10_x2=q("exper")), r"b2-hat x delta1|bias", -0.1),
 ("PS11 #1 log % change", "S7", dict(s7_b0=2.4, s7_b=c([0.015, -0.037]), s7_at=c([0, 0]), s7_dx=c([3, 4]), s7_xbar=c([0, 0])), "% change in y = 100", -10.3),
 ("PS11 #2 % change data", "D8", dict(d8_data=q("wage1"), d8_formula="log(wage) ~ educ + exper + tenure", d8_dx=c([0, 2, 1]), d8_at=c([12, 10, 3])), r"% change in wage when", 3.03),
 ("PS11 #3 dollars", "D8", dict(d8_data=q("wage1"), d8_formula="log(wage) ~ educ + exper + tenure", d8_dx=c([0, 2, 1]), d8_at=c([12, 10, 3])), "DOLLARS", 4.46),
 ("PS11 #6 ybar", "S7", dict(s7_b0=3.6, s7_b=c([0.8, -1.2]), s7_at=c([0, 0]), s7_dx=c([0, 0]), s7_xbar=c([4.6, 2.9])), "y-bar at", 3.8),
 ("PS11 #11 b1-hat", "B1", dict(b1_b1tilde=-0.36, b1_b1hat="NA", b1_b2hat=-1.18, b1_delta1=-0.51), "b1-hat =", -0.96),
 ("PS11 #12-14 cigs", "D10", dict(d10_data=q("bwght"), d10_y=q("bwght"), d10_x1=q("cigs"), d10_x2=q("faminc")), r"b2-hat x delta1|bias", -0.05),
 ("Quiz 7 #5 Var(2X - 2Y)", "S5", dict(s5_vx=5, s5_vy=10, s5_cov=-0.4, s5_c1=2, s5_c2=-2), r"Var\(2X - 2Y\)", 4 * 5 + 4 * 10 - 8 * -0.4),
 ("Quiz 7 #7 residual obs 4", "S6", dict(s6_x=c([1, 2, 3, 5, 6]), s6_y=c([5, 8, 7, 6, 1]), s6_i=4), "residual", None),
 ("Quiz 7 #11 residual row 9", "D1", dict(d1_data=q("wage1"), d1_formula="wage ~ tenure", d1_at=10, d1_from=3, d1_to=16, d1_row=9), "row 9: residual", -2.1),
 ("Quiz 8 #4 log-log -9%", "S4", dict(s4_b=0.82, s4_dx=1, s4_pctx=-9), r"log\(y\) = ... \+ b log\(x\)  %Dy", -7.39 + 0.01),
 ("Quiz 8 #6 log-level data roe +7", "D3", dict(d3_data=q("ceosal1"), d3_formula="log(salary) ~ roe", d3_dx=7), r"% change in salary when roe \+7", 9.7),
 ("Quiz 8 #11 se", "S2", {**S2, "s2_SSR": 706, "s2_n": 8, "s2_k": 1, "s2_SSTx": 9}, r"sd\(b1\) = se\(b1\)", 3.62),
 ("Quiz 9 #6 se", "S2", {**S2, "s2_sigma": 9.4, "s2_n": 23, "s2_SX": 0.7}, r"sd\(b1\) = se\(b1\)", 2.86),
 ("Quiz 9 #10 predicted wage", "D7", dict(d7_data=q("wage1"), d7_formula="wage ~ educ + exper + tenure", d7_at=c([16, 5, 2]), d7_dx=c([0, 10, 0])), "predicted wage at", 7.16),
 ("Quiz 9 #11 change exper +10", "D7", dict(d7_data=q("wage1"), d7_formula="wage ~ educ + exper + tenure", d7_at=c([16, 5, 2]), d7_dx=c([0, 10, 0])), "change in wage when", 0.22),
 ("Quiz 10 #2 % change data", "D8", dict(d8_data=q("wage1"), d8_formula="log(wage) ~ educ + exper + tenure", d8_dx=c([1, 0, 2]), d8_at=c([16, 5, 2])), r"% change in wage when", 13.62),
 ("Quiz 10 #3 dollars", "D8", dict(d8_data=q("wage1"), d8_formula="log(wage) ~ educ + exper + tenure", d8_dx=c([1, 0, 2]), d8_at=c([16, 5, 1])), "DOLLARS", 6.05),
 ("Quiz 10 #8 b1-hat", "B1", dict(b1_b1tilde=-1.36, b1_b1hat="NA", b1_b2hat=0.93, b1_delta1=0.17), "b1-hat =", -1.52),
 ("Quiz 10 #9 b2 x delta1 hprice1", "D10", dict(d10_data=q("hprice1"), d10_y=q("price"), d10_x1=q("bdrms"), d10_x2=q("sqrft")), r"b2-hat x delta1|bias", None),
]
# independent references for questions answered wrong at the time
def ref(name):
    if name.startswith("Exam I #21"):
        x, y, p = np.array([1, 4, 5, 6.]), np.array([4, 7, 4, 2.]), np.array([.1, .4, .3, .2]); ex, ey = (x * p).sum(), (y * p).sum()
        cov = (x * y * p).sum() - ex * ey; return cov / math.sqrt(((x * x * p).sum() - ex ** 2) * ((y * y * p).sum() - ey ** 2))
    if name.startswith("Exam I #23"): b, *_ , r, _ = ols(np.array([4, 6, 7, 1, 8.]), np.array([4, 6, 7, 8, 10.])); return r[2]
    if name.startswith("Quiz 7 #7"): b, *_ , r, _ = ols(np.array([5, 8, 7, 6, 1.]), np.array([1, 2, 3, 5, 6.])); return r[3]
    if name.startswith("Exam I #30"): return data("ceosal1")["roe"].mean()
    if name.startswith("Exam I #31"): D = data("ceosal1"); return np.corrcoef(D["salary"], D["roe"])[0, 1]
    if name[:10] in ("Exam I #32", "Exam I #33", "Exam I #34", "Exam I #35", "Exam I #36"):
        D = data("wage1"); b, se, df, s, r, R2, F = olsfit("wage1", "wage", ["tenure"])
        return {"Exam I #32": b[1], "Exam I #33": b[0] + 10 * b[1], "Exam I #34": 13 * b[1], "Exam I #35": 100 * R2, "Exam I #36": r[1]}[name[:10]]
    if name.startswith("Exam I #37") or name.startswith("Exam I #38"):
        b, se, df, s, r, R2, F = olsfit("bwght", "bwght", ["faminc"]); yv = F["bwght"].values
        return ((yv - r - yv.mean()) ** 2).sum() if "#37" in name else 17 * b[1]
    if name.startswith("PS10 #18"): return 0.25 + 1.44 * 0.11
    if name.startswith("Quiz 10 #9"):
        b, *_ = olsfit("hprice1", "price", ["bdrms", "sqrft"])[:1]; d, *_ = olsfit("hprice1", "sqrft", ["bdrms"])[:1]; return b[2] * d[1]
    raise KeyError(name)
cases = []
for name, tag, sets, lab, want in CASES:
    if want is None: want = ref(name)
    cases.append(dict(name=name, tag=tag, lab=lab, want=round(want, 2), code=block_code(tag, {k: str(v) for k, v in sets.items()})))
res = run_blocks(cases); bad = 0
for k, cs in enumerate(cases):
    got = grab(res.get(k, ""), cs["lab"]); ok = isinstance(got, float) and abs(got - cs["want"]) <= 0.0101
    if not ok: bad += 1; print(f"WRONG {cs['name']:34s} [{cs['tag']}] want {cs['want']} got {got}")
print(f"REAL QUESTIONS: {len(cases) - bad}/{len(cases)} answered correctly by the script")
sys.exit(1 if bad else 0)
