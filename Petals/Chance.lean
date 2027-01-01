import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.List.Permutation

/-! EE-328 · A swap the invariant cannot hear. -/

noncomputable section
namespace Petals.Chance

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
def silent (v : Heights) := loss v 0 == 0
def probability (n : ℕ) : ℝ :=
  let xs := (List.range (2*n+1)).permutations'
  ((xs.filter silent).length : ℝ) / xs.length

def silentLimit : Prop :=
  ∃ L : ℝ, 0 < L ∧ ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n ≥ N,
    |n * probability n - L| < ε

-- Supporting lemmas
def rooted := (List.range 4).permutations'.map fun p => 0 :: p.map (· + 1)
theorem count : rooted.length = 24 := by decide +kernel
theorem changed : silent [0,3,1,4,2] = false := by decide +kernel
theorem unchanged : silent [0,1,2,3,4] = true := by decide +kernel
set_option maxHeartbeats 2400000 in
theorem sample : (rooted.filter silent).length = 20 := by decide +kernel

end Petals.Chance
end
