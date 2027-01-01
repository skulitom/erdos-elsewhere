import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-161 · How many ways to share?. -/

noncomputable section
namespace Baskets.Count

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

def exponential : Prop :=
  ∀ m : ℕ, ∀ p q r, ranking m p → ranking m q → ranking m r →
    ∃ s : List Row, s.Nodup ∧ 5^m ≤ s.length ∧ ∀ a ∈ s, fair m p q r a

-- Supporting lemmas
def p : Row := [0,1,2,3,4,5]
def q : Row := [0,2,3,1,4,5]
def r : Row := [0,3,1,2,4,5]
def a : Row := [0,1,2,0,1,2]
def b : Row := [0,0,1,2,1,2]

theorem orders : ranking 2 p ∧ ranking 2 q ∧ ranking 2 r := by
  unfold ranking; decide +kernel

theorem loss : fair 2 p p p a ∧ ¬ fair 2 p q r a := by
  unfold fair equalSize accepts; decide +kernel

theorem gain : fair 2 p q r b ∧ ¬ fair 2 p p p b := by
  unfold fair equalSize accepts; decide +kernel

theorem blockEnd (m x y z : ℕ) (h₁ : x ≤ y+1) (h₂ : y ≤ x+1)
    (h₃ : y ≤ z+1) (h₄ : z ≤ y+1) (h₅ : x ≤ z+1) (h₆ : z ≤ x+1)
    (h : x+y+z = 3*m) : x = m ∧ y = m ∧ z = m := by omega

end Baskets.Count
end
