import Mathlib.Tactic
import Mathlib.Analysis.NormedSpace.Basic
import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Analysis.Calculus.Deriv.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
open Real

/-- Test if we can work with ℝⁿ -/

theorem test_vector : (0 : ℝ) < 1 := by norm_num
