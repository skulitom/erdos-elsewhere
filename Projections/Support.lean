import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-475 · How many readings are indispensable?. -/

noncomputable section
namespace Projections.Support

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
def readsOnly (n : ℕ) (A : Rule) (l : List ℕ) :=
  ∀ j ≤ n, j ∉ l → ∀ i ≤ n, A i j = 0

def positiveFraction : Prop :=
  ∃ c : ℝ, 0 < c ∧ ∀ n : ℕ, 2 ≤ n → ∀ t, optimal n t →
    ∀ A, fits n grid A → bounded n A t → ∀ l, readsOnly n A l → c*n ≤ l.length

-- Supporting lemmas
theorem expansion (a b x : ℝ) : (x-a)*(x-b) = a*b-(a+b)*x+x^2 := by ring
theorem invisible (a b : ℝ) : (a-a)*(a-b) = 0 ∧ (b-a)*(b-b) = 0 := by simp
theorem visible (a b x : ℝ) (ha : x ≠ a) (hb : x ≠ b) :
    (x-a)*(x-b) ≠ 0 := mul_ne_zero (sub_ne_zero.mpr ha) (sub_ne_zero.mpr hb)
theorem threeRoots (a b c : ℝ) (h : a = 0) (h1 : a+b+c = 0) (h2 : a+2*b+4*c = 0) :
    b = 0 ∧ c = 0 := by constructor <;> linarith

end Projections.Support
end
