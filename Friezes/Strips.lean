import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-219 · The missing totals. -/

noncomputable section
namespace Friezes.Strips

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

def total (p : List ℕ) := (weights (row p)).sum

def fib : ℕ → ℕ
  | 0 => 0
  | 1 => 1
  | n+2 => fib (n+1) + fib n

def gapAtTop : Prop :=
  ∀ p, legal p →
    let n := p.length+2
    6 ≤ n → total p + n + 2 = fib (n+3) ∨
      total p + fib (n-3) + n + 1 ≤ fib (n+3)

-- Supporting lemmas
theorem first : total [0,1,2,2,3,3] = 79 := by decide +kernel
theorem second : total [0,1,2,2,2,3] = 75 := by decide +kernel
theorem gap : fib 5 - 1 = 79-75 := by decide +kernel

theorem gains (k : ℕ) (x y : ℕ) (a : x+1 = fib (k+3)) (b : y+1 = fib (k+4)) :
    (x+y+1)+1 = fib (k+5) := by
  rw [show fib (k+5) = fib (k+4) + fib (k+3) by rw [show k+5 = (k+3)+2 from rfl, fib]]
  omega

end Friezes.Strips
end
