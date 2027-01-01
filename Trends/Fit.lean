import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-244 · When two fitted lines disagree. -/

noncomputable section
namespace Trends.Fit

abbrev Steps := List Bool

def bridge (n : ℕ) (w : Steps) : Prop := w.length = 2*n ∧ w.count true = n

def h (w : Steps) (i : ℕ) : ℤ := 2*((w.take i).count true : ℤ) - i

def pairs (w : Steps) :=
  (List.range (w.length+1)).flatMap fun j => (List.range j).map fun i => (i,j)

def hits (w : Steps) (a b : ℤ) : ℕ :=
  ((pairs w).filter fun p =>
    a * ((p.2 : ℤ) - p.1) ≤ b * (h w p.2 - h w p.1)).length


def up (w : Steps) : Bool := (pairs w).length < 2*hits w 1 (w.length : ℤ)

def S (n : ℕ) (w : Steps) :=
  ((List.range (2*n+1)).map fun (i : ℕ) => ((i : ℤ)-n)*h w i).sum

def V (n : ℕ) := ((List.range (2*n+1)).map fun (i : ℕ) => ((i : ℤ)-n)^2).sum

def agreementFloor : Prop :=
  ∀ n w, 1 ≤ n → bridge n w → up w = true → 0 ≤ 6*S n w + V n

-- Supporting lemmas
theorem majority : 1445850 < 2*724228 := by decide
theorem opposite : 8*(-51552000 : ℤ) + 410139450 < 0 := by decide
theorem inside : 0 ≤ 6*(-51552000 : ℤ) + 410139450 := by decide

theorem weightStep (n k : ℤ) :
    k*(2*n+1-k) - (k+1)*(2*n+1-(k+1)) = 2*(k-n) := by ring

theorem denominator : V 4 = 60 := by decide +kernel

end Trends.Fit
end
