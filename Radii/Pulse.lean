import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.NormNum

/-! EE-335 · A nonlinear point source. -/

noncomputable section
namespace Radii.Pulse

abbrev Board := ℕ → ℕ → ℝ
def interior (n i j : ℕ) := 0 < i ∧ i < 2*n ∧ 0 < j ∧ j < 2*n
def localRule (x a b c d : ℝ) :=
  x^2*(a+b+c+d) = a*b*(c+d)+c*d*(a+b)
def solution (n : ℕ) (g r : Board) :=
  (∀ i ≤ 2*n, ∀ j ≤ 2*n, 0 < r i j ∧ (¬ interior n i j → r i j = g i j)) ∧
    ∀ i j, interior n i j → localRule (r i j) (r (i-1) j) (r (i+1) j)
      (r i (j-1)) (r i (j+1))

def marked (n : ℕ) (T : ℝ) : Board := fun i j => if i = 0 ∧ j = n then T else 1
def harmonic (n : ℕ) (h : Board) :=
  ∀ i ≤ 2*n, ∀ j ≤ 2*n,
    (interior n i j → 4*h i j = h (i-1) j + h (i+1) j + h i (j-1) + h i (j+1)) ∧
    (¬ interior n i j → h i j = if i = 0 ∧ j = n then 1 else 0)
def middle (n i : ℕ) := n ≤ 2*i ∧ 2*i ≤ 3*n

def bulkPulse : Prop :=
  ∃ L : ℝ, 2.49 < L ∧ L < 2.50 ∧ ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n ≥ N,
    ∃ M : ℝ, 1 ≤ M ∧ ∀ T ≥ M, ∀ r h, solution n (marked n T) r → harmonic n h →
      ∀ i j, middle n i → middle n j → |Real.log (r i j)/h i j - L| < ε

-- Supporting lemmas
def residual (x a b c d : ℝ) := x^2*(a+b+c+d) - a*b*(c+d) - c*d*(a+b)
theorem firstOrder (u a b c d t : ℝ) :
    residual (1+t*u) (1+t*a) (1+t*b) (1+t*c) (1+t*d) =
      2*t*(4*u-a-b-c-d) +
      t^2*(4*u^2+2*u*(a+b+c+d)-2*(a*b+a*c+a*d+b*c+b*d+c*d)) +
      t^3*residual u a b c d := by unfold residual; ring
theorem linear (u a b c d : ℝ) :
    4*u-a-b-c-d = 0 ↔ 4*u = a+b+c+d := by constructor <;> intro h <;> linarith
theorem central (n : ℕ) : middle n n := by unfold middle; omega
theorem away (n i : ℕ) (hn : 0 < n) (hi : middle n i) : 0 < i ∧ i < 2*n := by
  unfold middle at hi
  omega

end Radii.Pulse
end
