import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-382 · Three humps and beyond. -/

noncomputable section
namespace Linkages.Peaks

abbrev Bars := List ℕ
-- M is the distinguished maximum. The list contains all remaining lengths.
def allowed (M : ℕ) (v : Bars) : Prop :=
  0 < M ∧ (∀ x ∈ v, 0 < x ∧ x ≤ M) ∧ M < v.sum ∧ (M+v.sum)%2 = 1
-- Multiplicities record choices of labeled bars.
def table : Bars → List (ℕ × ℕ)
  | [] => [(0,0)]
  | x::v =>
    let tailTable := table v
    tailTable ++ tailTable.map (fun p => (p.1+1,p.2+x))
def profile (M : ℕ) (v : Bars) : List ℕ :=
  (List.range (v.length-1)).map fun j =>
    ((table v).filter fun p => p.1 == j && 2*(p.2+M) < M+v.sum).length
def betti (M : ℕ) (v : Bars) :=
  let a := profile M v
  List.zipWith (·+·) a a.reverse

def peaks (b : List ℕ) :=
  ((List.range (b.length-2)).map (·+1)).filter fun i =>
    b.getD (i-1) 0 < b.getD i 0 && b.getD (i+1) 0 < b.getD i 0
def manyPeaks : Prop :=
  ∀ k : ℕ, ∃ M v, allowed M v ∧ 5 ≤ v.length+1 ∧ k ≤ (peaks (betti M v)).length

-- Supporting lemmas
def bars := [2,2,2,2,5,5,6,15]
theorem perimeter : 26 + bars.sum = 65 := by decide +kernel
set_option maxHeartbeats 2200000 in
theorem shortCounts : profile 26 bars = [1,7,6,4,0,0,0] := by decide +kernel
theorem ranks : betti 26 bars = [1,7,6,8,6,7,1] := by
  unfold betti
  rw [shortCounts]
  decide +kernel
theorem localMaxima : peaks (betti 26 bars) = [1,3,5] := by rw [ranks]; decide +kernel

end Linkages.Peaks
end
