import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-301 · How much area per vertex?. -/

noncomputable section
namespace Chasing.Efficiency

abbrev Axis := List ℤ
def signWord (x : Axis) : Prop := ∀ a ∈ x, a = 1 ∨ a = -1
def left : Axis → Axis
  | [] => []
  | a::x => x ++ [a]
def right (x : Axis) := (left x.reverse).reverse
def diff (x : Axis) := List.zipWith (· - ·) (right x) (left x)
def heat (x : Axis) :=
  List.zipWith (fun a b => 2*a+b) x (List.zipWith (· + ·) (right x) (left x))
def evolve : ℕ → Axis → Axis
  | 0, x => x
  | t+1, x => evolve t (heat x)
def dot (x y : Axis) := (List.zipWith (· * ·) x y).sum
-- Signed doubled area multiplied by 4^t.
def area (t : ℕ) (x y : Axis) := dot (evolve t (diff x)) y
def h (m : ℕ) : Axis := List.replicate (2*m) 1 ++ List.replicate (2*m) (-1)
def v (m : ℕ) : Axis :=
  List.replicate m (-1) ++ List.replicate (2*m) 1 ++ List.replicate m (-1)
def lap (m t : ℕ) := area t (h m) (v m)

def uniformLap : Prop :=
  ∀ t : ℕ, ∃ m : ℕ, 0 < m ∧ ∀ x y : Axis, 3 ≤ x.length →
    x.length = y.length → signWord x → signWord y →
    area t x y * (4*m : ℤ) ≤ lap m t * x.length

-- Supporting lemmas
theorem bound (d y : Axis) (hy : signWord y) :
    dot d y ≤ (d.map (fun a => |a|)).sum := by
  induction d generalizing y with
  | nil => simp [dot]
  | cons a ds ih =>
    cases y with
    | nil =>
      simpa [dot] using add_nonneg (abs_nonneg a) (show 0 ≤ (ds.map (fun z => |z|)).sum by
        simpa [dot] using ih [] (by simp [signWord]))
    | cons b bs =>
      have h : a*b ≤ |a| := by
        rcases hy b (by simp) with hb | hb
        · simpa [hb] using le_abs_self a
        · simpa [hb] using neg_le_abs a
      simpa [dot] using add_le_add h (ih bs (fun z hz => hy _ (List.mem_cons_of_mem _ hz)))

theorem attain (d : Axis) :
    dot d (d.map fun z => if 0 ≤ z then 1 else -1) = (d.map fun a => |a|).sum := by
  induction d with
  | nil => rfl
  | cons a ds ih =>
    simp only [dot, List.map_cons, List.zipWith_cons_cons, List.sum_cons] at *
    by_cases h : 0 ≤ a
    · simp [h, ih, abs_of_nonneg h]
    · simp [h, ih, abs_of_neg (lt_of_not_ge h)]

theorem tie : 2 * lap 1 1 = lap 2 1 := by decide +kernel
theorem doubled : lap 1 2 = 32 ∧ lap 2 2 = 112 := by decide +kernel

end Chasing.Efficiency
end
