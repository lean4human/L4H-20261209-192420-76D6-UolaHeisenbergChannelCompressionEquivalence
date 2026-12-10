-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Quantum.QuantumChannels.HeisenbergChannelCompressionEquivalence

theorem wishpool_solution : wishpool_target_prop := by
  intro d n hn hnd X _ Ω _ M hM
  exact D5.S3.Quantum.QuantumChannels.HeisenbergChannelCompressionEquivalence.result
    d n (Nat.le_trans (by decide : 1 ≤ 2) hn) (Nat.le_of_lt hnd) X Ω M hM
