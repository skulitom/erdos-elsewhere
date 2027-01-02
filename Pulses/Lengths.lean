import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-506 · Keep the lengths close. -/

noncomputable section
namespace Pulses.Lengths

structure Mat where
  a : ℤ
  b : ℤ
  c : ℤ
  d : ℤ
  deriving DecidableEq

def one : Mat := ⟨1,0,0,1⟩
def A : Mat := ⟨1,1,0,1⟩
def B : Mat := ⟨1,0,-1,1⟩
def mul (p q : Mat) : Mat :=
  ⟨p.a*q.a+p.b*q.c, p.a*q.b+p.b*q.d,
   p.c*q.a+p.d*q.c, p.c*q.b+p.d*q.d⟩
def run : List Bool → Mat
  | [] => one
  | b::bs => mul (if b then B else A) (run bs)
def score (w : List Bool) := ((run w).a+(run w).d).natAbs
def expand : Bool → List ℕ → List Bool
  | _,[] => []
  | color,j::js => List.replicate j color ++ expand (!color) js
def rate (v : List ℕ) := score (expand false v)

def side (v : List ℕ) (d : ℕ) :=
  ((List.range (v.length/2)).map fun j => v[2*j+d]?.getD 0)
abbrev schedule (r p q : ℕ) (v : List ℕ) : Prop :=
  v.length = 2*r ∧ (∀ j ∈ v, 2 ≤ j) ∧
  (side v 0).sum = p ∧ (side v 1).sum = q

def evenLengths (v : List ℕ) := ∀ x ∈ v, ∀ y ∈ v, x ≤ y+1
def similarDurations : Prop :=
  ∀ r p q : ℕ, 1 ≤ r → 2*r ≤ p → 2*r ≤ q →
    ∃ v, schedule r p q v ∧ evenLengths (side v 0) ∧ evenLengths (side v 1) ∧
      ∀ u, schedule r p q u → rate u ≤ rate v

-- Supporting lemmas
def adjacent := [2,3,2,3,2,2,3,2]
def spaced := [2,3,2,2,2,3,3,2]
def spaced' := [2,2,2,3,2,2,3,3]
theorem same_budget :
    schedule 4 9 10 adjacent ∧ schedule 4 9 10 spaced ∧ schedule 4 9 10 spaced' := by
  decide +kernel
theorem near : rate adjacent = 86 := by decide +kernel
theorem far : rate spaced = 76 ∧ rate spaced' = 76 := by decide +kernel
theorem sums (n k : ℕ) : ((List.replicate k n).sum) = k*n := by
  induction k with
  | zero => simp
  | succ k ih => simp [List.replicate_succ, ih, Nat.succ_mul, Nat.add_comm]

end Pulses.Lengths
end
