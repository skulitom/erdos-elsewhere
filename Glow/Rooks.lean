import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.List.Permutation
import Mathlib.Data.Real.Sqrt

/-! EE-053 · The rook clock. -/

noncomputable section
namespace Glow.Rooks

abbrev Board := List ℕ

abbrev legal (n : ℕ) (s : Board) : Prop :=
  s.Nodup ∧ s.all (fun i => decide (i < n*n)) = true

def near (n i j : ℕ) : Bool :=
  decide ((i/n = j/n ∧ (i%n+1 = j%n ∨ j%n+1 = i%n)) ∨
    (i%n = j%n ∧ (i/n+1 = j/n ∨ j/n+1 = i/n)))

def tick (n : ℕ) (s : Board) : Board :=
  (List.range (n*n)).filter fun i =>
    s.contains i || decide (2 ≤ (s.filter (near n i)).length)

def after (n : ℕ) (s : Board) : ℕ → Board
  | 0 => s
  | t+1 => tick n (after n s t)

def fills (n : ℕ) (s : Board) : Prop := (after n s (n*n)).length = n*n

def rooks (n : ℕ) (p : List ℕ) : Board :=
  (List.range n).map fun i => n*i + (p[i]?.getD 0)

def pool (n : ℕ) : List (List ℕ) :=
  (List.range n).permutations.filter fun p =>
    (after n (rooks n p) (n*n)).length == n*n

def time (n : ℕ) (p : List ℕ) : ℕ :=
  ((List.range (n*n+1)).find? (fun t =>
    (after n (rooks n p) t).length == n*n)).getD (n*n)

def mean (n : ℕ) : ℝ :=
  (((pool n).map (time n)).sum : ℕ) / ((pool n).length : ℝ)

def typicalTime : Prop :=
  ∃ c : ℝ, 0 < c ∧ ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n ≥ N,
    |mean n / (n * Real.sqrt n) - c| < ε

-- Supporting lemmas
theorem rook_count (n : ℕ) (p : List ℕ) : (rooks n p).length = n := by
  simp [rooks]

theorem sample : rooks 3 [0,2,1] = [0,5,7] := by decide +kernel

theorem slower_start : tick 3 (rooks 3 [0,2,1]) = [0,4,5,7,8] := by decide +kernel

theorem diagonal_start : tick 3 (rooks 3 [0,1,2]) = [0,1,3,4,5,7,8] := by
  decide +kernel

end Glow.Rooks
end
