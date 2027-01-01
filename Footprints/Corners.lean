import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-226 · Four corners and a correction. -/

noncomputable section
namespace Footprints.Corners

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

def parts : List ℕ → ℕ → ℕ
  | [], k => if k = 0 then 1 else 0
  | x::xs, k => ((List.range (k+1)).map fun m =>
      if x*m ≤ k then parts xs (k-x*m) else 0).sum

def P (k : ℕ) := parts ((List.range k).flatMap fun i => List.replicate 4 (i+1)) k

def corners : Prop :=
  ∀ k n : ℕ, k+3 ≤ n →
    number n n ((n : ℤ)^2-n-k) + 32*n*((List.range (k+1)).map P).sum =
      4*n*(P (n+k)+8*n*P k)

-- Supporting lemmas
theorem initial : ([0,1,2,3].map P) = [1,4,14,40] := by decide +kernel
theorem square : number 2 2 4 = 4*2*P 0 := by decide +kernel
theorem dent : number 2 2 3 = 4*2*P 1 := by decide +kernel
theorem slope (n : ℤ) : 8*(n*14-(1+4+14)) = 112*n-152 := by ring

end Footprints.Corners
end
