import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Algebra.BigOperators.Group.List.Defs
import Mathlib.Tactic.NormNum

/-! EE-410 · One long gap or two short ones?. -/

noncomputable section
namespace Polarizers.Strays

def pass (x : ℝ) : ℝ := Real.cos (Real.pi * x / 2) ^ 2
def legal (n : ℕ) (g : List ℝ) : Prop :=
  g.length = n ∧ (∀ x ∈ g, 0 ≤ x) ∧ g.sum = 1

def after : List ℝ → List ℕ → ℝ
  | _, [] => 1
  | g, l::ls => pass (g.take l).sum * after (g.drop l) ls
def plan (m : ℕ) (ls : List ℕ) :=
  (∀ l ∈ ls, 0 < l) ∧ ls.sum = 5*m ∧ ls.length = 3*m+1
def guarantee (m : ℕ) (x : ℝ) :=
  ∃ g, legal (5*m) g ∧ ∀ ls, plan m ls → x ≤ after g ls

def twoFifths : Prop :=
  ∃ a : ℝ, 1/5 < a ∧ a < 1/3 ∧ pass a ^ 2 = pass ((1-a)/2) ∧
  ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ m : ℕ, N ≤ m →
    guarantee m (pass a ^ 2 - ε) ∧ ¬ guarantee m (pass a ^ 2 + ε)

-- Supporting lemmas
theorem balance (a : ℝ) : 3*a + 2*((1-a)/2-a) = 1 := by ring
theorem oddZones (a b c d e t : ℝ) (s : a+b+c+d+e = 1)
    (u : a+b ≤ t) (v : b+c ≤ t) (w : c+d ≤ t) (z : d+e ≤ t) :
    1-2*t ≤ a ∧ 1-2*t ≤ c ∧ 1-2*t ≤ e := by
  constructor
  · linarith
  constructor <;> linarith
theorem twoWindows (m : ℕ) (h : 1 ≤ m) : 2*(m-1)+1 = 2*m-1 := by omega
theorem splitExample (a b c d : ℝ) :
    after [a,b,c,d] [2,2] = pass (a+b) * pass (c+d) := by
  simp [after, List.take, List.drop]

end Polarizers.Strays
end
