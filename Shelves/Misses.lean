import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-134 · Almost opposite pages. -/

noncomputable section
namespace Shelves.Misses

abbrev Trace := List ℕ

def twice (n : ℕ) (w : Trace) : Prop :=
  w.length = 2*n ∧ (∀ x ∈ w, x < n) ∧ ∀ x < n, w.count x = 2

def untilNext (w : Trace) (i : ℕ) : Trace :=
  (w.drop (i+1) ++ w.take i).takeWhile (fun x => x != w[i]?.getD 0)

def rank (w : Trace) (i : ℕ) := (untilNext w i).eraseDups.length + 1

def readings (w : Trace) := (List.range w.length).map (rank w)

def spread (n h : ℕ) (w : Trace) : Prop :=
  ∀ i < w.length, n ≤ (untilNext w i).length + 1 + h

def back (n : ℕ) (w : Trace) := (readings w).count n

def eventuallyPaired : Prop :=
  ∀ h : ℕ, ∃ N : ℕ, ∀ n ≥ N, h < n →
    (∃ w : Trace, twice n w ∧ spread n h w ∧ back n w = 2*((n+h)/(h+1))) ∧
    ∀ w : Trace, twice n w → spread n h w → 2*((n+h)/(h+1)) ≤ back n w

-- Supporting lemmas
def small : Trace := [0,1,0,2,3,4,3,1,5,2,5,4]

theorem back_three : back 6 small = 3 := by decide +kernel
theorem small_spread : spread 6 4 small := by
  intro i hi
  have h : ∀ j : Fin 12, 6 ≤ (untilNext small j.val).length + 1 + 4 := by decide +kernel
  exact h ⟨i,hi⟩

theorem one_saving : 2*((6+4)/(4+1)) = back 6 small + 1 := by decide +kernel

theorem gap_charge (g n h : ℕ) (hn : h ≤ n) (hg : 1 ≤ g) :
    g*(n-h)+g*(g-1)+g*h+g = g*n+g^2 := by
  rw [Nat.mul_sub, Nat.mul_sub, Nat.mul_one, pow_two]
  have h₁ := Nat.mul_le_mul_left g hn
  have h₂ := Nat.mul_le_mul_left g hg
  omega

end Shelves.Misses
end
