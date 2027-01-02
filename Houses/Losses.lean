import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-509 · A district loses a seat. -/

noncomputable section
namespace Houses.Losses

def seats (a b c t : ℕ) :=
  let m := a+b+c
  let x := t*a%m
  let y := t*b%m
  let z := t*c%m
  let higher := (if x < y then 1 else 0) + (if x < z then 1 else 0)
  t*a/m + if higher < (x+y+z)/m then 1 else 0

def losses (a b c : ℕ) :=
  ((List.range (a+b+c)).filter fun t => decide (seats a b c (t+1) < seats a b c t)).length

def bound (m : ℕ) :=
  (m-1)/6 - if m%12 = 8 ∨ m%12 = 10 then 1 else 0

def first (m : ℕ) := if m%2 = 0 then 2 else 1

def reversalCount : Prop :=
  (∀ a b c : ℕ, 1 ≤ a → a ≤ b → b ≤ c → losses a b c ≤ bound (a+b+c)) ∧
  (∀ m : ℕ, 5 ≤ m → let a := first m
                    let b := (m-a)/2
                    losses a b b = bound m)

-- Supporting lemmas
theorem backward : seats 1 3 3 3 = 1 ∧ seats 1 3 3 4 = 0 := by decide +kernel
theorem two_drops : losses 1 6 6 = 2 := by decide +kernel
theorem even_gap : losses 2 9 9 = 2 ∧ bound 20 = 2 := by decide +kernel
theorem shift (m : ℕ) (h : 1 ≤ m) : bound (m+12) = bound m + 2 := by
  unfold bound
  split_ifs <;> omega

end Houses.Losses
end
