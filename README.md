# A sharp parity threshold for projected powers in distinct modular subset sums

Let `n >= h >= 3`, let `s` be a positive odd integer, and put `M = 2^(n-1) + s`. An exact set of `n` coins modulo `2M` has distinct subset sums (including the empty sum) and omits `M`. Lean 4 proofs of:

- `threshold`: for every exact `n`-element set modulo `2M` omitting `M`, with `h` distinct marked coins whose projections modulo `M` are `a * 2^i` (`0 <= i < h`) for one unit `a` up to independent signs, an odd last marked coin is the only odd coin of the set if and only if `s < 2^(h-2)`. The reverse direction is witnessed by the paper's construction, which supplies two distinct odd coins, the last marked one included.
- `even_tail`: with at least two odd coins in the set, the marked coin at index `j >= 2` is even whenever `s < 2^(j-1)`.

The count of exactly three odd coins in the counterexample, and the example modulo 26 (`1, 2, 17, 21`, fourth marked coin odd), are written arguments.

## Prior work

Cambie, Gao, Kim and Liu, *The Erdős distinct subset sums problem in a modular setting* (Acta Arith. 217, 2025; arXiv:2308.03748): Section 7 poses the classification problem at even shifts, and Theorem 1.7(i),(ii) already gives a unique odd coin in every exact set omitting `M` at shift two (`s = 1`), without a marked-run hypothesis. The proof builds on the earlier shift-ten work (Zenodo 10.5281/zenodo.25127093). The unrestricted even-shift classification remains outside this theorem.

## Files

- `Challenge.lean` - definitions (`project`, `parity`) and the two statements (with deliberate `sorry`).
- `Solution.lean` - the proofs; the source file of the paper's Lean development, with one proof term in `odd_entry` adjusted for Mathlib v4.37.1 (no statement changed).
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
