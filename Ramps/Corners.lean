import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-! EE-380 · How many ramps actually carry traffic?. -/

noncomputable section
namespace Ramps.Corners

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

def shortRuns : Walk → Bool
  | a::b::c::v => (!(a == b && b == c)) && shortRuns (b::c::v)
  | _ => true
def corners (w : Walk) := (hull w (inside w.length)).length - 2
def peak (n k : ℕ) : Prop :=
  (∃ w, bridge n w ∧ shortRuns w = true ∧ corners w = k) ∧
  (∀ w, bridge n w → shortRuns w = true → corners w ≤ k)
def cornerLaw : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ M : ℕ, ∀ m : ℕ, M ≤ m →
    ∃ k, peak (2*m) k ∧
      |(k : ℝ)^3 / (2*(m : ℝ))^2 - 9/(4*Real.pi^2)| < ε

-- Supporting lemmas
def exampleWalk := [true,false,true,true,false,true,false,false,true,false]
theorem permitted : shortRuns exampleWalk = true := by decide +kernel
theorem knots : hull exampleWalk (inside 10) = [10,9,6,4,1,0] := by decide +kernel
theorem count : corners exampleWalk = 4 := by decide +kernel
theorem scaling (h p : ℝ) : 4*(h^2*p)^3 = 9*(2*h^3*p/3)^2*p := by ring

end Ramps.Corners
end
