import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Data.Nat.Factorial.Basic

/-! EE-051 · The fairest bit on average. -/

noncomputable section
namespace Curves.Energy

abbrev Rule := ℕ → Bool

def weight (n i j : ℕ) : ℕ :=
  n.choose i * n.choose j * (i+j).factorial * (2*n-i-j).factorial

def term (n : ℕ) (a : Rule) (i j : ℕ) : ℤ :=
  if a i = a j then (weight n i j : ℤ) else -(weight n i j : ℤ)

def energy (n : ℕ) (a : Rule) : ℤ :=
  ((List.range (n+1)).map fun i =>
    ((List.range (n+1)).map fun j => term n a i j).sum).sum

def parityOptimal : Prop :=
  ∀ n : ℕ, 1 ≤ n → ∀ a : Rule, ((2*n).factorial : ℤ) ≤ energy n a

-- Supporting lemmas
theorem complement (n : ℕ) (a : Rule) (i j : ℕ) :
    term n (fun k => !a k) i j = term n a i j := by simp [term]

theorem parity_four : energy 4 (fun i => i % 2 == 1) = (8 : ℕ).factorial := by
  decide +kernel

theorem two_lower (a : Rule) : ((4 : ℕ).factorial : ℤ) ≤ energy 2 a := by
  have h : ∀ b c d : Bool, ((4 : ℕ).factorial : ℤ) ≤
      energy 2 (fun i => if i = 0 then b else if i = 1 then c else d) := by decide +kernel
  exact h (a 0) (a 1) (a 2)

end Curves.Energy
end
