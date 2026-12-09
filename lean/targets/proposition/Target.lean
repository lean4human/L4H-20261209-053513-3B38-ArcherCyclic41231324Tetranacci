import Mathlib.Data.List.GetD
import Mathlib.Data.List.Rotate
import Mathlib.Data.Set.Card
import Mathlib.Logic.Function.Iterate

/-- A subsequence of `word` has the relative order specified by `pattern`. -/
def archerContainsPattern (pattern word : List ℕ) : Prop :=
  ∃ value : ℕ → ℕ,
    (∀ i, 1 ≤ i → i < pattern.length → value i < value (i + 1)) ∧
    (∀ i, 1 ≤ i → i ≤ pattern.length → value i ∈ word) ∧
    (pattern.map value).Sublist word

/-- The orbit of 1, written from its starting point, from the one-line list of images. -/
def archerCycleWord (p : List ℕ) : List ℕ :=
  (List.range p.length).map fun i => (fun x : ℕ => p.getD (x - 1) 0)^[i] 1

/-- Single cycles on `[1,n]` avoiding 4123 on the line and 1324 in every cycle rotation. -/
def archerCyclicAvoiders (n : ℕ) : Set (List ℕ) :=
  {p | p.Perm (List.range' 1 n) ∧
    (archerCycleWord p).Perm (List.range' 1 p.length) ∧
    ¬ archerContainsPattern [4, 1, 2, 3] p ∧
    ∀ r < n, ¬ archerContainsPattern [1, 3, 2, 4] ((archerCycleWord p).rotate r)}

/-- Tetranacci numbers at the OEIS A000078 indices. -/
def archerTetranacci : ℕ → ℕ
  | 0 => 0
  | 1 => 0
  | 2 => 0
  | 3 => 1
  | k + 4 =>
    archerTetranacci (k + 3) + archerTetranacci (k + 2) +
      archerTetranacci (k + 1) + archerTetranacci k

/-- The index used in the conjecture, shifted by four from A000078 on the range `k ≥ -1`. -/
def archerTetranacciAtPaperIndex (k : ℤ) : ℕ :=
  archerTetranacci (k + 4).toNat

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n →
    (archerCyclicAvoiders n).ncard = archerTetranacciAtPaperIndex ((n : ℤ) - 2)
