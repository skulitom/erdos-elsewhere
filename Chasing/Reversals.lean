import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-303 · How often can area change sign?. -/

noncomputable section
namespace Chasing.Reversals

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

def manyReversals : Prop :=
  ∃ C d : ℕ, 0 < C ∧ 0 < d ∧ ∀ k : ℕ, 0 < k →
    ∃ x y : Axis, 3 ≤ x.length ∧ x.length ≤ C*k^d ∧
      x.length = y.length ∧ signWord x ∧ signWord y ∧
      ∃ t : ℕ → ℕ, t k ≤ x.length^2 ∧
        ∀ i < k, t i < t (i+1) ∧ area (t i) x y * area (t (i+1)) x y < 0

-- Supporting lemmas
def xs : Axis := [1,-1,-1,1,-1,1,-1,1]
def ys : Axis := [-1,1,-1,1,-1,-1,1,-1]
theorem corners : signWord xs ∧ signWord ys := by
  simp [signWord, xs, ys]
theorem start : area 0 xs ys = 4 := by decide +kernel
theorem reverseOnce : area 2 xs ys = -4 := by decide +kernel
theorem reverseTwice : area 5 xs ys = 16 := by decide +kernel
theorem opposite : area 0 xs ys * area 2 xs ys < 0 ∧ area 2 xs ys * area 5 xs ys < 0 := by
  rw [start, reverseOnce, reverseTwice]
  decide

end Chasing.Reversals
end
