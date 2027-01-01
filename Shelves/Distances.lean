import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Fintype.Pi

/-! EE-133 · How many shelf profiles?. -/

noncomputable section
namespace Shelves.Distances

abbrev Trace := List ℕ

def twice (n : ℕ) (w : Trace) : Prop :=
  w.length = 2*n ∧ (∀ x ∈ w, x < n) ∧ ∀ x < n, w.count x = 2

def untilNext (w : Trace) (i : ℕ) : Trace :=
  (w.drop (i+1) ++ w.take i).takeWhile (fun x => x != w[i]?.getD 0)

def rank (w : Trace) (i : ℕ) := (untilNext w i).eraseDups.length + 1

def readings (w : Trace) := (List.range w.length).map (rank w)

def histogram (n : ℕ) (w : Trace) :=
  (List.range n).map fun i => (readings w).count (i+1)

open scoped Classical

def word {n : ℕ} (p : Fin (2*n) → Fin n) := (List.ofFn p).map Fin.val

def H (n : ℕ) : ℕ :=
  (((Finset.univ : Finset (Fin (2*n) → Fin n)).filter
    (fun p => twice n (word p))).image (fun p => histogram n (word p))).card

def fullRate : Prop :=
  ∀ a b : ℕ, 4*a < 27*b → ∃ N : ℕ, ∀ n ≥ N, a^n ≤ b^n * H n

-- Supporting lemmas
theorem positive (w : Trace) (i : ℕ) : 1 ≤ rank w i := by
  unfold rank
  omega

theorem mass (n : ℕ) (w : Trace) (h : twice n w) : (readings w).length = 2*n := by
  simp [readings,h.1]

theorem slots (n : ℕ) (w : Trace) : (histogram n w).length = n := by
  simp [histogram]

theorem four : histogram 4 [0,0,1,1,2,3,3,2] = [3,1,1,3] := by decide +kernel

end Shelves.Distances
end
