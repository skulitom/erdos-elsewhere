import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Real.Sqrt
import Mathlib.Data.Fintype.Pi
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-! EE-135 · Requests from the back. -/

noncomputable section
namespace Shelves.Variance

abbrev Trace := List ℕ

def twice (n : ℕ) (w : Trace) : Prop :=
  w.length = 2*n ∧ (∀ x ∈ w, x < n) ∧ ∀ x < n, w.count x = 2

def untilNext (w : Trace) (i : ℕ) : Trace :=
  (w.drop (i+1) ++ w.take i).takeWhile (fun x => x != w[i]?.getD 0)

def rank (w : Trace) (i : ℕ) := (untilNext w i).eraseDups.length + 1

def readings (w : Trace) := (List.range w.length).map (rank w)

open Filter Topology
open scoped Classical

def word {n : ℕ} (p : Fin (2*n) → Fin n) := (List.ofFn p).map Fin.val

def sample (n : ℕ) :=
  (Finset.univ : Finset (Fin (2*n) → Fin n)).filter fun p => twice n (word p)

def Z {n : ℕ} (p : Fin (2*n) → Fin n) : ℝ := (readings (word p)).count n

def mean (n : ℕ) := (∑ p ∈ sample n, Z p) / ((sample n).card : ℝ)

def variance (n : ℕ) :=
  (∑ p ∈ sample n, (Z p - mean n)^2) / ((sample n).card : ℝ)

def varianceScale : Prop :=
  ∃ v : ℝ, 0 < v ∧ Tendsto (fun n : ℕ => variance n / Real.sqrt n) atTop (𝓝 v)

-- Supporting lemmas
theorem variance_nonneg (n : ℕ) : 0 ≤ variance n := by
  unfold variance
  exact div_nonneg (Finset.sum_nonneg fun _ _ => sq_nonneg _) (Nat.cast_nonneg _)

theorem max_readings : (readings [0,1,2,0,1,2]).count 3 = 6 := by decide +kernel

theorem grouped : (readings [0,0,1,1,2,2]).count 3 = 3 := by decide +kernel

end Shelves.Variance
end
