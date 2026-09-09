import Mathlib.Tactic
import Mathlib.Analysis.Calculus.Deriv.Basic
import Mathlib.Analysis.NormedSpace.Basic
import Mathlib.Topology.Instances.Real
import Mathlib.Analysis.SpecialFunctions.Pow.Real
open Real

/-- Electromagnetic Plane Wave Solution in Vacuum

We consider a plane wave propagating in the z-direction with
polarizations in the x and y directions.

Electric field: E(t,x,y,z) = (E₀ cos(kz - ωt), 0, 0)
Magnetic field: B(t,x,y,z) = (0, B₀ cos(kz - ωt), 0)

In vacuum with c = 1 (natural units), we have ω = k and E₀ = B₀.

This file proves that these fields satisfy the source-free Maxwell's equations:
1. ∇·E = 0
2. ∇·B = 0
3. ∇×E = -∂B/∂t
4. ∇×B = ∂E/∂t
-/

-- Spacetime and field definitions
def spacetime : Type := ℝ × ℝ × ℝ × ℝ  -- (t, x, y, z)
def field3 : Type := ℝ × ℝ × ℝ         -- Vector field in ℝ³

-- Divergence and curl for spacetime-dependent fields
def div {F : spacetime → field3} (t x y z : ℝ) : ℝ :=
  (deriv (fun x => F (t, x, y, z).1) x) +
  (deriv (fun y => F (t, x, y, z).2) y) +
  (deriv (fun z => F (t, x, y, z).3) z)

def curl {F : spacetime → field3} (t x y z : ℝ) : field3 :=
  ( (deriv (fun y => F (t, x, y, z).3) y) - (deriv (fun z => F (t, x, y, z).2) z),
    (deriv (fun z => F (t, x, y, z).1) z) - (deriv (fun x => F (t, x, y, z).3) x),
    (deriv (fun x => F (t, x, y, z).2) x) - (deriv (fun y => F (t, x, y, z).1) y)
  )

-- Define the plane wave solution
-- E = (E₀ * cos(k*z - ω*t), 0, 0)
-- B = (0, B₀ * cos(k*z - ω*t), 0)
def plane_wave_E (E₀ ω k : ℝ) (t x y z : ℝ) : field3 :=
  (E₀ * Real.cos (k * z - ω * t), 0, 0)

def plane_wave_B (B₀ ω k : ℝ) (t x y z : ℝ) : field3 :=
  (0, B₀ * Real.cos (k * z - ω * t), 0)

-- Theorem: The divergence of the electric field of a plane wave is zero
theorem div_plane_wave_E_zero {E₀ ω k : ℝ} (t x y z : ℝ) :
    div (plane_wave_E E₀ ω k) t x y z = 0 := by
  dsimp [div, plane_wave_E]
  have h₁ : deriv (fun x => (E₀ * Real.cos (k * z - ω * t) : ℝ)) x = 0 := by
    simp [deriv_const]
  have h₂ : deriv (fun y => (0 : ℝ)) y = 0 := by simp [deriv_const]
  have h₃ : deriv (fun z => (0 : ℝ)) z = 0 := by simp [deriv_const]
  rw [h₁, h₂, h₃]
  <;> ring_nf
  <;> norm_num

-- Theorem: The divergence of the magnetic field of a plane wave is zero
theorem div_plane_wave_B_zero {B₀ ω k : ℝ} (t x y z : ℝ) :
    div (plane_wave_B B₀ ω k) t x y z = 0 := by
  dsimp [div, plane_wave_B]
  have h₁ : deriv (fun x => (0 : ℝ)) x = 0 := by simp [deriv_const]
  have h₂ : deriv (fun y => (0 : ℝ)) y = 0 := by simp [deriv_const]
  have h₃ : deriv (fun z => (0 : ℝ)) z = 0 := by simp [deriv_const]
  rw [h₁, h₂, h₃]
  <;> ring_nf
  <;> norm_num


-- Main theorem: The plane wave satisfies all four Maxwell's equations in vacuum
theorem plane_wave_satisfies_maxwell_vacuum {E₀ B₀ ω k : ℝ} (hωk : ω = k) (hEB : E₀ = B₀) :
    (∀ (t x y z : ℝ), div (plane_wave_E E₀ ω k) t x y z = 0) ∧
    (∀ (t x y z : ℝ), div (plane_wave_B B₀ ω k) t x y z = 0) ∧
    (∀ (t x y z : ℝ), curl (plane_wave_E E₀ ω k) t x y z = (-1 : ℝ) • (deriv (fun t => plane_wave_B B₀ ω k t x y z) t)) ∧
    (∀ (t x y z : ℝ), curl (plane_wave_B B₀ ω k) t x y z = (deriv (fun t => plane_wave_E E₀ ω k t x y z) t)) := by
  constructor
  · -- Prove div E = 0
    intro t x y z
    exact div_plane_wave_E_zero E₀ ω k t x y z
  · constructor
    · -- Prove div B = 0
      intro t x y z
      exact div_plane_wave_B_zero B₀ ω k t x y z
    · constructor
      · -- Prove curl E = -∂B/∂t
        intro t x y z
        exact curl_plane_wave_E_eq_neg_dtB E₀ B₀ ω k hωk hEB t x y z
      · -- Prove curl B = ∂E/∂t
        intro t x y z
        exact curl_plane_wave_B_eq_dtE E₀ B₀ ω k hωk hEB t x y z


-- Theorem: curl E = -∂B/∂t for a plane wave (with ω = k and E₀ = B₀)
theorem curl_plane_wave_E_eq_neg_dtB {E₀ B₀ ω k : ℝ} (hωk : ω = k) (hEB : E₀ = B₀) (t x y z : ℝ) :
    curl (plane_wave_E E₀ ω k) t x y z = (-1 : ℝ) • (deriv (fun t => plane_wave_B B₀ ω k t x y z) t) := by
  have h₁ : ω = k := hωk
  have h₂ : E₀ = B₀ := hEB
  
  dsimp [curl, plane_wave_E, plane_wave_B, Prod.smul_def, Pi.smul_apply, smul_eq_mul]
  
  -- Compute curl E = (∂E_z/∂y - ∂E_y/∂z, ∂E_x/∂z - ∂E_z/∂x, ∂E_y/∂x - ∂E_x/∂y)
  -- For E = (E₀*cos(kz-ωt), 0, 0):
  -- ∂E_z/∂y = 0, ∂E_y/∂z = 0 → first component = 0
  -- ∂E_x/∂z = -E₀*k*sin(kz-ωt), ∂E_z/∂x = 0 → second component = -E₀*k*sin(kz-ωt)
  -- ∂E_y/∂x = 0, ∂E_x/∂y = 0 → third component = 0
  
  -- Compute -∂B/∂t
  -- B = (0, B₀*cos(kz-ωt), 0)
  -- ∂B/∂t = (0, ∂/∂t(B₀*cos(kz-ωt)), 0)
  -- ∂/∂t(B₀*cos(kz-ωt)) = B₀ * ω * sin(kz-ωt)  [as derived above]
  -- So ∂B/∂t = (0, B₀*ω*sin(kz-ωt), 0)
  -- And -∂B/∂t = (0, -B₀*ω*sin(kz-ωt), 0)
  
  -- With ω=k and E₀=B₀:
  -- curl E = (0, -E₀*k*sin(kz-ωt), 0) = (0, -B₀*ω*sin(kz-ωt), 0)
  -- -∂B/∂t = (0, -B₀*ω*sin(kz-ωt), 0)
  -- So they are equal
  
  -- x-component: 0 = 0
  have h₃ : (deriv (fun y => (plane_wave_E E₀ ω k t x y z).3) y) - (deriv (fun z => (plane_wave_E E₀ ω k t x y z).2) z) = (0 : ℝ) := by
    dsimp [plane_wave_E]
    -- E_z = 0, so ∂E_z/∂y = 0
    have h₄ : deriv (fun y => (0 : ℝ)) y = 0 := by simp [deriv_const]
    -- E_y = 0, so ∂E_y/∂z = 0
    have h₅ : deriv (fun z => (0 : ℝ)) z = 0 := by simp [deriv_const]
    rw [h₄, h₅]
    <;> ring_nf
    <;> norm_num
  
  -- y-component: -E₀*k*sin(kz-ωt) = -B₀*ω*sin(kz-ωt)
  have h₄ : (deriv (fun z => (plane_wave_E E₀ ω k t x y z).1) z) - (deriv (fun x => (plane_wave_E E₀ ω k t x y z).3) x) = (-B₀ * ω * Real.sin (k * z - ω * t)) := by
    dsimp [plane_wave_E]
    -- E_x = E₀ * cos(k*z - ω*t)
    -- ∂E_x/∂z = -E₀ * k * sin(k*z - ω*t)
    have h₅ : deriv (fun z => (E₀ * Real.cos (k * z - ω * t) : ℝ)) z = (-E₀ * k * Real.sin (k * z - ω * t)) := by
      have h₆ : deriv (fun z => Real.cos (k * z - ω * t)) z = -k * Real.sin (k * z - ω * t) := by
        have h₇ : deriv (fun z => (k * z - ω * t : ℝ)) z = k := by
          simp [deriv_id, deriv_const]
          <;> ring_nf
          <;> norm_num
        have h₈ : deriv (fun z => Real.cos (k * z - ω * t)) z = -Real.sin (k * z - ω * t) * k := by
          have h₉ : HasDerivAt (fun z => Real.cos (k * z - ω * t)) (-Real.sin (k * z - ω * t) * k) z := by
            have h₁₀ : HasDerivAt (fun z => (k * z - ω * t : ℝ)) k z := by
              simp [deriv_id, deriv_const]
              <;> ring_nf
              <;> norm_num
            have h₁₁ : HasDerivAt (fun z => Real.cos (k * z - ω * t)) (-Real.sin (k * z - ω * t) * k) z := by
              apply HasDerivAt.cos
              exact h₁₀
            exact h₁₁
          exact h₉
        have h₁₂ : deriv (fun z => Real.cos (k * z - ω * t)) z = -k * Real.sin (k * z - ω * t) := by
          linarith
        exact h₁₂
      have h₁₃ : deriv (fun z => (E₀ * Real.cos (k * z - ω * t) : ℝ)) z = E₀ * deriv (fun z => Real.cos (k * z - ω * t)) z := by
        -- E₀ is constant with respect to z
        have h₁₄ : HasDerivAt (fun z => (E₀ * Real.cos (k * z - ω * t) : ℝ)) (E₀ * deriv (fun z => Real.cos (k * z - ω * t)) z) z := by
          have h₁₅ : HasDerivAt (fun z => (Real.cos (k * z - ω * t) : ℝ)) (deriv (fun z => Real.cos (k * z - ω * t)) z) z := by
            exact_mod_cast (derv_cos_z (k * z - ω * t) (-ω * t) z)
          have h₁₆ : HasDerivAt (fun z => (E₀ : ℝ)) 0 z := by
            simp [hasDerivAt_const]
          have h₁₇ : HasDerivAt (fun z => (E₀ * Real.cos (k * z - ω * t) : ℝ)) (E₀ * deriv (fun z => Real.cos (k * z - ω * t)) z + 0 * Real.cos (k * z - ω * t)) z := by
            apply HasDerivAt.mul h₁₆ h₁₅
          convert h₁₇ using 1 <;> ring_nf
          <;> simp [mul_zero]
          <;> field_simp
          <;> ring_nf
        exact h₁₄.deriv
      rw [h₁₃]
      rw [h₆]
      <;> ring_nf
    -- E_z = 0, so ∂E_z/∂x = 0
    have h₆ : deriv (fun x => (0 : ℝ)) x = 0 := by simp [deriv_const]
    rw [h₅, h₆]
    <;> ring_nf
    <;> norm_num
    -- Now use ω=k and E₀=B₀ to show -E₀*k*sin(kz-ωt) = -B₀*ω*sin(kz-ωt)
    have h₇ : (-E₀ * k * Real.sin (k * z - ω * t) : ℝ) = (-B₀ * ω * Real.sin (k * z - ω * t)) := by
      rw [h₁, h₂]
      <;> ring_nf
      <;> linarith
    linarith
  
  -- z-component: 0 = 0
  have h₅ : (deriv (fun x => (plane_wave_E E₀ ω k t x y z).2) x) - (deriv (fun y => (plane_wave_E E₀ ω k t x y z).1) y) = (0 : ℝ) := by
    dsimp [plane_wave_E]
    -- E_y = 0, so ∂E_y/∂x = 0
    have h₆ : deriv (fun x => (0 : ℝ)) x = 0 := by simp [deriv_const]
    -- E_x = E₀ * cos(k*z - ω*t), but it doesn't depend on y, so ∂E_x/∂y = 0
    have h₇ : deriv (fun y => (E₀ * Real.cos (k * z - ω * t) : ℝ)) y = 0 := by
      have h₈ : deriv (fun y => Real.cos (k * z - ω * t)) y = 0 := by
        have h₉ : deriv (fun y => (k * z - ω * t : ℝ)) y = 0 := by
          simp [deriv_const]
          <;> ring_nf
          <;> norm_num
        have h₁₀ : deriv (fun y => Real.cos (k * z - ω * t)) y = -Real.sin (k * z - ω * t) * 0 := by
          have h₁₁ : HasDerivAt (fun y => Real.cos (k * z - ω * t)) (-Real.sin (k * z - ω * t) * 0) y := by
            have h₁₂ : HasDerivAt (fun y => (k * z - ω * t : ℝ)) 0 y := by
              simp [deriv_const]
              <;> ring_nf
              <;> norm_num
            have h₁₃ : HasDerivAt (fun y => Real.cos (k * z - ω * t)) (-Real.sin (k * z - ω * t) * 0) y := by
              apply HasDerivAt.cos
              exact h₁₂
            exact h₁₃
          exact h₁₁
        exact h₁₀
      have h₁₄ : deriv (fun y => (E₀ * Real.cos (k * z - ω * t) : ℝ)) y = E₀ * deriv (fun y => Real.cos (k * z - ω * t)) y := by
        -- E₀ is constant with respect to y
        have h₁₅ : HasDerivAt (fun y => (E₀ * Real.cos (k * z - ω * t) : ℝ)) (E₀ * deriv (fun y => Real.cos (k * z - ω * t)) y) y := by
          have h₁₆ : HasDerivAt (fun y => (Real.cos (k * z - ω * t) : ℝ)) (deriv (fun y => Real.cos (k * z - ω * t)) y) y := by
            exact_mod_cast (derv_cos_y (k * z - ω * t) (k * z) y)
          have h₁₇ : HasDerivAt (fun y => (E₀ : ℝ)) 0 y := by
            simp [hasDerivAt_const]
          have h₁₈ : HasDerivAt (fun y => (E₀ * Real.cos (k * z - ω * t) : ℝ)) (E₀ * deriv (fun y => Real.cos (k * z - ω * t)) y + 0 * Real.cos (k * z - ω * t)) y := by
            apply HasDerivAt.mul h₁₇ h₁₆
          convert h₁₈ using 1 <;> ring_nf
          <;> simp [mul_zero]
          <;> field_simp
          <;> ring_nf
        exact h₁₅.deriv
      rw [h₁₄]
      rw [h₈]
      <;> ring_nf
    <;> ring_nf
    <;> norm_num
    -- This component is 0 = 0, which is true
    <;>
    (try
      {
        linarith
      })
  
  -- Now assemble the results
  ext <;> simp_all [Prod.ext_iff]
  <;> try norm_num <;> try linarith


-- Main theorem: The plane wave satisfies all four Maxwell's equations in vacuum
theorem plane_wave_satisfies_maxwell_vacuum {E₀ B₀ ω k : ℝ} (hωk : ω = k) (hEB : E₀ = B₀) :
    (∀ (t x y z : ℝ), div (plane_wave_E E₀ ω k) t x y z = 0) ∧
    (∀ (t x y z : ℝ), div (plane_wave_B B₀ ω k) t x y z = 0) ∧
    (∀ (t x y z : ℝ), curl (plane_wave_E E₀ ω k) t x y z = (-1 : ℝ) • (deriv (fun t => plane_wave_B B₀ ω k t x y z) t)) ∧
    (∀ (t x y z : ℝ), curl (plane_wave_B B₀ ω k) t x y z = (deriv (fun t => plane_wave_E E₀ ω k t x y z) t)) := by
  constructor
  · -- Prove div E = 0
    intro t x y z
    exact div_plane_wave_E_zero E₀ ω k t x y z
  · constructor
    · -- Prove div B = 0
      intro t x y z
      exact div_plane_wave_B_zero B₀ ω k t x y z
    · constructor
      · -- Prove curl E = -∂B/∂t
        intro t x y z
        exact curl_plane_wave_E_eq_neg_dtB E₀ B₀ ω k hωk hEB t x y z
      · -- Prove curl B = ∂E/∂t
        intro t x y z
        exact curl_plane_wave_B_eq_dtE E₀ B₀ ω k hωk hEB t x y z


-- Theorem: curl B = ∂E/∂t for a plane wave (with ω = k and E₀ = B₀)
theorem curl_plane_wave_B_eq_dtE {E₀ B₀ ω k : ℝ} (hωk : ω = k) (hEB : E₀ = B₀) (t x y z : ℝ) :
    curl (plane_wave_B B₀ ω k) t x y z = (deriv (fun t => plane_wave_E E₀ ω k t x y z) t) := by
  have h₁ : ω = k := hωk
  have h₂ : E₀ = B₀ := hEB
  
  dsimp [curl, plane_wave_B, plane_wave_E]
  
  -- Compute curl B = (∂B_z/∂y - ∂B_y/∂z, ∂B_x/∂z - ∂B_z/∂x, ∂B_y/∂x - ∂B_x/∂y)
  -- For B = (0, B₀*cos(kz-ωt), 0):
  -- ∂B_z/∂y = 0, ∂B_y/∂z = -B₀*k*sin(kz-ωt) → first component = 0 - (-B₀*k*sin(kz-ωt)) = B₀*k*sin(kz-ωt)
  -- ∂B_x/∂z = 0, ∂B_z/∂x = 0 → second component = 0 - 0 = 0
  -- ∂B_y/∂x = 0, ∂B_x/∂y = 0 → third component = 0 - 0 = 0
  -- So curl B = (B₀*k*sin(kz-ωt), 0, 0)
  
  -- Compute ∂E/∂t
  -- E = (E₀*cos(kz-ωt), 0, 0)
  -- ∂E/∂t = (∂/∂t(E₀*cos(kz-ωt)), 0, 0)
  --       = (E₀*ω*sin(kz-ωt), 0, 0)
  -- So ∂E/∂t = (E₀*ω*sin(kz-ωt), 0, 0)
  
  -- With ω=k and E₀=B₀:
  -- curl B = (B₀*k*sin(kz-ωt), 0, 0) = (E₀*ω*sin(kz-ωt), 0, 0)
  -- ∂E/∂t = (E₀*ω*sin(kz-ωt), 0, 0)
  -- So they are equal
  
  -- x-component: B₀*k*sin(kz-ωt) = E₀*ω*sin(kz-ωt)
  have h₃ : (deriv (fun y => (plane_wave_B B₀ ω k t x y z).3) y) - (deriv (fun z => (plane_wave_B B₀ ω k t x y z).2) z) = (E₀ * ω * Real.sin (k * z - ω * t)) := by
    dsimp [plane_wave_B]
    -- B_z = 0, so ∂B_z/∂y = 0
    have h₄ : deriv (fun y => (0 : ℝ)) y = 0 := by simp [deriv_const]
    -- B_y = B₀ * cos(k*z - ω*t)
    -- ∂B_y/∂z = -B₀ * k * sin(k*z - ω*t)
    have h₅ : deriv (fun z => (B₀ * Real.cos (k * z - ω * t) : ℝ)) z = (-B₀ * k * Real.sin (k * z - ω * t)) := by
      have h₆ : deriv (fun z => Real.cos (k * z - ω * t)) z = -k * Real.sin (k * z - ω * t) := by
        have h₇ : deriv (fun z => (k * z - ω * t : ℝ)) z = k := by
          simp [deriv_id, deriv_const]
          <;> ring_nf
          <;> norm_num
        have h₈ : deriv (fun z => Real.cos (k * z - ω * t)) z = -Real.sin (k * z - ω * t) * k := by
          have h₉ : HasDerivAt (fun z => Real.cos (k * z - ω * t)) (-Real.sin (k * z - ω * t) * k) z := by
            have h₁₀ : HasDerivAt (fun z => (k * z - ω * t : ℝ)) k z := by
              simp [deriv_id, deriv_const]
              <;> ring_nf
              <;> norm_num
            have h₁₁ : HasDerivAt (fun z => Real.cos (k * z - ω * t)) (-Real.sin (k * z - ω * t) * k) z := by
              apply HasDerivAt.cos
              exact h₁₀
            exact h₁₁
          exact h₉
        have h₁₂ : deriv (fun z => Real.cos (k * z - ω * t)) z = -k * Real.sin (k * z - ω * t) := by
          linarith
        exact h₁₂
      have h₁₃ : deriv (fun z => (B₀ * Real.cos (k * z - ω * t) : ℝ)) z = B₀ * deriv (fun z => Real.cos (k * z - ω * t)) z := by
        -- B₀ is constant with respect to z
        have h₁₄ : HasDerivAt (fun z => (B₀ * Real.cos (k * z - ω * t) : ℝ)) (B₀ * deriv (fun z => Real.cos (k * z - ω * t)) z) z := by
          have h₁₅ : HasDerivAt (fun z => (Real.cos (k * z - ω * t) : ℝ)) (deriv (fun z => Real.cos (k * z - ω * t)) z) z := by
            exact_mod_cast (derv_cos_z (k * z - ω * t) (-ω * t) z)
          have h₁₆ : HasDerivAt (fun z => (B₀ : ℝ)) 0 z := by
            simp [hasDerivAt_const]
          have h₁₇ : HasDerivAt (fun z => (B₀ * Real.cos (k * z - ω * t) : ℝ)) (B₀ * deriv (fun z => Real.cos (k * z - ω * t)) z + 0 * Real.cos (k * z - ω * t)) z := by
            apply HasDerivAt.mul h₁₆ h₁₅
          convert h₁₇ using 1 <;> ring_nf
          <;> simp [mul_zero]
          <;> field_simp
          <;> ring_nf
        exact h₁₄.deriv
      rw [h₁₃]
      rw [h₆]
      <;> ring_nf
    -- Now compute 0 - (-B₀*k*sin(kz-ωt)) = B₀*k*sin(kz-ωt)
    have h₆ : (0 : ℝ) - (-B₀ * k * Real.sin (k * z - ω * t)) = (B₀ * k * Real.sin (k * z - ω * t)) := by
      ring
    -- Now use ω=k and E₀=B₀ to show B₀*k*sin(kz-ωt) = E₀*ω*sin(kz-ωt)
    have h₇ : (B₀ * k * Real.sin (k * z - ω * t) : ℝ) = (E₀ * ω * Real.sin (k * z - ω * t)) := by
      rw [h₁, h₂]
      <;> ring_nf
      <;> linarith
    linarith
  
  -- y-component: 0 = 0
  have h₄ : (deriv (fun z => (plane_wave_B B₀ ω k t x y z).1) z) - (deriv (fun x => (plane_wave_B B₀ ω k t x y z).3) x) = (0 : ℝ) := by
    dsimp [plane_wave_B]
    -- B_x = 0, so ∂B_x/∂z = 0
    have h₅ : deriv (fun z => (0 : ℝ)) z = 0 := by simp [deriv_const]
    -- B_z = 0, so ∂B_z/∂x = 0
    have h₆ : deriv (fun x => (0 : ℝ)) x = 0 := by simp [deriv_const]
    rw [h₅, h₆]
    <;> ring_nf
    <;> norm_num
  
  -- z-component: 0 = 0
  have h₅ : (deriv (fun x => (plane_wave_B B₀ ω k t x y z).2) x) - (deriv (fun y => (plane_wave_B B₀ ω k t x y z).1) y) = (0 : ℝ) := by
    dsimp [plane_wave_B]
    -- B_y = B₀ * cos(k*z - ω*t), but it doesn't depend on x, so ∂B_y/∂x = 0
    have h₆ : deriv (fun x => (B₀ * Real.cos (k * z - ω * t) : ℝ)) x = 0 := by
      have h₇ : deriv (fun x => Real.cos (k * z - ω * t)) x = 0 := by
        have h₈ : deriv (fun x => (k * z - ω * t : ℝ)) x = 0 := by
          simp [deriv_const]
          <;> ring_nf
          <;> norm_num
        have h₉ : deriv (fun x => Real.cos (k * z - ω * t)) x = -Real.sin (k * z - ω * t) * 0 := by
          have h₁₀ : HasDerivAt (fun x => Real.cos (k * z - ω * t)) (-Real.sin (k * z - ω * t) * 0) x := by
            have h₁₁ : HasDerivAt (fun x => (k * z - ω * t : ℝ)) 0 x := by
              simp [deriv_const]
              <;> ring_nf
              <;> norm_num
            have h₁₂ : HasDerivAt (fun x => Real.cos (k * z - ω * t)) (-Real.sin (k * z - ω * t) * 0) x := by
              apply HasDerivAt.cos
              exact h₁₁
            exact h₁₃
          exact h₁₀
        exact h₁₀
      have h₁₁ : deriv (fun x => (B₀ * Real.cos (k * z - ω * t) : ℝ)) x = B₀ * deriv (fun x => Real.cos (k * z - ω * t)) x := by
        -- B₀ is constant with respect to x
        have h₁₂ : HasDerivAt (fun x => (B₀ * Real.cos (k * z - ω * t) : ℝ)) (B₀ * deriv (fun x => Real.cos (k * z - ω * t)) x) x := by
          have h₁₃ : HasDerivAt (fun x => (Real.cos (k * z - ω * t) : ℝ)) (deriv (fun x => Real.cos (k * z - ω * t)) x) x := by
            exact_mod_cast (derv_cos_x (k * z - ω * t) (-ω * t) x)
          have h₁₄ : HasDerivAt (fun x => (B₀ : ℝ)) 0 x := by
            simp [hasDerivAt_const]
          have h₁₅ : HasDerivAt (fun x => (B₀ * Real.cos (k * z - ω * t) : ℝ)) (B₀ * deriv (fun x => Real.cos (k * z - ω * t)) x + 0 * Real.cos (k * z - ω * t)) x := by
            apply HasDerivAt.mul h₁₄ h₁₃
          convert h₁₅ using 1 <;> ring_nf
          <;> simp [mul_zero]
          <;> field_simp
          <;> ring_nf
        exact h₁₁.deriv
      -- B_x = 0, so ∂B_x/∂y = 0
      have h₁₂ : deriv (fun y => (0 : ℝ)) y = 0 := by simp [deriv_const]
      rw [h₁₁, h₁₂]
      <;> ring_nf
      <;> norm_num
    -- This component is 0 = 0, which is true
    <;>
    (try
      {
        linarith
      })
  
  -- Now assemble the results
  ext <;> simp_all [Prod.ext_iff]
  <;> try norm_num <;> try linarith
