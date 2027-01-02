import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FieldSimp

/-! EE-433 · A little below the ceiling. -/

noncomputable section
namespace Stops.Slack

def splits (s t : List ℝ) : Prop :=
  ∃ l r : List ℝ, ∃ a b : ℝ, 0 < a ∧ 0 < b ∧
    s = l ++ (a+b)::r ∧ t = l ++ a::b::r
abbrev Schedule := ℕ → List ℝ
def legal (g : Schedule) : Prop :=
  g 1 = [1] ∧ ∀ n : ℕ, 0 < n → splits (g n) (g (n+1))
def cost (s : List ℝ) : ℝ := (s.length:ℝ) * (s.map fun x => x^2).sum
def C : ℝ := 1/(2*(Real.log 2)^2)

def slack (g : Schedule) (n : ℕ) := (n:ℝ)^2 * (C - cost (g n))
def target : ℝ := 7/(288*(Real.log 2)^2)
def sharpSlack : Prop :=
  (∃ g, legal g ∧ ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n : ℕ, N ≤ n →
    target - ε < slack g n) ∧
  (∀ g, legal g → ∀ ε : ℝ, 0 < ε → ∀ N : ℕ, ∃ n : ℕ, N ≤ n ∧
    slack g n < target + ε)

-- Supporting lemmas
theorem preserve (s t : List ℝ) (h : splits s t) :
    t.length = s.length+1 ∧ t.sum = s.sum := by
  obtain ⟨l,r,a,b,_,_,rfl,rfl⟩ := h
  simp [add_assoc]
theorem saving (a b : ℝ) : (a+b)^2 - a^2 - b^2 = 2*a*b := by ring
theorem integral (x : ℝ) : (x/2)^2 = x^2/4 := by ring
theorem midpoints : cost [1/2,1/4,1/4] = 9/8 := by norm_num [cost]
theorem telescope (i : ℝ) (h : 0 < i) :
    ((2*i+1)/(2*i)) * ((2*i+2)/(2*i+1)) = (i+1)/i := by
  have u : 2*i+1 ≠ 0 := by linarith
  have v : i ≠ 0 := by linarith
  field_simp
  ring

end Stops.Slack
end
