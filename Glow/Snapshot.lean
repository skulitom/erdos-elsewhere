import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.List.Permutation

/-! EE-055 · The first photograph. -/

noncomputable section
namespace Glow.Snapshot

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

def countPhoto (n : ℕ) (image : Board) : ℕ :=
  ((pool n).filter fun p => tick n (rooks n p) == image).length

def photoBound : Prop :=
  ∀ m : ℕ, 2 ≤ m → ∀ image : Board, countPhoto (2*m) image ≤ 3*2^(m-2)

-- Supporting lemmas
def twoBlocks : Board := [0,1,4,5,10,11,14,15]

theorem first_image : tick 4 (rooks 4 [0,1,3,2]) = twoBlocks := by decide +kernel

theorem second_image : tick 4 (rooks 4 [1,0,2,3]) = twoBlocks := by decide +kernel

theorem third_image : tick 4 (rooks 4 [1,0,3,2]) = twoBlocks := by decide +kernel

theorem exception_image : tick 4 (rooks 4 [0,1,2,3]) ≠ twoBlocks := by decide +kernel

end Glow.Snapshot
end
