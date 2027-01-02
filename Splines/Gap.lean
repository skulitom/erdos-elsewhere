import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-! EE-525 · Where to leave the longest gap. -/

noncomputable section
namespace Splines.Gap

abbrev Row := ℕ → ℝ

-- h records gap lengths, y the readings, p one sixth of the second derivatives.
def curve (n : ℕ) (h y p : Row) : Prop :=
  p 0 = 0 ∧ p n = 0 ∧ ∀ i : ℕ, i+1 < n →
    h i * p i + 2*(h i+h (i+1))*p (i+1) + h (i+1)*p (i+2) =
      (y (i+2)-y (i+1))/h (i+1) - (y (i+1)-y i)/h i

def midpoint (h y p : Row) (i : ℕ) :=
  (y i+y (i+1))/2 - 3*(h i)^2*(p i+p (i+1))/8

def small (n : ℕ) (y : Row) := ∀ i, i ≤ n → |y i| ≤ 1
def single (j : ℕ) (r : ℝ) : Row := fun i => if i = j then r else 1

def centerWorst : Prop :=
  ∀ n : ℕ, 4 ≤ n → ∀ r : ℝ, 1 ≤ r →
    let a := single (n/2) r
    ∃ y p, small n y ∧ curve n a y p ∧
      ∀ h u v : Row, (∀ j, j < n → 1 ≤ h j ∧ h j ≤ r) →
        small n u → curve n h u v →
        ∀ i, i < n → |midpoint h u v i| ≤ |midpoint a y p (n/2)|

-- Supporting lemmas
theorem constantCurve (n : ℕ) (h : Row) (a : ℝ) :
    curve n h (fun _ => a) (fun _ => 0) := by simp [curve]
theorem constantValue (h : Row) (a : ℝ) (i : ℕ) :
    midpoint h (fun _ => a) (fun _ => 0) i = a := by
  unfold midpoint
  ring
theorem central (j : ℕ) (r : ℝ) : single j r j = r := by simp [single]
theorem shift (h y p : Row) (i : ℕ) (a : ℝ) :
    midpoint h (fun j => y j+a) p i = midpoint h y p i + a := by
  unfold midpoint
  ring
def signal : Row := fun i => if i = 1 ∨ i = 4 then -1 else 1
def bend : Row := fun i =>
  if i = 1 ∨ i = 4 then 34/31 else if i = 2 ∨ i = 3 then -12/31 else 0
theorem exampleSpline : curve 5 (single 2 2) signal bend := by
  refine ⟨by norm_num [bend], by norm_num [bend], ?_⟩
  intro i hi
  have : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := by omega
  rcases this with rfl|rfl|rfl|rfl <;> norm_num [signal, single, bend]
theorem witness : midpoint (single 2 2) signal bend 2 = 67/31 := by
  norm_num [midpoint, single, signal, bend]

end Splines.Gap
end
