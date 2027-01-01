import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Real.Sqrt

/-! EE-290 · The cost of one odd direction. -/

noncomputable section
namespace Frames.Odd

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

def proposed (m : ℝ) := m/2 * Real.sqrt (4*m^2-1) + Real.sqrt (m*(2*m+1))

def oddArea : Prop :=
  ∀ m : ℕ, 1 ≤ m →
    (∀ v : List V, v.length = 2*m+1 → tight v → proposed m ≤ area v) ∧
    (∃ v : List V, v.length = 2*m+1 ∧ tight v ∧ area v = proposed m)

-- Supporting lemmas
def doubled (u : V) : V := (u.1^2-u.2^2,2*u.1*u.2)
theorem identity (u v : V) :
    dot (doubled u) (doubled v) + 2*det u v^2 = len2 u * len2 v := by
  unfold dot doubled len2 det
  ring

theorem row (u : V) (hu : len2 u = 1) (v : List V) (h : ∀ t ∈ v, len2 t = 1) :
    2*(v.map fun t => det u t ^ 2).sum +
      (u.1^2-u.2^2)*(v.map fun t => t.1^2-t.2^2).sum +
      4*u.1*u.2*(v.map fun t => t.1*t.2).sum = (v.length : ℝ) := by
  induction v with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have hi := identity u x
    rw [hu, hx] at hi
    simp only [dot, doubled] at hi
    specialize ih (fun t ht => h t (List.mem_cons_of_mem _ ht))
    simp only [List.map_cons, List.sum_cons, List.length_cons, Nat.cast_add, Nat.cast_one]
    linarith

theorem rowEnergy (u : V) (hu : len2 u = 1) (v : List V) (h : tight v) :
    2*(v.map fun t => det u t ^ 2).sum = (v.length : ℝ) := by
  have a := row u hu v h.1
  simpa [h.2.1, h.2.2] using a

theorem toArea (u v : V) (hu : len2 u = 1) (hv : len2 v = 1) :
    det u v ^ 2 ≤ |det u v| := by
  have a : det u v ^ 2 + dot u v ^ 2 = len2 u * len2 v := by
    unfold det dot len2
    ring
  rw [hu,hv] at a
  have b : |det u v| ≤ 1 := by
    apply abs_le.mpr
    constructor <;> nlinarith [sq_nonneg (dot u v)]
  nlinarith [sq_abs (det u v), abs_nonneg (det u v)]

end Frames.Odd
end
