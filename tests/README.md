# ASK()/FIND() routing tests

These scripts check that `ASK()` sends a question to the block that solves it.

- `bank500.csv` holds 500 generated exam-style questions, each with the block tags that count as correct. `genbank.py` produced it.
  The questions are worded the way Exam I reworded PS1–PS7: hints removed, steps merged, directions flipped, new datasets and stories, and Canvas copy artifacts like `( _1 )`.
- `ask_bank_test.R ../exam2.R out.csv` scores the bank.
  The bank is split into dev and test halves: rules were tuned only on the dev half, and the test half measures held-out accuracy.
- `ask_real_loo.R ../exam2.R` scores the 138 real questions (PS8–PS11, Exam I, Mock II).
  Each question is removed from the examples before it is matched, so it can't simply find itself.

Results on Nov 4 (test half / real questions):

| | top 1 | top 2 | top 4 |
|---|---|---|---|
| before (main) | 58% / 70% | 74% / 88% | 83% |
| Nov 4 | 97% / 93% | 99% / 99% | 100% |
| Nov 8 (+ textbook) | 98% / 92% | 99% / 98% | 100% |
| Nov 10 (+ concept notes, what-if V6) | 98% / – | 99% / – | 100% |

Run from this folder:

```
Rscript ask_bank_test.R ../exam2.R out.csv
Rscript ask_real_loo.R ../exam2.R
```

## Textbook bank (Nov 8)

64 Wooldridge Ch 2–3 problems and computer exercises (`../Wooldridge_ch2_ch3_practice.md`). Before the rule fixes, ASK() routed 48/64 top-1 and 55/64 top-2. After them, 64/64 top-1. Those rules were tuned on these items, so that number is not held out. With the 64 items added to EXAMPLES, the real-question leave-one-out score is 200/217 top-1 and 213/217 top-2.

## Concept notes page (Nov 10)

The 70 practice questions on the Exam II concept notes page (Exam I, PS1–PS12, quizzes, study guide) and 11 flipped what-if wordings (sample halved, sigma doubles, target sd, SST_x smaller, R_j^2 rises) were added to EXAMPLES. 64 of the 70 route top-1 to their block. The rest have the right block second, or leave out the Data: line a real question would have. The bank test half is unchanged at 98.0% top-1.

## Final exam tests (Dec 3)
- `python3 tests/blind_test.py final.R ROUNDS SEED` draws random questions for every block likely on the final. It computes each answer independently in Python (its own t distribution, numpy OLS on `data/`), types the numbers into the block, runs `final.R`, and checks the printed lines and ASK() routing. 10 seeds, 5,940 questions: 100% answers, 100% top-1 routing.
- `python3 tests/real_questions_test.py final.R`: 106 real numeric Canvas questions (Exam I/II, PS8–PS11, Quizzes 7–10). Graded answers where they were marked correct, independent Python references where they weren't. 106/106.
- `python3 tests/final_ch4_test.py final.R`: PS13/PS14 calculations and Examples 4.3–4.5, 22/22.
- Bank test on `final.R`: 98.4% top-1, 99.8% top-2.
- `tests/real_questions_test.py` now also covers PS1–PS7 and Quizzes 1–6: 218/218 real numeric questions.
- `Rscript tests/concept_routing_test.R final.R tests/concept_routing_test.tsv`: 50 new wordings of logic questions (mostly Chapter 4). 47/50 top-1; the other 3 go to an acceptable block (T2 decision, K16 assumptions, U1 units).
- Leave-one-out on all 599 real questions, original and reworded (synonyms, numbers changed, sentences moved, hints removed). Equivalent blocks count, as in the bank grading. Dec 3 final: original 92.0% top-1 / 96.8% top-2; reworded 91.7% / 96.5%. Before the Dec 3 routing rules: 88.8% / 96.0%.
