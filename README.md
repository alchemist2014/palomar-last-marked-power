# A sharp parity threshold for projected powers in distinct modular subset sums

Partial formalization: the Lean file proves the parity threshold and its even-tail consequence; one clause of the paper's main theorem (the count of odd coins in the counterexample) is a written argument and stays open in Lean.

Let `n >= h >= 3`, let `s` be a positive odd integer, and put `M = 2^(n-1) + s`. An exact set of `n` coins modulo `2M` has distinct subset sums (including the empty sum) and omits `M`. Lean 4 proofs of:

- `threshold`: for every exact `n`-element set modulo `2M` omitting `M`, with `h` distinct marked coins whose projections modulo `M` are `a * 2^i` (`0 <= i < h`) for one unit `a` up to independent signs, an odd last marked coin is the only odd coin of the set if and only if `s < 2^(h-2)`.
- `even_tail`: with at least two odd coins in the set, the marked coin at index `j >= 2` is even whenever `s < 2^(j-1)`. At `s = 5` (modulus `2^n + 10`) this is the paper's corollary that the fifth and every later marked coin are even; the rank-five case is also stated directly as `LastPower.fifth`.

What the Lean does not prove:

- The counterexample clause of the paper's Theorem 1 says "precisely three odd coins". The Lean statement `MarkedPower.counterexample` (used for the reverse direction of `threshold`) supplies a counterexample with two distinct odd coins, `C (h-1)` and `C 0`; it does not identify a third odd coin or rule out further ones. The count of exactly three follows by inspection of the displayed construction (written proof).
- "The fourth marked position can be odd at every `n >= 4`" follows from `counterexample` at `h = 4, s = 5` but is not a separate named corollary; the example modulo 26 (`1, 2, 17, 21`) is a direct check.
- The unrestricted even-shift classification remains outside the theorem.

## Prior work

Cambie, Gao, Kim and Liu, *The Erdős distinct subset sums problem in a modular setting* (Acta Arith. 217, 2025; arXiv:2308.03748): Section 7 poses the classification problem at even shifts, Theorem 1.7(i),(ii) already gives a unique odd coin in every exact set omitting `M` at shift two (`s = 1`), without a marked-run hypothesis, and Lemmas 2.1 and 2.2 of their preprint supply the dilation/negation invariance facts. The proof builds on the earlier shift-ten work (Zenodo 10.5281/zenodo.25127093) for the carry and cyclic spacing arguments.

## Files

- `Challenge.lean` - the lemma `two_mul_dvd`, the definitions (`project`, `parity`) and the two statements (with deliberate `sorry`).
- `Solution.lean` - the proofs; the source file of the paper's Lean development. For Lean 4.37.1 and Mathlib v4.37.1, one proof term in `odd_entry` was adjusted, and the divisibility fact `M ∣ 2*M` used by `project` is the named lemma `two_mul_dvd` (identical in `Challenge.lean` and `Solution.lean`); no statement or value changed.
- `comparator.json`, `formalization.yaml`, `lean-toolchain`, `lakefile.toml`,
  `lake-manifest.json`, `LICENSE` (Apache-2.0).

## How to check

    lake build Challenge Solution

`#print axioms` reports only `propext`, `Classical.choice`, `Quot.sound`.

## Authorship and disclosure

The proofs and their Lean formalization were produced by OpenAI Codex (GPT-6), directed by
Jamar Johnson (GitHub alchemist2014), 2026-12-12.
The author directed the work; the Lean build and the axioms were checked by automated tools.
Correctness rests on the Lean kernel check, not on the model.

Paper: https://alchemist2014.github.io/papers/a-sharp-parity-threshold-for-projected-powers-in-distinct/ (DOI: https://doi.org/10.5281/zenodo.25127936)
