import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-! EE-377 · Random lanes and the spread of delay. -/

noncomputable section
namespace Ramps.Variance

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

def walks : ℕ → List Walk
  | 0 => [[]]
  | k+1 => ((walks k).map (true :: ·)) ++ ((walks k).map (false :: ·))
def values (m : ℕ) := ((walks (2*m)).filter fun w => w.count true == m).map full
def mean (a : List ℝ) := a.sum / a.length
def variance (m : ℕ) := let a := values m; mean (a.map fun x => (x-mean a)^2)
def varianceOffset : Prop :=
  ∃ c : ℝ, ∀ ε : ℝ, 0 < ε → ∃ M : ℕ, ∀ m : ℕ, M ≤ m →
    |variance m - 3*Real.log (2*(m : ℝ)) - c| < ε

-- Supporting lemmas
theorem latency (x : ℝ) : x^2+1-x = 3/4+(2*x-1)^2/4 := by ring
theorem peaks : hull [true,false,true,false] [1,2,3] = [4,3,1,0] := by decide +kernel
theorem valley : hull [false,false,true,true] [1,2,3] = [4,0] := by decide +kernel
theorem smallVariance :
    ((4:ℝ)^2 + 2^2 + 2*(4/3)^2)/6 - ((4+2+2*(4/3))/6)^2 = 149/81 := by norm_num

end Ramps.Variance
end
