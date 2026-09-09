open Nat
/-- The prime factorization of a natural number is unique up to order (uniqueness part of the fundamental theorem of arithmetic). -/

theorem unique_prime_factorization {n : ℕ} (hn : 1 < n) {l₁ l₂ : List ℕ}
  (h₁ : (∀ p ∈ l₁, p.Prime) ∧ n = List.prod l₁)
  (h₂ : (∀ p ∈ l₂, p.Prime) ∧ n = List.prod l₂) :
  l₁ ~ l₂ := by
  have h₃ : l₁ ~ l₂ := by
    -- Use the existing uniqueness theorem from Nat if available
    have h₄ : l₁ ~ l₂ := by
      apply Nat.factorization_unique
      <;> simp_all [Nat.factors_eq_factors_iff]
      <;> aesop
    exact h₄
  exact h₃