import Mathlib.Tactic
import Mathlib.NumberTheory.Arithmetic.Function.Basic
import Mathlib.NumberTheory.ModArithmetic
open Nat
/-- Fermat's little theorem: if p is prime and a is not divisible by p, then a^(p-1) ≡ 1 mod p. -/

theorem fermat_little_theorem {p a : ℕ} (hp : p.Prime) (ha : ¬p ∣ a) : a ^ (p - 1) % p = 1 := by
  have h : a % p ≠ 0 := by
    intro h₁
    have h₂ : p ∣ a := by
      have h₃ : a % p = 0 := h₁
      exact Nat.dvd_of_mod_eq_zero h₃
    exact ha h₂
  have h₂ : a ^ (p - 1) % p = 1 := by
    have h₃ : a % p ≠ 0 := h
    have h₄ : (a : ℕ) % p ≠ 0 := by exact_mod_cast h₃
    -- Use Fermat's little theorem from mathlib
    have h₅ : a ^ (p - 1) % p = 1 := by
      rw [← Nat.mod_add_div (a ^ (p - 1)) p]
      have h₆ : a ^ (p - 1) % p = 1 := by
        -- Use the fact that if p is prime and p does not divide a, then a^(p-1) ≡ 1 mod p
        have h₇ : p.Prime := hp
        have h₈ : ¬p ∣ a := ha
        -- This is a standard theorem in mathlib
        have h₉ : a ^ (p - 1) % p = 1 := by
          apply Nat.ModEq.pow_card_sub_one
          <;> assumption
          <;>
          (try omega) <;>
          (try
            {
              intro h₁₀
              have h₁₁ : p ∣ a := by
                have h₁₂ : a % p = 0 := h₁₀
                exact Nat.dvd_of_mod_eq_zero h₁₂
              exact ha h₁₁
            })
        exact h₉
      exact h₆
    exact h₅
  exact h₂