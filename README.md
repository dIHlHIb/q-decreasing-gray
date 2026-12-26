# One-bit Gray codes for q-decreasing words

Baril, Kirgizov and Vajnovszki gave one-bit orders for q = 1 and three-bit orders for every positive integer q. [Conjecture 1, p. 16](https://arxiv.org/pdf/2010.09505v2#page=16) asks whether one bit always suffices. We use the positive-integer domain made explicit in [Kirgizov, Conjecture 4.1](https://www.fq.math.ca/Papers1/60-5/kirgizov1.pdf#page=7). [Wong, Liu, Lam and Im](https://doi.org/10.1007/978-981-97-0566-5_8) gave cyclic two-bit orders for all positive real q. [Liu and coauthors, Theorem 21](https://drops.dagstuhl.de/storage/00lipics/lipics-vol331-cpm2025/LIPIcs.CPM.2025.22/LIPIcs.CPM.2025.22.pdf#page=13) state a constant amortized time bound for two-bit generation, with details deferred.

**Result.** For every length n ≥ 0 and every integer q ≥ 1, all q-decreasing binary words can be listed exactly once with a single bit change at every step. The new construction covers every q ≥ 2. For q = 2 its two ends are zero past the fourth position. For q ≥ 3 they are zero past the third. For q = 1 the paper invokes [Theorem 4](https://arxiv.org/pdf/2010.09505v2#page=15) for positive lengths. The Lean development proves this case directly. At n = 0 list the empty word once.

A maximal block of a positive number a of zeros allows fewer than qa consecutive ones immediately after it. Initial ones are unrestricted. For instance, at q = 2, 00111 is allowed and 011 is forbidden. Test the complete following run even if it ends the word. A final run of zeros has b = 0 and passes automatically.

Read the [paper](paper.pdf) or its [LaTeX source](paper.tex). The author is **dIHlHIb**.

## Lean proof of Theorem 1

Read [the definitions](lean/Statement.lean) and [the theorem](lean/Main.lean). `Gray.theorem1` quantifies over all positive natural q and all natural lengths n. Its conclusion gives a nonempty list, uniqueness, every one-bit step, exact membership, and the endpoint bounds. The two specializations are [the endpoint result](lean/MainNew.lean) and [the conjecture](lean/Conjecture.lean).

The build uses Lean 4.19.0 with core and Std only. From this directory, with `lean` of that version on the PATH, run

```sh
sh lean/build.sh
```

The script runs one module at a time and ends with [the axiom audit](lean/Audit.lean). The only dependencies printed for the five audited theorems are `propext`, `Classical.choice` and `Quot.sound`. See the [Lean guide](lean/README.md) for build options, resource measurements, generated data, and a reading order.

## Reproduce the program checks

Use Node.js 18 or newer from this directory. No package installation or network access is needed.

```sh
node verify.cjs && node test.cjs
```

| File | Local trees | Types | Initial types | Path claims | Route choices | Nonterminal checks |
|---|---:|---:|---:|---:|---:|---:|
| [two.txt](two.txt) for q = 2 | 233 | 62 | 9 | 131 | 167 | 550 |
| [many.txt](many.txt) for q ≥ 3 | 1855 | 146 | 26 | 307 | 806 | 5939 |

[verify.cjs](verify.cjs) is the original certificate checker. It reads only the two certificates, enumerates the finite cover from Sections 4–5, and verifies the induction rules. It rejects uncovered initial types, failed joins, missing subclaims and unused route alternatives. The proof that the finite cover suffices for arbitrary n and q is in the paper. [test.cjs](test.cjs) separately compares all 169 instances with 0 ≤ n ≤ 12 and 2 ≤ q ≤ 14 against direct tests on binary strings, totaling 98,016 words. It also exercises longer streams and checks the exact thirteen-word example.

A second implementation, [independent.py](independent.py), uses only Python 3.10+ and the two data files. It replays the obligations in both orientations, scans full runs independently of the table lookup, and expands actual words. It includes a separate test of the published q = 1 order. The default covers 170 instances with 0 ≤ n ≤ 16 and 1 ≤ q ≤ n+2, totaling 1,922,627 words.

```sh
python3 independent.py
```

The optional longer run `python3 independent.py . 22` takes more time. See [STATUS.md](STATUS.md) for results.

## Generate a code

```sh
node gray.cjs 4 2
node gray.cjs 4 2 --flips
```

The arguments are n and q. The first command prints the full listing. The second prints the initial word followed by one zero-based index per transition, counted from the left. The four-bit example begins 0000, 0100, 0101, 0001. A listing can be exponentially long.

For streaming, call `require('./gray.cjs')(n,q)` and use the returned `start`, `finish`, and `flips` iterator. The low bit of an endpoint integer is the leftmost word bit. Pad at the right with zeros to length n. Flip output takes constant amortized work per word in the model of Section 7. The stack uses space linear in n. The bound is for integer q ≥ 2 after input parsing and capping. It excludes I/O, printing each complete word and any guarantee of worst-case delay.

## Limits and review

The code implements the new construction for q ≥ 2. It accepts safe integers, with n capped at 50,000,000 to keep arithmetic exact. Available memory and output size impose practical limits far below that cap for full enumeration. The theorem is unbounded. The order is linear. No constant amortized one-bit generation claim is made for q = 1. Extending the statement to rationals would fail even at q = 3/2, n = 7 by weight parity (37 even, 39 odd).

The proofs, programs and text were produced with heavy use of AI systems. An independent AI review rederived the proofs and replayed the certificates using separate code. No human expert or journal has reviewed this work. See [STATUS.md](STATUS.md). The Lean proof establishes the mathematical listing and endpoint claims. The executable generator, complexity analysis, experimental counts, historical attribution and priority claims remain outside the formal theorem.

Code and certificates are available under MIT. Text is available under CC BY 4.0. See [LICENSE](LICENSE).
