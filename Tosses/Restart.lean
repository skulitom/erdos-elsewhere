import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Choose.Basic

/-! EE-522 · Does an optimal rule eventually repeat? -/

noncomputable section
namespace Tosses.Restart

def toss (v : List ℕ) := v.flatMap fun w => [w,2*w]

def payment (v z : List ℕ) (i : ℕ) :=
  (((v.zip z).filter fun p => p.2 == i).map Prod.fst).sum

def rest (v z : List ℕ) (m : ℕ) :=
  (((v.zip z).filter fun p => decide (m ≤ p.2)).map Prod.fst)

def balanced (v z : List ℕ) (m : ℕ) :=
  z.length = v.length ∧ ∀ i : ℕ, i < m → payment v z i = payment v z 0

-- cost is multiplied by 3^h, with h tosses available
def possible (m : ℕ) : ℕ → List ℕ → ℕ → Prop
  | 0, _, c => c = 0
  | h+1, v, c => ∃ z b, balanced (toss v) z m ∧
      possible m h (rest (toss v) z m) b ∧ c = v.sum * 3^(h+1) + b
def best (m h c : ℕ) := possible m h [1] c ∧ ∀ d, possible m h [1] d → c ≤ d

def periodicCost : Prop :=
  ∀ m : ℕ, 2 ≤ m → ∃ d a b N : ℕ, 0 < d ∧ b < 3^d ∧
    ∀ h : ℕ, N ≤ h → ∃ c, best m h c ∧ best m (h+d) (a*3^h + b*c)

-- Supporting lemmas
theorem triple (v : List ℕ) : (toss v).sum = 3*v.sum := by
  induction v with
  | nil => rfl
  | cons a v h =>
    unfold toss at *
    simp [h]
    omega
def after3 := toss (toss (toss [1]))
def assign := [4,0,0,1,4,2,3,4]
theorem equalFour : (List.range 4).map (payment after3 assign) = [4,4,4,4] := by
  decide +kernel
theorem leftOver : rest after3 assign 4 = [1,2,8] := by decide +kernel
theorem restart (u : ℝ) (h : u = 4+u/81) : u = 81/20 := by linarith
theorem seven (u : ℝ) (h : u = 5+19/243+u/729) : u = 1851/364 := by linarith

end Tosses.Restart
end
