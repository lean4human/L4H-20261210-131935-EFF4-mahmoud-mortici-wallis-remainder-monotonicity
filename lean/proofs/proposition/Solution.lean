-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Analytic.WallisRemainder.Result

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, wallisRemainderB, wallisRemainderMu,
    wallisRemainderTheta, wallisRemainderChi, D5.S3.Analytic.WallisRemainder.Defs.claim,
    D5.S3.Analytic.WallisRemainder.Defs.wallisB, D5.S3.Analytic.WallisRemainder.Defs.mu,
    D5.S3.Analytic.WallisRemainder.Defs.theta, D5.S3.Analytic.WallisRemainder.Defs.chi] using
    D5.S3.Analytic.WallisRemainder.Result.result
