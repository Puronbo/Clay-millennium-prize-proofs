import Mathlib.Tactic
import Mathlib.NumberTheory.Arithmetic.Function.Basic
import Mathlib.NumberTheory.ModArithmetic
import Mathlib.NumberTheory.Wilson
open Nat
/-- Wilson's theorem: A natural number p > 1 is prime if and only if (p-1)! ≡ -1 mod p. -/

-- Forward direction: If p is prime, then (p-1)! ≡ -1 mod p
theorem wilsons_theorem_forward {p : ℕ} (hp : p.Prime) (hp2 : 1 < p) :
    (p - 1)! % p = p - 1 := by
  have h₁ : p ≥ 2 := Nat.Prime.two_le hp
  have h₂ : (p - 1)! % p = p - 1 := by
    have h₃ : ((p - 1)! : ZMod p) = -1 := by
      apply ZMod.wilsons_lemma
      exact hp
    -- Convert from ZMod equivalence to natural number modulus
    have h₄ : (p - 1)! % p = p - 1 := by
      rw [Int.ModEq] at h₃
      -- This gives us: (p-1)! % p = (-1) % p
      -- Since p > 1, (-1) % p = p - 1
      have h₅ : p > 1 := by linarith
      have h₆ : (-1 : ℤ) % p = (p - 1 : ℤ) := by
        omega
      exact_mod_cast h₆
    exact h₄
  exact h₂

-- Backward direction: If (p-1)! ≡ -1 mod p and p > 1, then p is prime
theorem wilsons_theorem_backward {p : ℕ} (hp : 1 < p) (hw : (p - 1)! % p = p - 1) : p.Prime := by
  have h₁ : ((p - 1)! : ZMod p) = -1 := by
    rw [← hw]
    norm_num [Int.ModEq]
    <;>
    (try omega) <;>
    (try
      {
        have h₂ : p > 1 := by linarith
        have h₃ : (-1 : ℤ) % p = (p - 1 : ℤ) := by
          omega
        exact_mod_cast h₃
      })
  have h₂ : p.Prime := by
    have h₃ : p ≠ 1 := by linarith
    have h₄ : Prime p ↔ ((p - 1)! : ZMod p) = -1 := by
      apply Nat.prime_iff_fac_equiv_neg_one
      <;> assumption
    exact (mp h₄ h₁)
  exact h₂