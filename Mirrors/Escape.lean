import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-250 · The shortest possible worst escape. -/

noncomputable section
namespace Mirrors.Escape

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

def fast (n d : ℕ) (w : Board) : Bool :=
  (paths n).all fun p =>
    let t := ray n w p
    !t.2 && t.1 ≤ d

def best (n : ℕ) := 2*n - 2 + n%2

def escapeTime : Prop :=
  ∀ n : ℕ, 1 ≤ n →
    (∃ w : Board, w.length = n*n ∧ fast n (best n) w = true) ∧
    (∀ w : Board, w.length = n*n → fast n (best n - 1) w = false)

-- Supporting lemmas
def two : Board := [true,false,false,true]
theorem evenExample : fast 2 2 two = true := by decide +kernel
theorem evenTight : fast 2 1 two = false := by decide +kernel
theorem oddExample : fast 3 5 (List.replicate 9 false) = true := by decide +kernel
theorem oddTight : fast 3 4 (List.replicate 9 false) = false := by decide +kernel

end Mirrors.Escape
end
