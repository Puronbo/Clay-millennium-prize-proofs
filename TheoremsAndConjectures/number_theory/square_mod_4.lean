import Mathlib.Tactic
import TheoremsAndConjectures.number_theory.odd_square
import TheoremsAndConjectures.number_theory.product_of_odds
import TheoremsAndConjectures.number_theory.sum_of_odds
open Nat
/-- The square of any integer is congruent to 0 or 1 modulo 4. -/

-- Theorem: For any integer n, n^2 ≡ 0 (mod 4) or n^2 ≡ 1 (mod 4)
-- Proof:
-- If n is even, then n = 2k for some k, so n^2 = 4k^2 ≡ 0 (mod 4)
-- If n is odd, then n = 2k+1 for some k, so n^2 = 4k^2+4k+1 = 4(k^2+k)+1 ≡ 1 (mod 4)

theorem square_mod_four (n : ℕ) : n ^ 2 % 4 = 0 ∨ n ^ 2 % 4 = 1 := by
  have h : n % 4 = 0 ∨ n % 4 = 1 ∨ n % 4 = 2 ∨ n % 4 = 3 := by
    have h₁ : n % 4 = 0 ∨ n % 4 = 1 ∨ n % 4 = 2 ∨ n % 4 = 3 := by
      omega
    exact h₁
  rcases h with (h | h | h | h)
  · -- Case: n ≡ 0 (mod 4)
    have h₁ : n % 4 = 0 := h
    have h₂ : n ^ 2 % 4 = 0 := by
      have h₃ : n % 4 = 0 := h₁
      have h₄ : n ^ 2 % 4 = 0 := by
        have : n % 4 = 0 := h₃
        have : n ^ 2 % 4 = 0 := by
          simp [pow_two, Nat.mul_mod, this]
        exact this
      exact h₄
    exact Or.inl h₂
  · -- Case: n ≡ 1 (mod 4)
    have h₁ : n % 4 = 1 := h
    have h₂ : n ^ 2 % 4 = 1 := by
      have h₃ : n % 4 = 1 := h₁
      have h₄ : n ^ 2 % 4 = 1 := by
        have : n % 4 = 1 := h₃
        have : n ^ 2 % 4 = 1 := by
          simp [pow_two, Nat.mul_mod, this]
        exact this
      exact h₄
    exact Or.inr h₂
  · -- Case: n ≡ 2 (mod 4)
    have h₁ : n % 4 = 2 := h
    have h₂ : n ^ 2 % 4 = 0 := by
      have h₃ : n % 4 = 2 := h₁
      have h₄ : n ^ 2 % 4 = 0 := by
        have : n % 4 = 2 := h₃
        have : n ^ 2 % 4 = 0 := by
          have : n % 4 = 2 := h₃
          have : n ^ 2 % 4 = 0 := by
            simp [pow_two, Nat.mul_mod, this]
          exact this
        exact this
      exact h₄
    exact Or.inl h₂
  · -- Case: n ≡ 3 (mod 4)
    have h₁ : n % 4 = 3 := h
    have h₂ : n ^ 2 % 4 = 1 := by
      have h₃ : n % 4 = 3 := h₁
      have h₄ : n ^ 2 % 4 = 1 := by
        have : n % 4 = 3 := h₃
        have : n ^ 2 % 4 = 1 := by
          have : n % 4 = 3 := h₃
          have : n ^ 2 % 4 = 1 := by
            simp [pow_two, Nat.mul_mod, this]
          exact this
        exact this
      exact h₄
    exact Or.inr h₂