import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-327 · Missing coefficients. -/

noncomputable section
namespace Petals.Missing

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

def occurs (n : ℕ) (z : ℤ) : Prop :=
  ∃ v : Heights, v.Perm (List.range (2*n+1)) ∧ casson v = z

def noWideGap : Prop :=
  ∀ n : ℕ, 2 ≤ n → ∀ a b : ℤ, occurs n a → occurs n b → a < b →
    (∀ c : ℤ, a < c → c < b → ¬ occurs n c) → b-a ≤ (n : ℤ)-1

-- Supporting lemmas
theorem negative : occurs 3 (-1) :=
  ⟨[0,2,4,1,6,3,5], by decide +kernel, by decide +kernel⟩
theorem zero : occurs 3 0 :=
  ⟨[0,1,2,3,4,5,6], by decide +kernel, by decide +kernel⟩
theorem three : occurs 3 3 :=
  ⟨[0,2,5,1,4,6,3], by decide +kernel, by decide +kernel⟩
theorem five : occurs 3 5 :=
  ⟨[0,3,6,2,5,1,4], by decide +kernel, by decide +kernel⟩

end Petals.Missing
end
