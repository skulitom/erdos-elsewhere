import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-167 · The quietest frame. -/

noncomputable section
namespace Runners.Quiet

def position (b : ℕ → ℤ) (i t : ℕ) : ℤ := b i + (i : ℤ)*t

def gap (b : ℕ → ℤ) (i : ℕ) := b i - b (i+1)

def saved (n : ℕ) (b : ℕ → ℤ) (t : ℕ) : ℕ :=
  n - (((List.range n).map fun i => position b i t).eraseDups.length)

def inWindow (n : ℕ) (b : ℕ → ℤ) : Prop :=
  ∀ i ∈ List.range (n-1), 0 ≤ gap b i ∧ gap b i < (n : ℤ)

def alwaysCrowded : Prop :=
  ∃ c : ℝ, 0 < c ∧ ∀ N : ℕ, ∃ n ≥ N, ∃ b, inWindow n b ∧
    ∀ t < n, c*(n : ℝ) ≤ (saved n b t : ℝ)

-- Supporting lemmas
def trial (i : ℕ) : ℤ := ([0,0,-2,-2,-8,-12,-18] : List ℤ)[i]?.getD 0

theorem permitted : inWindow 7 trial := by unfold inWindow; decide +kernel

theorem film : (List.range 7).map (saved 7 trial) = [2,2,2,3,2,2,2] := by decide +kernel

theorem minimum : ∀ t < 7, 2 ≤ saved 7 trial t := by
  have h : ∀ t ∈ List.range 7, 2 ≤ saved 7 trial t := by decide +kernel
  exact fun t ht => h t (List.mem_range.mpr ht)

theorem reverseGap (m : ℤ) (b : ℕ → ℤ) (i : ℕ) :
    gap (fun j => -b j - m*j) i = m - gap b i := by
  unfold gap; push_cast; ring

end Runners.Quiet
end
