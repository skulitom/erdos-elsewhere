import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.List.Permutation
import Mathlib.Tactic.NormNum
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Data.Real.Sqrt

/-! EE-566 · The cost of a common junction. -/

noncomputable section
namespace Kruskal.Correction

abbrev Edge := ℕ × ℕ

def edges (m n : ℕ) := (List.range m).flatMap fun i =>
  (List.range n).map fun j => (i,j)

-- The right vertex j has internal label m+j.
def forest (m : ℕ) : List Edge → (ℕ → ℕ) → List Edge
  | [], _ => []
  | e::es, c =>
    let a := c e.1
    let b := c (m+e.2)
    if a = b then forest m es c
    else e :: forest m es (fun i => if c i = b then a else c i)

def outcomes (m n : ℕ) := (edges m n).permutations'.map fun es => forest m es id

def degree (v : List Edge) (j : ℕ) := (v.filter fun e => e.2 == j).length

def hubs (n : ℕ) (v : List Edge) :=
  ((List.range n).filter fun j => decide (3 ≤ degree v j)).length

def chance (n : ℕ) : ℝ :=
  (((outcomes 3 n).filter fun v => hubs n v == 1).length : ℝ) / (outcomes 3 n).length

def leading := (3:ℝ)*Real.sqrt Real.pi/2*(1/Real.sqrt 2 - 1/Real.sqrt 3)
def errorTerm (n : ℕ) := (n:ℝ)*chance n - leading*Real.sqrt n

def decreases : Prop :=
  (∀ n : ℕ, 1 ≤ n → errorTerm (n+1) < errorTerm n) ∧
    ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n : ℕ, N ≤ n → |errorTerm n - 7/24| < ε

-- Supporting lemmas
theorem one : chance 1 = 1 := by
  have h : ((outcomes 3 1).filter fun v => hubs 1 v == 1).length = 6 := by decide +kernel
  have g : (outcomes 3 1).length = 6 := by decide +kernel
  norm_num [chance,h,g]
theorem upper (t : ℝ) : (1-t)*(1+t-t^2) = 1-2*t^2+t^3 := by ring
theorem lower (t : ℝ) : (1-t)^2*(1+2*t) = 1-3*t^2+2*t^3 := by ring
theorem difference (t : ℝ) :
    (1-2*t^2+t^3)-(1-3*t^2+2*t^3) = (1-t)*t^2 := by ring
theorem coefficient : (3:ℝ)*(1/4-1/6+1/8-1/9) = 7/24 := by norm_num

end Kruskal.Correction
end
