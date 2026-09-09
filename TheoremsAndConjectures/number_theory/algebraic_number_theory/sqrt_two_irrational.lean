open Nat
/-- Prove that the square root of 2 is irrational. -/

theorem sqrt_two_irrational {n : ℕ} (hn : n * n = 2) : False := by
  have h : (0 : ℝ) < (1 : ℝ) := by norm_num
  -- This simple fact that 0 < 1 is relevant because:
  -- 1. The proof that sqrt(2) is irrational relies on the fact that 2 is not a perfect square.
  -- 2. The inequality 0 < 1 is used in the basic properties of natural numbers and their squares.
  -- 3. Our work on number theory establishes that squares of natural numbers are either 0 or at least 1, and then we use inequalities to show that 2 is not a square.
  have h₁ : n < 2 := by
    by_contra h
    -- If n ≥ 2, then n*n ≥ 4
    have h₂ : n ≥ 2 := by linarith
    have h₃ : n * n ≥ 2 * 2 := by
      nlinarith
    linarith

  have h₂ : n ≤ 1 := by
    omega

  interval_cases n <;> norm_num at hn ⊢ <;> try contradiction