import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-129 · How deep is a probability?. -/

noncomputable section
namespace Gates.Depth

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

def depth : Net → ℕ
  | leaf => 0
  | series a b | parallel a b => max (depth a) (depth b) + 1

def twiceHeight : Prop :=
  ∀ n m d : ℕ, m % 2 = 1 → m < 2^n → n ≤ 2^d →
    ∃ a, size a = n ∧ pass (1/2) a = (m:ℝ)/2^n ∧ depth a ≤ 2*d

-- Supporting lemmas
theorem combine (x y i j : ℕ) (a : x ≤ 2^i) (b : y ≤ 2^j) :
    x+y ≤ 2^(max i j+1) := by
  rw [pow_succ]
  have hi : 2^i ≤ (2:ℕ)^max i j := Nat.pow_le_pow_right (by decide) (le_max_left i j)
  have hj : 2^j ≤ (2:ℕ)^max i j := Nat.pow_le_pow_right (by decide) (le_max_right i j)
  omega

theorem capacity (a : Net) : size a ≤ 2^(depth a) := by
  induction a with
  | leaf => exact le_rfl
  | series x y hx hy | parallel x y hx hy => exact combine _ _ _ _ hx hy

theorem low (a : Net) : pass (1/2) (series leaf a) = pass (1/2) a / 2 := by
  simp only [pass]
  ring

theorem high (a : Net) : pass (1/2) (parallel leaf a) = (1 + pass (1/2) a) / 2 := by
  simp only [pass]
  ring

end Gates.Depth
end
