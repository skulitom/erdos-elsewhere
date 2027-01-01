import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-251 · One peak in the loop count?. -/

noncomputable section
namespace Mirrors.Counts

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

-- In each orientation count the circuit only at its least numbered port.
def least (n : ℕ) (w : Board) (s : ℕ) : ℕ → ℕ → Bool
  | 0, _ => false
  | k+1, p =>
    match step n w p with
    | none => false
    | some q => if q < s then false else if q = s then true else least n w s k q

def loops (n : ℕ) (w : Board) :=
  ((paths n).filter fun p => least n w p (2*n*n) p).length / 2

def boards : ℕ → List Board
  | 0 => [[]]
  | k+1 => (boards k).flatMap fun w => [false::w,true::w]

def number (n k : ℕ) := ((boards (n*n)).filter fun w => loops n w == k).length

def strictCounts : Prop :=
  ∀ n k : ℕ, 1 ≤ n → 1 ≤ k → 0 < number n k →
    number n (k-1)*number n (k+1) < (number n k)^2

-- Supporting lemmas
theorem tiny : number 1 0 = 2 := by decide +kernel
theorem noneClosed : number 2 0 = 15 := by decide +kernel
theorem oneClosed : number 2 1 = 1 := by decide +kernel
theorem noSecond : number 2 2 = 0 := by decide +kernel
theorem firstInequality : number 2 0 * number 2 2 < (number 2 1)^2 := by
  rw [noneClosed, oneClosed, noSecond]
  decide

end Mirrors.Counts
end
