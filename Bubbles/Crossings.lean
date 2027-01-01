import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-184 · When old neighbors meet. -/

noncomputable section
namespace Bubbles.Crossings

abbrev Plan := List ℕ

def trade (a : List ℕ) (j : ℕ) :=
  (a.set j (a[j+1]?.getD 0)).set (j+1) (a[j]?.getD 0)

def network (n : ℕ) (w : Plan) : Prop :=
  (∀ j ∈ w, j+1 < n) ∧ 2*w.length = n*(n-1) ∧
    w.foldl trade (List.range n) = (List.range n).reverse

def marks : List ℕ → Plan → List Bool
  | _, [] => []
  | a, j :: tail =>
    (a[j+1]?.getD 0 == a[j]?.getD 0 + 1) :: marks (trade a j) tail

def regular (m : ℕ) (w : Plan) : Prop :=
  marks (List.range (2*m+1)) w = (List.range w.length).map (fun t => t % (m+1) == 0)

def steady : Prop :=
  ∀ m : ℕ, 1 ≤ m → ∃ w, network (2*m+1) w ∧ regular m w

-- Supporting lemmas
def seven : Plan := [5,4,3,2,5,4,3,1,5,4,2,3,5,4,0,1,5,2,3,4,5]

theorem examplePlan : network 7 seven ∧ regular 3 seven := by
  unfold network regular; decide +kernel

theorem five : network 5 [3,2,1,3,2,0,3,1,2,3] ∧ regular 2 [3,2,1,3,2,0,3,1,2,3] := by
  unfold network regular; decide +kernel

theorem span (m : ℕ) (h : 1 ≤ m) :
    2*((2*m-1)*(m+1)+1) = (2*m+1)*(2*m) := by
  obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le h
  rw [show 2*(1+k)-1=2*k+1 by omega]
  ring

end Bubbles.Crossings
end
