# A discrete width potential for Wigner 6j probabilities

**Companion notes revised 27 December 2026.** [Note 06](Width-6j-Companion-Notes.pdf) gives the vector width argument by permutation averaging. Its [Lean supplement](formal/2026-12-27/README.md) proves the scalar maximum identity for exchangeable real increments. The scaled corollary assumes the projection identities. Note 09 derives both width terms from [Kanemitsu (1978), Theorem 3, equation (43)](https://www.math.okayama-u.ac.jp/mjou/mjou1-46/mjou_pdf/mjou_20/mjou_20_101.pdf#page=13) and also gives a direct calculation.

**Revision of 26 December 2026.** The finite potential also appears in [Three Cuts, Theorem 2.1](https://github.com/alirezmota-zo/wigner-6j-three-cuts/blob/4f1465aede44c5ec7bfac29b4a77d4b0f0fc2f40/ThreeCuts-revised.pdf). The four-terminal cut optimum specializes [The cost of sharing a bit, Theorem 3.3](https://github.com/alirezmota-zo/cost-of-sharing-a-bit/blob/4333f65fbc029692a64ceccf6b2749a91673fe9d/cost_of_sharing_a_bit.pdf) using the parsimonious property of Goemans and Bertsimas. The notes identify both classical Farey terms and distinguish the exchangeable-step averaging argument from the random-walk corollary. The earlier Width-6j files are preserved.

**Ali Reza Motavalli** · Independent researcher · [ORCID 0009-0002-7640-125X](https://orcid.org/0009-0002-7640-125X)  
Unrefereed preprint, revised 26 December 2026.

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

The author contributed to problem selection, critical interrogation of intermediate arguments, and the direction of solution strategies.

**AI assistance.**  OpenAI
ChatGPT and Codex assisted with mathematical development, formalization,
computation and drafting; Google Gemini assisted with mathematical
critique and refinement.

This work by Ali Reza Motavalli is licensed under [Creative Commons Attribution 4.0 International](https://creativecommons.org/licenses/by/4.0/).

## Revision record

OpenAI Codex assisted with the citation review, editing and typesetting of this revision. The [revision record](REVISION-2026-12-26.md) distinguishes these edits from the earlier proof checks. The original contribution disclosures remain in the manuscripts.

The separate WidthComparison folder contains five additional Lean 4.34.1 checks for the attribution discussion. Starting from degree-one equations on four terminals, they verify equality of opposite capacities, the cut inequalities, the half-tour decomposition and its cost identity. A fifth checks the exchangeable weight after the binomial identity. All five compiled with warnings as errors and passed native and fresh kernel replay. The external parsimonious property, the quantum conversion step, exchangeability and integration, and the Farey asymptotics remain outside those checks.

---

[Voluntary gifts](https://alirezmota-zo.github.io/donate)
