def Odd (n : ℕ) : Prop := ∃ k : ℕ, n = 2 * k + 1

#check Odd 3
#check Odd 4
