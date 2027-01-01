import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-172 · The closest pair of notes. -/

noncomputable section
namespace Strings.Gap

abbrev Word := List ℕ

def binary (a : Word) : Prop := ∀ x ∈ a, x ≤ 1

def run (z : ℝ) : Word → ℝ × ℝ → ℝ × ℝ
  | [], s => s
  | x :: xs, (a,b) => run z xs (b,(z-x)*b-a)

def poly (w : Word) (z : ℝ) := (run z w (0,1)).2

def wells (n r : ℕ) : Word :=
  List.replicate r 0 ++ List.replicate (n-2*r) 1 ++ List.replicate r 0

def pair (w : Word) (x y : ℝ) : Prop :=
  x < y ∧ poly w x = 0 ∧ poly w y = 0

def endWells : Prop :=
  ∀ n : ℕ, 3 ≤ n → ∃ r : ℕ, 1 ≤ r ∧ 2*r < n ∧
    ∃ x y, pair (wells n r) x y ∧
      ∀ w : Word, binary w → w.length = n → ∀ u v, pair w u v → y-x ≤ v-u

-- Supporting lemmas
theorem size (n r : ℕ) (h : 2*r ≤ n) : (wells n r).length = n := by
  simp [wells]; omega

theorem factor (z : ℝ) : poly (wells 3 1) z = z*(z+1)*(z-2) := by
  change poly [0,1,0] z = _
  simp [poly,run]; ring

theorem firstGap : pair (wells 3 1) (-1) 0 := by
  unfold pair; rw [factor,factor]; norm_num

theorem separation (x y : ℝ) (h : pair (wells 3 1) x y) : 1 ≤ y-x := by
  rcases h with ⟨h,a,b⟩
  rw [factor,mul_eq_zero,mul_eq_zero] at a b
  rcases a with (a|a)|a <;> rcases b with (b|b)|b <;> linarith

end Strings.Gap
end
