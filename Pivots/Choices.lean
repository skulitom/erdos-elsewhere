import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-213 · A costly tie. -/

noncomputable section
namespace Pivots.Choices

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

def leverage : Prop :=
  ∀ C : ℕ, ∃ a t u, signs a ∧ possible a t ∧ possible a u ∧
    ∃ p ∈ t, ∀ q ∈ u, C*q.1*p.2 < p.1*q.2

-- Supporting lemmas
def five : Matrix :=
  [[1,1,-1,1,1],
   [1,-1,-1,-1,1],
   [-1,-1,1,1,1],
   [-1,-1,1,-1,1],
   [1,1,1,-1,1]]

theorem input : signs five := by unfold signs; decide +kernel
theorem low : follow five 1 [(4,4),(3,1),(2,2),(1,1),(0,0)] =
    some [(1,1),(2,1),(2,1),(2,1),(2,1)] := by decide +kernel
theorem high : follow five 1 [(4,4),(2,3),(1,2),(0,1),(0,0)] =
    some [(1,1),(2,1),(2,1),(4,1),(1,1)] := by decide +kernel
theorem sameProduct : 1*2*2*2*2 = 1*2*2*4*1 := by norm_num

end Pivots.Choices
end
