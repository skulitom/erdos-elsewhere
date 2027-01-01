import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-189 · Three rises in one packing curve. -/

noncomputable section
namespace Pockets.Capacity

def place (c x : ℕ) : List ℕ → List ℕ
  | [] => [x]
  | y :: ys => if y+x ≤ c then (y+x) :: ys else y :: place c x ys

def loads (c : ℕ) (w : List ℕ) := w.foldl (fun b x => place c x b) []

def used (c : ℕ) (w : List ℕ) := (loads c w).length

def rises (m : ℕ) (w : List ℕ) :=
  (List.range m).filter fun j => decide (used (m+j) w < used (m+j+1) w)

def comparable (m : ℕ) (w : List ℕ) : Prop :=
  0 < m ∧ m ∈ w ∧ ∀ x ∈ w, x ≤ m ∧ m ≤ 6*x

def manyRises : Prop :=
  ∃ C : ℕ, 0 < C ∧ ∀ N : ℕ, ∃ m w, comparable m w ∧ N ≤ w.length ∧
    w.length ≤ C*(rises m w).length

-- Supporting lemmas
def trial : List ℕ := [5,5,21,5,19,12,19,11,16,14,11,25,27,10,28,9,16,18,21]

theorem sizes : comparable 28 trial ∧ trial.length = 19 := by
  unfold comparable; decide +kernel

theorem early : used 30 trial = 11 ∧ used 31 trial = 12 := by decide +kernel

set_option maxHeartbeats 1800000 in
theorem allRises : rises 28 trial = [2,13,23] := by decide +kernel

theorem firstChange : loads 30 [5,5,21] = [10,21] ∧ loads 31 [5,5,21] = [31] := by
  decide +kernel

end Pockets.Capacity
end
