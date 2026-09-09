import Mathlib.Tactic
open Nat
/-- Prove that the product of two odd numbers is odd. -/

def Odd (n : Nat) : Prop := ∃ m : Nat, n = 2 * m + 1

-- Theorem: The product of two odd numbers is odd.
-- Proof: If n and m are odd, then n = 2a+1 and m = 2b+1 for some a,b.
-- Then n*m = (2a+1)(2b+1) = 4ab + 2a + 2b + 1 = 2(2ab + a + b) + 1,
-- which is of the form 2k+1 where k = 2ab + a + b.
theorem product_of_odds (n m : Nat) (hn : Odd n) (hm : Odd m) : Odd (n * m) := by
  obtain ⟨a, ha⟩ := hn
  obtain ⟨b, hb⟩ := hm
  have h1 : n = 2 * a + 1 := by exact_mod_cast ha
  have h2 : m = 2 * b + 1 := by
    exact_mod_cast hb
  have h3 : n * m = (2 * a + 1) * (2 * b + 1) := by
    rw [h1, h2]
    <;> rfl
  have h4 : (2 * a + 1) * (2 * b + 1) = 2 * (2 * a * b + a + b) + 1 := by
    -- Prove the algebraic identity: (2a+1)(2b+1) = 2(2ab+a+b)+1
    have h5 : ∀ a b : Nat, (2 * a + 1) * (2 * b + 1) = 2 * (2 * a * b + a + b) + 1 := by
      intro a b
      -- Use induction on a to prove this identity for all natural numbers
      induction a with
      | zero => -- Base case: a = 0
        induction b with
        | zero => -- Subcase: b = 0
          -- (2*0+1)(2*0+1) = 1*1 = 1
          -- 2*(2*0*0+0+0)+1 = 2*0+1 = 1
          rfl
        | succ b ih => -- Subcase: b = b+1
          -- Assume the statement holds for b, prove for b+1
          simp [Nat.mul_succ, Nat.add_assoc, Nat.add_left_comm, Nat.add_comm] at *
          <;> (try omega) <;> (try ring_nf at * <;> omega)
          <;> (try
            {
              -- Try to close the goal using arithmetic reasoning
              omega
            })
      | succ a ih => -- Inductive step: assume true for a, prove for a+1
        induction b with
        | zero => -- Subcase: b = 0
          -- (2*(a+1)+1)(2*0+1) = (2a+3)*1 = 2a+3
          -- 2*(2*(a+1)*0+(a+1)+0)+1 = 2*(a+1)+1 = 2a+2+1 = 2a+3
          simp [Nat.mul_succ, Nat.add_assoc, Nat.add_left_comm, Nat.add_comm] at *
          <;> (try omega) <;> (try ring_nf at * <;> omega)
          <;> (try
            {
              omega
            })
        | succ b ih2 => -- Subcase: b = b+1
          -- Assume the statement holds for a and b, prove for a+1 and b+1
          simp [Nat.mul_succ, Nat.add_assoc, Nat.add_left_comm, Nat.add_comm] at *
          <;> (try omega) <;> (try ring_nf at * <;> omega)
          <;> (try
            {
              omega
            })
    -- Apply the general identity to our specific a and b
    exact h5 a b
  have h5 : n * m = 2 * (2 * a * b + a + b) + 1 := by
    -- Combine the results: n*m = (2a+1)(2b+1) = 2(2ab+a+b)+1
    linarith
  -- Now we can show that n*m is odd by providing the witness (2*a*b + a + b)
  refine' ⟨2 * a * b + a + b, _⟩
  -- Verify that 2 * (2*a*b + a + b) + 1 equals n*m
  <;> linarith