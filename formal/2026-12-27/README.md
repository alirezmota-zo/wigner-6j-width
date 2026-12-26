# Chains of partial sums

Supplement to [Companion identities to the discrete width potential](../../Width-6j-Companion-Notes.pdf), Note 06, by Ali Reza Motavalli, Independent researcher  
*For Zohre*  
27 December 2026

## Scalar formula

Let Sⱼ be the sum of the first j steps of a finite integrable real walk, with S₀ = 0. Under exchangeability, the expected maximum of S₀ through Sₙ equals the sum over j from 1 to n of E[max(0,Sⱼ)] / j.

This is the exchangeable maximum identity of [Solari and Dunnage (1976)](https://doi.org/10.2307/3212841). See also [Pitman and Tang, Lemma 3.2, equation (3.6)](https://www.columbia.edu/~wt2319/Extreme%20order.pdf#page=9) and [Spitzer (1956)](https://doi.org/10.2307/1993051). The random-walk formula for the first intrinsic volume appears in [Vysotsky and Zaporozhets, Corollary 3](https://arxiv.org/pdf/1506.07827#page=12).

For the same scalar identity under invariance in distribution of each prefix under cyclic rotations, see [Mukeru and Mulaudzi (2026)](https://doi.org/10.1155/jpas/3314998). In the intermediate Lean theorem the rotations act by measure-preserving maps on the given sample space.

## Checked scope

* `PrefixRotation` gives the pathwise increment of the running maximum. On the event that the prefix sum is nonnegative, this increment is the first step plus a difference of two shorter maxima, one on the rotated path. On the complementary event the increment vanishes.
* `WalkAverage` integrates the identity. For each prefix a measure-preserving rotation suffices. The shorter maxima cancel in expectation, and all the steps have equal integrals restricted to that prefix event.
* `Exchangeable` constructs the rotations from permutation invariance of the finite real path law. The theorem `WidthWalk.exchangeable_max` requires integrable coordinates. No independence or continuity of the law is needed.

For the width application, `WidthWalk.mean_width` takes as input the scaled positive-part projection identities for each prefix. The proof does not construct the Gaussian direction, derive the projection identities for the vector walk, or treat the separate Farey and polytope statements.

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
