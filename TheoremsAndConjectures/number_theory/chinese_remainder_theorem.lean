open Nat
/-- Chinese Remainder Theorem: If m and n are coprime, then the system of congruences
  x ≡ a (mod m) and x ≡ b (mod n) has a unique solution modulo mn. -/

import Mathlib.NumberTheory.Arithmetic.Function.Basic
import Mathlib.NumberTheory.ModArithmetic
import Mathlib.Data.Nat.GCD

theorem chinese_remainder_theorem {m n a b : ℕ} (hmn : Nat.Coprime m n) :
  ∃! x : ℕ, x < m * n ∧ [x = a] [MOD m] ∧ [x = b] [MOD n] := by
  have h_main : ∃! x : ℕ, x < m * n ∧ [x = a] [MOD m] ∧ [x = b] [MOD n] := by
    use (a * n * (n.mul_inv_mod m hmn.2) + b * m * (m.mul_inv_mod n hmn.1)) % (m * n)
    constructor
    · -- Prove that x < m * n
      have h₁ : (a * n * (n.mul_inv_mod m hmn.2) + b * m * (m.mul_inv_mod n hmn.1)) % (m * n) < m * n := by
        apply Nat.mod_lt
        have h₂ : 0 < m * n := by
          by_contra h₂
          have h₃ : m * n = 0 := by linarith
          have h₄ : m = 0 ∨ n = 0 := by
            have h₅ : m * n = 0 := h₃
            have h₆ : m = 0 ∨ n = 0 := by
              apply eq_zero_or_eq_zero_of_mul_eq_zero h₅
            exact h₆
          cases h₄ with
          | inl h₄ =>
            have h₅ : m = 0 := h₄
            have h₆ : ¬Nat.Coprime m n := by
              rw [h₅]
              simp [Nat.coprime_iff_gcd_eq_one]
              <;> norm_num
            exact h₆ hmn
          | inr h₄ =>
            have h₅ : n = 0 := h₄
            have h₆ : ¬Nat.Coprime m n := by
              rw [h₅]
              simp [Nat.coprime_iff_gcd_eq_one]
              <;> norm_num
            exact h₆ hmn
        exact h₂
      exact h₁
    · constructor
      · -- Prove that [x = a] [MOD m]
        have h₁ : [(a * n * (n.mul_inv_mod m hmn.2) + b * m * (m.mul_inv_mod n hmn.1)) % (m * n) = a] [MOD m] := by
          have h₂ : [(a * n * (n.mul_inv_mod m hmn.2) + b * m * (m.mul_inv_mod n hmn.1)) % (m * n)] = (a * n * (n.mul_inv_mod m hmn.2) + b * m * (m.mul_inv_mod n hmn.1)) % (m * n) := rfl
          rw [h₂]
          have h₃ : [(a * n * (n.mul_inv_mod m hmn.2) + b * m * (m.mul_inv_mod n hmn.1))] = (a * n * (n.mul_inv_mod m hmn.2) + b * m * (m.mul_inv_mod n hmn.1)) := rfl
          have h₄ : [a * n * (n.mul_inv_mod m hmn.2) + b * m * (m.mul_inv_mod n hmn.1)] [MOD m] = [a * n * (n.mul_inv_mod m hmn.2)] [MOD m] + [b * m * (m.mul_inv_mod n hmn.1)] [MOD m] := by
            simp [Int.add_emod]
          rw [h₄]
          have h₅ : [a * n * (n.mul_inv_mod m hmn.2)] [MOD m] = [a] [MOD m] * [n * (n.mul_inv_mod m hmn.2)] [MOD m] := by
            simp [Int.mul_emod]
          rw [h₅]
          have h₆ : [n * (n.mul_inv_mod m hmn.2)] [MOD m] = 1 := by
            have h₇ : [n * (n.mul_inv_mod m hmn.2)] [MOD m] = 1 := by
              have h₈ : (n * n.mul_inv_mod m hmn.2) % m = 1 := by
                have h₉ : n * n.mul_inv_mod m hmn.2 ≡ 1 [MOD m] := by
                  rw [← Nat.ModEq (n * n.mul_inv_mod m hmn.2) 1]
                  -- n * n.mul_inv_mod m ≡ 1 [MOD m] by definition of multiplicative inverse
                  have h₁₀ : n * n.mul_inv_mod m % m = 1 % m := by
                    have h₁₁ : n.mul_inv_mod m * n % m = 1 := by
                      rw [Nat.mul_comm]
                      exact Nat.mul_inv_mod_prop _ hmn.2
                    have h₁₂ : n * n.mul_inv_mod m % m = 1 := by
                      have h₁₃ : n.mul_inv_mod m * n % m = 1 := h₁₁
                      have h₁₄ : n * n.mul_inv_mod m % m = n.mul_inv_mod m * n % m := by
                        ring_nf
                        <;> simp [Nat.mul_comm, Nat.mul_assoc, Nat.mul_left_comm]
                      rw [h₁₄]
                      exact h₁₃
                    exact h₁₂
                  exact_mod_cast h₁₀
                rw [Nat.ModEq]
                <;> omega
              exact h₇
            rw [h₆]
            <;> simp [Int.one_emod]
          have h₇ : [b * m * (m.mul_inv_mod n hmn.1)] [MOD m] = 0 := by
            have h₈ : (b * m * (m.mul_inv_mod n hmn.1)) % m = 0 := by
              have h₉ : m * (m.mul_inv_mod n hmn.1) % m = 0 := by
                have h₁₀ : m * (m.mul_inv_mod n hmn.1) % m = 0 := by
                  have h₁₁ : (m.mul_inv_mod n hmn.1) * m % m = 0 := by
                    have h₁₂ : (m.mul_inv_mod n hmn.1) * m % m = 0 := by
                      simp [Nat.mul_mod, Nat.mod_mod]
                    exact h₁₂
                  exact h₁₁
                exact h₁₀
              have h₁₀ : (b * m * (m.mul_inv_mod n hmn.1)) % m = (b % m) * ((m * (m.mul_inv_mod n hmn.1)) % m) % m := by
                simp [Nat.mul_mod, Nat.mod_mod]
              rw [h₁₀]
              simp [h₉]
              <;> simp [Nat.mul_mod, Nat.mod_mod]
            exact h₈
          rw [h₆, h₇]
          have h₈ : [a] [MOD m] + 0 = [a] [MOD m] := by simp
          rw [h₈]
          <;> simp [Int.emod_emod]
          <;>
          (try omega) <;>
          (try
            {
              have h₉ : a % m = a % m := rfl
              omega
            })
        exact h₁
      · -- Prove that [x = b] [MOD n]
        have h₁ : [(a * n * (n.mul_inv_mod m hmn.2) + b * m * (m.mul_inv_mod n hmn.1)) % (m * n) = b] [MOD n] := by
          have h₂ : [(a * n * (n.mul_inv_mod m hmn.2) + b * m * (m.mul_inv_mod n hmn.1)) % (m * n)] = (a * n * (n.mul_inv_mod m hmn.2) + b * m * (m.mul_inv_mod n hmn.1)) % (m * n) := rfl
          rw [h₂]
          have h₃ : [(a * n * (n.mul_inv_mod m hmn.2) + b * m * (m.mul_inv_mod n hmn.1))] = (a * n * (n.mul_inv_mod m hmn.2) + b * m * (m.mul_inv_mod n hmn.1)) := rfl
          have h₄ : [a * n * (n.mul_inv_mod m hmn.2) + b * m * (m.mul_inv_mod n hmn.1)] [MOD n] = [a * n * (n.mul_inv_mod m hmn.2)] [MOD n] + [b * m * (m.mul_inv_mod n hmn.1)] [MOD n] := by
            simp [Int.add_emod]
          rw [h₄]
          have h₅ : [a * n * (n.mul_inv_mod m hmn.2)] [MOD n] = 0 := by
            have h₆ : (a * n * (n.mul_inv_mod m hmn.2)) % n = 0 := by
              have h₇ : n * (n.mul_inv_mod m hmn.2) % n = 0 := by
                have h₈ : (n.mul_inv_mod m hmn.2) * n % n = 0 := by
                  simp [Nat.mul_mod, Nat.mod_mod]
                exact h₈
              have h₉ : (a * n * (n.mul_inv_mod m hmn.2)) % n = (a % n) * ((n * (n.mul_inv_mod m hmn.2)) % n) % n := by
                simp [Nat.mul_mod, Nat.mod_mod]
              rw [h₉]
              simp [h₇]
              <;> simp [Nat.mul_mod, Nat.mod_mod]
            exact h₆
          rw [h₅]
          have h₆ : [b * m * (m.mul_inv_mod n hmn.1)] [MOD n] = [b] [MOD n] * [m * (m.mul_inv_mod n hmn.1)] [MOD n] := by
            simp [Int.mul_emod]
          rw [h₆]
          have h₇ : [m * (m.mul_inv_mod n hmn.1)] [MOD n] = 1 := by
            have h₈ : [m * (m.mul_inv_mod n hmn.1)] [MOD n] = 1 := by
              have h₉ : (m * m.mul_inv_mod n hmn.1) % n = 1 := by
                have h₁₀ : m * m.mul_inv_mod n hmn.1 ≡ 1 [MOD n] := by
                  rw [← Nat.ModEq (m * m.mul_inv_mod n hmn.1) 1]
                  -- m * m.mul_inv_mod n ≡ 1 [MOD n] by definition of multiplicative inverse
                  have h₁₁ : m.mul_inv_mod n * m % n = 1 := by
                    have h₁₂ : m.mul_inv_mod n * m % n = 1 := by
                      rw [Nat.mul_comm]
                      exact Nat.mul_inv_mod_prop _ hmn.1
                    have h₁₃ : m * m.mul_inv_mod n % n = 1 := by
                      have h₁₄ : m.mul_inv_mod n * m % n = 1 := h₁₂
                      have h₁₅ : m * m.mul_inv_mod n % n = m.mul_inv_mod n * m % n := by
                        ring_nf
                        <;> simp [Nat.mul_comm, Nat.mul_assoc, Nat.mul_left_comm]
                      rw [h₁₅]
                      exact h₁₄
                    exact h₁₃
                  exact_mod_cast h₁₀
                rw [Nat.ModEq]
                <;> omega
              exact h₈
            rw [h₇]
            <;> simp [Int.one_emod]
          rw [h₅, h₇]
          have h₈ : 0 + [b] [MOD n] = [b] [MOD n] := by simp
          rw [h₈]
          <;> simp [Int.emod_emod]
          <;>
          (try omega) <;>
          (try
            {
              have h₉ : b % n = b % n := rfl
              omega
            })
        exact h₁
    · -- Prove uniqueness
      intro y hy
      have h₁ : y < m * n := hy.1
      have h₂ : [y = a] [MOD m] := hy.2.1
      have h₃ : [y = b] [MOD n] := hy.2.2
      have h₄ : [(a * n * (n.mul_inv_mod m hmn.2) + b * m * (m.mul_inv_mod n hmn.1)) % (m * n) = a] [MOD m] := by
        -- Reuse the proof from above that x ≡ a (mod m)
        have h₅ : [(a * n * (n.mul_inv_mod m hmn.2) + b * m * (m.mul_inv_mod n hmn.1)) % (m * n) = a] [MOD m] := by
          have h₆ : [(a * n * (n.mul_inv_mod m hmn.2) + b * m * (m.mul_inv_mod n hmn.1)) % (m * n)] = (a * n * (n.mul_inv_mod m hmn.2) + b * m * (m.mul_inv_mod n hmn.1)) % (m * n) := rfl
          rw [h₆]
          have h₇ : [(a * n * (n.mul_inv_mod m hmn.2) + b * m * (m.mul_inv_mod n hmn.1))] = (a * n * (n.mul_inv_mod m hmn.2) + b * m * (m.mul_inv_mod n hmn.1)) := rfl
          have h₈ : [a * n * (n.mul_inv_mod m hmn.2) + b * m * (m.mul_inv_mod n hmn.1)] [MOD m] = [a * n * (n.mul_inv_mod m hmn.2)] [MOD m] + [b * m * (m.mul_inv_mod n hmn.1)] [MOD m] := by
            simp [Int.add_emod]
          rw [h₈]
          have h₉ : [a * n * (n.mul_inv_mod m hmn.2)] [MOD m] = [a] [MOD m] * [n * (n.mul_inv_mod m hmn.2)] [MOD m] := by
            simp [Int.mul_emod]
          rw [h₉]
          have h₁₀ : [n * (n.mul_inv_mod m hmn.2)] [MOD m] = 1 := by
            have h₁₁ : [n * (n.mul_inv_mod m hmn.2)] [MOD m] = 1 := by
              have h₁₂ : (n * n.mul_inv_mod m hmn.2) % m = 1 := by
                have h₁₃ : n * n.mul_inv_mod m hmn.2 ≡ 1 [MOD m] := by
                  rw [← Nat.ModEq (n * n.mul_inv_mod m hmn.2) 1]
                  -- n * n.mul_inv_mod m ≡ 1 [MOD m] by definition of multiplicative inverse
                  have h₁₄ : n * n.mul_inv_mod m % m = 1 % m := by
                    have h₁₅ : n.mul_inv_mod m * n % m = 1 := by
                      rw [Nat.mul_comm]
                      exact Nat.mul_inv_mod_prop _ hmn.2
                    have h₁₆ : n * n.mul_inv_mod m % m = 1 := by
                      have h₁₇ : n.mul_inv_mod m * n % m = 1 := h₁₅
                      have h₁₈ : n * n.mul_inv_mod m % m = n.mul_inv_mod m * n % m := by
                        ring_nf
                        <;> simp [Nat.mul_comm, Nat.mul_assoc, Nat.mul_left_comm]
                      rw [h₁₈]
                      exact h₁₇
                    exact h₁₆
                  exact_mod_cast h₁₄
                rw [Nat.ModEq]
                <;> omega
              exact h₁₁
            rw [h₁₀]
            <;> simp [Int.one_emod]
          have h₁₁ : [b * m * (m.mul_inv_mod n hmn.1)] [MOD m] = 0 := by
            have h₁₂ : (b * m * (m.mul_inv_mod n hmn.1)) % m = 0 := by
              have h₁₃ : m * (m.mul_inv_mod n hmn.1) % m = 0 := by
                have h₁₄ : m * (m.mul_inv_mod n hmn.1) % m = 0 := by
                  have h₁₅ : (m.mul_inv_mod n hmn.1) * m % m = 0 := by
                    have h₁₆ : (m.mul_inv_mod n hmn.1) * m % m = 0 := by
                      simp [Nat.mul_mod, Nat.mod_mod]
                    exact h₁₆
                  exact h₁₅
                exact h₁₄
              have h₁₅ : (b * m * (m.mul_inv_mod n hmn.1)) % m = (b % m) * ((m * (m.mul_inv_mod n hmn.1)) % m) % m := by
                simp [Nat.mul_mod, Nat.mod_mod]
              rw [h₁₅]
              simp [h₁₃]
              <;> simp [Nat.mul_mod, Nat.mod_mod]
            exact h₁₂
          rw [h₁₀, h₁₁]
          have h₁₂ : [a] [MOD m] + 0 = [a] [MOD m] := by simp
          rw [h₁₂]
          <;> simp [Int.emod_emod]
          <;>
          (try omega) <;>
          (try
            {
              have h₁₃ : a % m = a % m := rfl
              omega
            })
        exact h₅
      have h₅ : [(a * n * (n.mul_inv_mod m hmn.2) + b * m * (m.mul_inv_mod n hmn.1)) % (m * n) = b] [MOD n] := by
        -- Reuse the proof from above that x ≡ b (mod n)
        have h₆ : [(a * n * (n.mul_inv_mod m hmn.2) + b * m * (m.mul_inv_mod n hmn.1)) % (m * n) = b] [MOD n] := by
          have h₇ : [(a * n * (n.mul_inv_mod m hmn.2) + b * m * (m.mul_inv_mod n hmn.1)) % (m * n)] = (a * n * (n.mul_inv_mod m hmn.2) + b * m * (m.mul_inv_mod n hmn.1)) % (m * n) := rfl
          rw [h₇]
          have h₈ : [(a * n * (n.mul_inv_mod m hmn.2) + b * m * (m.mul_inv_mod n hmn.1))] = (a * n * (n.mul_inv_mod m hmn.2) + b * m * (m.mul_inv_mod n hmn.1)) := rfl
          have h₉ : [a * n * (n.mul_inv_mod m hmn.2) + b * m * (m.mul_inv_mod n hmn.1)] [MOD n] = [a * n * (n.mul_inv_mod m hmn.2)] [MOD n] + [b * m * (m.mul_inv_mod n hmn.1)] [MOD n] := by
            simp [Int.add_emod]
          rw [h₉]
          have h₁₀ : [a * n * (n.mul_inv_mod m hmn.2)] [MOD n] = 0 := by
            have h₁₁ : (a * n * (n.mul_inv_mod m hmn.2)) % n = 0 := by
              have h₁₂ : n * (n.mul_inv_mod m hmn.2) % n = 0 := by
                have h₁₃ : (n.mul_inv_mod m hmn.2) * n % n = 0 := by
                  simp [Nat.mul_mod, Nat.mod_mod]
                exact h₁₃
              have h₁₄ : (a * n * (n.mul_inv_mod m hmn.2)) % n = (a % n) * ((n * (n.mul_inv_mod m hmn.2)) % n) % n := by
                simp [Nat.mul_mod, Nat.mod_mod]
              rw [h₁₄]
              simp [h₁₂]
              <;> simp [Nat.mul_mod, Nat.mod_mod]
            exact h₁₁
          rw [h₁₀]
          have h₁₁ : [b * m * (m.mul_inv_mod n hmn.1)] [MOD n] = [b] [MOD n] * [m * (m.mul_inv_mod n hmn.1)] [MOD n] := by
            simp [Int.mul_emod]
          rw [h₁₁]
          have h₁₂ : [m * (m.mul_inv_mod n hmn.1)] [MOD n] = 1 := by
            have h₁₃ : [m * (m.mul_inv_mod n hmn.1)] [MOD n] = 1 := by
              have h₁₄ : (m * m.mul_inv_mod n hmn.1) % n = 1 := by
                have h₁₅ : m * m.mul_inv_mod n hmn.1 ≡ 1 [MOD n] := by
                  rw [← Nat.ModEq (m * m.mul_inv_mod n hmn.1) 1]
                  -- m * m.mul_inv_mod n ≡ 1 [MOD n] by definition of multiplicative inverse
                  have h₁₆ : m.mul_inv_mod n * m % n = 1 := by
                    have h₁₇ : m.mul_inv_mod n * m % n = 1 := by
                      rw [Nat.mul_comm]
                      exact Nat.mul_inv_mod_prop _ hmn.1
                    have h₁₈ : m * m.mul_inv_mod n % n = 1 := by
                      have h₁₉ : m.mul_inv_mod n * m % n = 1 := h₁₇
                      have h₂₀ : m * m.mul_inv_mod n % n = m.mul_inv_mod n * m % n := by
                        ring_nf
                        <;> simp [Nat.mul_comm, Nat.mul_assoc, Nat.mul_left_comm]
                      rw [h₁₉]
                      exact h₁₈
                    exact h₁₆
                  exact_mod_cast h₁₅
                rw [Nat.ModEq]
                <;> omega
              exact h₁₃
            rw [h₁₂]
            <;> simp [Int.one_emod]
          rw [h₁₀, h₁₁]
          have h₁₂ : 0 + [b] [MOD n] = [b] [MOD n] := by simp
          rw [h₁₂]
          <;> simp [Int.emod_emod]
          <;>
          (try omega) <;>
          (try
            {
              have h₁₃ : b % n = b % n := rfl
              omega
            })
        exact h₆
      have h₆ : y % m = a % m := by
        rw [Int.emod_emod] at h₂ h₄
        exact Int.emod_eq_of_emod_eq h₂ h₄
      have h₇ : y % n = b % n := by
        rw [Int.emod_emod] at h₃ h₅
        exact Int.emod_eq_of_emod_eq h₃ h₅
      have h₈ : ((a * n * (n.mul_inv_mod m hmn.2) + b * m * (m.mul_inv_mod n hmn.1)) % (m * n)) % m = a % m := by
        have h₉ : [(a * n * (n.mul_inv_mod m hmn.2) + b * m * (m.mul_inv_mod n hmn.1)) % (m * n) = a] [MOD m] := h₄
        rw [Int.emod_emod] at h₉
        exact h₉
      have h₉ : ((a * n * (n.mul_inv_mod m hmn.2) + b * m * (m.mul_inv_mod n hmn.1)) % (m * n)) % n = b % n := by
        have h₁₀ : [(a * n * (n.mul_inv_mod m hmn.2) + b * m * (m.mul_inv_mod n hmn.1)) % (m * n) = b] [MOD n] := h₅
        rw [Int.emod_emod] at h₁₀
        exact h₁₀
      have h₁₀ : y % m = ((a * n * (n.mul_inv_mod m hmn.2) + b * m * (m.mul_inv_mod n hmn.1)) % (m * n)) % m := by
        omega
      have h₁₁ : y % n = ((a * n * (n.mul_inv_mod m hmn.2) + b * m * (m.mul_inv_mod n hmn.1)) % (m * n)) % n := by
        omega
      have h₁₂ : y = (a * n * (n.mul_inv_mod m hmn.2) + b * m * (m.mul_inv_mod n hmn.1)) % (m * n) := by
        have h₁₃ : y < m * n := h₁
        have h₁₄ : (a * n * (n.mul_inv_mod m hmn.2) + b * m * (m.mul_inv_mod n hmn.1)) % (m * n) < m * n := by
          apply Nat.mod_lt
          have h₁₅ : 0 < m * n := by
            by_contra h₁₅
            have h₁₆ : m * n = 0 := by linarith
            have h₁₇ : m = 0 ∨ n = 0 := by
              have h₁₈ : m * n = 0 := h₁₆
              have h₁₉ : m = 0 ∨ n = 0 := by
                apply eq_zero_or_eq_zero_of_mul_eq_zero h₁₈
              exact h₁₉
            cases h₁₇ with
            | inl h₁₇ =>
              have h₁₈ : m = 0 := h₁₇
              have h₁₉ : ¬Nat.Coprime m n := by
                rw [h₁₈]
                simp [Nat.coprime_iff_gcd_eq_one]
                <;> norm_num
              exact h₁₉ hmn
            | inr h₁₇ =>
              have h₁₈ : n = 0 := h₁₇
              have h₁₉ : ¬Nat.Coprime m n := by
                rw [h₁₈]
                simp [Nat.coprime_iff_gcd_eq_one]
                <;> norm_num
              exact h₁₉ hmn
          exact h₁₅
        have h₁₅ : y % m = ((a * n * (n.mul_inv_mod m hmn.2) + b * m * (m.mul_inv_mod n hmn.1)) % (m * n)) % m := h₁₀
        have h₁₆ : y % n = ((a * n * (n.mul_inv_mod m hmn.2) + b * m * (m.mul_inv_mod n hmn.1)) % (m * n)) % n := h₁₁
        have h₁₇ : y = (a * n * (n.mul_inv_mod m hmn.2) + b * m * (m.mul_inv_mod n hmn.1)) % (m * n) := by
          have h₁₈ : y < m * n := h₁₃
          have h₁₉ : (a * n * (n.mul_inv_mod m hmn.2) + b * m * (m.mul_inv_mod n hmn.1)) % (m * n) < m * n := h₁₄
          have h₂₀ : y % m = ((a * n * (n.mul_inv_mod m hmn.2) + b * m * (m.mul_inv_mod n hmn.1)) % (m * n)) % m := h₁₅
          have h₂₁ : y % n = ((a * n * (n.mul_inv_mod m hmn.2) + b * m * (m.mul_inv_mod n hmn.1)) % (m * n)) % n := h₁₆
          -- Use the fact that if two numbers are less than m*n and have the same remainders modulo m and n,
          -- and m and n are coprime, then they are equal
          have h₂₂ : y = (a * n * (n.mul_inv_mod m hmn.2) + b * m * (m.mul_inv_mod n hmn.1)) % (m * n) := by
            apply Nat.eq_of_mod_eq_of_mod_eq _ _ (Nat.coprime_iff_gcd_eq_one m n).mp hmn
            <;> simp_all [Nat.mod_lt]
            <;> omega
          exact h₂₂
        exact h₁₇
      exact h₁₂
  exact h_main