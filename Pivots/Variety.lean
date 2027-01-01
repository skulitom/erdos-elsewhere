import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-214 · How many pivot traces?. -/

noncomputable section
namespace Pivots.Variety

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

def manyTraces : Prop :=
  ∃ k : ℕ, 0 < k ∧ ∀ N : ℕ, ∃ a, signs a ∧ N ≤ a.length ∧
    ∃ ts : List Trace, ts.Nodup ∧ (∀ t ∈ ts, possible a t) ∧
      a.length^a.length ≤ ts.length^k

-- Supporting lemmas
def six : Matrix :=
  [[-1,-1,1,-1,1,1],
   [1,1,1,1,-1,1],
   [-1,-1,-1,1,1,1],
   [1,1,1,1,1,1],
   [1,-1,-1,-1,1,1],
   [-1,-1,1,1,-1,1]]

theorem input : signs six := by unfold signs; decide +kernel
theorem early : follow six 1 [(5,4),(3,3),(2,2),(0,1),(1,0),(0,0)] =
    some [(1,1),(2,1),(2,1),(4,1),(2,1),(1,1)] := by decide +kernel
theorem later : follow six 1 [(5,5),(4,4),(3,3),(2,2),(0,0),(0,0)] =
    some [(1,1),(2,1),(2,1),(2,1),(4,1),(1,1)] := by decide +kernel
theorem level : follow six 1 [(5,5),(4,4),(3,3),(2,1),(1,1),(0,0)] =
    some [(1,1),(2,1),(2,1),(2,1),(2,1),(2,1)] := by decide +kernel

end Pivots.Variety
end
