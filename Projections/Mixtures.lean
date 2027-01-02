import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-! EE-474 · Draw three points, then average. -/

noncomputable section
namespace Projections.Mixtures

abbrev Rule := ℕ → ℕ → ℝ
def grid (i : ℕ) : ℝ := i
def total (n : ℕ) (f : ℕ → ℝ) := ((List.range (n+1)).map f).sum
def fits (n : ℕ) (x : ℕ → ℝ) (A : Rule) :=
  (∀ j ≤ n, ∃ a b c : ℝ, ∀ i ≤ n, A i j = a+b*x i+c*(x i)^2) ∧
  ∀ i ≤ n, ∀ k : ℕ, k ≤ 2 → total n (fun j => A i j * (x j)^k) = (x i)^k
def bounded (n : ℕ) (A : Rule) (t : ℝ) :=
  ∀ i ≤ n, total n (fun j => |A i j|) ≤ t
def optimal (n : ℕ) (t : ℝ) :=
  (∃ A, fits n grid A ∧ bounded n A t) ∧
  ∀ B u, fits n grid B → bounded n B u → t ≤ u

abbrev Draw := ℝ × ℕ × ℕ × ℕ
def basis (a b c i j : ℕ) : ℝ :=
  if j = a then ((grid i-grid b)*(grid i-grid c))/((grid a-grid b)*(grid a-grid c)) else 0
def triple (d : Draw) (i j : ℕ) :=
  let (w,a,b,c) := d
  w*(basis a b c i j + basis b a c i j + basis c a b i j)
def mix (l : List Draw) : Rule := fun i j => (l.map fun d => triple d i j).sum
def mixtures : Prop :=
  ∀ n : ℕ, 2 ≤ n → ∃ t, optimal n t ∧ ∃ l : List Draw,
    (l.map Prod.fst).sum = 1 ∧
    (∀ d ∈ l, 0 ≤ d.1 ∧ d.2.1 < d.2.2.1 ∧ d.2.2.1 < d.2.2.2 ∧ d.2.2.2 ≤ n) ∧
    fits n grid (mix l) ∧ bounded n (mix l) t

-- Supporting lemmas
theorem left : basis 1 2 3 0 1 = 3 := by norm_num [basis, grid]
theorem middle : basis 2 1 3 0 2 = -3 := by norm_num [basis, grid]
theorem right : basis 3 1 2 0 3 = 1 := by norm_num [basis, grid]
theorem weights : (1:ℝ)/20+9/20+9/20+1/20 = 1 := by norm_num
theorem extrapolate (a b c : ℝ) :
    3*(a+b+c)-3*(a+2*b+4*c)+(a+3*b+9*c) = a := by ring

end Projections.Mixtures
end
