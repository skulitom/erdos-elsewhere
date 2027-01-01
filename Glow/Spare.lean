import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-052 · One spare light. -/

noncomputable section
namespace Glow.Spare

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

def robust (n : ℕ) (s : Board) : Prop := ∀ i ∈ s, fills n (s.erase i)

def inBand (n : ℕ) (mirror : Bool) (i : ℕ) : Prop :=
  let r := i/n
  let c := if mirror then n-1-i%n else i%n
  (r = 0 ∧ c = 0) ∨ (r = n-1 ∧ c = n-1) ∨
    (r % 2 = 0 ∧ c % 2 = 0 ∧ (r+2 = c ∨ c+2 = r))

def onlyBands : Prop :=
  ∀ n : ℕ, 3 ≤ n → n % 2 = 1 → ∀ s : Board, legal n s → s.length = n+1 →
    (robust n s ↔ ∃ b : Bool, ∀ i < n*n, i ∈ s ↔ inBand n b i)

-- Supporting lemmas
theorem persists (n i : ℕ) (s : Board) (hi : i < n*n) (h : i ∈ s) :
    i ∈ tick n s := by simp [tick, h, hi]

theorem persists_forever (n i t : ℕ) (s : Board) (hi : i < n*n) (h : i ∈ s) :
    i ∈ after n s t := by
  induction t with
  | zero => exact h
  | succ t ih => exact persists n i _ hi ih

theorem no_wrap : near 3 2 3 = false := by decide +kernel

theorem missing_corner : tick 3 [0,2,6] = [0,1,2,3,6] := by decide +kernel

end Glow.Spare
end
