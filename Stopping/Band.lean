import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.NormNum

/-! EE-077 · Skip a rank. -/

noncomputable section
namespace Stopping.Band

abbrev Targets := ℕ → Bool

def payoff (n : ℕ) (s : Targets) (t j : ℕ) : ℚ :=
  ((List.range n).map fun k => if s k then
    (Nat.choose k j : ℚ) * Nat.choose (n-1-k) (t-1-j) else 0).sum /
    Nat.choose n t

/-- Value with r observations left and a known horizon n. -/
def value (n : ℕ) (s : Targets) : ℕ → ℚ
  | 0 => 0
  | r+1 =>
    let t := n-r
    let later := value n s r
    ((List.range t).map fun j => max (payoff n s t j) later).sum / t

def win (n : ℕ) (s : Targets) := value n s n

def size (n : ℕ) (s : Targets) := ((List.range n).filter s).length

def odds (i : ℕ) : Bool := i % 2 == 1

def oddHardest : Prop :=
  ∀ m : ℕ, 0 < m → ∀ s : Targets,
    size (2*m+1) s = m → win (2*m+1) odds ≤ win (2*m+1) s

-- Supporting lemmas
def beforeLast (n j : ℕ) (s : Targets) : ℚ :=
  ((if s j then ((n-1-j : ℕ) : ℚ) else 0) +
    (if s (j+1) then ((j+1 : ℕ) : ℚ) else 0)) / n

theorem odd_pair (k : ℕ) : odds (2*k) = false ∧ odds (2*k+1) = true := by
  simp [odds, Nat.add_mod]

theorem from_even (n k : ℕ) :
    beforeLast n (2*k) odds = ((2*k+1 : ℕ) : ℚ) / n := by
  simp [beforeLast, (odd_pair k).1, (odd_pair k).2]

theorem from_odd (n k : ℕ) :
    beforeLast n (2*k+1) odds = ((n-1-(2*k+1) : ℕ) : ℚ) / n := by
  have h : odds (2*k+1+1) = false := by
    rw [show 2*k+1+1 = 2*(k+1) by omega]
    exact (odd_pair (k+1)).1
  simp [beforeLast, (odd_pair k).2, h]

theorem seven : size 7 odds = 3 := by decide

end Stopping.Band
end
