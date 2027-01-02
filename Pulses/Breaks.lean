import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-507 · Two breaks in alternation. -/

noncomputable section
namespace Pulses.Breaks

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

def stock (k h : ℕ) (xs : List ℕ) :=
  xs.count h = k ∧ xs.count (h+1) = k
def repeatPair (k a b : ℕ) := (List.replicate k [a,b]).flatten
def prescribed (k h : ℕ) :=
  [h+1,h+1] ++ repeatPair (k-1) h (h+1) ++ [h,h] ++ repeatPair (k-1) (h+1) h
def twoBreaks : Prop :=
  ∀ k h : ℕ, 1 ≤ k → 2 ≤ h → ∀ v : List ℕ, v.length = 4*k →
    stock k h (side v 0) → stock k h (side v 1) →
    rate v ≤ rate (prescribed k h)

-- Supporting lemmas
theorem pair_length (k a b : ℕ) : (repeatPair k a b).length = 2*k := by
  unfold repeatPair
  induction k with
  | zero => rfl
  | succ k ih => simp [List.replicate_succ, ih, Nat.mul_succ, Nat.add_comm]; omega
theorem right_length (k h : ℕ) (hk : 1 ≤ k) :
    (prescribed k h).length = 4*k := by
  simp only [prescribed, List.length_append, pair_length, List.length_cons, List.length_nil]
  omega
theorem budgets :
    stock 2 2 (side (prescribed 2 2) 0) ∧ stock 2 2 (side (prescribed 2 2) 1) := by
  unfold stock
  decide +kernel
theorem twice : rate (prescribed 2 2) = 178 ∧ rate [3,3,2,2,3,3,2,2] = 167 := by
  decide +kernel
theorem neighbors : rate (prescribed 1 2) = 13 ∧ rate (prescribed 3 2) = 2477 := by
  decide +kernel

end Pulses.Breaks
end
