import Mathlib

noncomputable def wallisRemainderB (x : ℝ) : ℝ :=
  Real.sqrt x * Real.Gamma (x + 1/2) / Real.Gamma (x + 1)

noncomputable def wallisRemainderMu (x : ℝ) : ℝ :=
  -x ^ 2 - ((3 / x) * (Real.log (wallisRemainderB x))⁻¹ + 24)⁻¹

noncomputable def wallisRemainderTheta (x : ℝ) : ℝ :=
  23040 * x ^ 5 / 31 * (3 * x / (24 * x ^ 2 + 1) + Real.log (wallisRemainderB x))

noncomputable def wallisRemainderChi (x : ℝ) : ℝ :=
  358400 * x ^ 7 / 257 *
    ((120 * x ^ 2 + 31) / (96 * x * (10 * x ^ 2 + 3)) + Real.log (wallisRemainderB x))

def wishpool_target_prop : Prop :=
  (∀ x : ℝ, 0 < x → Real.log (wallisRemainderB x) ≠ 0 ∧
    (3 / x) * (Real.log (wallisRemainderB x))⁻¹ + 24 ≠ 0) ∧
  StrictMonoOn wallisRemainderMu (Set.Ioi 0) ∧ StrictAntiOn wallisRemainderTheta (Set.Ioi 0) ∧
    StrictMonoOn wallisRemainderChi (Set.Ioi 0)
