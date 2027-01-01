import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-216 · Pivots in a circle. -/

noncomputable section
namespace Pivots.Circular

abbrev Matrix := List (List ℤ)
abbrev Pair := ℕ × ℕ
abbrev Trace := List Pair

def signs (a : Matrix) : Prop :=
  0 < a.length ∧ ∀ r ∈ a, r.length = a.length ∧ ∀ x ∈ r, x.natAbs = 1

def entry (a : Matrix) (i j : ℕ) := ((a[i]?.getD [])[j]?).getD 0

-- Store the active matrix as integer entries with a common divisor d.
def step (a : Matrix) (i j : ℕ) :=
  let rest (k : ℕ) := (List.range a.length).filter (· != k)
  (rest i).map fun u => (rest j).map fun v =>
    entry a i j * entry a u v - entry a u j * entry a i v

def reduced (x d : ℕ) : Pair := (x / x.gcd d, d / x.gcd d)

def follow (a : Matrix) (d : ℤ) : List Pair → Option Trace
  | [] => if a.isEmpty then some [] else none
  | (i,j) :: tail =>
    let p := entry a i j
    if p != 0 && a.all (fun r => r.all fun x => x.natAbs ≤ p.natAbs) then
      (follow (step a i j) (d*p) tail).map (reduced p.natAbs d.natAbs :: ·)
    else none

def possible (a : Matrix) (t : Trace) := ∃ path, follow a 1 path = some t

def circle (w : List ℤ) :=
  (List.range w.length).map fun i => w.drop (w.length-i) ++ w.take (w.length-i)

def linear : Prop :=
  ∀ w : List ℤ, signs (circle w) → ∀ t, possible (circle w) t →
    ∀ p ∈ t, p.1 ≤ w.length*p.2

-- Supporting lemmas
def v : List ℤ := [1,1,1,-1]
def four : Matrix :=
  [[1,1,1,-1],
   [-1,1,1,1],
   [1,-1,1,1],
   [1,1,-1,1]]

theorem rotates : circle v = four := by decide +kernel
theorem input : signs four := by unfold signs; decide +kernel
theorem tight : follow four 1 [(0,0),(0,0),(0,0),(0,0)] =
    some [(1,1),(2,1),(2,1),(4,1)] := by decide +kernel
theorem loss : entry (step four 0 0) 0 0 = 2 ∧ entry (step four 0 0) 0 2 = 0 := by
  decide +kernel

end Pivots.Circular
end
