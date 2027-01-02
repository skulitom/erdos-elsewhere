import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.NormNum

/-! EE-435 · One stop is closed. -/

noncomputable section
namespace Stops.Closure

def splits (s t : List ℝ) : Prop :=
  ∃ l r : List ℝ, ∃ a b : ℝ, 0 < a ∧ 0 < b ∧
    s = l ++ (a+b)::r ∧ t = l ++ a::b::r
abbrev Schedule := ℕ → List ℝ
def legal (g : Schedule) : Prop :=
  g 1 = [1] ∧ ∀ n : ℕ, 0 < n → splits (g n) (g (n+1))
def cost (s : List ℝ) : ℝ := (s.length:ℝ) * (s.map fun x => x^2).sum
def C : ℝ := 1/(2*(Real.log 2)^2)

def closed (s t : List ℝ) := splits t s
def excess (t : List ℝ) (n : ℕ) := (n:ℝ)*(cost t-C)
def singleClosure : Prop :=
  (∃ g, legal g ∧ ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n : ℕ, N ≤ n →
    ∀ t, closed (g n) t → excess t n < 3*C+ε) ∧
  (∀ g, legal g → ∀ ε : ℝ, 0 < ε → ∀ N : ℕ, ∃ n : ℕ, N ≤ n ∧
    ∃ t, closed (g n) t ∧ 3*C-ε < excess t n)

-- Supporting lemmas
theorem identityCost (n s p c : ℝ) :
    n*((n-1)*(s+2*p)-c) = n*(n*s-c)-n*s+2*n*(n-1)*p := by ring
theorem gain (a b : ℝ) : (a+b)^2 = a^2+b^2+2*a*b := by ring
theorem closure : closed [3/8,3/8,1/8,1/8] [6/8,1/8,1/8] := by
  exact ⟨[],[1/8,1/8],3/8,3/8,by norm_num,by norm_num,by norm_num,rfl⟩
theorem newCost : cost [6/8,1/8,1/8] = 57/32 := by norm_num [cost]

end Stops.Closure
end
