-- trureturing-ref: 837f9c718ae0607cf45876459311ba4677717d22
import Target
import D5.S3.Combinatorics.ArcherCyclicTetranacci

open D5.S3.Combinatorics

private theorem archerContainsPattern_eq (pattern word : List ℕ) :
    archerContainsPattern pattern word ↔ ArrowWilfDefs.Contains pattern [] pattern.length word := by
  simp [archerContainsPattern, ArrowWilfDefs.Contains]

private theorem archerCyclicAvoiders_eq (n : ℕ) :
    archerCyclicAvoiders n = ArcherCyclicDefs.cyclicAvoiders n [4, 1, 2, 3] [1, 3, 2, 4] := by
  ext p
  have hCycle : archerCycleWord p = ArcherCyclicDefs.orbitWord p := rfl
  simp only [archerCyclicAvoiders, ArcherCyclicDefs.cyclicAvoiders, Set.mem_ofPred_eq,
    ArcherCyclicDefs.IsCyclic, hCycle, archerContainsPattern_eq]

private theorem archerTetranacci_eq (k : ℕ) :
    archerTetranacci k = ArcherCyclicDefs.tetranacci k := by
  induction k using archerTetranacci.induct with
  | case1 => rfl
  | case2 => rfl
  | case3 => rfl
  | case4 => rfl
  | case5 k ihLast ihThird ihSecond ihFirst =>
    simp only [archerTetranacci, ArcherCyclicDefs.tetranacci, ihLast, ihThird, ihSecond, ihFirst]

private theorem archerPaperIndex_eq (n : ℕ) :
    archerTetranacciAtPaperIndex ((n : ℤ) - 2) = ArcherCyclicDefs.tetranacci (n + 2) := by
  unfold archerTetranacciAtPaperIndex
  rw [archerTetranacci_eq, show (((n : ℤ) - 2) + 4).toNat = n + 2 by omega]

private theorem archerTarget_iff :
    wishpool_target_prop ↔ ArcherCyclicDefs.tetranacciClaim := by
  unfold wishpool_target_prop ArcherCyclicDefs.tetranacciClaim
  simp only [archerCyclicAvoiders_eq, archerPaperIndex_eq]

theorem wishpool_solution : wishpool_target_prop :=
  archerTarget_iff.mpr ArcherCyclicTetranacci.result
