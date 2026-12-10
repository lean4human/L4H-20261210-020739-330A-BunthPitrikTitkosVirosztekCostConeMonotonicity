-- trureturing-ref: 127a4c4469f9961df7d842b65d95551a569210a7
import Target
import D5.S3.Quantum.QuantumChannels.CostConeMonotonicity.Monotonicity

theorem wishpool_solution : wishpool_target_prop := by
  intro H _ _ _ p q hp hpq
  exact D5.S3.Quantum.QuantumChannels.CostConeMonotonicity.result (H := H) hp hpq
