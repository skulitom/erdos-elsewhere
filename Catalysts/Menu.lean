import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-330 · How many ratios cover every comparison?. -/

noncomputable section
namespace Catalysts.Menu

structure Case where
  a : ℕ
  b : ℕ
  c : ℕ
  d : ℕ

def legal (n : ℕ) (u : Case) : Prop :=
  0 < u.d ∧ u.d+2 ≤ u.b ∧ u.b+2 ≤ u.a ∧ u.a ≤ 2*u.b ∧
  u.a+4 ≤ u.c ∧ u.c ≤ n ∧ u.a^2 ≤ u.b*u.c ∧ u.a*u.d ≤ u.b^2

def fits (u : Case) (p q : ℕ) : Prop :=
  0 < q ∧ u.a*q ≤ u.b*p ∧ u.a*p ≤ u.c*q ∧ u.d*p ≤ u.b*q ∧ p ≤ 2*q

def covers (n : ℕ) (s : List (ℕ × ℕ)) :=
  ∀ u : Case, legal n u → ∃ p ∈ s, fits u p.1 p.2

def menuScale : Prop :=
  ∃ C N : ℕ, 0 < C ∧ ∀ n ≥ N,
    (∃ s, covers n s ∧ s.length^2 ≤ C*n^3) ∧
    (∀ s, covers n s → n^3 ≤ C*s.length^2)

-- Supporting lemmas
def a : Case := ⟨9,7,13,5⟩
def b : Case := ⟨8,5,13,3⟩
def c : Case := ⟨7,4,13,2⟩
def d : Case := ⟨6,3,12,1⟩
theorem budget : legal 13 a ∧ legal 13 b ∧ legal 13 c ∧ legal 13 d := by
  unfold legal a b c d
  decide
theorem firstGap (p q : ℕ) (h : fits a p q) : ¬ fits b p q := by
  simp only [fits, a, b] at *
  omega
theorem secondGap (p q : ℕ) (h : fits b p q) : ¬ fits c p q := by
  simp only [fits, b, c] at *
  omega
theorem lastGap (p q : ℕ) (h : fits c p q) : ¬ fits d p q := by
  simp only [fits, c, d] at *
  omega

end Catalysts.Menu
end
