import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-119 · Quiet at both ends. -/

noncomputable section
namespace Keys.Fourth

abbrev Word := List ℤ

def signed (w : Word) := ∀ a ∈ w, a = 1 ∨ a = -1

def corr (w : Word) (t : ℕ) : ℤ :=
  ((List.range (w.length-t)).map fun i => w[i]?.getD 0 * w[i+t]?.getD 0).sum

def tailEnergy (w : Word) :=
  ((List.range (w.length-1)).map fun i => corr w (i+1) ^ 2).sum

def energy (w : Word) : ℤ := (w.length : ℤ)^2 + 2 * tailEnergy w

def quiet (w : Word) : Bool := decide (2 * energy w ≤ 3 * (w.length : ℤ)^2)

def both (w : Word) : Bool :=
  (List.range w.length).all fun i =>
    quiet (w.take (i+1)) && quiet (w.drop (w.length-(i+1)))

def twoEnded : Prop :=
  ∀ k : ℕ, ∃ w : Word, k ≤ w.length ∧ signed w ∧ both w = true

-- Supporting lemmas
theorem nonneg (w : Word) : 0 ≤ tailEnergy w := by
  unfold tailEnergy
  generalize List.range (w.length-1) = L
  induction L with
  | nil => simp
  | cons a t ih =>
    simp only [List.map_cons,List.sum_cons]
    exact add_nonneg (sq_nonneg _) ih

theorem baseline (w : Word) : (w.length : ℤ)^2 ≤ energy w := by
  unfold energy
  linarith [nonneg w]

theorem pair (a b : ℤ) (ha : a = 1 ∨ a = -1) (hb : b = 1 ∨ b = -1) :
    energy [a,b] = 6 := by
  rcases ha with rfl | rfl <;> rcases hb with rfl | rfl <;> decide +kernel

def nine : Word := [1,1,-1,1,-1,-1,-1,-1,1]

set_option maxHeartbeats 800000 in
theorem example_passes : both nine = true := by decide +kernel

end Keys.Fourth
end
