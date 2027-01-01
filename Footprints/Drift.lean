import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-228 · No step back. -/

noncomputable section
namespace Footprints.Drift

-- Directions 0,1,2,3 stand for east, west, north, south.
def walk : ℕ → ℕ → ℕ → ℕ → ℕ → ℕ → ℤ → ℕ × ℕ
  | 0, _, _, _, _, j, a => if j = 1 then (0,0) else (1,a.natAbs^2)
  | k+1, e, w, u, d, j, a =>
    let x := (w : ℤ) - e
    (if e = 0 ∨ j = 1 then (0,0) else walk k (e-1) w u d 0 a) +
    (if w = 0 ∨ j = 0 then (0,0) else walk k e (w-1) u d 1 a) +
    (if u = 0 ∨ j = 3 then (0,0) else walk k e w (u-1) d 2 (a+x)) +
    (if d = 0 ∨ j = 2 then (0,0) else walk k e w u (d-1) 3 (a-x))

def totals (n : ℕ) := walk (4*n-1) (n-1) n n n 0 0

def secondMoment : Prop :=
  ∀ n : ℕ, 2 ≤ n →
    4*n^2*(totals n).1 < 3*(totals n).2 ∧
    6*(totals n).2 ≤ (8*n^2+n)*(totals n).1

-- Supporting lemmas
theorem one : totals 1 = (2,2) := by decide +kernel
theorem two : totals 2 = (46,248) := by decide +kernel
theorem lower : 4*2^2*(totals 2).1 < 3*(totals 2).2 := by decide +kernel
theorem upper : 6*(totals 2).2 ≤ (8*2^2+2)*(totals 2).1 := by decide +kernel

end Footprints.Drift
end
