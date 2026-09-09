open Nat
-- Test if norm_num can prove the identity
example (k : Nat) : (2 * k + 1) * (2 * k + 1) = 2 * (2 * k * k + 2 * k) + 1 := by
  norm_num
