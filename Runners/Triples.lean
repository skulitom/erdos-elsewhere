import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-168 · A film of triple meetings. -/

noncomputable section
namespace Runners.Triples

def speeds (m : ℕ) : List ℤ :=
  (List.range (2*m+1)).map fun i : ℕ => (i : ℤ)-m

def lineTest (b : ℤ → ℤ) (x y z : ℤ) :=
  (b x-b y)*(y-z) - (b y-b z)*(x-y)

def clean (m : ℕ) (b : ℤ → ℤ) : Prop :=
  ∀ x ∈ speeds m, ∀ y ∈ speeds m, ∀ z ∈ speeds m, ∀ w ∈ speeds m,
  x < y → y < z → z < w → lineTest b x y z = 0 → lineTest b x y w ≠ 0

def count (m : ℕ) (b : ℤ → ℤ) :=
  ((speeds m).flatMap fun x => (speeds m).flatMap fun y =>
    (speeds m).filter fun z => decide (x < y ∧ y < z ∧ lineTest b x y z = 0)).length

def beatCubic : Prop :=
  ∃ ε : ℝ, 0 < ε ∧ ∀ M : ℕ, ∃ m ≥ M, ∃ b, clean m b ∧
    (1/8+ε)*(2*(m : ℝ)+1)^2 < (count m b : ℝ)

-- Supporting lemmas
def cube (x : ℤ) := -x^3

theorem factor (x y z : ℤ) :
    lineTest cube x y z = -(x-y)*(y-z)*(x-z)*(x+y+z) := by
  unfold lineTest cube; ring

theorem rule (x y z : ℤ) (h : x < y) (k : y < z) :
    lineTest cube x y z = 0 ↔ x+y+z = 0 := by
  rw [factor]
  have a : x-y ≠ 0 := by omega
  have b : y-z ≠ 0 := by omega
  have c : x-z ≠ 0 := by omega
  simp only [mul_eq_zero,neg_eq_zero,a,b,c,false_or]

theorem noFour (m : ℕ) : clean m cube := by
  intro x _ y _ z _ w _ h k l u v
  have hz := (rule x y z h k).mp u
  have hw := (rule x y w h (by omega)).mp v
  omega

theorem nine : count 4 cube = 8 := by decide +kernel

end Runners.Triples
end
