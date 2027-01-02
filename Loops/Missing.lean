import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-504 · Four missing marks on a loop. -/

noncomputable section
namespace Loops.Missing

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

def weight (a b c : ℕ) := (b+c-a)*(a+c-b)*(a+b-c)

def put (x : ℕ) : List ℕ → List ℕ
  | [] => [x]
  | y::ys => if x ≤ y then x::y::ys else y::put x ys
def deck (m : ℕ) (s : Marks) := (results m weight s).foldr put []
def congruent (m : ℕ) (s t : Marks) :=
  (List.range m).any fun k =>
    (s.all fun i => t.contains ((i+k)%m)) ||
    (s.all fun i => t.contains ((m+k-i)%m))
def recover : Prop :=
  ∀ m : ℕ, 9 ≤ m → m%2 = 1 → ∀ s t, marked m (m-4) s →
    marked m (m-4) t → deck m s = deck m t → congruent m s t = true

-- Supporting lemmas
def left : Marks := [0,1,2,3,6,7]
def right : Marks := [0,1,2,4,6,7]
theorem six : marked 11 6 left ∧ marked 11 6 right := by decide +kernel
theorem readings : deck 11 left = List.replicate 12 0 ++ [9,9,9,21,21,21,25,45] := by
  decide +kernel
theorem tie : deck 11 left = deck 11 right := by decide +kernel
theorem distinct : congruent 11 left right = false := by decide +kernel
theorem antipodes : deck 8 [0,1,2,3,4,5] = deck 8 [0,1,2,4,5,6] := by decide +kernel

end Loops.Missing
end
