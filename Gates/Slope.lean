import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-130 · Nearly fair and easily changed. -/

noncomputable section
namespace Gates.Slope

inductive Net where
  | leaf
  | series (a b : Net)
  | parallel (a b : Net)

open Net

def size : Net → ℕ
  | leaf => 1
  | series a b | parallel a b => size a + size b

def pass (p : ℝ) : Net → ℝ
  | leaf => p
  | series a b => pass p a * pass p b
  | parallel a b => 1 - (1-pass p a)*(1-pass p b)

def slope (p : ℝ) : Net → ℝ
  | leaf => 1
  | series a b => slope p a * pass p b + pass p a * slope p b
  | parallel a b => slope p a * (1-pass p b) + (1-pass p a) * slope p b

def fairSlope : Prop :=
  ∀ k : ℕ, ∃ n ≥ k, 2 ≤ n ∧ ∃ a : Net, size a = n ∧
    pass (1/2) a = 1/2 - 1/2^n ∧ 0 ≤ slope (1/2) a ∧ (n:ℝ) ≤ slope (1/2) a ^ 4

-- Supporting lemmas
def dual : Net → Net
  | leaf => leaf
  | series a b => parallel (dual a) (dual b)
  | parallel a b => series (dual a) (dual b)

theorem dual_size (a : Net) : size (dual a) = size a := by
  induction a <;> simp_all [size,dual]

theorem complement (p : ℝ) (a : Net) : pass p (dual a) = 1 - pass (1-p) a := by
  induction a <;> simp_all [pass,dual]

theorem dual_slope (p : ℝ) (a : Net) : slope p (dual a) = slope (1-p) a := by
  induction a <;> simp_all [dual,slope,complement]

end Gates.Slope
end
