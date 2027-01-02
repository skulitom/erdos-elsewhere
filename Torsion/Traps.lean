import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Finset.Prod
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.NormNum

/-! EE-543 · Are the best traps opposite? -/

noncomputable section
namespace Torsion.Traps

abbrev Site := ℤ × ℤ

def side (n : ℕ) := (Finset.range n).image (fun i : ℕ => (i : ℤ))
def box (n : ℕ) := (side n) ×ˢ (side n)

def val (S : Finset Site) (u : Site → ℝ) (p : Site) :=
  if p ∈ S then u p else 0

def solution (S : Finset Site) (u : Site → ℝ) : Prop :=
  ∀ p ∈ S, 4*u p = 4 + val S u (p.1-1,p.2) + val S u (p.1+1,p.2)
      + val S u (p.1,p.2-1) + val S u (p.1,p.2+1)

def total (S : Finset Site) (t : ℝ) : Prop :=
  ∃ u, solution S u ∧ t = ∑ p ∈ S, u p

def cut (n : ℕ) (p q : Site) := ((box n).erase p).erase q

def optimal (n : ℕ) (p q : Site) : Prop :=
  p ∈ box n ∧ q ∈ box n ∧ p ≠ q ∧
    ∃ t, total (cut n p q) t ∧ ∀ r ∈ box n, ∀ s ∈ box n, r ≠ s →
      ∀ z, total (cut n r s) z → t ≤ z

def opposite (n : ℕ) (p q : Site) : Prop :=
  p.1 + q.1 = (n:ℤ)-1 ∧ p.2 + q.2 = (n:ℤ)-1

def centralPair : Prop :=
  ∀ n : ℕ, 14 ≤ n → ∀ p q, optimal n p q → opposite n p q

-- Supporting lemmas
theorem order (n : ℕ) (p q : Site) : cut n p q = cut n q p := by
  unfold cut
  exact Finset.erase_right_comm
theorem exception : ¬ opposite 13 (4,5) (7,7) := by norm_num [opposite]
theorem offAxis : opposite 15 (5,6) (9,8) := by norm_num [opposite]
theorem bothOdd (k : ℕ) (p q : Site) (h : opposite (2*k) p q) :
    p.1 ≠ q.1 ∧ p.2 ≠ q.2 := by
  unfold opposite at h
  constructor <;> omega
theorem green (a b c x y r s : ℝ) (h : a*r+c*s = x) (g : c*r+b*s = y) :
    (a*b-c^2)*(x*r+y*s) = b*x^2+a*y^2-2*c*x*y := by
  rw [← h, ← g]
  ring

end Torsion.Traps
end
