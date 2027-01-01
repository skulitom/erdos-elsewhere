import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Real.Sqrt
import Mathlib.Tactic.NormNum

/-! EE-291 · Two smaller frames. -/

noncomputable section
namespace Frames.Halves

abbrev V := ℝ × ℝ
def len2 (u : V) := u.1^2+u.2^2
def det (u v : V) := u.1*v.2-u.2*v.1
def dot (u v : V) := u.1*v.1+u.2*v.2

def tight (v : List V) : Prop :=
  (∀ u ∈ v, len2 u = 1) ∧
  (v.map fun u => u.1^2-u.2^2).sum = 0 ∧
  (v.map fun u => u.1*u.2).sum = 0

def area : List V → ℝ
  | [] => 0
  | u::v => (v.map fun w => |det u w|).sum + area v

def adequate (m : ℕ) (v u : List V) : Prop :=
  u.length = m ∧ ((m : ℝ)+1-Real.sqrt 2)*area v ≤ 4*(m : ℝ)*area u

def quarterArea : Prop :=
  ∀ m : ℕ, 2 ≤ m → ∀ v : List V, v.length = 2*m → tight v →
    ∃ a b, (a ++ b).Perm v ∧ adequate m v a ∧ adequate m v b

-- Supporting lemmas
def crossArea (a b : List V) :=
  (a.map fun u => (b.map fun w => |det u w|).sum).sum

theorem split (a b : List V) :
    area (a ++ b) = area a + area b + crossArea a b := by
  unfold crossArea
  induction a with
  | nil => simp [area]
  | cons x xs ih =>
    simp only [List.cons_append, area, List.map_append, List.map_cons, List.sum_append,
      List.sum_cons, ih]
    ring

def a : List V := [(1,0),(1,0),(0,1)]
def b : List V := [(1,0),(0,1),(0,1)]
theorem both : area a = 2 ∧ area b = 2 := by norm_num [a, b, area, det]
theorem original : area (a ++ b) = 9 := by
  rw [split, both.1, both.2]
  norm_num [a,b,crossArea,det]
theorem rowRange (s m x y : ℝ) (hx : m ≤ x) (hy : y ≤ s*m) :
    y-x ≤ (s-1)*m := by
  linarith

end Frames.Halves
end
