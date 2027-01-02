import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.NormNum

/-! EE-538 · The fewest ways to fill in the pluses. -/

noncomputable section
namespace Minuses.Sparse

abbrev Cell := ℕ × ℕ
abbrev Picture := ℕ × List Cell

-- Rows of a monotone triangle in zero-based column labels.
def above : List ℕ → List (List ℕ)
  | [] => [[]]
  | [_] => [[]]
  | a::b::bs => (List.range (b+1-a)).flatMap fun d =>
      ((above (b::bs)).filter fun v => v.all fun i => decide (a+d < i)).map
        fun v => (a+d)::v

-- Keep the first-row column and every negative site.
def pictures : ℕ → List ℕ → List Picture
  | 0, b => [(b.headD 0, [])]
  | k+1, b => (above b).flatMap fun v =>
      let neg := (v.filter fun j => !(b.contains j)).map fun j => (k+1,j)
      (pictures k v).map fun p => (p.1,neg ++ p.2)

def allPics (n : ℕ) := pictures (n-1) (List.range n)

def same (v w : List Cell) := v.all w.contains && w.all v.contains
def completions (n : ℕ) (s : List Cell) :=
  ((allPics n).filter fun p => same p.2 s).length

def proposed (m : ℕ) := (m*m+m+1)*m.factorial
def sparseMin : Prop :=
  ∀ n k : ℕ, 2 ≤ k → k+2 ≤ n →
    let c := proposed (n-k-2)
    (∃ s : List Cell, s.Nodup ∧ s.length = k ∧ completions n s = c) ∧
    ∀ s : List Cell, s.Nodup → s.length = k → 0 < completions n s → c ≤ completions n s

-- Supporting lemmas
theorem single : completions 3 [(1,1)] = 1 := by decide +kernel
theorem two : completions 4 [(1,1),(2,2)] = 1 := by decide +kernel
theorem sequence : (List.range 5).map proposed = [1,3,14,78,504] := by decide +kernel
theorem positive (m : ℕ) : 0 < proposed m := by
  exact Nat.mul_pos (Nat.succ_pos _) (Nat.factorial_pos m)
theorem grows (m : ℕ) : proposed m < proposed (m+1) := by
  unfold proposed
  rw [Nat.factorial_succ]
  have p := Nat.factorial_pos m
  rw [← mul_assoc]
  apply Nat.mul_lt_mul_of_pos_right _ p
  nlinarith [Nat.zero_le (m*m*m)]

end Minuses.Sparse
end
