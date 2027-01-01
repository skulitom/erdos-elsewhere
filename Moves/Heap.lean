import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-044 · The last losing heap. -/

noncomputable section
namespace Moves.Heap

def seek (xs : List ℕ) : ℕ → ℕ → ℕ
  | 0, j => j
  | t+1, j => if xs.contains j then seek xs t (j+1) else j

def mex (xs : List ℕ) := seek xs xs.length 0

def entry (g : List ℕ) (i : ℕ) := g[i]?.getD 0

def options (r n : ℕ) (g : List ℕ) : List ℕ :=
  ((List.range n).filter (fun a =>
    decide (0 < a ∧ a < n-a ∧ n-a ≤ r*a))).map fun a =>
      entry g a ^^^ entry g (n-a)

def table (r : ℕ) : ℕ → List ℕ
  | 0 => []
  | n+1 =>
    let g := table r n
    g ++ [mex (options r n g)]

def value (r n : ℕ) : ℕ := entry (table r (n+1)) n

def lastLoss : Prop :=
  ∀ r : ℕ, 2 ≤ r → ∃ N : ℕ, ∀ n ≥ N, value r n ≠ 0

-- Supporting lemmas
theorem child_bound (r a b L : ℕ) (h : b ≤ r*a)
    (hbig : (r+1)*(L-1) < a+b) : L ≤ a := by
  by_contra hsmall
  have t := Nat.mul_le_mul_left (r+1) (show a ≤ L-1 by omega)
  rw [Nat.add_mul, Nat.one_mul] at t
  omega

theorem all_zero_options (xs : List ℕ) (h : ¬ (1 : ℕ) ∈ xs) :
    mex (0 :: xs) = 1 := by
  cases xs with
  | nil => rfl
  | cons x xs =>
    have hx : ((0 : ℕ) :: x :: xs).contains 1 = false := by simpa using h
    unfold mex
    rw [List.length_cons, List.length_cons, seek, if_pos (by simp), seek]
    simp [hx, h]

theorem early_values : table 2 8 = [0,0,0,1,0,0,1,0] := by decide +kernel

theorem length_table (r n : ℕ) : (table r n).length = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [table, ih]

end Moves.Heap
end
