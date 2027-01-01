import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-181 · A card left waiting. -/

noncomputable section
namespace Bubbles.Idle

abbrev Plan := List ℕ

def trade (a : List ℕ) (j : ℕ) :=
  (a.set j (a[j+1]?.getD 0)).set (j+1) (a[j]?.getD 0)

def network (n : ℕ) (w : Plan) : Prop :=
  (∀ j ∈ w, j+1 < n) ∧ 2*w.length = n*(n-1) ∧
    w.foldl trade (List.range n) = (List.range n).reverse

def busy (n b : ℕ) (w : Plan) : Prop :=
  ∀ i ∈ List.range (w.length-b), ∀ x ∈ List.range n,
    ∃ j ∈ (w.drop i).take (b+1), x = j ∨ x = j+1

def shortWaits : Prop :=
  ∃ N : ℕ, ∀ n ≥ N, ∃ w, network n w ∧ busy n (2*n/3) w

-- Supporting lemmas
def trial : Plan := [1,2,4,3,0,6,1,2,5,4,0,6,1,3,2,5,0,6,1,4,3,5,0,6,2,1,4,3]

theorem reversal : network 8 trial := by unfold network; decide +kernel

theorem sixMoves : busy 8 5 trial := by unfold busy; decide +kernel

theorem fiveNotEnough : ¬busy 8 4 trial := by unfold busy; decide +kernel

theorem window (a b : ℕ) (w : Plan) (h : a ≤ b) (i : ℕ) (hi : i+b < w.length) :
    i ∈ List.range (w.length-a) := List.mem_range.mpr (by omega)

end Bubbles.Idle
end
