#!/usr/bin/env python3
"""Blind randomized tests for final.R.

For each question type it draws random numbers (and a random wording), computes the right
answer INDEPENDENTLY in Python (own t distribution, numpy OLS on the data/ CSVs), types the
numbers into the block the way a student would, runs final.R, and compares the printed answer.
It also checks that ASK()/FIND() sends each random wording to an acceptable block.

Usage:  python3 tests/blind_test.py final.R [rounds] [seed]
"""
import math, os, random, re, subprocess, sys, tempfile
import numpy as np, pandas as pd

SCRIPT = os.path.abspath(sys.argv[1]); ROUNDS = int(sys.argv[2]) if len(sys.argv) > 2 else 20
SEED = int(sys.argv[3]) if len(sys.argv) > 3 else 1
HERE = os.path.dirname(SCRIPT); SRC = open(SCRIPT, encoding="utf-8").read(); rng = random.Random(SEED)

# ---------------- independent statistics ----------------
def _betacf(a, b, x):
    qab, qap, qam = a + b, a + 1, a - 1; c, d = 1.0, 1 - qab * x / qap; d = 1 / (d if abs(d) > 1e-300 else 1e-300); h = d
    for m in range(1, 300):
        m2 = 2 * m; aa = m * (b - m) * x / ((qam + m2) * (a + m2))
        d = 1 + aa * d; d = 1 / (d if abs(d) > 1e-300 else 1e-300); c = 1 + aa / c; c = c if abs(c) > 1e-300 else 1e-300; h *= d * c
        aa = -(a + m) * (qab + m) * x / ((a + m2) * (qap + m2))
        d = 1 + aa * d; d = 1 / (d if abs(d) > 1e-300 else 1e-300); c = 1 + aa / c; c = c if abs(c) > 1e-300 else 1e-300
        de = d * c; h *= de
        if abs(de - 1) < 1e-15: break
    return h
def betainc(a, b, x):
    if x <= 0: return 0.0
    if x >= 1: return 1.0
    lb = math.lgamma(a + b) - math.lgamma(a) - math.lgamma(b) + a * math.log(x) + b * math.log(1 - x)
    return math.exp(lb) * _betacf(a, b, x) / a if x < (a + 1) / (a + b + 2) else 1 - math.exp(lb) * _betacf(b, a, 1 - x) / b
def tcdf(t, df):
    p = 0.5 * betainc(df / 2, 0.5, df / (df + t * t)); return 1 - p if t > 0 else p
def tppf(q, df):
    lo, hi = -200.0, 200.0
    for _ in range(200):
        mid = (lo + hi) / 2
        if tcdf(mid, df) < q: lo = mid
        else: hi = mid
    return (lo + hi) / 2
def ols(y, X):
    X1 = np.column_stack([np.ones(len(y)), X]); b, *_ = np.linalg.lstsq(X1, y, rcond=None); r = y - X1 @ b
    df = len(y) - X1.shape[1]; s2 = r @ r / df; V = s2 * np.linalg.inv(X1.T @ X1)
    return b, np.sqrt(np.diag(V)), df, math.sqrt(s2), r, 1 - (r @ r) / np.sum((y - y.mean()) ** 2)
DATA = {}
def data(name):
    if name not in DATA: DATA[name] = pd.read_csv(os.path.join(HERE, "data", name + ".csv"))
    return DATA[name]
def col(d, expr):
    m = re.fullmatch(r"log\((\w+)\)", expr); return np.log(d[m.group(1)].astype(float)) if m else d[expr].astype(float)

# ---------------- running blocks ----------------
def block_code(tag, sets):
    i = SRC.index("## [%s]" % tag); j = SRC.find("\n## ======", i); code = SRC[i:j if j > 0 else len(SRC)]
    for name, val in sets.items():
        code, n = re.subn(r"(?m)^%s(\s*)<- [^#\n]*" % re.escape(name), lambda m: "%s%s<- %s " % (name, m.group(1), val), code, count=1)
        assert n == 1, (tag, name)
    return code
def run_blocks(cases):
    lines = ['invisible(capture.output(suppressWarnings(source("%s"))))' % SCRIPT.replace("\\", "/")]
    for k, c in enumerate(cases):
        lines.append('cat("\\n@@CASE %d\\n"); try(eval(parse(text = r"---(%s)---"), envir = globalenv()), silent = FALSE)' % (k, c["code"]))
    with tempfile.NamedTemporaryFile("w", suffix=".R", delete=False, dir=HERE) as f: f.write("\n".join(lines)); p = f.name
    try: out = subprocess.run(["Rscript", p], capture_output=True, text=True, cwd=HERE).stdout + "\n"
    finally: os.remove(p)
    parts = re.split(r"\n@@CASE (\d+)\n", out); res = {}
    for a in range(1, len(parts) - 1, 2): res[int(parts[a])] = parts[a + 1]
    return res
def grab(txt, lab):
    for line in txt.split("\n"):
        m = re.match(r">>> (?:ANSWER|PICK) +(.*?) -> (.*)$", line)
        if not m: continue
        head, v = m.group(1), m.group(2).strip()
        if len(head) < 50 and " -> " in v:                       # label itself contained " -> "
            k = v.index(" -> "); head, v = head + " -> " + v[:k], v[k + 4:].strip()
        if not re.search("(?:%s)" % lab, head) and not re.search("(?:%s)" % lab, line[4:11] + head): continue
        n = re.fullmatch(r"-?[0-9]+(?:\.[0-9]+)?", v)
        return float(v) if n else v
    return None
def r2(x): return float(f"{x:.2f}")

# ---------------- generators ----------------
def g_T1():
    df = rng.randint(8, 600); a = rng.choice([0, 0, 0, 1, -1, 0.5]); se = round(rng.uniform(0.05, 3), 2)
    b = round(a + rng.uniform(-3.5, 3.5) * se, 3); alpha = rng.choice([0.10, 0.05, 0.01]); h1 = rng.choice(["greater", "less", "two"])
    useN = rng.random() < .4; K = rng.randint(1, 6); n = df + K + 1
    t = (b - a) / se; cR, cL, c2 = tppf(1 - alpha, df), tppf(alpha, df), tppf(1 - alpha / 2, df)
    rej = {"greater": t > cR, "less": t < cL, "two": abs(t) > c2}[h1]
    sets = dict(t1_b=b, t1_se=se, t1_h0=a, t1_alpha=alpha, t1_h1='"%s"' % h1, t1_t="NA", t1_df="NA" if useN else df, t1_n=n if useN else "NA", t1_k=K if useN else "NA")
    words = {"greater": rng.choice(["raises", "increases", "has a positive effect on"]), "less": rng.choice(["reduces", "lowers", "has a negative effect on"]), "two": rng.choice(["has any effect on", "affects"])}[h1]
    dtxt = f"n = {n} observations and K = {K} independent variables" if useN else f"df = {df}"
    text = rng.choice([f"An estimate is b-hat = {b} with se = {se}. Test H0: beta = {a} against the alternative that x {words} y at the {int(alpha*100)}% level with {dtxt}. Find the t-statistic.",
                       f"A regression with {dtxt} gives beta-hat_j = {b} and se(beta-hat_j) = {se}. Find the t-statistic for H0: beta_j = {a}.",
                       f"For a test of H0: beta_j = {a} against H1 at the {int(alpha*100)}% level with {dtxt}, find the critical value c. The estimate is {b} with standard error {se}."])
    checks = [(r"t = \(b - a\)", r2(t)), (r"H1: b > a   c", r2(cR)), (r"H1: b < a   c", r2(cL)), (r"H1: b != a  c", r2(c2)),
              ("YOUR H1", "REJECT" if rej else "fail"), (r"p, H1: b != a", float(f"{2*(1-tcdf(abs(t),df)):.4f}"))]
    if useN: checks.append((r"df = n - K - 1", df))
    return "T1", sets, checks, text, {"T1", "T2"}
def g_T2():
    t = round(rng.uniform(-4, 4), 2); c = round(rng.uniform(1.3, 2.9), 2); side = rng.choice(["right", "left", "two"])
    cc = -c if side == "left" else c; p = round(rng.uniform(0.001, 0.3), 3)
    sets = dict(t2_t=t, t2_c=cc, t2_c2="NA", t2_p=p)
    if side == "left": lab, want = r"H1: b <  a  \(is", "REJECT" if t < cc else "fail"
    elif side == "right": lab, want = r"H1: b >  a  \(is", "REJECT" if t > cc else "fail"
    else: lab, want = r"H1: b != a  \(is", "REJECT" if abs(t) > cc else "fail"
    a = rng.choice([0.10, 0.05, 0.01])
    text = rng.choice([f"You test H0: beta_j = 0 against H1 at the 5% level, so c = {cc}. The t-statistic is t = {t}. What do you conclude?",
                       f"With c = {cc} and t = {t}, which conclusion is correct?"])
    return "T2", sets, [(lab, want), (f"p = {p:g} at alpha = {a:g}", "REJECT" if p < a else "fail")], text, {"T2", "T1"}
def g_T3():
    df = rng.randint(10, 500); lv = rng.choice([0.90, 0.95, 0.99]); c = tppf(1 - (1 - lv) / 2, df)
    if rng.random() < .5:
        b = round(rng.uniform(-3, 3), 3); se = round(rng.uniform(0.05, 1.5), 3); a = round(b + rng.uniform(-3, 3) * se, 2)
        sets = dict(t3_b=b, t3_se=se, t3_df=df, t3_level=lv, t3_a=a, t3_lower="NA", t3_upper="NA", t3_n="NA", t3_k="NA", t3_c="NA")
        inside = b - c * se <= a <= b + c * se
        text = f"beta-hat = {b}, se = {se}, df = {df}. Find the {int(lv*100)}% confidence interval. Is {a} inside it? Would you reject H0: beta = {a}?"
        return "T3", sets, [("lower =", r2(b - c * se)), ("upper =", r2(b + c * se)), ("is .* inside", "YES" if inside else "NO")], text, {"T3", "T1"}
    lo = round(rng.uniform(-2, 1), 2); hi = round(lo + rng.uniform(0.1, 3), 2)
    sets = dict(t3_b="NA", t3_se="NA", t3_df=df, t3_level=lv, t3_a="NA", t3_lower=lo, t3_upper=hi, t3_n="NA", t3_k="NA", t3_c="NA")
    text = f"The {int(lv*100)}% confidence interval for beta_j is [{lo}, {hi}] with df = {df}. What are beta-hat_j and se(beta-hat_j)?"
    return "T3", sets, [("BACKWARDS: b-hat", r2((lo + hi) / 2)), ("BACKWARDS: se", r2((hi - lo) / (2 * c)))], text, {"T3"}
D12_MODELS = [("wage1", "log(wage)", ["educ", "exper", "tenure"]), ("wage1", "wage", ["educ", "exper"]), ("bwght", "bwght", ["cigs", "faminc"]),
              ("ceosal1", "log(salary)", ["log(sales)", "roe"]), ("sleep75", "sleep", ["totwrk", "educ", "age"]), ("gpa1", "colGPA", ["hsGPA", "ACT", "skipped"]),
              ("hprice1", "log(price)", ["log(sqrft)", "bdrms"]), ("discrim", "log(psoda)", ["prpblck", "log(income)", "prppov"]), ("meap93", "math10", ["log(expend)", "lnchprg"]),
              ("campus", "log(crime)", ["log(enroll)"]), ("hprice2", "log(price)", ["log(nox)", "log(dist)", "rooms", "stratio"]), ("hprice1", "log(price)", ["log(assess)"])]
def g_D12():
    d, y, xs = rng.choice(D12_MODELS); v = rng.choice(xs); a = rng.choice([0, 0, 0, 1, -1]); alpha = rng.choice([0.10, 0.05, 0.01]); h1 = rng.choice(["greater", "less", "two"])
    D = data(d); cols = [y] + xs; frame = pd.DataFrame({c: col(D, c) for c in cols}).replace([np.inf, -np.inf], np.nan).dropna()
    b, se, df, sig, _, _ = ols(frame[y].values, frame[xs].values); j = xs.index(v) + 1; t = (b[j] - a) / se[j]
    cR, cL, c2 = tppf(1 - alpha, df), tppf(alpha, df), tppf(1 - alpha / 2, df); rej = {"greater": t > cR, "less": t < cL, "two": abs(t) > c2}[h1]
    form = f"{y} ~ {' + '.join(xs)}"
    sets = dict(d12_data='"%s"' % d, d12_formula=form, d12_var='"%s"' % v, d12_h0=a, d12_alpha=alpha, d12_h1='"%s"' % h1)
    words = {"greater": "increases", "less": "reduces", "two": "has any effect on"}[h1]
    text = rng.choice([f"Data: {d}. Run reg <- lm({form}, data = {d}). Test whether {v} {words} {y}: H0: beta = {a} at the {int(alpha*100)}% level. Find the t-statistic for {v}.",
                       f"Data: {d}. Using lm({form}, data = {d}), find the critical value c at the {int(alpha*100)}% level for testing H0: beta_{v} = {a}.",
                       f"Data: {d}. Regress {y} on {', '.join(xs)}. What is the p-value for H0: beta_{v} = {a} against a two-sided alternative?"])
    return "D12", sets, [(r"t = \(", r2(t)), (r"H1: b > a   c", r2(cR)), (r"H1: b < a   c", r2(cL)), (r"H1: b != a  c", r2(c2)),
                         ("YOUR H1", "REJECT" if rej else "fail"), (r"p, H1: b != a", float(f"{2*(1-tcdf(abs(t),df)):.4f}"))], text, {"D12"}
def g_D14():
    d, y, xs = rng.choice([m for m in D12_MODELS if len(m[2]) >= 2]); v = rng.choice(xs)
    D = data(d); frame = pd.DataFrame({c: col(D, c) for c in [y] + xs}).replace([np.inf, -np.inf], np.nan).dropna()
    b, se, df, sig, _, _ = ols(frame[y].values, frame[xs].values); others = [x for x in xs if x != v]
    _, _, _, _, _, rj2 = ols(frame[v].values, frame[others].values); j = xs.index(v) + 1
    form = f"{y} ~ {' + '.join(xs)}"; sets = dict(d14_data='"%s"' % d, d14_formula=form, d14_xj='"%s"' % v)
    text = rng.choice([f"Data: {d}. Run reg <- lm({form}, data = {d}). Compute the standard error of the regression, sigma-hat = sqrt(SSR/(n - K - 1)).",
                       f"Data: {d}. For reg <- lm({form}, data = {d}) with X_j = {v}, find R_j^2.",
                       f"Data: {d}. Using lm({form}, data = {d}), compute se(beta-hat_j) for {v} by hand: sigma-hat / sqrt(SST_j (1 - R_j^2))."])
    return "D14", sets, [("sigma-hat = sqrt", r2(sig)), (r"R_j\^2 = R\^2", r2(rj2)), (r"se\(b_", r2(se[j])), ("df = n - K - 1", df)], text, {"D14"}
def g_S2():
    mode = rng.choice(["sigma_SST_R", "SSR", "sd"])
    if mode == "sigma_SST_R":
        s = round(rng.uniform(0.5, 30), 1); sst = rng.randint(20, 2000); r = round(rng.uniform(0, .9), 2)
        sets = dict(s2_sigma=s, s2_sigma2="NA", s2_SSR="NA", s2_n="NA", s2_k="NA", s2_SSTx=sst, s2_Rj2=r)
        text = f"A multiple regression has sigma-hat = {s}. For X_j, SST_j = {sst}, and regressing X_j on the other independent variables gives R_j^2 = {r}. Find se(beta-hat_j)."
        return "S2", sets, [(r"sd\(b1\) = se\(b1\)", r2(s / math.sqrt(sst * (1 - r))))], text, {"S2", "V7"}
    if mode == "SSR":
        n = rng.randint(15, 200); K = rng.randint(1, 6); ssr = rng.randint(100, 9000)
        sets = dict(s2_sigma="NA", s2_sigma2="NA", s2_SSR=ssr, s2_n=n, s2_k=K, s2_SSTx=rng.randint(20, 500), s2_Rj2=0)
        text = f"A multiple regression with K = {K} independent variables, estimated on n = {n} observations, has SSR = {ssr:,}. Find the standard error of the regression, sigma-hat."
        return "S2", sets, [(r"sigma \(or sigma-hat\)", r2(math.sqrt(ssr / (n - K - 1))))], text, {"S2", "V4"}
    n = rng.randint(8, 100); sx = round(rng.uniform(0.3, 6), 1); s = round(rng.uniform(1, 20), 1)
    sets = dict(s2_sigma=s, s2_sigma2="NA", s2_SSR="NA", s2_n=n, s2_k=1, s2_SSTx="NA", s2_SX=sx, s2_Rj2=0)
    text = f"A simple regression on n = {n} observations has sigma-hat = {s}, and the sample standard deviation of X is S_X = {sx}. Find se(beta-hat_1)."
    return "S2", sets, [(r"SST_x = \(", r2((n - 1) * sx ** 2)), (r"sd\(b1\) = se\(b1\)", r2(s / math.sqrt((n - 1) * sx ** 2)))], text, {"S2", "V2"}
def g_V6():
    sd = round(rng.uniform(0.1, 5), 2); k = rng.choice([2, 3, 4, 6, 9, 16, 0.5, 0.25]); sig = rng.choice([1, 1, 2, 3, 0.5])
    sets = dict(v6_sd=sd, v6_var="NA", v6_k=k, v6_sig=sig, v6_spread=1, v6_rj2="c(NA, NA)", v6_target="NA")
    text = rng.choice([f"Under MLR1-MLR5, sd(beta-hat_1) = {sd}. If the sample were {k} times as large, with SST_1 {k} times as large, what would sd(beta-hat_1) be?",
                       f"sd(b1-hat) = {sd}. The sample becomes {k} times as large and sigma is multiplied by {sig}. New sd?"])
    return "V6", sets, [(r"NEW sd \(se\)", r2(sd * sig / math.sqrt(k)))], text, {"V6"}
def g_B1():
    bt, bh, b2, dl = [round(rng.uniform(-2, 2), 2) for _ in range(4)]; bt = round(bh + b2 * dl, 4); ask = rng.choice(["b1_b1tilde", "b1_b1hat", "b1_b2hat", "b1_delta1"])
    if ask in ("b1_b2hat",) and abs(dl) < .05: dl = 0.3; bt = round(bh + b2 * dl, 4)
    if ask == "b1_delta1" and abs(b2) < .05: b2 = 0.4; bt = round(bh + b2 * dl, 4)
    vals = dict(b1_b1tilde=bt, b1_b1hat=bh, b1_b2hat=b2, b1_delta1=dl); want = vals[ask]; vals[ask] = "NA"
    lab = {"b1_b1tilde": "b1-tilde =", "b1_b1hat": "b1-hat =", "b1_b2hat": "b2-hat =", "b1_delta1": "delta1 ="}[ask]
    text = f"The simple regression of Y on X_1 gives beta-tilde_1 = {bt if ask!='b1_b1tilde' else '?'}. The multiple regression gives beta-hat_1 = {bh if ask!='b1_b1hat' else '?'} and beta-hat_2 = {b2 if ask!='b1_b2hat' else '?'}, and the slope from regressing X_2 on X_1 is delta-tilde_1 = {dl if ask!='b1_delta1' else '?'}. Find the missing one."
    return "B1", vals, [(lab, r2(want))], text, {"B1", "B2"}
def g_B2():
    b2 = round(rng.uniform(-10, 10), 2); dl = round(rng.uniform(-2, 2), 2)
    text = f"In the population, wage = b0 + b1 educ + b2 ability + U with beta_2 = {b2}. You omit ability. The slope from regressing ability on educ is delta-tilde_1 = {dl}. What is the bias of the simple-regression slope?"
    return "B2", dict(b2_beta2=b2, b2_delta1=dl, b2_beta1="NA"), [("bias =", r2(b2 * dl))], text, {"B2", "B1"}
def g_S4():
    b = round(rng.uniform(-1, 1), 3); dx = rng.randint(1, 8); px = rng.randint(1, 20)
    sets = dict(s4_b=b, s4_dx=dx, s4_pctx=px, s4_old="NA", s4_new="NA")
    m = rng.choice(["loglevel", "loglog"])
    if m == "loglevel":
        text = f"A log-level regression gives log(y)-hat = 1.5 + {b} x. By about what percent does predicted y change when x rises by {dx}?"
        return "S4", sets, [(r"log\(y\) = ... \+ b x   %Dy = 100", r2(100 * b * dx))], text, {"S4", "L4", "L1", "S7"}
    text = f"A log-log regression gives log(y)-hat = 4.9 + {b} log(x). By about what percent does predicted y change when x rises by {px}%?"
    return "S4", sets, [(r"log\(y\) = ... \+ b log\(x\)  %Dy", r2(b * px))], text, {"S4", "L3", "L2"}
def g_S7():
    k = rng.choice([2, 3]); b0 = round(rng.uniform(-5, 10), 1); bs = [round(rng.uniform(-3, 3), 1) for _ in range(k)]
    at = [rng.randint(0, 20) for _ in range(k)]; dx = [rng.randint(-3, 4) for _ in range(k)]; xb = [round(rng.uniform(0, 20), 1) for _ in range(k)]
    R = lambda v: "c(%s)" % ", ".join(str(x) for x in v)
    sets = dict(s7_b0=b0, s7_b=R(bs), s7_at=R(at), s7_dx=R(dx), s7_xbar=R(xb), s7_ybar="NA", s7_yhat="NA", s7_dy="NA")
    eq = f"{b0} " + " ".join(f"{'+' if c >= 0 else '-'} {abs(c)}x_{i+1}" for i, c in enumerate(bs))
    text = f"A multiple regression gives y-hat = {eq}. Find the predicted value at " + ", ".join(f"x_{i+1} = {a}" for i, a in enumerate(at)) + "."
    return "S7", sets, [("PREDICTION at", r2(b0 + sum(b * a for b, a in zip(bs, at)))), ("CHANGE when", r2(sum(b * d for b, d in zip(bs, dx)))),
                        ("y-bar at", r2(b0 + sum(b * x for b, x in zip(bs, xb))))], text, {"S7", "M1", "M2", "M3"}
def g_S5():
    vals = sorted(rng.sample(range(-5, 30), 3)); p1 = round(rng.uniform(.1, .6), 1); p2 = round(rng.uniform(.1, 1 - p1 - .1), 1); p3 = round(1 - p1 - p2, 1)
    ps = [p1, p2, p3]; A = rng.choice([2, 3, -2, -1, 4]); B = rng.choice([-7, 4, 0, 3])
    E = sum(v * p for v, p in zip(vals, ps)); V = sum(v * v * p for v, p in zip(vals, ps)) - E * E
    sets = dict(s5_v="c(%s)" % ", ".join(map(str, vals)), s5_pv="c(%s)" % ", ".join(map(str, ps)), s5_A=A, s5_B=B)
    text = f"A random variable X takes the values {vals[0]}, {vals[1]} and {vals[2]} with probabilities {p1}, {p2} and {p3}. Find Var({A}X {'+' if B >= 0 else '-'} {abs(B)})."
    return "S5", sets, [(r"(?<=ANSWER )E\[Y\] ", r2(E)), (r"(?<=ANSWER )Var\(Y\) ", r2(V)), (r"(?<=ANSWER )Var\((?:-?[0-9.]+|-)Y", r2(A * A * V))], text, {"S5", "P1", "P3"}
def g_S8():
    b0 = round(rng.uniform(-5, 10), 1); b1 = round(rng.uniform(-3, 3), 2); x = rng.randint(1, 30); y = round(rng.uniform(-10, 40), 1)
    sets = dict(s8_b0=b0, s8_b1=b1, s8_x=x, s8_y=y)
    text = f"The OLS line is y-hat = {b0} + {b1}x. One observation has x = {x} and y = {y}. What is its residual?"
    return "S8", sets, [(r"residual at x = ", r2(y - (b0 + b1 * x)))], text, {"S8"}
def g_D0():
    d, x, by = rng.choice([("wage1", "wage", "female"), ("wage1", "wage", "married"), ("wage1", "educ", "nonwhite"), ("hprice1", "price", "colonial"), ("bwght", "bwght", "male"), ("ceosal1", "salary", "finance")])
    val = rng.choice([0, 1]); D = data(d); g = D[D[by] == val][x].astype(float)
    sets = dict(d0_data='"%s"' % d, d0_x='"%s"' % x, d0_y='"%s"' % x, d0_by='"%s"' % by, d0_val=val)
    text = f"Data: {d}. What is the sample mean of {x} among observations with {by} = {val}?"
    return "D0", sets, [(f"GROUP mean of {x}", r2(g.mean())), (f"mean of {x}", r2(D[x].astype(float).mean())), (f"sd of {x}", r2(D[x].astype(float).std()))], text, {"D0"}
def g_U1():
    b = round(rng.uniform(-50, 50), 3); c = rng.choice([1000, 0.001, 100, 0.01, 12])
    text = rng.choice([f"The OLS slope is {b}. Every value of x is multiplied by {c}. What is the new slope?",
                       f"A regression has slope {b}. If x were measured so that each value is {c} times as large, what would the slope be?"])
    return "U1", dict(u1_b1=b, u1_c=c), [("new slope =", r2(b / c))], text, {"U1", "S3", "K8"}
GENS = [g_T1, g_T1, g_T2, g_T3, g_D12, g_D12, g_D14, g_S2, g_S2, g_V6, g_B1, g_B2, g_S4, g_S7, g_S5, g_S8, g_D0, g_U1]

# ---------------- main ----------------
cases = []
for r in range(ROUNDS):
    for g in GENS:
        tag, sets, checks, text, ok_tags = g(); cases.append(dict(gen=g.__name__, tag=tag, code=block_code(tag, {k: str(v) for k, v in sets.items()}), checks=[c for c in checks if c[1] is not None], text=text, ok=ok_tags))
res = run_blocks(cases); bad = 0; nchk = 0; fails = {}
for k, c in enumerate(cases):
    out = res.get(k, "")
    for lab, want in c["checks"]:
        nchk += 1; got = grab(out, lab)
        if isinstance(want, str): ok = isinstance(got, str) and got.upper().startswith(want.upper())
        else: ok = isinstance(got, float) and abs(got - want) <= (0.00011 if abs(want - round(want, 2)) > 1e-9 else 0.0101)
        if not ok:
            bad += 1; fails.setdefault(c["gen"], []).append((lab, want, got, {x: y for x, y in re.findall(r"(?m)^(\w+)\s*<- ([^#\n]*)", c["code"])}))
print(f"ANSWERS: {nchk - bad}/{nchk} checks correct over {len(cases)} random questions")
for g, fl in fails.items():
    print(f"  {g}: {len(fl)} wrong, e.g. {fl[0][:3]}  inputs {fl[0][3]}")
# routing
with tempfile.NamedTemporaryFile("w", suffix=".tsv", delete=False, dir=HERE) as f:
    for c in cases: f.write(c["text"].replace("\t", " ").replace("\n", " ") + "\n")
    tp = f.name
rs = ('invisible(capture.output(suppressWarnings(source("%s")))); q <- readLines("%s")\n'
      'for (x in q) { o <- NULL; capture.output(o <- suppressWarnings(FIND(x, go = FALSE))); cat(paste(o, collapse = " "), "\\n") }') % (SCRIPT, tp)
with tempfile.NamedTemporaryFile("w", suffix=".R", delete=False, dir=HERE) as f: f.write(rs); rp = f.name
try: rout = [l.split() for l in subprocess.run(["Rscript", rp], capture_output=True, text=True, cwd=HERE).stdout.strip().split("\n")]
finally: os.remove(rp); os.remove(tp)
top1 = top2 = 0; rmiss = {}
for c, o in zip(cases, rout):
    if o and o[0] in c["ok"]: top1 += 1
    elif os.environ.get("SHOW1"): print("   top1 miss", c["gen"], " ".join(o[:3]), "|", c["text"][:120])
    if any(t in c["ok"] for t in o[:2]): top2 += 1
    else: rmiss.setdefault(c["gen"], []).append((" ".join(o), c["text"][:110]))
print(f"ROUTING: top-1 {top1}/{len(cases)} ({100*top1/len(cases):.1f}%), top-2 {top2}/{len(cases)} ({100*top2/len(cases):.1f}%)")
for g, m in rmiss.items(): print(f"  {g}: {len(m)} not in top 2, e.g. {m[0]}")
sys.exit(1 if bad else 0)
