import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.NormNum

/-! EE-050 · How often can the odds turn?. -/

noncomputable section
namespace Curves.Waves

abbrev Rule := ℕ → Bool

def prob (n : ℕ) (a : Rule) (x : ℝ) : ℝ :=
  ((List.range (n+1)).map fun i => if a i then
    (n.choose i : ℝ) * x^i * (1-x)^(n-i) else 0).sum

def levels (n : ℕ) (a : Rule) (k : ℕ) (x : ℕ → ℝ) : Prop :=
  (∀ i ≤ k, 0 ≤ x i ∧ x i ≤ 1 ∧
    (if i % 2 = 0 then prob n a (x i) ≤ 1/4 else 3/4 ≤ prob n a (x i))) ∧
  (∀ i < k, x i < x (i+1))

def swingBound : Prop :=
  ∃ N : ℕ, ∀ n ≥ N, ∀ a : Rule, ∀ k : ℕ, ∀ x : ℕ → ℝ,
    levels n a k x → 25*k^2 ≤ 49*n

-- Supporting lemmas
theorem separation (x y : ℝ) (hx : x ≤ 1/4) (hy : 3/4 ≤ y) :
    1/2 ≤ y-x := by linarith

def middle : Rule := fun i => i == 1 || i == 2

theorem three_curve (x : ℝ) : prob 3 middle x = 3*x*(1-x) := by
  norm_num [prob, middle, List.range_succ, Nat.choose]
  ring

theorem there_and_back : levels 3 middle 2 (fun i => (i:ℝ)/2) := by
  constructor
  · intro i hi
    have : i = 0 ∨ i = 1 ∨ i = 2 := by omega
    rcases this with rfl | rfl | rfl <;> norm_num [three_curve]
  · intro i _
    push_cast
    linarith

end Curves.Waves
end
