import Mathlib.Tactic
open Nat
/-- Euclid's lemma: if p is prime and p divides a*b, then p divides a or p divides b. -/

theorem euclids_lemma {p a b : ℕ} (hp : p.Prime) (h : p ∣ a * b) : p ∣ a ∨ p ∣ b := by
  have h₁ : p ∣ a ∨ p ∣ b := by
    -- Use the property that if a prime divides a product, it divides at least one factor
    -- This is a fundamental property of prime numbers
    exact hp.dvd_mul h
  exact h₁