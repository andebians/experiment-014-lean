# 014 · A logarithmic bound for intersection counts

Partial Lean 4 formalization for [Experiment 014](https://github.com/andebians/math-experiments/tree/main/experiments/014). AI-assisted, pending independent review. The [source](IntersectionCounts.lean) uses only Std.

## What is proved

- `IntersectionCounts.lower` shows that two binary row lists agreeing on all intersections through size k, yet disagreeing somewhere, must each contain at least 2^k rows. Repetitions are allowed. The empty intersection fixes the common size.
- `IntersectionCounts.allCounts` gives the corresponding sufficiency criterion. This is the minimum-volume bound for trades, see [Ghorbani et al.](https://arxiv.org/abs/1810.02296).
- Encoding cyclic summands as rows, the group reconstruction argument and the two-power theorem remain hand arguments.

## Replay

Install the version in [lean-toolchain](lean-toolchain) with elan. Run `sh verify.sh` from a clean checkout. This builds the root module, prints types and axiom dependencies via [Audit.lean](Audit.lean), and runs leanchecker on IntersectionCounts. The [local replay transcript](logs/replay.txt) covers this module with the installed standard library. No Mathlib download or Python package is required.
