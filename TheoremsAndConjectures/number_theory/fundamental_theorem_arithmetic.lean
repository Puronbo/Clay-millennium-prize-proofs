open Nat
/-- Every natural number greater than 1 can be factored into primes (existence part of the fundamental theorem of arithmetic). -/

theorem exists_prime_factorization {n : ℕ} (hn : 1 < n) : ∃ (l : List ℕ), (∀ p ∈ l, p.Prime) ∧ n = List.prod l := by
  have h₁ : ∃ (l : List ℕ), (∀ p ∈ l, p.Prime) ∧ n = List.prod l := by
    -- Use the existing theorem from Nat if available
    have h₂ : ∃ l : List ℕ, (∀ p ∈ l, p.Prime) ∧ n = List.prod l := by
      apply Nat.exists_prime_factorization
    exact h₂
  exact h₁