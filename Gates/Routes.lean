import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-132 · Different ways to succeed. -/

noncomputable section
namespace Gates.Routes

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

def routes : Net → ℕ
  | leaf => 1
  | series a b => routes a * routes b
  | parallel a b => routes a + routes b

def routeRatio : Prop :=
  ∀ a b : Net, size a = size b →
    (∀ p : ℝ, 0 ≤ p → p ≤ 1 → pass p a = pass p b) →
    8^(size a) * routes a ≤ 9^(size a) * routes b

-- Supporting lemmas
def pairGate := parallel leaf leaf
def arm := series leaf pairGate
def A := parallel arm arm
def B := series pairGate (parallel pairGate (series leaf leaf))

theorem invisible (p : ℝ) : pass p A = pass p B := by
  simp only [A,B,arm,pairGate,pass]
  ring

theorem counts : size A = size B ∧ routes A = 4 ∧ routes B = 6 := by decide

def copies (a : Net) : ℕ → Net
  | 0 => a
  | k+1 => series (copies a k) a

theorem repeated (p : ℝ) (a : Net) (k : ℕ) :
    pass p (copies a k) = pass p a ^ (k+1) ∧ routes (copies a k) = routes a ^ (k+1) := by
  induction k with
  | zero => simp [copies]
  | succ k ih =>
    rw [copies,pass,routes,ih.1,ih.2,pow_succ _ (k+1),pow_succ _ (k+1)]
    exact ⟨rfl,rfl⟩

end Gates.Routes
end
