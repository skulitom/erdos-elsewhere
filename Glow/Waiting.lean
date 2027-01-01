import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-054 · The diagonal race. -/

noncomputable section
namespace Glow.Waiting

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

def diagonalFastest : Prop :=
  ∀ n : ℕ, 0 < n → ∀ s : Board, legal n s → s.length = n → fills n s →
    ∀ t < n, (after n s t).length + (n-t)*(n-t-1) ≤ n*n

-- Supporting lemmas
theorem initial (n : ℕ) (s : Board) (h : s.length = n) :
    (after n s 0).length + n*(n-1) = n*n := by
  rw [after, h]
  cases n with
  | zero => rfl
  | succ n =>
    rw [Nat.succ_sub_one]
    ring

theorem band_one : tick 3 [0,4,8] = [0,1,3,4,5,7,8] := by decide +kernel

theorem band_two : tick 3 [0,1,3,4,5,7,8] = List.range 9 := by decide +kernel

theorem three_full : after 3 [0,4,8] 2 = List.range 9 := by
  change tick 3 (tick 3 [0,4,8]) = _
  rw [band_one, band_two]

end Glow.Waiting
end
