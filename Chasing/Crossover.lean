import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-302 · The last rival to a single lap. -/

noncomputable section
namespace Chasing.Crossover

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

def lastRival : Prop :=
  ∀ m t : ℕ, 0 < m → 2 * lap m t ≤ lap (2*m) t →
    ∀ x y : Axis, x.length = 8*m → y.length = 8*m →
      signWord x → signWord y → area t x y ≤ lap (2*m) t

-- Supporting lemmas
theorem countX (m : ℕ) : (h m).length = 4*m := by
  simp only [h, List.length_append, List.length_replicate]
  omega
theorem countY (m : ℕ) : (v m).length = 4*m := by
  simp only [v, List.length_append, List.length_replicate]
  omega
set_option maxHeartbeats 1600000 in
theorem before : lap 4 5 = 8000 ∧ 2 * lap 2 5 = 8960 := by decide +kernel
set_option maxHeartbeats 1600000 in
theorem afterSix : lap 4 6 = 31296 ∧ 2 * lap 2 6 = 30592 := by decide +kernel

end Chasing.Crossover
end
