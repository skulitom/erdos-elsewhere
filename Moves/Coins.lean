import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-045 · The next tails-up trap. -/

noncomputable section
namespace Moves.Coins

def seek (xs : List ℕ) : ℕ → ℕ → ℕ
  | 0, j => j
  | t+1, j => if xs.contains j then seek xs t (j+1) else j

def mex (xs : List ℕ) := seek xs xs.length 0

def entry (g : List ℕ) (i : ℕ) := g[i]?.getD 0

def options (n : ℕ) (g : List ℕ) : List ℕ :=
  ((List.range n).filter fun d => decide (0 < d ∧ 2*d < n)).flatMap fun d =>
    [entry g (n-d), entry g (n-d) ^^^ entry g (n-2*d)]

def table : ℕ → List ℕ
  | 0 => []
  | n+1 =>
    let g := table n
    g ++ [mex (options n g)]

def value (n : ℕ) : ℕ := entry (table (n+1)) n

def boundedOvershoot : Prop :=
  ∃ C : ℕ, ∀ m : ℕ, 0 < m → value m = 0 →
    ∃ n : ℕ, 2*m ≤ n ∧ n ≤ 2*m+C ∧ value n = 0

-- Supporting lemmas
theorem return_move (m n : ℕ) (h : m < n) (h' : n < 2*m) :
    0 < n-m ∧ 2*(n-m) < n ∧ n-(n-m) = m := by omega

theorem seek_lower (xs : List ℕ) (t j : ℕ) : j ≤ seek xs t j := by
  induction t generalizing j with
  | zero => simp [seek]
  | succ t ih =>
    rw [seek]
    split
    · exact Nat.le_trans (Nat.le_succ _) (ih _)
    · exact Nat.le_refl _

theorem zero_excluded (xs : List ℕ) (h : 0 ∈ xs) : 0 < mex xs := by
  cases xs with
  | nil => simp at h
  | cons x xs =>
    have hx : (x :: xs).contains 0 = true := by simpa using h
    unfold mex
    rw [List.length_cons, seek, if_pos hx]
    exact seek_lower _ _ 1

theorem first_values : table 9 = [0,0,0,1,0,2,1,4,0] := by decide +kernel

end Moves.Coins
end
