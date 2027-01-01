import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-166 · The fewest visible dots. -/

noncomputable section
namespace Runners.Frames

def position (b : ℕ → ℤ) (i t : ℕ) : ℤ := b i + (i : ℤ)*t

def gap (b : ℕ → ℤ) (i : ℕ) := b i - b (i+1)

def saved (n : ℕ) (b : ℕ → ℤ) (t : ℕ) : ℕ :=
  n - (((List.range n).map fun i => position b i t).eraseDups.length)

def total (n : ℕ) (b : ℕ → ℤ) :=
  ((List.range n).map fun t => n - saved n b t).sum

def beatQuadratic : Prop :=
  ∃ ε : ℝ, 0 < ε ∧ ∀ N : ℕ, ∃ n ≥ N, ∃ b,
    (total n b : ℝ) ≤ (5/8-ε)*(n : ℝ)^2

-- Supporting lemmas
def film (d : ℤ) (i : ℕ) := d*i-(i : ℤ)*(i-1 : ℤ)

theorem crossing (d : ℤ) (i j t : ℕ) (h : (t : ℤ) = i+(j : ℤ)-1-d) :
    position (film d) i t = position (film d) j t := by
  unfold position film
  rw [h]
  ring

theorem savings : (List.range 8).map (saved 8 (film 2)) = [2,2,3,3,4,3,3,2] := by
  decide +kernel

theorem eight : total 8 (film 2) = 42 := by decide +kernel

theorem pairBudget (k : ℕ) (h : 1 ≤ k) : 2*(k-1) ≤ k*(k-1) := by
  by_cases e : k = 1
  · simp [e]
  · exact Nat.mul_le_mul_right _ (by omega)

end Runners.Frames
end
