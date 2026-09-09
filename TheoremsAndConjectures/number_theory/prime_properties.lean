open Nat
/-- Basic properties of prime numbers in Lean 4. -/

-- Theorem: 2 is prime
theorem two_prime : (2 : ℕ).Prime := by
  decide

-- Theorem: 3 is prime
theorem three_prime : (3 : ℕ).Prime := by
  decide

-- Theorem: If p is prime and p ≥ 2, then p is odd or p = 2
theorem prime_eq_two_or_odd {p : ℕ} (hp : p.Prime) : p = 2 ∨ p % 2 = 1 := by
  have h₁ : p = 2 ∨ p % 2 = 1 := by
    have h₂ : p ≥ 2 := Nat.Prime.two_le hp
    have h₃ : p % 2 = 0 ∨ p % 2 = 1 := by omega
    cases h₃ with
    | inl h₃ =>
      -- If p % 2 = 0, then p is even
      have h₄ : 2 ∣ p := by
        omega
      -- Since p is prime and even, p must be 2
      have h₅ : p = 2 := by
        have h₆ : p.Prime := hp
        have h₇ : 2 ∣ p := h₄
        have h₈ : p ≤ 2 := Nat.Prime.le_def h₆ h₇
        have h₉ : p ≥ 2 := Nat.Prime.two_le hp
        linarith
      exact Or.inl h₅
    | inr h₃ =>
      -- If p % 2 = 1, then p is odd
      exact Or.inr h₃
  exact h₁

-- Theorem: There are infinitely many primes (Euclid's theorem)
theorem infinitude_primes' : ∀ n : ℕ, ∃ p : ℕ, p.Prime ∧ n < p := by
  intro n
  have h₁ : ∃ p : ℕ, p.Prime ∧ n < p := by
    -- Use the existing theorem from Nat
    exact Nat.exists_infinite_primes n
  exact h₁

-- Theorem: If p and q are distinct primes, then p does not divide q
theorem prime_not_dvd_of_ne {p q : ℕ} (hp : p.Prime) (hq : q.Prime) (hne : p ≠ q) : ¬(p ∣ q) := by
  intro h
  have h₁ : p ∣ q := h
  have h₂ : p ≤ q := Nat.Le.of_dvd (by
    have h₃ : 0 < q := Nat.pos_of_ne_zero (by
      intro h₄
      have h₅ : q = 0 := h₄
      rw [h₅] at hq
      norm_num at hq
    )) h₁
  have h₃ : q ≤ p := Nat.Prime.dvd_one_iff.mpr (by
    have h₄ : q.Prime := hq
    have h₅ : p ∣ q := h₁
    exact h₅
  ) 1
  have h₄ : p = q := by linarith
  exact hne h₄

-- Theorem: Every prime number p ≥ 2 satisfies p ≥ 2
theorem prime_ge_two {p : ℕ} (hp : p.Prime) : p ≥ 2 := Nat.Prime.two_le hp

-- Theorem: If p is prime and p divides a^n, then p divides a
theorem prime_dvd_of_pow {p a : ℕ} (hp : p.Prime) {n : ℕ} (hn : 0 < n) (h : p ∣ a ^ n) : p ∣ a := by
  have h₁ : p ∣ a := by
    have h₂ : p ∣ a ^ n := h
    exact hp.dvd_of_dvd_pow hn h₂
  exact h₁