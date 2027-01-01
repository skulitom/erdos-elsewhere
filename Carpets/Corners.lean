import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-264 · The factor between scales. -/

noncomputable section
namespace Carpets.Corners

abbrev Pt := ℕ × ℕ

def digits : ℕ → ℕ → ℕ → Bool
  | 0, _, _ => true
  | k+1, x, y => !(x%3 == 1 && y%3 == 1) && digits k (x/3) (y/3)


def ways (r : ℕ) : ℕ → ℕ → ℕ → ℕ
  | 0, x, y => if x = 0 ∧ y = 0 then 1 else 0
  | t+1, x, y =>
    if digits r x y then
      (if x = 0 then 0 else ways r t (x-1) y) +
      (if y = 0 then 0 else ways r t x (y-1))
    else 0

def A (r : ℕ) :=
  let m := 3^r-1
  ways r (2*m) m m

def cornerRatio : Prop :=
  ∃ L : ℝ, 4748 < L ∧ L < 4749 ∧ ∀ ε : ℝ, 0 < ε → ∃ R : ℕ, ∀ r ≥ R,
    |(A (r+1) : ℝ) / (A r : ℝ)^3 - L| < ε

-- Supporting lemmas
theorem zero : A 0 = 1 := by decide +kernel
theorem hole : ways 1 2 1 1 = 0 := by decide +kernel
theorem first : A 1 = 2 := by decide +kernel
theorem recurrence (r t x y : ℕ) (h : digits r (x+1) (y+1) = true) :
    ways r (t+1) (x+1) (y+1) =
      ways r t x (y+1) + ways r t (x+1) y := by
  simp [ways, h]

end Carpets.Corners
end
