import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-131 · When the better circuit changes. -/

noncomputable section
namespace Gates.Crossings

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

def changes (a b : Net) (k : ℕ) : Prop :=
  ∃ x : ℕ → ℝ, 0 < x 0 ∧ x k < 1 ∧ ∀ i < k, x i < x (i+1) ∧
    (pass (x i) a - pass (x i) b) *
      (pass (x (i+1)) a - pass (x (i+1)) b) < 0

def fewReversals : Prop :=
  ∃ C : ℕ, ∀ a b : Net, size a = size b → ∀ k : ℕ, changes a b k → k^2 ≤ C * size a

-- Supporting lemmas
def two := series leaf leaf
def pairGate := parallel leaf leaf
def A := parallel (series two two) two
def B := series leaf (series (parallel leaf pairGate) pairGate)

theorem same_size : size A = 6 ∧ size B = 6 := by decide

theorem factor (p : ℝ) : pass p A - pass p B = p^2*(1-p)*(5*p^2-5*p+1) := by
  simp only [A,B,two,pairGate,pass]
  ring

theorem early : pass (1/4) B < pass (1/4) A := by
  norm_num [A,B,two,pairGate,pass]
theorem middle : pass (1/2) A < pass (1/2) B := by
  norm_num [A,B,two,pairGate,pass]
theorem late : pass (3/4) B < pass (3/4) A := by
  norm_num [A,B,two,pairGate,pass]

end Gates.Crossings
end
