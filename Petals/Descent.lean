import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-326 · Choosing the crossing to change. -/

noncomputable section
namespace Petals.Descent

abbrev Heights := List ℕ
-- Four visits in traversal order, including pairs of crossings sharing a strand.
def keep (i j k l : ℕ) : Bool := decide (
  (i < j ∧ j < k ∧ k < l) ∨
  (i = j ∧ j < k ∧ k < l ∧ i%2 = k%2 ∧ k%2 ≠ l%2) ∨
  (i < j ∧ j = k ∧ k < l ∧ i%2 = j%2 ∧ j%2 = l%2) ∨
  (i < j ∧ j < k ∧ k = l ∧ i%2 ≠ j%2 ∧ j%2 = k%2))

def term (v : Heights) (i j k l : ℕ) : ℤ :=
  if keep i j k l && v.getD i 0 < v.getD k 0 && v.getD l 0 < v.getD j 0 then
    if (i+j+k+l)%2 = 0 then -1 else 1
  else 0
def upto (n : ℕ) (f : ℕ → ℤ) := ((List.range n).map f).sum
def casson (v : Heights) := upto v.length fun l =>
  upto (l+1) fun k => upto (k+1) fun j => upto (j+1) fun i => term v i j k l
def exchange (v : Heights) (j : ℕ) :=
  v.map fun x => if x = j then j+1 else if x = j+1 then j else x
def loss (v : Heights) (j : ℕ) := casson v - casson (exchange v j)

def gentleChoice : Prop :=
  ∀ n : ℕ, 2 ≤ n → ∀ v : Heights, v.Perm (List.range (2*n+1)) →
    ∃ j < 2*n, loss v j ≤ (n : ℤ)-1

-- Supporting lemmas
def star := [0,3,6,2,5,1,4]
theorem swapZero : exchange star 0 = [1,3,6,2,5,0,4] := by decide +kernel
theorem initial : casson star = 5 := by decide +kernel
set_option maxHeartbeats 1800000 in
theorem allSix : (List.range 6).map (loss star) = [2,2,2,2,2,2] := by decide +kernel
theorem costly : loss [0,5,8,4,1,6,2,7,3] 0 = 4 := by decide +kernel

end Petals.Descent
end
