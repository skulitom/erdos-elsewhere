import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-218 · Room for new integers. -/

noncomputable section
namespace Friezes.Variety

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

def kinds (p : List ℕ) := (weights (row p)).eraseDups.length

def abundance : Prop :=
  ∃ C : ℕ, ∀ n : ℕ, 3 ≤ n → ∃ p, legal p ∧ p.length+2 = n ∧
    n*(n-1) ≤ 2*(kinds p+C*n*(Nat.log2 n+1))

-- Supporting lemmas
def large := [0,1,2,2,3,3]
def many := [0,1,2,3,3,4]

theorem legalBoth : legal large ∧ legal many := by unfold legal; decide +kernel
theorem diversity : kinds large = 6 ∧ kinds many = 8 := by decide +kernel
theorem ones : ((weights (row many)).filter (· == 1)).length = 13 := by decide +kernel
theorem sides (a b c d : ℕ) :
    a*(b+d) - b*(a+c) = a*d - b*c := by
  rw [mul_add,mul_add,mul_comm b a]
  omega

end Friezes.Variety
end
