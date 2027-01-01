import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-241 · How many slopes can look steep?. -/

noncomputable section
namespace Trends.Threshold

abbrev Steps := List Bool

def bridge (n : ℕ) (w : Steps) : Prop := w.length = 2*n ∧ w.count true = n

def h (w : Steps) (i : ℕ) : ℤ := 2*((w.take i).count true : ℤ) - i

def pairs (w : Steps) :=
  (List.range (w.length+1)).flatMap fun j => (List.range j).map fun i => (i,j)

def hits (w : Steps) (a b : ℤ) : ℕ :=
  ((pairs w).filter fun p =>
    a * ((p.2 : ℤ) - p.1) ≤ b * (h w p.2 - h w p.1)).length

def ramp (n : ℕ) : Steps :=
  List.replicate (n/2) false ++ List.replicate n true ++ List.replicate (n-n/2) false

def rampWins : Prop :=
  ∀ n w, bridge n w → ∀ a b : ℤ, 0 < b → b ≤ 3*a → a ≤ b →
    hits w a b ≤ hits (ramp n) a b

-- Supporting lemmas
def splitClimb : Steps := [false,false,false,true,true,true,true,false,true,true,true,false,false,false]

theorem third : hits (ramp 4) 1 3 = 19 := by decide +kernel
theorem centered : hits (ramp 7) 1 14 = 72 := by decide +kernel
theorem improves : hits splitClimb 1 14 = 73 := by decide +kernel
theorem restriction (u d : ℤ) : (u+d ≤ 3*(u-d)) ↔ 2*d ≤ u := by omega

end Trends.Threshold
end
