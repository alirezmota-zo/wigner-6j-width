# Chains of partial sums

Supplement to [Companion identities to the discrete width potential](../../Width-6j-Companion-Notes.pdf), Note 06, by Ali Reza Motavalli, Independent researcher  
*For Zohre*  
27 December 2026

## Scalar formula

Let Sⱼ be the sum of the first j steps of a finite integrable real walk, with S₀ = 0. Under exchangeability, the expected maximum of S₀ through Sₙ equals the sum over j from 1 to n of E[max(0,Sⱼ)] / j.

[Solari and Dunnage (1976)](https://doi.org/10.1017/S0021900200094444) treat finite exchangeable increments. [Pitman and Tang, p. 105, Lemma 3.2, equation (3.6)](https://www.columbia.edu/~wt2319/Extreme%20order.pdf#page=9) state the formula explicitly and discuss its relation to [Spitzer (1956)](https://doi.org/10.1090/S0002-9947-1956-0079851-X) for independent identically distributed increments.

[Mukeru and Mulaudzi (2026), abstract](https://doi.org/10.1155/jpas/3314998) give the scalar identity assuming invariance in distribution of each initial block under cyclic shifts. The intermediate Lean theorem requires a measure-preserving map on the given sample space for each prefix. For the pathwise cancellation, compare [Xu, §§4.1–4.2, pp. 36–38, Lemma 4.2 and equation (4.1)](https://arxiv.org/pdf/1704.01377#page=45). Xu traces the identity to Hunt and the proof to Dyson via Kac.

For the vector application, [Vysotsky and Zaporozhets, §3.2, Corollary 3, p. 12](https://arxiv.org/pdf/1506.07827#page=12) give the first intrinsic volume formula for a random walk with i.i.d. increments under (H), which excludes mass on any affine hyperplane (pp. 2 and 10). Note 06 averages over all permutations for a finite exchangeable vector law with integrable norms.

## Checked scope

* `PrefixRotation` gives the pathwise increment of the running maximum. On the event that the prefix sum is nonnegative, this increment is the first step plus a difference of two shorter maxima, one on the rotated path. On the complementary event the increment vanishes.
* `WalkAverage` integrates the identity. The theorem `WidthWalk.spitzer_average` assumes measurable integrable real increments and, for each prefix, a measure-preserving map rotating its coordinates one place to the left. The shorter maxima cancel in expectation, and all the steps have equal integrals restricted to that prefix event.
* `Exchangeable` constructs the rotations from permutation invariance of the finite real path law. The theorem `WidthWalk.exchangeable_max` requires integrable coordinates on canonical real path space. For a probability measure the resulting integral identity is the stated expectation formula. No independence or continuity of the law is needed.

For the width application, `WidthWalk.mean_width` takes as input the scaled positive-part projection identities for each prefix. The Gaussian projection, vector averaging, subset count and orthonormal asymptotics remain written arguments. The separate `WidthComparison.subsetWeight` check assumes the factorial relation. The three modules here do not treat the Farey or polytope statements.

## Reproduction

Use Lean 4.34.1 with Mathlib at `d13f23b723b8a846827a245b89c10fc7d3f11612`. Run from this directory with the pinned Mathlib build and its dependencies on `LEAN_PATH`. The 16 axiom queries use only `propext`, `Classical.choice` and `Quot.sound` or a subset.

```sh
set -eu
export LEAN_PATH=".:$LEAN_PATH"
for m in PrefixRotation WalkAverage Exchangeable
do
  lean -j1 -DautoImplicit=false -DwarningAsError=true -o "$m.olean" "$m.lean"
  leanchecker -v "$m"
done
leanchecker --fresh -v Exchangeable
```

The author contributed to problem selection, critical interrogation of intermediate arguments, and the direction of solution strategies.

**AI assistance.** Astra (OpenAI Codex) assisted with mathematical development, Lean formalization, computation and drafting of this supplement. The manuscript records assistance used for the original work.
