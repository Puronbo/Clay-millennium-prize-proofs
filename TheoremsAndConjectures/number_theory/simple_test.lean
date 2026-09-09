def Odd (n : ℕ) : Prop := ∃ k : ℕ, n = 2 * k + 1

example : Odd 3 := by
  refine' ⟨1, _⟩
  <;> norm_num
