import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-! EE-596 · How far can a checkerboard unfold? -/

noncomputable section
namespace Kings.Space

abbrev Cell := ℕ × ℕ

def sites (n : ℕ) := (List.range n).flatMap fun i => (List.range n).map fun j => (i,j)

def close (a b : ℕ) := a ≤ b+1 ∧ b ≤ a+1
def step (x y : Cell) := close x.1 y.1 ∧ close x.2 y.2

abbrev MapToSpace := Cell → ℕ → ℝ

def sqDist (d : ℕ) (f : MapToSpace) (x y : Cell) :=
  ((List.range d).map fun i => (f x i - f y i)^2).sum

def variance (n d : ℕ) (f : MapToSpace) :=
  ((sites n).map fun x => ((sites n).map fun y => sqDist d f x y).sum).sum /
    (2*(n:ℝ)^4)

def ceiling (n : ℕ) : ℝ :=
  ((n:ℝ)^2-1)/12 + (1 - ((n%2:ℕ):ℝ)/(n:ℝ)^4)/8

def folded : Prop :=
  ∀ n d : ℕ, 2 ≤ n → 1 ≤ d → ∀ f : MapToSpace,
    (∀ x ∈ sites n, ∀ y ∈ sites n, step x y → sqDist d f x y ≤ 1) →
    variance n d f ≤ ceiling n

-- Supporting lemmas
-- Scale all the proposed coordinates by sqrt(8).
def liftPoint (x : Cell) (i : ℕ) : ℝ :=
  if i = 0 then 2*(x.1:ℝ)
  else if i = 1 then 2*(x.2:ℝ)
  else (-1:ℝ)^(x.1+x.2)

theorem side : sqDist 3 liftPoint (0,0) (0,1) = 8 := by
  norm_num [sqDist,liftPoint,List.range_succ]
theorem diagonal : sqDist 3 liftPoint (0,0) (1,1) = 8 := by
  norm_num [sqDist,liftPoint,List.range_succ]
theorem first : ceiling 2 = 3/8 := by norm_num [ceiling]
theorem square (a b : ℝ) : (a-b)^2 = a^2+b^2-2*a*b := by ring
theorem colors (a b : ℝ) (h : a+b=1) :
    1-(a-b)^2 = 4*a*b := by nlinarith [congrArg (fun t : ℝ => t^2) h]

end Kings.Space
end
