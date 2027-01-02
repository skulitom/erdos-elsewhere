import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Tactic.NormNum

/-! EE-426 · Almost disjoint from the transpose. -/

noncomputable section
namespace Contents.Overlap

abbrev Shape := List ℕ
def charge : Shape → ℤ
  | [] => 0
  | a::t => (a:ℤ)*((a:ℤ)-1)/2 + charge t - (t.sum:ℤ)

def balanced (t : Shape) :=
  t.Pairwise (· ≥ ·) ∧ (∀ x ∈ t, 0 < x) ∧ charge t = 0
def overlap (t : Shape) :=
  ((List.range t.length).map fun i =>
    min (t[i]?.getD 0) ((t.filter fun x => i < x).length)).sum
def ratio (t : Shape) : ℝ := (overlap t : ℝ)^3 / (t.sum : ℝ)^2
def leastOverlap : Prop :=
  (∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ t, balanced t → N ≤ t.sum → 27 - ε < ratio t) ∧
  (∀ ε : ℝ, 0 < ε → ∀ N : ℕ, ∃ t, balanced t ∧ N ≤ t.sum ∧ ratio t < 27 + ε)

-- Supporting lemmas
def a : Shape := [6,3,2,2,2]
def b : Shape := [5,5,2,1,1,1]
theorem size : a.sum = 15 ∧ b.sum = 15 := by decide +kernel
theorem level : charge a = 0 ∧ charge b = 0 := by decide +kernel
theorem different : a ≠ b := by decide +kernel
theorem common : overlap a = 12 ∧ overlap b = 12 := by decide +kernel
theorem reflect : (List.range 6).map (fun i => (a.filter fun x => i < x).length) = b := by
  decide +kernel

end Contents.Overlap
end
