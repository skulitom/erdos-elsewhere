import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Data.Real.Sqrt

/-! EE-379 · Two ramps chosen one at a time. -/

noncomputable section
namespace Ramps.Greedy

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

def first (w : Walk) (i : ℕ) :=
  i ∈ inside w.length ∧ ∀ t ∈ inside w.length, score w [t] ≤ score w [i]
def greedyBound : Prop :=
  ∀ m : ℕ, 2 ≤ m → ∀ w, bridge (2*m) w → ∀ i, first w i →
    ∃ j ∈ inside w.length, j ≠ i ∧
      ∀ a ∈ inside w.length, ∀ b ∈ inside w.length, a ≠ b →
        2*(Real.sqrt 2 - 1)*score w [a,b] ≤ score w [i,j]

-- Supporting lemmas
def road := [true,true,false,true,false,true,true,false,true,false,false,true,false,true,false,false]
theorem middle : hull road [7,14] = [16,14,7,0] := by decide +kernel
theorem ends : hull road [2,14] = [16,14,2,0] := by decide +kernel
theorem peaks : [2,7,9,14].map (height road) = [2,3,3,2] := by decide +kernel
theorem lower (x r : ℝ) (h : r^2 = 2) :
    1+x^2-2*(r-1)*(1+x) = (x-(r-1))^2 := by nlinarith
theorem scale (x : ℝ) : 2*(Real.sqrt 2-1)*(1+x) ≤ 1+x^2 := by
  have h := lower x (Real.sqrt 2) (Real.sq_sqrt (by norm_num))
  nlinarith [sq_nonneg (x-(Real.sqrt 2-1))]

end Ramps.Greedy
end
