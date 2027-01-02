import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-515 · Packing teams of four. -/

noncomputable section
namespace Quartets.Teams

inductive Tree where
  | tip
  | fork (l r : Tree)
open Tree

def n : Tree → ℕ
  | tip => 1
  | fork l r => n l + n r

def grow : ℕ → ℕ → Tree
  | 0, _ => tip
  | k+1, m => if m ≤ 1 then tip else fork (grow k (m/2)) (grow k (m-m/2))

def evenTree (m : ℕ) := grow m m
def pairs (m : ℕ) := m*(m-1)/2

def cross (a b : ℕ) : ℕ → ℕ
  | 0 => 1
  | k+1 => cross a b k * pairs (a-2*k) * pairs (b-2*k) / (k+1)

def pack : Tree → ℕ → ℕ
  | tip, k => if k = 0 then 1 else 0
  | fork l r, k =>
    ((List.range (k+1)).map fun i =>
      ((List.range (k-i+1)).map fun j =>
        pack l i * pack r j * cross (n l-4*i) (n r-4*j) (k-i-j)).sum).sum

def allTeams : Prop :=
  ∀ t : Tree, ∀ k : ℕ, 4*k ≤ n t → pack t k ≤ pack (evenTree (n t)) k

-- Supporting lemmas
theorem empty (t : Tree) : pack t 0 = 1 := by
  induction t with
  | tip => rfl
  | fork l r x y => simp [pack, x, y, cross, show List.range 1 = [0] from rfl]
theorem oneTeam (a b : ℕ) : cross a b 1 = pairs a*pairs b := by simp [cross]
theorem twoTeams : cross 4 4 2 = 18 := by decide +kernel
set_option maxHeartbeats 1800000 in
theorem win : pack (evenTree 8) 1 = 38 ∧ pack (evenTree 8) 2 = 19 := by decide +kernel
set_option maxHeartbeats 1800000 in
theorem contrast : pack (fork (evenTree 3) (evenTree 5)) 2 = 0 := by decide +kernel

end Quartets.Teams
end
