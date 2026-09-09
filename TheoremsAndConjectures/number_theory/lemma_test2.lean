open Nat
theorem mul_odd_form (m : Nat) : (2*m+1)*(2*m+1) = 2*(2*m*m+2*m)+1 := by
  induction m with
  | zero => rfl
  | succ m ih =>
    simp [Nat.mul_succ, Nat.add_assoc, Nat.add_left_comm, Nat.add_comm, Nat.mul_zero, Nat.mul_one, Nat.mul_add, Nat.add_mul] at *
    <;>
    (try to use ih) <;>
    (try to
      simp_all [Nat.mul_succ, Nat.add_assoc, Nat.add_left_comm, Nat.add_comm, Nat.mul_zero, Nat.mul_one, Nat.mul_add, Nat.add_mul]
      <;>
      (try to use omega)
    )
    <;>
    (try to use omega)
