import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Exp

/-! EE-304 · One turn facing the other way. -/

noncomputable section
namespace Chasing.Corners

abbrev Axis := List ℤ
def choices : ℕ → List Axis
  | 0 => [[]]
  | n+1 => (choices n).flatMap fun x => [1::x,(-1)::x]
def left : Axis → Axis
  | [] => []
  | a::x => x ++ [a]
def run : ℕ → Axis → Axis
  | 0, x => x
  | t+1, x => run t (List.zipWith (· + ·) x (left x))
def edge (x : Axis) := List.zipWith (· - ·) (left x) x
def turns (t : ℕ) (x y : Axis) :=
  let a := edge (run t x)
  let b := edge (run t y)
  List.zipWith (· - ·) (List.zipWith (· * ·) a (left b)) (List.zipWith (· * ·) b (left a))
def mixed (s : Axis) := s.any (· < 0) && s.any (0 < ·)
def prob (n q : ℕ) : ℝ :=
  let c := choices n
  let k := (c.map fun x => (c.filter fun y => mixed (turns (q*n^2/8) x y)).length).sum
  (k : ℝ) / 4^n

def turnTail : Prop :=
  ∃ L : ℝ, 0 < L ∧ ∀ ε : ℝ, 0 < ε → ∃ Q : ℕ, ∀ q ≥ Q,
    ∃ N : ℕ, ∀ n ≥ N, |Real.exp (3*Real.pi^2*q/16) * prob n q - L| < ε

-- Supporting lemmas
def xs : Axis := [1,-1,-1,1,-1,1,-1,1]
def ys : Axis := [-1,1,-1,1,-1,-1,1,-1]
theorem edgeCount (x : Axis) : (edge x).length = x.length := by
  cases x <;> simp [edge, left]
theorem earlier : mixed (turns 4 xs ys) = false := by decide +kernel
theorem sample : turns 5 xs ys = [-12,12,-12,-12,-12,-20,-12,-12] := by decide +kernel
theorem later : mixed (turns 5 xs ys) = true := by
  rw [sample]
  decide

end Chasing.Corners
end
