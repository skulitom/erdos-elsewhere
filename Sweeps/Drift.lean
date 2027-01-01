import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-! EE-147 · How far can an average travel?. -/

noncomputable section
namespace Sweeps.Drift

abbrev State := ℕ → ℝ

def avg (i : ℕ) (x : State) : State :=
  fun j => if j = i ∨ j = i+1 then (x i + x (i+1))/2 else x j

def run (x : State) (w : List ℕ) : State := w.foldl (fun y i => avg i y) x

def start : State := fun j => if j = 0 then 1 else 0

def center (w : List ℕ) := ∑ j ∈ Finset.range (w.length+1), (j:ℝ) * run start w j

def driftLimit : Prop :=
  ∃ c : ℝ, 0 < c ∧ ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ t ≥ N,
    (∀ w : List ℕ, w.length = t → (center w)^3 ≤ (c+ε)*t) ∧
    ∃ w : List ℕ, w.length = t ∧ (c-ε)*t ≤ (center w)^3

-- Supporting lemmas
theorem mass (x : State) (i : ℕ) : avg i x i + avg i x (i+1) = x i + x (i+1) := by
  simp only [avg,or_true,true_or,if_true]
  ring

theorem loss (x : State) (i : ℕ) :
    x i ^ 2 + x (i+1)^2 - (avg i x i ^ 2 + avg i x (i+1)^2) =
      (x i - x (i+1))^2/2 := by
  simp only [avg, or_true, true_or, if_true]
  ring

theorem flow (x y j : ℝ) :
    j*(x+y)/2+(j+1)*(x+y)/2-(j*x+(j+1)*y) = (x-y)/2 := by ring

theorem monotone (x : State) (hx : Antitone x) (i : ℕ) : Antitone (avg i x) := by
  intro a b hab
  have h := hx (Nat.le_succ i)
  unfold avg
  split_ifs with ha hb hb
  · exact le_rfl
  · have := hx (show a ≤ i by omega)
    linarith
  · have := hx (show i+1 ≤ b by omega)
    linarith
  · exact hx hab

end Sweeps.Drift
end
