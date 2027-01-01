import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.NormNum

/-! EE-076 · The easiest targets. -/

noncomputable section
namespace Stopping.Edges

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

def best (n : ℕ) (s : Targets) : Prop :=
  ∀ t : Targets, size n t = size n s → win n t ≤ win n s

def blockMax : Prop :=
  ∀ n : ℕ, ∀ s : Targets, 0 < size n s → best n s →
    ∀ i j k : ℕ, i ≤ j → j ≤ k → k < n →
      s i = true → s k = true → s j = true

-- Supporting lemmas
theorem zero_left (n : ℕ) (s : Targets) : value n s 0 = 0 := by rfl

theorem clipped (p v : ℚ) (h : p ≤ v) : max p v = v := max_eq_right h

theorem next_below {p q u v : ℚ} (h : p ≤ v) (h' : q ≤ v)
    (hu : 0 ≤ u) (hv : u ≤ 1) : u*p+(1-u)*q ≤ v := by
  nlinarith [mul_nonneg hu (sub_nonneg.mpr h), mul_nonneg (sub_nonneg.mpr hv) (sub_nonneg.mpr h')]

theorem middle_size : size 6 (fun i => decide (1 ≤ i ∧ i ≤ 4)) = 4 := by decide

end Stopping.Edges
end
