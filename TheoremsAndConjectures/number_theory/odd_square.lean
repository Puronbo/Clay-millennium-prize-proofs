import Mathlib.Tactic
open Nat
/-- Prove that the square of any odd number is odd. -/

def Odd (n : Nat) : Prop := ∃ m : Nat, n = 2 * m + 1

-- Lemma: For any natural number k, (2k+1)^2 = 2*(2k^2+2k)+1
-- This lemma establishes the algebraic identity that shows
-- the square of an odd number (2k+1) has the form 2m+1 for some m.
theorem mul_odd_form (k : Nat) : (2*k+1)*(2*k+1) = 2*(2*k*k+2*k)+1 := by
  have h : (2*k+1)*(2*k+1) = 2*(2*k*k+2*k)+1 := by
    -- First, expand (2k+1)^2 using the distributive property
    have h₁ : (2*k+1)*(2*k+1) = 4*k*k + 4*k + 1 := by
      -- Using the ring tactic to handle polynomial expansion
      ring
      -- Alternative manual expansion:
      -- (2k+1)(2k+1) = 2k·2k + 2k·1 + 1·2k + 1·1 = 4k² + 2k + 2k + 1 = 4k² + 4k + 1
    -- Next, expand the target expression 2*(2k^2+2k)+1
    have h₂ : 2*(2*k*k+2*k)+1 = 4*k*k + 4*k + 1 := by
      -- Distribute the 2: 2*(2k^2+2k) = 4k^2+4k, then add 1
      ring
      -- Alternative manual expansion:
      -- 2*(2k^2+2k)+1 = 2·2k^2 + 2·2k + 1 = 4k^2 + 4k + 1
    -- Since both expressions equal 4k^2+4k+1, they must be equal
    linarith
  exact h

-- Theorem: The square of any odd number is odd
-- Proof: If n is odd, then n = 2k+1 for some k.
-- Then n^2 = (2k+1)^2 = 2*(2k^2+2k)+1, which is of the form 2m+1 where m = 2k^2+2k.
theorem odd_square (n : Nat) (hn : Odd n) : Odd (n * n) := by
  obtain ⟨k, hk⟩ := hn
  have h₁ : n = 2 * k + 1 := by exact_mod_cast hk
  have h₂ : n * n = (2 * k + 1) * (2 * k + 1) := by
    rw [h₁]
    <;> rfl
  have h₃ : (2 * k + 1) * (2 * k + 1) = 2 * (2 * k * k + 2 * k) + 1 := by
    apply mul_odd_form k
  have h₄ : 2 * (2 * k * k + 2 * k) + 1 = n * n := by
    rw [h₃.symm]
    <;> rw [h₂]
  -- Now we can show that n*n is odd by providing the witness (2*k*k+2*k)
  refine' ⟨2 * k * k + 2 * k, _⟩
  -- Verify that n * n = 2 * (2 * k * k + 2 * k) + 1
  rw [h₄.symm]