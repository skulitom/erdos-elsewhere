import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-220 · The cheapest insertion. -/

noncomputable section
namespace Friezes.Greedy

abbrev Ray := ℕ × ℕ
abbrev Row := List Ray
def seed : Row := [(1,0),(0,1)]

def weight (x y : Ray) := (x.1*y.2-x.2*y.1)+(x.2*y.1-x.1*y.2)

def addAt (a : Row) (i : ℕ) : Row :=
  let x := a[i]?.getD (0,0)
  let y := a[i+1]?.getD (0,0)
  a.take (i+1) ++ [(x.1+y.1,x.2+y.2)] ++ a.drop (i+1)

def row (p : List ℕ) := p.foldl addAt seed

def legal (p : List ℕ) : Prop :=
  ∀ i ∈ List.range p.length, p[i]?.getD (i+1) ≤ i

def weights : Row → List ℕ
  | [] => []
  | x :: xs => xs.map (weight x) ++ weights xs

def cost (a : Row) := (weights a).sum

def greedy : Row → List ℕ → Prop
  | _, [] => True
  | a, i::tail =>
    (∀ j ∈ List.range (a.length-1), cost (addAt a i) ≤ cost (addAt a j)) ∧
      greedy (addAt a i) tail

def near : Prop :=
  ∀ p q, legal p → legal q → p.length = q.length → greedy seed p →
    8*cost (row p) ≤ 9*cost (row q)

-- Supporting lemmas
theorem cheap : greedy seed [0,1,2,1] := by simp only [greedy]; decide +kernel
theorem dear : greedy seed [0,1,0,2] := by simp only [greedy]; decide +kernel
theorem split : cost (row [0,1,2,1]) = 24 ∧ cost (row [0,1,0,2]) = 25 := by
  decide +kernel
theorem linearity (a b c d x y : ℕ) (u : b*x ≤ a*y) (v : d*x ≤ c*y) :
    (a+c)*y - (b+d)*x = a*y-b*x + (c*y-d*x) := by
  rw [add_mul,add_mul]
  omega

end Friezes.Greedy
end
