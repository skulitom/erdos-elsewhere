import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-299 · Electricity across a carpet. -/

noncomputable section
namespace Crossroads.Backflow

abbrev Pt := ℕ × ℕ

def digits : ℕ → ℕ → ℕ → Bool
  | 0, _, _ => true
  | k+1, x, y => !(x%3 == 1 && y%3 == 1) && digits k (x/3) (y/3)

def keep (r : ℕ) (p : Pt) : Bool :=
  p.1 < 3^r && p.2 < 3^r && digits r p.1 p.2

def sites (r : ℕ) : List Pt :=
  let s := List.range (3^r)
  (s.flatMap fun x => s.map fun y => (x,y)).filter (keep r)

def gap (x y : ℕ) := (x-y)+(y-x)
def taxicab (p q : Pt) := gap p.1 q.1 + gap p.2 q.2

def neighbors (r : ℕ) (p : Pt) :=
  (sites r).filter fun q => taxicab p q == 1

def wired (r : ℕ) (v : Pt → ℝ) : Prop :=
  ∀ p ∈ sites r,
    (p.1 = 0 → v p = 0) ∧ (p.1+1 = 3^r → v p = 1) ∧
    (0 < p.1 → p.1+1 < 3^r →
      ((neighbors r p).length : ℝ)*v p = ((neighbors r p).map v).sum)

def backward (r : ℕ) (v : Pt → ℝ) :=
  ((sites r).filter fun p =>
    keep r (p.1+1,p.2) && decide (v (p.1+1,p.2) < v p)).length

def backwardDensity : Prop :=
  ∃ k R : ℕ, 0 < k ∧ 0 < R ∧ ∀ r ≥ R, ∀ v, wired r v → 8^r ≤ k * backward r v

-- Supporting lemmas
theorem edge : keep 4 (24,32) = true ∧ keep 4 (25,32) = true ∧
    taxicab (24,32) (25,32) = 1 := by decide +kernel
theorem first : (sites 1).length = 8 := by decide +kernel
theorem maxError (M N L : ℝ) (hn : 0 ≤ N) (hl : 0 ≤ L) (h : M^2 ≤ N*M*L) :
    M ≤ N*L := by
  by_contra! hg
  have hm := lt_of_le_of_lt (mul_nonneg hn hl) hg
  nlinarith [mul_pos hm (sub_pos.mpr hg)]
theorem signCheck (p q x y E : ℝ)
    (hp : |p-x| ≤ E) (hq : |q-y| ≤ E) (gap : 2*E < x-y) : q < p := by
  linarith [(abs_le.mp hp).1, (abs_le.mp hq).2]

end Crossroads.Backflow
end
