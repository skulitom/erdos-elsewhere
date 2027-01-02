import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-505 · How often should the shear switch? -/

noncomputable section
namespace Pulses.Fast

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

def number (n : ℕ) := 2*(n/8 + if n%8 ≥ 2 then 1 else 0)
def desired (n : ℕ) :=
  let t := number n
  (List.range t).map fun i => ((i+1)*n)/t - (i*n)/t
def fastest : Prop :=
  ∀ n : ℕ, 12 ≤ n → (desired n).sum = n ∧
    ∀ w : List Bool, w.length = n → score w ≤ rate (desired n)

-- Supporting lemmas
def det (p : Mat) := p.a*p.d-p.b*p.c
theorem volume (w : List Bool) : det (run w) = 1 := by
  induction w with
  | nil => rfl
  | cons b w ih =>
    rw [← ih]
    cases b <;> simp [run, det, mul, A, B] <;> ring
def J : Mat := ⟨0,1,-1,0⟩
theorem braid : run [false,true,false] = J ∧ run [true,false,true] = J := by decide +kernel
theorem commute : mul J A = mul B J ∧ mul J B = mul A J := by decide +kernel
theorem cycle (p q : Mat) : (mul p q).a + (mul p q).d = (mul q p).a + (mul q p).d := by
  unfold mul
  dsimp
  ring
theorem first : desired 19 = [3,3,3,3,3,4] ∧ rate (desired 19) = 466 := by decide +kernel
theorem two_options :
    rate (desired 25) = 3482 ∧ rate (desired 26) = 4622 := by decide +kernel
theorem too_short : rate (desired 11) = 26 ∧ rate [5,6] = 28 := by decide +kernel

end Pulses.Fast
end
