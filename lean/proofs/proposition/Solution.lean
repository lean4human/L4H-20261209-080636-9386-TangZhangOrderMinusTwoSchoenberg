-- trureturing-ref: 837f9c718ae0607cf45876459311ba4677717d22
import Target
import D5.S3.Zeros.CriticalPoints.TangZhangOrderMinusTwo

theorem wishpool_solution : wishpool_target_prop := by
  intro n hn z hz
  have h := D5.S3.Zeros.CriticalPoints.TangZhangOrderMinusTwo.result n hn z hz
  exact ⟨h.1, h.2.mpr⟩
