import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-508 · When does the peak sharpen? -/

noncomputable section
namespace Pulses.Return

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

def neg : Mat := ⟨-1,0,0,-1⟩
def words : ℕ → List (List Bool)
  | 0 => [[]]
  | n+1 => (words n).flatMap fun w => [false::w,true::w]
def hit (w : List Bool) := run w == one || run w == neg
def R (k j : ℕ) := ((words (6*k)).filter fun w => w.count false == j && hit w).length
def good (k j : ℕ) :=
  R k (j-1)*R k (j+1)*(j+1)*(6*k-j+1) < (R k j)^2*j*(6*k-j)
def sharpPeak : Prop :=
  ∀ k : ℕ, 5 ≤ k → (∀ j, 0 < R k j ↔ k+1 ≤ j ∧ j < 5*k) ∧
    (∀ j, k+1 < j → j+1 < 5*k → good k j)

-- Supporting lemmas
def S : Mat := ⟨0,-1,1,0⟩
def T : Mat := ⟨-1,1,-1,0⟩
theorem letters : mul T S = A ∧ mul S T = B := by decide +kernel
theorem orders : mul S S = neg ∧ mul (mul T T) T = one := by decide +kernel
theorem length_count (n : ℕ) : (words n).length = 2^n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have twice (v : List (List Bool)) :
        (v.flatMap fun w => [false::w,true::w]).length = v.length*2 := by
      induction v with
      | nil => rfl
      | cons a v h => simp [h, Nat.add_mul, Nat.add_comm]; omega
    rw [words, twice, ih, pow_succ]
set_option maxHeartbeats 2000000 in
theorem six : (List.range 7).map (R 1) = [0,0,3,2,3,0,0] := by decide +kernel
set_option maxHeartbeats 2000000 in
theorem dip : ¬ good 1 3 := by unfold good; decide +kernel

end Pulses.Return
end
