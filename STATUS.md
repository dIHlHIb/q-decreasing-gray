# Verification status

**Independent AI review completed.** No human expert or journal has reviewed this work. The proof, programs and text were produced with heavy use of AI systems.

For every integer q ≥ 2 the proof combines the unbounded reduction in Sections 2–6 with the two checked tables. At q = 1 the result uses [Baril, Kirgizov and Vajnovszki, Theorem 4](https://arxiv.org/pdf/2010.09505v2#page=15) and the trivial empty-length case. The independent review rederived the argument and tested both constructions. The generator in gray.cjs and the constant amortized flip-output analysis apply only to q ≥ 2.

## Lean 4.19.0

[Gray.theorem1](lean/Main.lean) proves the full integer theorem with the endpoint bounds. The proof uses core and Std. The kernel checks the unbounded reduction, the finite path obligations, the lifting argument, and the equality with the maximal-run language. The [unit case](lean/UnitTheorem.lean) is proved in Lean as well. The [audit](lean/Audit.lean) checks the type against [the original interface in this development](lean/Statement.lean). All five printed axiom lists contain only `propext`, `Classical.choice`, and `Quot.sound`.

A clean serial build checked 337 modules. The longest single module took 8.49 seconds. The largest peak resident set was 1,360.9 MB. See the [timings](lean/TIMINGS.tsv) and [reproduction details](lean/README.md).

The data comparison matched all 214 generated modules and recovered all 438 claims with their routes. In separate negative tests, kernel reduction rejected a duplicate prefix in each table and an incorrect hit at −1. The Node verifier and tests and the independent Python check through length 16 also passed during formalization.

The development treats the sign formulas as labels. It does not need a theorem counting even and odd suffixes. It uses a different finite cover and checks the supplied route data on that cover. It proves existence and the endpoint bounds independently of the JavaScript and Python programs. Section 7's machine model, timing and space analysis, the prefix obstruction, rational counterexample, discovery of the certificates and literature claims remain on paper.

The [Lean guide](lean/README.md) explains how to reproduce the build and compare the generated modules against both text files.

## Program checks from the earlier review

The [README](README.md) gives the commands. Runs used Node.js 24 and Python 3.14.

* Both checkers reproduced the 233 and 1,855 local descriptions and all 550 and 5,939 nonterminal obligations respectively. The second checker also tests each passing route in reverse. Both reject deliberately corrupted copies with wrong terminal data, a duplicated length-one prefix or a damaged boundary in the displayed example.
* The Node tests checked all 98,016 outputs in 169 small instances, the exact four-bit example, short endpoints and stream prefixes. The full-word and flip-index command lines for n = 4 and q = 2 were run. Both prefix-contiguity calculations returned 2, 2, 0 ordered endpoint pairs at lengths 8, 9, 10.
* The independent Python enumeration compared its outputs with a direct maximal-run scan and checked every adjacency. Its extended run through n = 22 with q = 1 through n+2 covered 299 instances and 169,510,229 words counted across instances. The q = 1 implementation tests the cited construction separately. For fixed n, q ≥ n gives the full cube. Finite listing tests alone cannot prove the universal result.
* A separate comparison checked the JavaScript output against the Python order for n = 0 through 16, q = 2 through n+2 after applying the generator's cap, and the first 300 transitions for 13 parameters at length 257. All 1,919,611 transitions matched.

## Limits

The priority search found the integer conjecture restated in [Kirgizov's 2026 habilitation, Conjecture 22](https://kirgizov.link/publications/kirgizov-hdr.pdf#page=71). It found no earlier general one-bit result. This is a bounded search of indexed public sources and cannot establish priority conclusively.

The PDF was typeset from the manuscript with a local renderer. All eight pages were rendered and inspected. Compilation by a LaTeX engine remains untested.
