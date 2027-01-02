import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FieldSimp

/-! EE-434 · Do efficient roads all look alike?. -/

noncomputable section
namespace Stops.Profile

def splits (s t : List ℝ) : Prop :=
  ∃ l r : List ℝ, ∃ a b : ℝ, 0 < a ∧ 0 < b ∧
    s = l ++ (a+b)::r ∧ t = l ++ a::b::r
abbrev Schedule := ℕ → List ℝ
def legal (g : Schedule) : Prop :=
  g 1 = [1] ∧ ∀ n : ℕ, 0 < n → splits (g n) (g (n+1))
def cost (s : List ℝ) : ℝ := (s.length:ℝ) * (s.map fun x => x^2).sum
def C : ℝ := 1/(2*(Real.log 2)^2)

def tail (g : Schedule) (n : ℕ) (x : ℝ) : ℝ :=
  (((g n).filter fun u => x ≤ (n:ℝ)*u).length : ℝ) / n
def tends (a : ℕ → ℝ) (c : ℝ) :=
  ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n : ℕ, N ≤ n → |a n - c| < ε
def gapProfile : Prop :=
  ∀ g, legal g → tends (fun n => cost (g n)) C →
  ∀ x : ℝ, 1/(2*Real.log 2) ≤ x → x ≤ 1/Real.log 2 →
    tends (fun n => tail g n x) (1/(x*Real.log 2)-1)

-- Supporting lemmas
theorem first : cost [1/9,4/9,4/9] = 11/9 := by norm_num [cost]
theorem second : cost [2/9,2/9,5/9] = 11/9 := by norm_num [cost]
theorem above : ([1,4,4] : List ℕ).filter (fun i => 3 ≤ i) = [4,4] ∧
    ([2,2,5] : List ℕ).filter (fun i => 3 ≤ i) = [5] := by decide +kernel
theorem endpoints (a : ℝ) (h : a ≠ 0) :
    1/((1/(2*a))*a)-1 = 1 ∧ 1/((1/a)*a)-1 = 0 := by
  constructor <;> field_simp
  ring

end Stops.Profile
end
