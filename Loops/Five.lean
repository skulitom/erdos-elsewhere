import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-501 · Five bunches of marks. -/

noncomputable section
namespace Loops.Five

abbrev Marks := List ℕ
abbrev marked (m n : ℕ) (s : Marks) : Prop :=
  s.length = n ∧ s.Pairwise (· < ·) ∧ ∀ i ∈ s, i < m

def everyPair (f : ℕ → ℕ → ℕ) : Marks → List ℕ
  | [] => []
  | j::js => js.map (f j) ++ everyPair f js

-- For i < j < k the third piece crosses the seam at 0.
def results (m : ℕ) (f : ℕ → ℕ → ℕ → ℕ) : Marks → List ℕ
  | [] => []
  | i::xs => everyPair (fun j k => f (j-i) (k-j) (m+i-k)) xs ++ results m f xs

def sharp (a b c : ℕ) :=
  if 2*(max a (max b c))^2 < a^2+b^2+c^2 then 1 else 0
def count (m : ℕ) (s : Marks) := (results m sharp s).sum

def guess (n : ℕ) :=
  let q := n/5
  let r := n%5
  5*q^3 + 3*r*q^2 + ([0,0,2,5,9] : List ℕ)[r]?.getD 0*q +
    ([0,0,0,1,2] : List ℕ)[r]?.getD 0
def fiveBunches : Prop :=
  ∀ n : ℕ, 3 ≤ n →
    (∀ m ≥ n, ∀ s, marked m n s → count m s ≤ guess n) ∧
    ∃ m ≥ n, ∃ s, marked m n s ∧ count m s = guess n

-- Supporting lemmas
def five : Marks := [0,1,12,13,24,25,36,37,48,49]
def three : Marks := [0,1,2,3,20,21,22,40,41,42]
theorem examples : marked 60 10 five ∧ marked 60 10 three := by decide +kernel
theorem regular : count 5 [0,1,2,3,4] = 5 := by decide +kernel
set_option maxHeartbeats 4000000 in
theorem comparison : count 60 five = 40 ∧ count 60 three = 36 := by decide +kernel
theorem equal_sizes (q : ℕ) : guess (5*q) = 5*q^3 := by
  simp [guess, Nat.mul_div_cancel_left, Nat.mul_mod_right]
theorem slope (a b x y : ℕ) (h : a ≤ b) : a*x + b*y ≤ b*(x+y) := by
  rw [Nat.mul_add]
  exact Nat.add_le_add_right (Nat.mul_le_mul_right x h) _

end Loops.Five
end
