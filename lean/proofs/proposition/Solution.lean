-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Combinatorics.Partitions.DelgadoSuerYesilPhiRefutation

open D5.S3.Combinatorics.Partitions.DelgadoSuerYesilPhiRefutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro surjective
  refine D5.S3.Combinatorics.Partitions.DelgadoSuerYesilPhiRefutation.result ?_
  intro T hT
  let target : DelgadoSuerYesilSymmetrization.NumericalSet :=
    ⟨T.gaps, T.proper, T.zero_not_gap⟩
  have hTarget : DelgadoSuerYesilSymmetrization.Symmetric target := hT
  obtain ⟨S, hS, hPhi⟩ := surjective target hTarget
  let source : NumericalSet := ⟨S.gaps, S.proper, S.zero_not_gap⟩
  exact ⟨source, hS, hPhi⟩
