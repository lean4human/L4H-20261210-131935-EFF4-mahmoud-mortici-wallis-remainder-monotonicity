-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Analytic.WallisRemainder.Result

open D5.S3.Analytic.WallisRemainder

theorem wishpool_solution : wishpool_target_prop := by
  have upstream := Result.result
  unfold Defs.claim at upstream
  obtain ⟨nonzero, muMono, thetaAnti, chiMono⟩ := upstream

  have log_eq (x : ℝ) (hx : 0 < x) :
      Real.log (Defs.wallisB x) = Real.log (wallisRemainderB x) := by
    apply congrArg Real.log
    unfold Defs.wallisB wallisRemainderB
    first
    | simp only [← Real.sqrt_eq_rpow, add_comm (1 / 2 : ℝ) x,
        add_comm (1 : ℝ) x, div_eq_mul_inv] <;> ring_nf <;> done
    | have sqrt_ne : Real.sqrt x ≠ 0 := by positivity
      have gamma_ne : Real.Gamma x ≠ 0 := (Real.Gamma_pos_of_pos hx).ne'
      simp only [← Real.sqrt_eq_rpow, add_comm (1 / 2 : ℝ) x,
        add_comm (1 : ℝ) x, Real.Gamma_add_one hx.ne'] <;>
        field_simp [hx.ne', sqrt_ne, gamma_ne] <;>
        ring_nf <;> rw [Real.sq_sqrt hx.le] <;> ring

  have mu_eq (x : ℝ) (hx : 0 < x) : Defs.mu x = wallisRemainderMu x := by
    unfold Defs.mu wallisRemainderMu
    simp only [log_eq x hx, div_eq_mul_inv] <;> ring_nf
  have theta_eq (x : ℝ) (hx : 0 < x) : Defs.theta x = wallisRemainderTheta x := by
    have denominator_ne : 24 * x ^ 2 + 1 ≠ 0 := by positivity
    unfold Defs.theta wallisRemainderTheta
    simp only [log_eq x hx] <;> field_simp [denominator_ne] <;> ring
  have chi_eq (x : ℝ) (hx : 0 < x) : Defs.chi x = wallisRemainderChi x := by
    have denominator_ne : 10 * x ^ 2 + 3 ≠ 0 := by positivity
    unfold Defs.chi wallisRemainderChi
    simp only [log_eq x hx] <;> field_simp [hx.ne', denominator_ne] <;> ring

  unfold wishpool_target_prop
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro x hx
    simpa only [log_eq x hx] using @nonzero x hx
  · intro x hx y hy hxy
    rw [← mu_eq x hx, ← mu_eq y hy]
    exact muMono hx hy hxy
  · intro x hx y hy hxy
    rw [← theta_eq x hx, ← theta_eq y hy]
    exact thetaAnti hx hy hxy
  · intro x hx y hy hxy
    rw [← chi_eq x hx, ← chi_eq y hy]
    exact chiMono hx hy hxy
