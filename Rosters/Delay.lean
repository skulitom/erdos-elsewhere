import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-042 · The price of sharing a calendar. -/

noncomputable section
namespace Rosters.Delay

abbrev Roster := List ℕ

def day (w : Roster) (i : ℕ) := w[i % w.length]?.getD 0

def gap (w : Roster) (i : ℕ) : ℕ :=
  1 + ((List.range w.length).find? fun j =>
    day w (i+1+j) == day w i).getD w.length

def baseline (n m : ℕ) : ℕ := m * (n/m)^2 + (n%m) * (2*(n/m) + 1)

def cost (w : Roster) : ℕ := ((List.range w.length).map fun i => gap w i ^ 2).sum

def quotas (a b c : ℕ) : Roster :=
  List.replicate a 0 ++ List.replicate b 1 ++ List.replicate c 2

def twoFifths : Prop :=
  ∀ a b c : ℕ, 0 < a → 0 < b → 0 < c →
    let n := a + b + c
    ∃ w : Roster, w.Perm (quotas a b c) ∧
      5 * cost w ≤ 5 * (baseline n a + baseline n b + baseline n c) + 2*n

-- Supporting lemmas
theorem smoothing (x y : ℕ) (h : x+2 ≤ y) :
    (x+1)^2 + (y-1)^2 + 2 ≤ x^2 + y^2 := by
  cases y with
  | zero => omega
  | succ y =>
    simp only [Nat.succ_sub_one, Nat.succ_eq_add_one]
    linarith

def ten : Roster := [0,1,2,2,1,0,2,1,2,2]

theorem ten_counts : ten.Perm (quotas 2 3 5) := by decide +kernel

theorem ten_base : baseline 10 2 + baseline 10 3 + baseline 10 5 = 104 := by decide

theorem ten_cost : cost ten = 108 := by decide +kernel

end Rosters.Delay
end
