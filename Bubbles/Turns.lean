import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Factorial.Basic

/-! EE-182 · About turn. -/

noncomputable section
namespace Bubbles.Turns

abbrev Plan := List ℕ

def trade (a : List ℕ) (j : ℕ) :=
  (a.set j (a[j+1]?.getD 0)).set (j+1) (a[j]?.getD 0)

def network (n : ℕ) (w : Plan) : Prop :=
  (∀ j ∈ w, j+1 < n) ∧ 2*w.length = n*(n-1) ∧
    w.foldl trade (List.range n) = (List.range n).reverse

def turns : List ℕ → Plan → ℕ
  | _, [] => 0
  | d, j :: tail =>
    let left := if d[j]? = some 1 then 1 else 0
    let right := if d[j+1]? = some 2 then 1 else 0
    left + right + turns ((d.set j 1).set (j+1) 2) tail

def tally (n : ℕ) (w : Plan) := turns (List.replicate n 0) w

def fewMaxima : Prop :=
  ∀ n : ℕ, 3 ≤ n → ∀ s : List Plan, s.Nodup →
    (∀ w ∈ s, network n w ∧ 2*tally n w = (n-1)*(n-2)) → s.length ≤ n.factorial

-- Supporting lemmas
def spiral : Plan := [0,1,2,3,2,1,0,1,2,1]

theorem legal : network 5 spiral := by unfold network; decide +kernel

theorem full : tally 5 spiral = 6 := by decide +kernel

theorem other : network 5 [0,2,1,3,0,2,1,3,0,2] ∧ tally 5 [0,2,1,3,0,2,1,3,0,2] = 3 := by
  unfold network; decide +kernel

theorem budget (n m : ℕ) (h : 2*m = n*(n-1)) (hn : 2 ≤ n) :
    2*(m-(n-1)) = (n-1)*(n-2) := by
  obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le hn
  have hm : 2*m = k*k + 3*k + 2 := by
    rw [h,show 2+k-1=k+1 by omega]; ring
  rw [show 2+k-1=k+1 by omega,show 2+k-2=k by omega]
  nlinarith [Nat.sub_add_cancel (show k+1 ≤ m by nlinarith)]

end Bubbles.Turns
end
