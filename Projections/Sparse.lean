import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-476 · Four readings for an arbitrary grid. -/

noncomputable section
namespace Projections.Sparse

abbrev Rule := ℕ → ℕ → ℝ
def grid (i : ℕ) : ℝ := i
def total (n : ℕ) (f : ℕ → ℝ) := ((List.range (n+1)).map f).sum
def fits (n : ℕ) (x : ℕ → ℝ) (A : Rule) :=
  (∀ j ≤ n, ∃ a b c : ℝ, ∀ i ≤ n, A i j = a+b*x i+c*(x i)^2) ∧
  ∀ i ≤ n, ∀ k : ℕ, k ≤ 2 → total n (fun j => A i j * (x j)^k) = (x i)^k
def bounded (n : ℕ) (A : Rule) (t : ℝ) :=
  ∀ i ≤ n, total n (fun j => |A i j|) ≤ t
def readsOnly (n : ℕ) (A : Rule) (l : List ℕ) :=
  ∀ j ≤ n, j ∉ l → ∀ i ≤ n, A i j = 0

def fourReadings : Prop :=
  ∀ n : ℕ, 2 ≤ n → ∀ x : ℕ → ℝ, (∀ i j : ℕ, i < j → j ≤ n → x i < x j) →
    ∃ A, fits n x A ∧ bounded n A (3/2) ∧
      ∃ l : List ℕ, l.length ≤ 4 ∧ readsOnly n A l

-- Supporting lemmas
theorem constants (r : ℝ) : -r+1-1+r = 0 := by ring
theorem linear (r : ℝ) : (-r)*(-1)+(-r)-r+r*1 = 0 := by ring
theorem quadratic (r : ℝ) : (-r)*(-1)^2+(-r)^2-r^2+r*1^2 = 0 := by ring
theorem ceiling (r : ℝ) : 2*r ≤ 1+r^2 := by nlinarith [sq_nonneg (1-r)]
theorem slack (r : ℝ) : 1+r^2-2*r = (1-r)^2 := by ring

end Projections.Sparse
end
