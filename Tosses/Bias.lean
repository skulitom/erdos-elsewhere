import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Choose.Basic

/-! EE-523 · Does a more even coin always help? -/

noncomputable section
namespace Tosses.Bias

def coeff (m n k : ℕ) :=
  ((List.range (n+1)).map fun j => (n.choose j % m) * j.choose k).sum

def positiveTest : Prop :=
  ∀ m n : ℕ, 2 ≤ m → m ≤ n.choose (n/2) →
    (n-1)*coeff m n 1 < 4*coeff m n 2 ∧
    ∀ k : ℕ, 1 ≤ k → k < n →
      (n-k)*coeff m n k ≤ 2*(k+1)*coeff m n (k+1)

-- Supporting lemmas
theorem expansion : (List.range 5).map (coeff 5 4) = [11,22,19,8,1] := by decide +kernel
theorem first : (4-1)*coeff 5 4 1 < 4*coeff 5 4 2 := by decide +kernel
theorem derivative (x : ℝ) :
    (2+x)*(22+38*x+24*x^2+4*x^3)-4*(11+22*x+19*x^2+8*x^3+x^4) =
    10*x+10*x^2 := by ring
theorem signed (x : ℝ) (h : 0 < x) : 0 < 10*x+10*x^2 := by
  nlinarith [sq_nonneg x]

end Tosses.Bias
end
