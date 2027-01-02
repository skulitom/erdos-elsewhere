import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-! EE-592 · How many dense square-zero signings? -/

noncomputable section
namespace Cancellations.Entropy

abbrev Board := ℕ → ℕ → ℤ
abbrev Cell := ℕ × ℕ

def cells (n : ℕ) : List Cell :=
  (List.range n).flatMap fun j => (List.range j).map fun i => (i,j)

-- Only entries above the diagonal are read.
def power (A : Board) : ℕ → Board
  | 0 => fun i j => if i = j then 1 else 0
  | k+1 => fun i j => ((List.range j).map fun h => power A k i h * A h j).sum


def free (m : ℕ) :=
  (cells (2*m)).filter fun e => e.1 != 0 && !(e.1+1 == e.2 && e.2%2 == 0)

def subsets : List Cell → List (List Cell)
  | [] => [[]]
  | x::xs => let R := subsets xs; R ++ R.map (x :: ·)

def board (N : List Cell) : Board := fun i j =>
  if i+1 = j ∧ j%2 = 0 then 0 else if (i,j) ∈ N then -1 else 1

def total (m : ℕ) :=
  ((subsets (free m)).filter fun N =>
    (cells (2*m)).all fun e => power (board N) 2 e.1 e.2 == 0).length

def entropy : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ M : ℕ, 1 ≤ M ∧
    ∀ m : ℕ, M ≤ m →
      |Real.log (total m) / (Real.log 2 * (m:ℝ)^2) - 1/2| < ε

-- Supporting lemmas
theorem first : total 1 = 1 := by decide +kernel
theorem next : total 2 = 2 := by decide +kernel
set_option maxHeartbeats 3000000 in
theorem sixVertices : total 3 = 12 := by decide +kernel
theorem signs : (free 3).length = 8 := by decide +kernel
theorem cube : power (board [(2,3)]) 2 0 3 = 0 := by decide +kernel
theorem gap (m : ℕ) : (m+1)*m = m*(m-1) + 2*m := by
  cases m with
  | zero => rfl
  | succ p => rw [Nat.succ_sub_one]; ring

end Cancellations.Entropy
end
