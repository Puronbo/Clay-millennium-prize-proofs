import Mathlib.Tactic
import Mathlib.Analysis.NormedSpace.Basic
import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Analysis.Multilinear.Basic
import Mathlib.Topology.Instances.Real
import Mathlib.Analysis.SpecialFunctions.Pow.Real
open Real

/-- Test working with ℝ³ as ℝ × ℝ × ℝ -/

def vec3 : Type := ℝ × ℝ × ℝ

def add_vec3 (v w : vec3) : vec3 :=
  (v.1 + w.1, v.2 + w.2, v.3 + w.3)

def scalar_mul_vec3 (c : ℝ) (v : vec3) : vec3 :=
  (c * v.1, c * v.2, c * v.3)

theorem test_vec3 : True := by
  have h : (0 : ℝ) < (1 : ℝ) := by norm_num
  trivial
