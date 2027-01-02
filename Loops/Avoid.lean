import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-503 · One grid with an extra escape. -/

noncomputable section
namespace Loops.Avoid

abbrev Marks := List ℕ
abbrev marked (m n : ℕ) (s : Marks) : Prop :=
  s.length = n ∧ s.Pairwise (· < ·) ∧ ∀ i ∈ s, i < m

def everyPair (f : ℕ → ℕ → ℕ) : Marks → List ℕ
  | [] => []
  | j::js => js.map (f j) ++ everyPair f js

-- For i < j < k the third piece crosses the seam at 0.
def results (m : ℕ) (f : ℕ → ℕ → ℕ → ℕ) : Marks → List ℕ
  | [] => []
  | i::xs => everyPair (fun j k => f (j-i) (k-j) (m+i-k)) xs ++ results m f xs

def sharp (a b c : ℕ) :=
  if 2*(max a (max b c))^2 < a^2+b^2+c^2 then 1 else 0
def count (m : ℕ) (s : Marks) := (results m sharp s).sum

def capacity (m : ℕ) := if m = 12 then 8 else m/2+1
def possible (m n : ℕ) := ∃ s, marked m n s ∧ count m s = 0
def canHide : Prop :=
  ∀ m : ℕ, 5 ≤ m → possible m (capacity m) ∧
    ∀ n : ℕ, possible m n → n ≤ capacity m

-- Supporting lemmas
def set12 : Marks := [0,1,3,4,6,7,9,10]
theorem isosceles (j : ℕ) (hj : 1 ≤ j) : sharp 1 j j = 1 := by
  unfold sharp
  rw [max_self, max_eq_right hj, if_pos]
  nlinarith
theorem right : sharp 3 4 5 = 0 := by decide +kernel
set_option maxHeartbeats 3000000 in
theorem safe : possible 12 8 := by
  exact ⟨set12, by decide +kernel, by decide +kernel⟩
theorem caught : count 12 [0,2,7] = 1 := by decide +kernel
set_option maxHeartbeats 3000000 in
theorem ninth : 0 < count 12 [0,1,2,3,4,6,7,9,10] := by decide +kernel

end Loops.Avoid
end
