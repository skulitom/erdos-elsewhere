import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-164 · Three judges and the same gifts. -/

noncomputable section
namespace Baskets.Judges

abbrev Row := List ℕ

def ranking (m : ℕ) (p : Row) : Prop :=
  p.length = 3*m ∧ p.Nodup ∧ ∀ g ∈ p, g < 3*m

def equalSize (m : ℕ) (a : Row) : Prop :=
  a.length = 3*m ∧ (∀ x ∈ a, x < 3) ∧ ∀ i ∈ List.range 3, a.count i = m

def owners (a p : Row) := p.map fun g => a[g]?.getD 3


def block (p : Row) (k : ℕ) := (p.drop (3*k)).take 3

def apart (m : ℕ) (p q : Row) : Prop :=
  ∀ i ∈ List.range m, ∀ j ∈ List.range m,
    ((block p i).filter (block q j).contains).length ≤ 1

def score (m : ℕ) (a p : Row) :=
  ((List.range m).filter (fun i => ((owners a (block p i)).eraseDups.length == 3))).length

def fiveSixths : Prop :=
  ∀ m : ℕ, ∀ p q r, ranking m p → ranking m q → ranking m r →
    apart m p q → apart m p r → apart m q r →
    ∃ a, equalSize m a ∧ 5*m ≤ 2*(score m a p + score m a q + score m a r)

-- Supporting lemmas
def p : Row := List.range 12
def q : Row := [0,3,6,1,4,9,2,7,10,5,8,11]
def r : Row := [0,4,7,1,3,11,2,8,9,5,6,10]
def a : Row := [0,2,1,2,1,0,1,0,2,0,2,1]

theorem orders : ranking 4 p ∧ ranking 4 q ∧ ranking 4 r := by
  unfold ranking; decide +kernel

theorem separated : apart 4 p q ∧ apart 4 p r ∧ apart 4 q r := by
  unfold apart; decide +kernel

theorem attained : equalSize 4 a ∧ score 4 a p = 4 ∧ score 4 a q = 4 ∧ score 4 a r = 2 := by
  unfold equalSize; decide +kernel

theorem sharp (k : ℕ) : 5*4 ≤ 2*k ↔ 10 ≤ k := by omega

end Baskets.Judges
end
