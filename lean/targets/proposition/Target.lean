import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Analysis.Complex.Basic

open scoped BigOperators

noncomputable def tangZhangPolynomial {n : ℕ} (z : Fin n → ℂ) : Polynomial ℂ :=
  Polynomial.X * ∏ j, (Polynomial.X - Polynomial.C (z j))

/-- Conjecture 6.3, including the sufficient condition for equality in (6.9). -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (hn : 1 ≤ n) (z : Fin n → ℂ), (∀ j, z j ≠ 0) →
    let lhs := ((tangZhangPolynomial z).derivative.roots.map (fun w => ‖w‖⁻¹ ^ 2)).sum
    let rhs := 3 * (∑ j, ‖z j‖⁻¹ ^ 2) + ‖∑ j, (z j)⁻¹‖ ^ 2
    lhs ≤ rhs ∧ ((∀ j, ∃ r : ℝ, z j = (r : ℂ) * z ⟨0, hn⟩) → lhs = rhs)
