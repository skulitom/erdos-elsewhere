import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Finset.Prod
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-! EE-544 · The spacing between two traps. -/

noncomputable section
namespace Torsion.Scale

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

def peak (n : ℕ) (m : ℝ) : Prop :=
  ∃ u, solution (box n) u ∧ (∃ p ∈ box n, u p = m) ∧ ∀ p ∈ box n, u p ≤ m

def sqDist (p q : Site) : ℝ :=
  ((p.1:ℝ)-q.1)^2+((p.2:ℝ)-q.2)^2

def logGap : Prop :=
  ∃ c : ℝ, ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n : ℕ, N ≤ n → 2 ≤ n →
    ∀ p q, optimal n p q → ∀ m, peak n m →
      |m / sqDist p q - Real.log n - Real.log (Real.log n)/2 - c| < ε

-- Supporting lemmas
theorem swap (p q : Site) : sqDist p q = sqDist q p := by unfold sqDist; ring
theorem positive (p q : Site) (h : p ≠ q) : 0 < sqDist p q := by
  unfold sqDist
  by_cases a : p.1 = q.1
  · have b : p.2 ≠ q.2 := fun e => h (Prod.ext a e)
    have u : (p.2:ℝ) ≠ q.2 := by exact_mod_cast b
    exact add_pos_of_nonneg_of_pos (sq_nonneg _) (sq_pos_of_ne_zero (sub_ne_zero.mpr u))
  · have u : (p.1:ℝ) ≠ q.1 := by exact_mod_cast a
    exact add_pos_of_pos_of_nonneg (sq_pos_of_ne_zero (sub_ne_zero.mpr u)) (sq_nonneg _)
theorem exampleGap : sqDist (5,6) (9,8) = 20 := by norm_num [sqDist]
theorem balance (m r L : ℝ) (h : m-r^2 = 4*r^2*L) (hr : 0 < r) :
    m/(2*r)^2 = L+1/4 := by
  apply (div_eq_iff (by nlinarith : (2*r)^2 ≠ 0)).mpr
  nlinarith

end Torsion.Scale
end
