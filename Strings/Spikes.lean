import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-171 · A spike every fifth site. -/

noncomputable section
namespace Strings.Spikes

abbrev Word := List ℕ

def binary (a : Word) : Prop := ∀ x ∈ a, x ≤ 1

def run (z : ℝ) : Word → ℝ × ℝ → ℝ × ℝ
  | [], s => s
  | x :: xs, (a,b) => run z xs (b,(z-x)*b-a)

def poly (w : Word) (z : ℝ) := (run z w (0,1)).2

def pattern : ℕ → Word
  | 0 => [0,1,0,0]
  | k+1 => 0 :: 1 :: 0 :: 0 :: 0 :: pattern k

def above (k : ℕ) (w : Word) (z : ℝ) : Prop :=
  ∃ roots : List ℝ, roots.Nodup ∧ roots.length = k ∧
    ∀ x ∈ roots, z < x ∧ poly w x = 0

def bestSpacing : Prop :=
  ∀ j : ℕ, ∀ w : Word, binary w → w.length = 5*(j+1)-1 → w.count 1 = j+1 →
    ∀ z, above (j+1) w z → above (j+1) (pattern j) z

-- Supporting lemmas
def factor (z : ℝ) := z^4-z^3-3*z^2+z+1

theorem length (j : ℕ) : (pattern j).length = 5*j+4 := by
  induction j with
  | zero => rfl
  | succ j ih => simp [pattern,ih]; omega

theorem first (z c : ℝ) : (run z (pattern 0) (0,c)).2 = c*factor z := by
  simp [run,pattern,factor]; ring

theorem persist (z : ℝ) (h : factor z = 0) (j : ℕ) (c : ℝ) :
    (run z (pattern j) (0,c)).2 = 0 := by
  induction j generalizing c with
  | zero => rw [first,h,mul_zero]
  | succ j ih =>
    have f := first z c
    rw [h,mul_zero] at f
    change (run z (0 :: pattern j) (run z (pattern 0) (0,c))).2 = 0
    generalize run z (pattern 0) (0,c) = p at f ⊢
    rcases p with ⟨u,v⟩
    change v = 0 at f
    subst v
    exact ih ((z-(0:ℕ))*0-u)

theorem root (z : ℝ) (h : factor z = 0) (j : ℕ) : poly (pattern j) z = 0 :=
  persist z h j 1

end Strings.Spikes
end
