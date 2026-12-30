module

public import Mathlib

@[expose] public section

/-!
# A sharp parity threshold for projected powers in distinct modular subset sums

An exact set of `n` coins modulo `2*M` has distinct subset sums. With `M = 2^(n-1) + s`,
`s` positive and odd, `n >= h >= 3`, and a marked run of `h` coins whose projections
modulo `M` are `a * 2^i` up to sign, an odd last marked coin is the only odd coin of the
set if and only if `s < 2^(h-2)`. The statements below are Theorem 1 of the paper
(`threshold`) and its even-tail corollary (`even_tail`).
-/

namespace PairedProjection

def project (M : ℕ) : ZMod (2*M) →+* ZMod M :=
  ZMod.castHom (show M ∣ 2*M by exact ⟨2,by omega⟩) (ZMod M)

end PairedProjection

namespace CoinTiles

def parity (M : ℕ) : ZMod (2*M) →+* ZMod 2 :=
  ZMod.castHom (show 2 ∣ 2*M from dvd_mul_right _ _) (ZMod 2)

end CoinTiles

namespace MarkedPower
open Finset PairedProjection CoinTiles

theorem threshold (n h s M : ℕ) (hh : 3 ≤ h) (hn : h ≤ n)
    (ho : Odd s) (modulus : M = 2^(n-1)+s) :
    s < 2^(h-2) ↔
    ∀ (S : Finset (ZMod (2*M))), S.card = n →
      Set.InjOn (fun T : Finset (ZMod (2*M)) => ∑ a ∈ T, a)
        (↑S.powerset : Set (Finset (ZMod (2*M)))) →
      (M : ZMod (2*M)) ∉ S →
      ∀ (a : (ZMod M)ˣ) (C : ℕ → ZMod (2*M)), (∀ i < h, C i ∈ S) →
      Set.InjOn C (↑(range h) : Set ℕ) →
      (∀ i < h, project M (C i) = ↑a * (2:ZMod M)^i ∨
        project M (C i) = -(↑a * (2:ZMod M)^i)) →
      parity M (C (h-1)) ≠ 0 → ∀ x ∈ S, x ≠ C (h-1) → parity M x = 0 := by
  sorry

theorem even_tail (n h s M : ℕ) (hn : h ≤ n) (ho : Odd s) (modulus : M = 2^(n-1)+s)
    (S : Finset (ZMod (2*M))) (size : S.card = n)
    (exactS : Set.InjOn (fun T : Finset (ZMod (2*M)) => ∑ a ∈ T, a)
      (↑S.powerset : Set (Finset (ZMod (2*M)))))
    (absent : (M : ZMod (2*M)) ∉ S)
    (a : (ZMod M)ˣ) (C : ℕ → ZMod (2*M)) (mem : ∀ i < h, C i ∈ S)
    (dist : Set.InjOn C (↑(range h) : Set ℕ))
    (proj : ∀ i < h, project M (C i) = ↑a * (2:ZMod M)^i ∨
      project M (C i) = -(↑a * (2:ZMod M)^i))
    (multi : ∃ x ∈ S, ∃ y ∈ S, x ≠ y ∧ parity M x ≠ 0 ∧ parity M y ≠ 0) :
    ∀ j < h, 2 ≤ j → s < 2^(j-1) → parity M (C j) = 0 := by
  sorry

end MarkedPower
