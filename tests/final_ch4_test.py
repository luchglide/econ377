#!/usr/bin/env python3
"""Runs final.R with the inputs of each PS13/PS14 calculation and checks the printed answer.
Usage: python3 tests/final_ch4_test.py final.R"""
import re, subprocess, sys, tempfile, os
SRC = open(sys.argv[1], encoding="utf-8").read()
def run(sets):
    s = SRC
    for name, val in sets.items():
        s, n = re.subn(r"(?m)^%s(\s*)<- [^#\n]*" % re.escape(name), lambda m: "%s%s<- %s " % (name, m.group(1), val), s, count=1)
        assert n == 1, name
    with tempfile.NamedTemporaryFile("w", suffix=".R", delete=False, dir=os.path.dirname(os.path.abspath(sys.argv[1]))) as f: f.write(s); p = f.name
    try: return subprocess.run(["Rscript", "-e", f"source('{p}')"], capture_output=True, text=True, cwd=os.path.dirname(p)).stdout
    finally: os.remove(p)
def block(out, tag): m = re.search(r"==== \[%s\].*?(?=\n==== \[|\Z)" % tag, out, re.S); return m.group(0) if m else ""
def val(txt, label_re):
    m = re.search(r">>> ANSWER .*?%s.*?-> (-?[0-9.]+)" % label_re, txt); return float(m.group(1)) if m else None
T1 = dict(t1_b="NA", t1_se="NA", t1_h0="0", t1_df="NA", t1_n="NA", t1_k="NA", t1_alpha="0.05", t1_h1='"greater"', t1_t="NA")
D12 = dict(d12_h0="0", d12_alpha="0.05", d12_h1='"greater"')
cases = [
 ("PS13 #3 df",          "T1",  {**T1, "t1_n": "99", "t1_k": "5", "t1_b": "1", "t1_se": "1"}, r"df = n - K - 1", 93),
 ("PS13 #4 t",           "T1",  {**T1, "t1_b": "-2.31", "t1_se": "1.09", "t1_df": "50"}, r"t = \(b - a\)", -2.12),
 ("PS13 #6 c right 5%",  "T1",  {**T1, "t1_b": "1", "t1_se": "1", "t1_df": "28"}, r"H1: b > a   c", 1.70),
 ("PS13 #8 c left 5%",   "T1",  {**T1, "t1_b": "1", "t1_se": "1", "t1_df": "32"}, r"H1: b < a   c", -1.69),
 ("PS14 #5 c two 5%",    "T1",  {**T1, "t1_b": "1", "t1_se": "1", "t1_df": "22"}, r"H1: b != a  c", 2.07),
 ("PS14 #6 c two 1%",    "T1",  {**T1, "t1_b": "1", "t1_se": "1", "t1_df": "18", "t1_alpha": "0.01"}, r"H1: b != a  c", 2.88),
 ("PS14 #7 t, a = -1",   "T1",  {**T1, "t1_b": "0.19", "t1_se": "0.57", "t1_h0": "-1", "t1_df": "50"}, r"t = \(b - a\)", 2.09),
 ("PS13 #5 tenure t",    "D12", {**D12, "d12_data": '"wage1"', "d12_formula": "log(wage) ~ educ + exper + tenure", "d12_var": '"tenure"'}, r"t = \(", 7.13),
 ("PS13 #11 roe t",      "D12", {**D12, "d12_data": '"ceosal1"', "d12_formula": "log(salary) ~ log(sales) + roe", "d12_var": '"roe"'}, r"t = \(", 4.52),
 ("PS13 #12 roe c",      "D12", {**D12, "d12_data": '"ceosal1"', "d12_formula": "log(salary) ~ log(sales) + roe", "d12_var": '"roe"'}, r"H1: b > a   c", 1.65),
 ("PS13 #14 cigs t",     "D12", {**D12, "d12_data": '"bwght"', "d12_formula": "bwght ~ cigs + faminc", "d12_var": '"cigs"', "d12_alpha": "0.01", "d12_h1": '"less"'}, r"t = \(", -5.06),
 ("PS13 #15 cigs c 1%",  "D12", {**D12, "d12_data": '"bwght"', "d12_formula": "bwght ~ cigs + faminc", "d12_var": '"cigs"', "d12_alpha": "0.01", "d12_h1": '"less"'}, r"H1: b < a   c", -2.33),
 ("PS14 #14 educ t",     "D12", {**D12, "d12_data": '"sleep75"', "d12_formula": "sleep ~ totwrk + educ + age", "d12_var": '"educ"', "d12_h1": '"less"'}, r"t = \(", -1.89),
 ("PS14 #15 educ c",     "D12", {**D12, "d12_data": '"sleep75"', "d12_formula": "sleep ~ totwrk + educ + age", "d12_var": '"educ"', "d12_h1": '"less"'}, r"H1: b < a   c", -1.65),
 ("PS14 #17 prpblck t",  "D12", {**D12, "d12_data": '"discrim"', "d12_formula": "log(psoda) ~ prpblck + log(income) + prppov", "d12_var": '"prpblck"', "d12_h1": '"two"'}, r"t = \(", 2.37),
 ("PS14 #18 c two 1%",   "D12", {**D12, "d12_data": '"discrim"', "d12_formula": "log(psoda) ~ prpblck + log(income) + prppov", "d12_var": '"prpblck"', "d12_h1": '"two"', "d12_alpha": "0.01"}, r"H1: b != a  c", 2.59),
 ("Ex 4.3 skipped t",    "D12", {**D12, "d12_data": '"gpa1"', "d12_formula": "colGPA ~ hsGPA + ACT + skipped", "d12_var": '"skipped"', "d12_h1": '"two"'}, r"t = \(", -3.20),
 ("Ex 4.4 campus a = 1",  "D12", {**D12, "d12_data": '"campus"', "d12_formula": "log(crime) ~ log(enroll)", "d12_var": '"log(enroll)"', "d12_h0": "1"}, r"t = \(", 2.46),
 ("Ex 4.5 hprice2 a = -1","D12", {**D12, "d12_data": '"hprice2"', "d12_formula": "log(price) ~ log(nox) + log(dist) + rooms + stratio", "d12_var": '"log(nox)"', "d12_h0": "-1", "d12_h1": '"two"'}, r"t = \(", 0.40),
 ("Ex 4.5 p-value",       "D12", {**D12, "d12_data": '"hprice2"', "d12_formula": "log(price) ~ log(nox) + log(dist) + rooms + stratio", "d12_var": '"log(nox)"', "d12_h0": "-1", "d12_h1": '"two"'}, r"p, H1: b != a", 0.6908),
 ("T3 CI backwards se",   "T3",  {"t3_b": "NA", "t3_se": "NA", "t3_df": "40", "t3_lower": "0.12", "t3_upper": "0.48"}, r"BACKWARDS: se", 0.09),
 ("PS14 #20 t, H0: b=1", "D12", {**D12, "d12_data": '"hprice1"', "d12_formula": "log(price) ~ log(assess)", "d12_var": '"log(assess)"', "d12_h0": "1", "d12_h1": '"two"'}, r"t = \(", 0.22),
]
bad = 0
for name, tag, sets, lab, want in cases:
    got = val(block(run(sets), tag), lab)
    ok = got is not None and abs(got - want) < (0.00006 if want != round(want, 2) else 0.006)
    bad += not ok; print(f"{'ok ' if ok else 'BAD'} {name:22s} want {want:>8} got {got}")
print(f"{len(cases) - bad}/{len(cases)} match"); sys.exit(1 if bad else 0)
