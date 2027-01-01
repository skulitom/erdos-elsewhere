import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Factorial.Basic

/-! EE-227 · Balancing the axes. -/

noncomputable section
namespace Footprints.Zero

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

def scaled (h v : ℕ) := number h v 0 * h.factorial^2 * v.factorial^2

def balance : Prop :=
  ∀ h v : ℕ, 0 < h → h+2 ≤ v → scaled (h+1) (v-1) < scaled h v

-- Supporting lemmas
theorem thin : number 1 3 0 = 512 := by decide +kernel
theorem central : number 2 2 0 = 992 := by decide +kernel
theorem transfer : scaled 2 2 < scaled 1 3 := by decide +kernel
theorem convolution : 20+2*6+6*2+20 = 4^3 := by norm_num

end Footprints.Zero
end
