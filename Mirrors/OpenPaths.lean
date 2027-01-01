import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-252 · How much of a random room sees the outside?. -/

noncomputable section
namespace Mirrors.OpenPaths

abbrev Board := List Bool

-- A port is 4 times the cell number plus 0,1,2,3 for N,E,S,W.
def step (n : ℕ) (w : Board) (p : ℕ) : Option ℕ :=
  let x := p/4
  let s := p%4
  let t := if w[x]?.getD false then
      (if s < 2 then 1-s else 5-s) else 3-s
  match t with
  | 0 => if x < n then none else some (4*(x-n)+2)
  | 1 => if x%n+1 = n then none else some (4*(x+1)+3)
  | 2 => if x+n ≥ n*n then none else some (4*(x+n))
  | _ => if x%n = 0 then none else some (4*(x-1)+1)

def paths (n : ℕ) := List.range (4*n*n)

-- Count arcs until hitting the boundary or returning to the starting port.
def run (n : ℕ) (w : Board) (start : ℕ) : ℕ → ℕ → ℕ → ℕ × Bool
  | 0, _, d => (d,false)
  | k+1, p, d =>
    match step n w p with
    | none => (d+1,false)
    | some q => if q = start then (d+1,true) else run n w start k q (d+1)

def ray (n : ℕ) (w : Board) (p : ℕ) := run n w p (2*n*n) p 0

def border (n : ℕ) := (List.range n).flatMap fun i =>
  [4*i, 4*(i*n+n-1)+1, 4*(n*n-n+i)+2, 4*(i*n)+3]

def boards : ℕ → List Board
  | 0 => [[]]
  | k+1 => (boards k).flatMap fun w => [false::w,true::w]

def exposed (n : ℕ) (w : Board) :=
  ((border n).map fun p => (ray n w p).1).sum / 2

def total (n : ℕ) := ((boards (n*n)).map (exposed n)).sum

def openGrowth : Prop :=
  ∃ c N : ℕ, 1 ≤ c ∧ ∀ n ≥ N,
    let B := 2^(n*n)
    n^7*B^4 ≤ c*(total n)^4 ∧ (total n)^4 ≤ c*n^7*B^4

-- Supporting lemmas
theorem one : total 1 = 4 := by decide +kernel
theorem hidden : exposed 2 [false,true,true,false] = 4 := by decide +kernel
theorem visible : exposed 2 [true,false,false,true] = 8 := by decide +kernel
theorem two : total 2 = 124 := by decide +kernel

end Mirrors.OpenPaths
end
