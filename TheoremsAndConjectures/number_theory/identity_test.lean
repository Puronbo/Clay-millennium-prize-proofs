open Nat
theorem test (k : Nat) : (2*k+1)*(2*k+1) = 2*(2*k*k+2*k)+1 := by
  induction k with
  | zero => rfl
  | succ k ih =>
    simp [Nat.mul_succ, Nat.add_assoc, Nat.add_left_comm, Nat.add_comm] at *
    <;>
    (try to use ih) <;>
    (try to use assump) <;>
    (try to
      simp_all [Nat.mul_succ, Nat.add_assoc, Nat.add_left_comm, Nat.add_comm]
      <;>
      (try to use omega)
    )
