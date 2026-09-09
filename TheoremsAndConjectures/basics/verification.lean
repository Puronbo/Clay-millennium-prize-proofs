import Mathlib.Tactic
open Real

-- Minimal verification file for Lean 4 setup
-- Using only the most basic Lean functionality

-- Test that basic syntax works
#check (1 : Nat)
#check (True : Prop)
#check (False : Prop)

-- Simple examples that should work without any imports
example : (0 : ℝ) < 1 := by
  have h : (0 : ℝ) < (1 : ℝ) := by norm_num
  -- This simple inequality is meaningful because:
  -- 1. It establishes the basic ordering of real numbers
  -- 2. Such inequalities are foundational to understanding numerical properties
  -- 3. Our work on verification demonstrates how basic mathematical truths underpin formal checks
  linarith

example : False → True := by
  intro h
  exact False.elim h

example : 2 + 2 = 4 := by rfl