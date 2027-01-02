import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.NormNum

/-! EE-533 · Does one valley see the most? -/

noncomputable section
namespace Skyline.Valley

def y (v : List ℕ) (i : ℕ) := v[i]?.getD 0

def clear (v : List ℕ) (i j : ℕ) :=
  (List.range v.length).all fun k => decide (i < k ∧ k < j →
    (j-i)*y v k < (j-k)*y v i+(k-i)*y v j)

def score (v : List ℕ) :=
  ((List.range v.length).map fun i => ((List.range v.length).filter fun j =>
    decide (i < j) && clear v i j).length).sum

def valley (v : List ℕ) : Prop :=
  ∃ h : ℕ, h < v.length ∧ (∀ i, i < h → y v (i+1) < y v i) ∧
    (∀ i, h ≤ i → i+1 < v.length → y v i < y v (i+1))

def oneValley : Prop :=
  ∀ n : ℕ, 2 ≤ n → ∃ v, v.Perm (List.range n) ∧ valley v ∧
    ∀ w, w.Perm (List.range n) → score w ≤ score v

-- Supporting lemmas
theorem next (v : List ℕ) (i : ℕ) : clear v i (i+1) = true := by
  simp only [clear, List.all_eq_true, decide_eq_true_eq]
  intro k _ h
  omega
theorem blocked : clear [1,2,3] 0 2 = false := by decide +kernel
theorem four : score [2,0,1,3] = 6 := by decide +kernel
theorem six : score [4,3,1,0,2,5] = 13 := by decide +kernel
set_option maxHeartbeats 1000000 in
theorem nine : score [7,5,3,2,1,0,4,6,8] = 29 := by decide +kernel

end Skyline.Valley
end
