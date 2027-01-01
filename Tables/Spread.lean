import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-212 · Nine identical letters. -/

noncomputable section
namespace Tables.Spread

abbrev Board := List (List ℕ)
def op (a : Board) (i j : ℕ) := ((a[i]?.getD [])[j]?).getD 0

def valid (a : Board) : Prop :=
  0 < a.length ∧ (∀ row ∈ a, row.length = a.length) ∧ ∀ i ∈ List.range a.length,
    op a i 0 = i ∧
    (∀ j ∈ List.range a.length, op a i j < a.length ∧ op a i j = op a j i) ∧
    ((List.range a.length).map (op a i)).Nodup

def extend (a : Board) (rows : List (List ℕ)) :=
  let out := (rows.zip rows.reverse).flatMap fun q =>
    q.1.flatMap fun u => q.2.map fun v => op a u v
  rows ++ [out.eraseDups]

def powers (a : Board) (x : ℕ) : ℕ → List (List ℕ)
  | 0 => []
  | 1 => [[x]]
  | k+2 => extend a (powers a x (k+1))

def results (a : Board) (x k : ℕ) :=
  ((powers a x k).getLast?).getD []

def everything : Prop :=
  ∃ C N : ℕ, ∀ n ≥ N, n%2 = 1 → ∃ a, valid a ∧ a.length = n ∧
    ∃ k : ℕ, 0 < k ∧ 2^k ≤ n^C ∧
      ∀ x, 0 < x → x < n → ∀ y < n, y ∈ results a x k

-- Supporting lemmas
def sample : Board :=
  [[0,1,2,3,4,5,6],
   [1,2,3,0,5,6,4],
   [2,3,4,5,6,1,0],
   [3,0,5,6,2,4,1],
   [4,5,6,2,1,0,3],
   [5,6,1,4,0,3,2],
   [6,4,0,1,3,2,5]]

theorem square : valid sample := by unfold valid; decide +kernel

theorem sizes : ((powers sample 1 9).map List.length) = [1,1,1,2,2,2,4,6,7] := by
  decide +kernel

set_option maxHeartbeats 3000000 in
theorem reach : ∀ x ∈ [1,2,3,4,5,6], ∀ y ∈ List.range 7, y ∈ results sample x 9 := by
  decide +kernel

theorem short : ¬ (∀ y ∈ List.range 7, y ∈ results sample 1 8) := by decide +kernel

end Tables.Spread
end
