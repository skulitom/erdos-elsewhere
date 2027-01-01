import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-249 · A room with just one circuit. -/

noncomputable section
namespace Mirrors.Single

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

-- In each orientation count the circuit only at its least numbered port.
def least (n : ℕ) (w : Board) (s : ℕ) : ℕ → ℕ → Bool
  | 0, _ => false
  | k+1, p =>
    match step n w p with
    | none => false
    | some q => if q < s then false else if q = s then true else least n w s k q

def loops (n : ℕ) (w : Board) :=
  ((paths n).filter fun p => least n w p (2*n*n) p).length / 2

def circuitSpectrum : Prop :=
  ∀ n L : ℕ, 2 ≤ n →
    (∃ w : Board, w.length = n*n ∧ loops n w = 1 ∧
      ∃ p ∈ paths n, ray n w p = (L,true)) ↔
    0 < L ∧ 4 ∣ L ∧ L ≤ 4*(((n-1)^2+1)/2)

-- Supporting lemmas
def small : Board := [false,true,true,false]
def joined : Board := [false,true,false,true,true,true,false,true,false]

theorem square : ray 2 small 1 = (4,true) := by decide +kernel
theorem uniqueSmall : loops 2 small = 1 := by decide +kernel
theorem long : ray 3 joined 1 = (8,true) := by decide +kernel
theorem uniqueLong : loops 3 joined = 1 := by decide +kernel
theorem budget (n : ℤ) : 2*n^2-(4+2*(2*n-4)) = 2*(n-1)^2+2 := by ring

end Mirrors.Single
end
