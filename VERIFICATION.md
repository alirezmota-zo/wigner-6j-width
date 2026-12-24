# Verification scope — quantitative width revision (25 December 2026)

Unrefereed preprint. Historical priority is not established. The
original ten modules, 61 selected axiom reports, exact and numerical
experiments, figures and source remain available unchanged, both as
the original archive and within the revised archive. The historic
verification reports are not a fresh recompilation of all ten modules.

The three additive sources QuantitativeCoefficients, QuantitativeAggregation
and ReflectionAggregation check exact normalized diagonal/offdiagonal
recurrence rearrangements, the altitude lower bound, scalar smoothing
exponent balances for k^(-1/5) and k^(-2/9), and endpoint power
integrability and definite integration. The isolated four-source
fresh closure, including exact inherited Moments.lean, passed strict
compilation and native Lean kernel replays. The printed principal
declarations list only propext, Classical.choice and Quot.sound.
Existing Lean 4.34.1 and Mathlib d13f23b723b8a846827a245b89c10fc7d3f11612
were used. The inherited cosmetic unnecessarySeqFocus linter was
disabled only for the original dependency; no software was installed.

Theorem 5 is a written analytical proof of a uniform positive block
error rate under fixed positive outer lengths and bounded spin
rounding. Actual Wigner recurrence and orthogonality are inputs.
The bounded-operator Duhamel, reflection cancellation, CDF smoothing,
and full block-error assembly are not all machine-formalized.
The estimate does not assert an optimal rate, pointwise oscillatory
asymptotics or a Euclidean width for unrealizable length arrays.

The exact archive contains the focused revised manuscript, the two
original figures, the supplementary notes and corresponding TeX,
the exact extracted original companion body, original archive files,
and the additive replay instructions and receipts. See
REVISION-README.md, QuantitativeWidth.md, ReflectionRateAudit.md
and AdditiveLean/replay.py. The repository SHA256SUMS excludes itself.
