# A discrete width potential for Wigner 6j probabilities

**Ali Reza Motavalli** · Independent researcher · [ORCID 0009-0002-7640-125X](https://orcid.org/0009-0002-7640-125X)  
Unrefereed preprint, revised 25 December 2026.

- [Current focused manuscript (PDF)](Width-6j-Quantitative.pdf)
- [Complete source, companion notes and reproducibility archive (ZIP)](Width-6j-Quantitative-Proof-Bundle.zip)
- [Companion notes (PDF)](Width-6j-Companion-Notes.pdf)
- [Verification scope](VERIFICATION.md) · [SHA-256 checksums](SHA256SUMS)

A finite sum of squared Wigner 6j recoupling coefficients determines a
potential independent of the chosen four-edge circuit. Its mixed
differences recover individual probabilities. Under dilation, the
rescaled potential converges to first intrinsic volume and gives a
boundary Regge action. The revised paper proves an explicit uniform
positive-block error bound O(k^(-2/9)) for fixed positive exterior
lengths and bounded admissible spin rounding, including across turning
thresholds. Its proof uses reflection cancellation of the first-order
Jacobi coefficient slopes and a smoothed CDF comparison; it is not a
claimed optimal rate or pointwise asymptotic of oscillating 6j symbols.
The previously integrated eleven companion results have been retained
as supplementary notes rather than presented as a separate paper.

Keywords: Wigner 6j symbol, Jacobi recurrence, recoupling, Regge action,
intrinsic volume, quantitative asymptotics, arithmetic tensor geometry.

## Reproducibility and original material

The archive preserves the original ten Lean modules, verification
reports, experiments and source. Three additive modules check exact
recurrence-coefficient identities, exponent balances and endpoint
integrability; a fresh four-source strict/native closure including
the original Moments dependency passed. The operator Duhamel and
Fourier comparison and full block error assembly are written proofs,
not claimed end-to-end Lean-formalized.

Original [manuscript](Width-6j.pdf), [source and verification archive](Width-6j-source-and-verification.zip)
and [README](README-original.md) remain byte-for-byte unchanged from
commit 5c52dcd9b07e38d1270b70bc46fea80c99b7a854.

The author contributed to problem selection, critical interrogation of
intermediate arguments, and direction of solution strategies. OpenAI
ChatGPT and Codex assisted with mathematical development, formalization,
computation and drafting; Google Gemini assisted with mathematical
critique and refinement. Historical priority is not asserted.

This work by Ali Reza Motavalli is licensed under [Creative Commons Attribution 4.0 International](https://creativecommons.org/licenses/by/4.0/).
