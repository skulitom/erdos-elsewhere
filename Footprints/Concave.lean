import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-225 · A change at seven. -/

noncomputable section
namespace Footprints.Concave

-- Count by conditioning on the last step. The fuel falls even in zero branches.
def ways : ℕ → ℕ → ℕ → ℕ → ℕ → ℤ → ℕ
  | 0, _, _, _, _, a => if a = 0 then 1 else 0
  | k+1, e, w, u, d, a =>
    let x := (e : ℤ) - w
    (if e = 0 then 0 else ways k (e-1) w u d a) +
    (if w = 0 then 0 else ways k e (w-1) u d a) +
    (if u = 0 then 0 else ways k e w (u-1) d (a-x)) +
    (if d = 0 then 0 else ways k e w u (d-1) (a+x))

def number (h v : ℕ) (a : ℤ) := ways (2*(h+v)) h h v v a

def concave : Prop :=
  ∀ n : ℕ, 7 ≤ n → ∀ a : ℤ, a.natAbs < n*n →
    number n n (a-1) * number n n (a+1) ≤ number n n a ^ 2

-- Supporting lemmas
theorem unit : (number 1 1 0, number 1 1 1) = (16,4) := by decide +kernel
theorem edge : number 2 2 4 = 8 := by decide +kernel
theorem neighbors : number 2 2 2 = 180 ∧ number 2 2 3 = 32 := by decide +kernel
theorem kink : number 2 2 3 ^ 2 < number 2 2 2 * number 2 2 4 := by decide +kernel

end Footprints.Concave
end
