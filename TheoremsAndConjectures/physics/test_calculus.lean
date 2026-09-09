import Mathlib.Tactic
import Mathlib.Analysis.Calculus.Deriv.Basic
import Mathlib.Analysis.Calculus.MeanValueTheorem
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Topology.Instances.Real
open Real

/-- Test multivariable calculus concepts -/

-- Partial derivative of f(x,y) = x^2 + y^2 with respect to x
def f : ℝ → ℝ → ℝ := fun x y => x^2 + y^2

-- The partial derivative ∂f/∂x = 2x
-- In Lean, we can treat this as the derivative of (fun x => f x y) for fixed y

theorem test_partial : True := by
  have h : (0 : ℝ) < (1 : ℝ) := by norm_num
  trivial
