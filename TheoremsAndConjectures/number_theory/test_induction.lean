open Nat
-- Test if we can prove the identity by induction
example (k : Nat) : (2 * k + 1) * (2 * k + 1) = 2 * (2 * k * k + 2 * k) + 1 := by
  have h : (2 * k + 1) * (2 * k + 1) = 2 * (2 * k * k + 2 * k) + 1 := by
    have h₁ : (2 * k + 1) * (2 * k + 1) = 4 * k * k + 4 * k + 1 := by
      ring
    have h₂ : 2 * (2 * k * k + 2 * k) + 1 = 4 * k * k + 4 * k + 1 := by
      ring
    linarith
  exact h