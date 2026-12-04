# ECN 377 – Final exam plan (section 002: Fri Dec 4, 12:30; comprehensive; open notes + open R)

Script: `final.R`. It is `exam2.R` plus Chapter 4. Every block from Exams I and II still works, and `ASK()` / `NUMS()` work the same way. Run the whole file once before the exam.

## Dec 3 announcement
- Same format and weight as Exams I and II. Comprehensive: **about 50% Chapter 4 (inference)**, 50% MLR and earlier.
- **PS15 #6 wasn't covered and won't be tested.** PS14 and PS15 are extra credit, written as practice for the exam.
- Final Exam: Extra credit (5/5 done): its questions are now in ASK(). New picks: OLS criterion (minimize the sum of SQUARED residuals), slope = expected change in y per unit of x, correlation −0.90 = strong inverse relationship, "significant at which levels" from p-values [K20], heteroskedasticity [K6].

## Tested end to end (Dec 3, night before)
- **Random blind tests** (`tests/blind_test.py`): 5,940 randomly generated questions across 10 seeds. They cover t-tests from numbers and from data (any a, any H1), CIs including backwards, decisions, se/σ̂/SST, the what-if V6, (3.23), bias, logs, predictions, probability tables, residuals, group means, units and Rⱼ² on data. The right answer is computed independently in Python, with its own t distribution and numpy regressions on the data files. Results: **every answer correct**, and **ASK() put the right block first every time**.
- **Real Canvas questions** (`tests/real_questions_test.py`): 218 numeric questions from Exam I, Exam II, PS1–PS11 and Quizzes 1–10, typed into the blocks: **218/218**. Plus `tests/final_ch4_test.py` for PS13, PS14 and Examples 4.3–4.5: **22/22**.
- **Multiple choice:** all 157 graded MC questions were checked against the pick lines of the block ASK() chooses. Each correct answer has a matching pick line.
- **Fixed during testing:**
  - [D14] crashed when the model had a logged x and you asked about a different x (e.g. `log(salary) ~ log(sales) + roe`, x_j = roe). It now works.
  - Tiny p-values printed as `8e-04`. All answers now print as plain decimals.
  - [S2] no longer prints the "2x as large" line that tripped you up twice.
  - Routing fixes for "a given line's residual", "x measured so each value is ___ times as large", and "E[X²] equals".
- **Logic questions:** 50 brand-new wordings (p-value meaning, CI meaning, α, choosing H1, Theorem 4.2, fail to reject...) route to the answer block 47/50 first, and the other 3 to an acceptable one. Fixed answer lines: MLR.3 'n < k + 1', select-all Var(β̂ⱼ) larger, E[price | Rolls-Royce].
- **ASK() on real wording:** with each of the 599 real course questions held out, ASK() lists the right block FIRST about 92% of the time and in the top TWO about 97%. That still holds when the questions are reworded. **If the first block's heading doesn't match your question, try the second one.**
- **Every input line** now says REQUIRED (type it from the question) or optional (leave it NA), or "ONE OF 3/4" where you type exactly one.

## What's on it (study guide posted Nov 30)
The final is comprehensive. It **emphasizes standard errors through confidence intervals (Days 21–26)**, and multiple regression runs through all of it.

| Study guide § | Topic | Block |
|---|---|---|
| 1 | E[X], Var from a table; sample mean/sd; group mean; simple OLS, fitted, residual, R² | [S5] [S6] [S8] [D0] [D1] |
| 2 | Rescaling, log-level, log-log, exp(); unbiasedness; Var(β̂₁) = σ²/SST_X, sd ÷ √k; ceteris paribus; MLR1–4 | [S3] [S4] [S7] [V6] [D2]–[D8] [K2]–[K14] |
| 3 | OVB (3.23), Bias = β₂δ̃₁, Table 3.2 | [B1] [B2] [B3] [D10] [K17] |
| 4 | MLR5, Var(β̂ⱼ) with Rⱼ², df, σ̂, se by hand (PS12), Gauss–Markov | [S2] [V7] [D14] [K16] [K18] |
| 5 | MLR6, Theorems 4.1–4.2, why t and not normal | [K20] |
| 6 | One-sided tests: H₁ from words, c, compare (Ex 4.1, 4.2) | [T1] [T2] [D12] |
| 7 | Two-sided tests, H₀: β = a (Ex 4.3, 4.4, 4.5) | [T1] [D12] |
| 8 | p-values and confidence intervals | [T1] [T3] [D12] |
| 9 | Which critical value | [T1] (prints all three) |

## The four steps for every test
1. **H₁ from the words:** "reduces" → β < a, "increases" → β > a, "any effect / differs" → β ≠ a.
2. **t = (β̂ − a) / se.** R's `t value` column only tests a = 0.
3. **c:** β > a → `qt(1 - alpha, df)`; β < a → `qt(alpha, df)` (negative); β ≠ a → `qt(1 - alpha/2, df)`. Never 1.64 or 1.96 by hand.
4. **Reject if:** β > a: t > c · β < a: t < c · β ≠ a: |t| > c. With a p-value: reject if p < α.

## New and upgraded blocks
- **[T1]** t-test from numbers. Set `t1_h1` to "greater", "less" or "two". It prints df (from n and K), t with any a, all three c's, all three p-values, the decision for every H₁, significance at 10/5/1%, and the 90/95/99% CIs.
- **[T2]** Decision from a given t and c. Handles a negative c (left tail), a second c (two-sided or 1%), and p-values.
- **[T3]** Confidence interval with c = qt(…). It also runs backwards: give the CI and it returns β̂ and se. "Is a inside?" gives the test decision.
- **[D12]** t-test on real data: any a, any H₁, p-values, `confint()`, and significance at each level. It warns when R's `t value` column doesn't answer your H₀.
- **[K20]** Chapter 4 concepts: MLR6, Theorems 4.1–4.2, the simulation, α, choosing H₁, why the two-sided c is larger, reject at 1% ⇒ at 5%, "fail to reject" meaning, p-value, CI width and meaning.
- `tests/final_ch4_test.py` reruns every PS13/PS14 calculation and Examples 4.3–4.5 through the script: 22/22 match.

## Exam II review (33.67 / 37)
Four misses, all reading slips, not concepts:
- **Var(β̂ⱼ) larger, select all:** you missed "Rⱼ² closer to 1". → [K7]
- **"What does 0.453 mean":** you chose "letting ACT change". Multiple regression slopes always hold the other x's fixed. → [K14]
- **Log-log, x rises 4%:** you typed 4. It's 0.32 × 4 = 1.28%. → [S4]
- **σ̂ from SSR:** you typed df = 32. σ̂ = √(2685/32) = 9.16. → [S2], read the sigma-hat line.

## Still to do
- **Problem Set 15** (p-values and CIs, Day 26) and **Final Exam: Extra credit** aren't started yet, so their questions can't be read from Canvas. The study guide says PS14 and PS15 were written as practice for this exam. Do PS15 first. After you submit it, the questions become readable and get added to `ASK()` the same way.
- Rework Quiz 10 and Exams I and II without the formulas, then check against the script.
