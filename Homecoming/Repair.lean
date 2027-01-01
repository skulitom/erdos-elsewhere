import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-197 · One edit, two trades. -/

noncomputable section
namespace Homecoming.Repair

abbrev Row := List ℕ

def ranking (m : ℕ) (p : Row) : Prop :=
  p.length = 3*m ∧ p.Nodup ∧ ∀ g ∈ p, g < 3*m

def equalSize (m : ℕ) (a : Row) : Prop :=
  a.length = 3*m ∧ (∀ x ∈ a, x < 3) ∧ ∀ i ∈ List.range 3, a.count i = m

def owners (a p : Row) := p.map fun g => a[g]?.getD 3

def accepts (a p : Row) (i : ℕ) : Prop :=
  ∀ k ∈ List.range (p.length+1), ∀ j ∈ List.range 3,
    ((owners a p).take k).count j ≤ ((owners a p).take k).count i + 1

def fair (m : ℕ) (p q r a : Row) : Prop :=
  equalSize m a ∧ accepts a p 0 ∧ accepts a q 1 ∧ accepts a r 2

def swap (w : Row) (i j : ℕ) :=
  (w.set i (w[j]?.getD 0)).set j (w[i]?.getD 0)

def repair : Prop :=
  ∀ m : ℕ, ∀ p q r, ranking m p → ranking m q → ranking m r →
    ∀ a, fair m p q r a → ∀ i : ℕ, i+1 < 3*m →
      ∃ x < 3*m, ∃ y < 3*m, ∃ z < 3*m, ∃ t < 3*m,
        fair m (swap p i (i+1)) q r (swap (swap a x y) z t)

-- Supporting lemmas
def p : Row := [4,7,2,8,0,5,1,6,3]
def q : Row := [4,8,6,1,3,5,0,7,2]
def r : Row := [7,4,5,8,3,1,2,0,6]
def a : Row := [0,0,0,1,1,1,2,2,2]

theorem orders : ranking 3 p ∧ ranking 3 q ∧ ranking 3 r := by
  unfold ranking; decide +kernel

theorem initial : fair 3 p q r a := by unfold fair equalSize accepts; decide +kernel

set_option maxHeartbeats 2200000 in
theorem oneFails : ∀ x ∈ List.range 9, ∀ y ∈ List.range 9,
    ¬ fair 3 (swap p 2 3) q r (swap a x y) := by
  unfold fair equalSize accepts; decide +kernel

theorem twoWork : fair 3 (swap p 2 3) q r (swap (swap a 0 3) 1 8) := by
  unfold fair equalSize accepts; decide +kernel

end Homecoming.Repair
end
