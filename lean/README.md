# A Lean proof of Theorem 1

This development was written with heavy use of AI systems. Lean checks the proof. No human expert has reviewed whether the definitions express the intended statement.

Read [Statement.lean](Statement.lean) first, then [Main.lean](Main.lean). The latter proves `Gray.theorem1`. [Audit.lean](Audit.lean) checks that this term inhabits the original proposition `Gray.Theorem1` and prints the axiom dependencies of the main results.

A word is a list of Booleans, with `false` denoting zero. In `Decreasing`, the prefix before the tested zeros must be empty or end in one. The suffix after the ones must be empty or start in zero. These two boundaries select the full runs. Initial ones are free. For trailing zeros the omitted test would be 0 < qa, automatic under the hypotheses. `Flip` uses identical prefixes and suffixes with complementary middle bits. `Listing` requires a nonempty list, no duplicates, a flip at every adjacent pair and an equivalence for membership. `Short k` requires every bit after the first k to be zero. The theorem constrains both ends of the same list, with k = 4 for q = 2 and k = 3 for larger q.

## Reproduction

Run from this directory, with Lean 4.19.0 available as `lean`.

```sh
sh build.sh
```

[build.sh](build.sh) checks the Lean sources for forbidden constructs, then compiles every module in [order](order), one at a time, through [one.sh](one.sh). With elan, `LEAN="lean +leanprover/lean4:v4.19.0" sh build.sh` selects the version. `LEAN` may name any command that runs Lean, and `OUT` another relative output directory. No network access, Lake, mathlib, external libraries, generator run or proof cache is needed. The only external Lean import is `Std`.

For example, after building the dependencies, `sh one.sh Main Conjecture Allowed Forbidden Empty NoConstant Audit` reruns the final checks. The four small tests cover the allowed word 00111, the forbidden word 011, length zero, and the impossibility of listing the two one-letter words with zero changes.

`MEASURE=1 sh build.sh` records elapsed time, process CPU time and peak resident memory for each module through [measure.py](measure.py). [TIMINGS.tsv](TIMINGS.tsv) records one fresh serial build on macOS with one thread. Its 337 per-module elapsed times sum to about 12.6 minutes. The maxima were 8.49 seconds for [Simulation](Simulation.lean) and 1,360.9 MB peak RSS for [Extra12](Extra12.lean).

## Reading the argument for q ≥ 2

1. [Runs](Runs.lean), [Block](Block.lean), [Scan](Scan.lean) and [Free](Free.lean) connect the maximal-run definition to [Words](Words.lean). The budget p allows fewer than p more ones. A zero adds q while in zero mode, and resets the budget to q otherwise. The initial budget n+1 allows every possible leading run.
2. [Tree](Tree.lean) labels the depth-six tree. A clock for an integer t stores max(0,t+1). With L = q+2, a pulse tests residue 1 of the stored value, giving D(t) with the nonnegative guard. Two pulses, at the clock and after subtracting L−1, give C(t). These formulas assign marks directly at every needed cutoff. Their interpretation as signed counts is unnecessary for the implication from verified routes to paths.
3. [Offset](Offset.lean), [Shrink](Shrink.lean) and [Period](Period.lean) preserve the observations used by [Simulation](Simulation.lean). For r = zL+k the ordinary observations compare k+j to d or L+d, with quotient bounds. For periods above 18 the proof moves to period 17 or 18 with equal parity, retaining the distances that can affect these comparisons. Subtracting 2L at large r gives r ≤ 9L+6. [Cover](Cover.lean) treats small budgets directly and large budgets via eight related pulses on a single loss clock. At r ≤ 6 the latter clock is necessarily zero for a budget above six.
4. [Replay](Replay.lean) defines the test. [Two](Two.lean) and [Many](Many.lean) contain the literal tables. A height-three tag uses mixed radices to number the shapes. `pick` removes a whole piece and makes every ancestor unavailable. `Pool.done` requires that no unchecked leaf remains. [Pick](Pick.lean) proves that each successful removal splits the language into disjoint parts. [Edge](Edge.lean) proves the numerical join test sufficient on equal-length words. [Route](Route.lean) assembles the pieces in the certified order.
5. [Depth](Depth.lean) and [ReadyTree](ReadyTree.lean) let [Lift](Lift.lean) use the shorter-length hypotheses at the proper descendants. [Initial](Initial.lean) and [Certified](Certified.lean) give a listing with short ends. [TwoTheorem](TwoTheorem.lean), [ManyGrid](ManyGrid.lean) and [MainNew](MainNew.lean) discharge the finite hypotheses.

### Finite proof

Every grid index is a **period** L. Files such as `S05r008.lean` check a few consecutive lengths, starting at eight in that example. Direct checks cover periods 4 through 10. Each `Clocks` file verifies that the listed representatives cover all reduced loss clocks. For periods 11 through 18, [FieldEq](FieldEq.lean) transports a whole row of tests from a matching row. Equality of parity, length truncated at seven, and all 64 pulse observations suffices. [BasisSync](BasisSync.lean) transports the large-budget loss patterns.

The sources for these transfers are the rows for periods 9 and 10 and 57 extra rows. [Source](Source.lean) validates each compressed reference. [Mapped](Mapped.lean) and the `Map` files check the matches and ensure that the reference list covers every required length. [Transfer](Transfer.lean) gives the remaining grids. All closed Boolean checks use kernel reduction. The choice of references and the table translator are outside the trusted base.

## Reading the unit case

The construction follows the zero-starting diagonals of Baril, Kirgizov and Vajnovszki, cited in the paper. [Cell](Cell.lean) indexes blocks by the end d of the first one run, its length j, and a zero-starting suffix, with a separate cell for the zero word. [CellInj](CellInj.lean) and [AreaStarts](AreaStarts.lean) prove uniqueness and exact coverage. [Weld](Weld.lean) transports disjoint region unions to list concatenations.

[Snake](Snake.lean) alternates block orientations. [TwoRows](TwoRows.lean), [LongRows](LongRows.lean) and [LastPartial](LastPartial.lean) handle ordinary rows, the split into first words and tails, and the special final pair of rows. [CoreRows](CoreRows.lean) joins groups from the outside in with stride four. For r congruent to three modulo four its path covers zero and all rows d ≥ r−1. [StartWalk](StartWalk.lean) specializes to r = 3 and handles shorter lengths. [UnitWalk](UnitWalk.lean) joins the leading-one part to this path. [UnitTheorem](UnitTheorem.lean) concludes the case q = 1.

## Additional checks

```sh
python3 generate.py
python3 negative.py
```

[generate.py](generate.py) checks 214 generated modules against a fresh translation. It also decodes the Lean data back to text and compares all 438 claims, allowing the grouping of claims by tag. The optional `--write` flag regenerates the sources. [negative.py](negative.py) runs after a build and uses the same `LEAN` and `OUT` settings. It checks that kernel reduction rejects changing 200300 to 200200 in the one-bit route of either family and making the second residue test hit at −1. It uses disposable fixtures. Neither script is required for the theorem.
