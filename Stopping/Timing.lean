import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.NormNum

/-! EE-079 · When to take the median. -/

noncomputable section
namespace Stopping.Timing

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

def median (n i : ℕ) : Bool := i == n/2

def width (n t : ℕ) : ℕ :=
  ((List.range t).filter fun j =>
    decide (value n (median n) (n-t) < payoff n (median n) t j)).length

def twoPeaks : Prop :=
  ∀ m : ℕ, let n := 2*m+1
    ∀ a b c : ℕ, 0 < a → a < b → b < c → c < n →
      a%2 = b%2 → b%2 = c%2 →
      min (width n a) (width n c) ≤ width n b

-- Supporting lemmas
theorem width_le (n t : ℕ) : width n t ≤ t := by
  simpa only [List.length_range] using
    (List.length_filter_le (fun j =>
      decide (value n (median n) (n-t) < payoff n (median n) t j)) (List.range t))

theorem reflection (t j : ℕ) (h : j < t) : t-1-(t-1-j) = j := by omega

theorem no_center (k j : ℕ) (h : j < 2*k) : 2*k-1-j ≠ j := by omega

theorem center (k : ℕ) : 2*k+1-1-k = k := by omega

theorem median_rank (k : ℕ) : median (2*k+1) k = true := by
  simp [median, show (2*k+1)/2 = k by omega]

end Stopping.Timing
end
