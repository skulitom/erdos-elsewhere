import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-! EE-288 · Can two patterns tie twice?. -/

noncomputable section
namespace Races.Bias

abbrev Word := List Bool
def balanced (m : ℕ) (x : Word) : Prop := x.length = 2*m ∧ x.count true = m

-- Proper overlaps after scaling by the probability of a whole word.
def scaled (m : ℕ) (p : ℝ) (x y : Word) : ℝ :=
  ((List.range (x.length-1)).map fun i =>
    let k := i+1
    let z := y.take k
    if x.drop (x.length-k) = z then
      p^(m-z.count true) * (1-p)^(m-z.count false)
    else 0).sum

def gap (m : ℕ) (p : ℝ) (x y : Word) :=
  scaled m p x x - scaled m p x y - scaled m p y y + scaled m p y x

def singleTie : Prop :=
  ∀ m : ℕ, 1 ≤ m → ∀ x y, balanced m x → balanced m y → x ≠ y →
    ∀ p q : ℝ, 0 < p → p < q → q < 1 → gap m p x y = 0 → gap m q x y = 0 →
      ∀ r : ℝ, 0 < r → r < 1 → gap m r x y = 0

-- Supporting lemmas
def x : Word := [false,true,true,false]
def y : Word := [true,true,false,false]

theorem factor (p : ℝ) : gap 2 p x y = (1-p)*(2*p^2-1) := by
  norm_num [gap, scaled, x, y, List.range_succ, List.count_cons]
  ring

theorem below : gap 2 (1/2) x y < 0 := by rw [factor]; norm_num
theorem above : 0 < gap 2 (3/4) x y := by rw [factor]; norm_num
theorem uniqueRoot (p q : ℝ) (hp : 0 < p) (hq : 0 < q)
    (a : 2*p^2 = 1) (b : 2*q^2 = 1) : p = q := by
  have h : (p-q)*(p+q) = 0 := by nlinarith
  exact sub_eq_zero.mp ((mul_eq_zero.mp h).resolve_right (by linarith))

end Races.Bias
end
