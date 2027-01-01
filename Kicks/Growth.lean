import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-! EE-388 · The most unstable unit step. -/

noncomputable section
namespace Kicks.Growth

abbrev Word := List Bool
def balanced (m : ℕ) (v : Word) : Prop :=
  v.count true = m ∧ v.count false = m

structure Mat where
  a : ℝ
  b : ℝ
  c : ℝ
  d : ℝ
def step (t : ℝ) (u : Mat) (x : Bool) : Mat :=
  if x then ⟨u.a+t*u.c, u.b+t*u.d, u.c, u.d⟩
  else ⟨u.a, u.b, u.c-t*u.a, u.d-t*u.b⟩
def matrix (v : Word) (t : ℝ) := v.foldl (step t) (Mat.mk 1 0 0 1)
def traceVal (v : Word) (t : ℝ) := (matrix v t).a + (matrix v t).d

def block := [true,true,true,true,false,false,false,false]
def pattern (k : ℕ) := (List.replicate k block).flatten
def fourByFour : Prop :=
  ∀ k : ℕ, 1 ≤ k → ∀ v, balanced (4*k) v →
    |traceVal v 1| ≤ |traceVal (pattern k) 1|

-- Supporting lemmas
def det (u : Mat) := u.a*u.d-u.b*u.c
theorem driftDet (u : Mat) (t : ℝ) : det (step t u true) = det u := by
  simp [step, det]; ring
theorem kickDet (u : Mat) (t : ℝ) : det (step t u false) = det u := by
  simp [step, det]; ring
theorem once : traceVal block 1 = -14 := by norm_num [traceVal,matrix,block,step]
theorem twice : traceVal (block ++ block) 1 = 194 := by norm_num [traceVal,matrix,block,step]

end Kicks.Growth
end
