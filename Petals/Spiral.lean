import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Choose.Basic

/-! EE-325 · Two isolated spirals. -/

noncomputable section
namespace Petals.Spiral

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

def spiral (n d h : ℕ) := (List.range (2*n+1)).map fun i => (h+d*i)%(2*n+1)
def special (n : ℕ) (v : Heights) :=
  ∃ h : ℕ, v = spiral n n h ∨ v = spiral n (n+1) h

def isolated : Prop :=
  ∀ n : ℕ, 2 ≤ n → ∀ v : Heights, v.Perm (List.range (2*n+1)) →
    let top : ℤ := Nat.choose (n+2) 4
    (special n v → casson v = top) ∧
    (¬ special n v → casson v ≤ top - (n-1 : ℕ))

-- Supporting lemmas
theorem order : spiral 3 3 0 = [0,3,6,2,5,1,4] := by decide +kernel
theorem forward : casson (spiral 3 3 0) = 5 := by decide +kernel
theorem backward : casson (spiral 3 4 0) = 5 := by decide +kernel
theorem near : casson [0,2,5,1,4,6,3] = 3 := by decide +kernel

end Petals.Spiral
end
