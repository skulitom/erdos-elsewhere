import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-! EE-378 · One ramp against them all. -/

noncomputable section
namespace Ramps.Leverage

abbrev Walk := List Bool
def bridge (n : ℕ) (w : Walk) := w.length = n ∧ w.count true = w.count false
def height (w : Walk) (i : ℕ) : ℤ := 2*((w.take i).count true : ℤ) - i
-- Stack of times from right to left. Retain only strict decreases of slope.
def push (w : Walk) (j : ℕ) : List ℕ → List ℕ
  | y::x::xs =>
    if (height w y-height w x)*(j-y : ℕ) > (height w j-height w y)*(y-x : ℕ)
    then j::y::x::xs else push w j (x::xs)
  | xs => j::xs
def inside (n : ℕ) := (List.range (n-1)).map (·+1)
def hull (w : Walk) (s : List ℕ) :=
  let times := (inside w.length).filter (fun x => s.contains x)
  (times ++ [w.length]).foldl (fun st j => push w j st) [0]
def energy (w : Walk) : List ℕ → ℝ
  | y::x::xs => ((height w y-height w x : ℤ) : ℝ)^2 / (y-x : ℕ) + energy w (x::xs)
  | _ => 0
def score (w : Walk) (s : List ℕ) := energy w (hull w s)
def full (w : Walk) := score w (inside w.length)

def single (w : Walk) : ℝ :=
  ((inside w.length).map fun i => score w [i]).foldl max 0
def logRatio : Prop :=
  ∃ C : ℝ, 0 ≤ C ∧ ∀ m : ℕ, 1 ≤ m →
    let t := Real.log (2*(m : ℝ))/2
    (∀ w, bridge (2*m) w → 0 < single w → full w / single w ≤ t+C) ∧
      ∃ w, bridge (2*m) w ∧ 0 < single w ∧ t-C ≤ full w / single w

-- Supporting lemmas
def road := [true,false,true,false,true,true,false,true,false,true,false,false,true,false,true,false]
theorem allTimes : hull road (inside 16) = [16,15,10,6,1,0] := by decide +kernel
theorem firstOnly : hull road [1] = [16,1,0] := by decide +kernel
theorem heights : [1,6,10,15].map (height road) = [1,2,2,1] := by decide +kernel
theorem quotient : (1+1/5+0+1/5+1 : ℝ) / (16/15) = 9/4 := by norm_num

end Ramps.Leverage
end
