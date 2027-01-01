import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-294 · How many moves can disappear?. -/

noncomputable section
namespace Equilibria.Cyclic

abbrev Game := ℕ → ℕ → ℤ
def game (n : ℕ) (a : Game) : Prop :=
  (∀ i < n, a i i = 0) ∧
    ∀ i < n, ∀ j < n, i ≠ j → a i j = -(a j i) ∧ (a i j = 1 ∨ a i j = -1)
def flip (a : Game) (i j : ℕ) : Game := fun r s =>
  if (r = i ∧ s = j) ∨ (r = j ∧ s = i) then -(a r s) else a r s
def secure (n : ℕ) (a : Game) (p : ℕ → ℝ) : Prop :=
  (∀ i < n, 0 ≤ p i) ∧ ((List.range n).map p).sum = 1 ∧
  ∀ i < n, ((List.range n).map fun j => (a i j : ℝ)*p j).sum ≤ 0

def active (n : ℕ) (p : ℕ → ℝ) :=
  ((List.range n).filter fun i => decide (0 < p i)).length

def cyclicLoss : Prop :=
  ∀ n : ℕ, 5 ≤ n → n % 2 = 1 →
    ∀ a, game n a → (∀ i < n, ∀ j < n, a i j = a 0 ((j+n-i)%n)) →
      ∀ u < n, ∀ v < n, u ≠ v →
        ∀ p, secure n (flip a u v) p → 2*n-1 ≤ 3*active n p

-- Supporting lemmas
def eleven : Game := fun i j =>
  if i = j then 0 else if (j+11-i)%11 ∈ [1,2,3,4,6] then 1 else -1

def w : List ℤ := [0,1,3,1,0,0,3,1,0,1,1]
def payoffs (i : ℕ) :=
  ((List.range 11).map fun j => flip eleven 0 2 i j * w[j]?.getD 0).sum

theorem mass : w.sum = 11 := by decide +kernel
theorem used : ((List.range 11).filter fun i => 0 < w[i]?.getD 0) = [1,2,3,6,7,9,10] := by
  decide +kernel
set_option maxHeartbeats 2000000 in
theorem certificate : (List.range 11).map payoffs = [-1,0,0,0,-1,-1,0,0,-3,0,0] := by
  decide +kernel
theorem threshold : 2*11-1 = 3*(w.filter fun x => 0 < x).length := by decide +kernel

end Equilibria.Cyclic
end
