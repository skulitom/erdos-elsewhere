import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.NormNum

/-! EE-078 · How far apart should two prizes be?. -/

noncomputable section
namespace Stopping.Switch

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

def two (a b i : ℕ) : Bool := i == a || i == b

def hardest (n a b : ℕ) : Prop :=
  a < b ∧ b < n ∧ ∀ x y : ℕ, x < y → y < n → win n (two a b) ≤ win n (two x y)

def gapScale : Prop :=
  ∃ C : ℕ, 0 < C ∧ ∀ n : ℕ, 2 ≤ n → ∀ a b : ℕ, hardest n a b →
    ∀ r : ℕ, 2^r ≤ n → n < 2^(r+1) →
      (b-a)^6 ≤ C*n^2*r^3 ∧ n^2*r^3 ≤ C*(b-a)^6

-- Supporting lemmas
theorem two_swap (a b : ℕ) : two a b = two b a := by
  funext i
  simp [two, Bool.or_comm]

theorem directed_gap {n a b : ℕ} (h : hardest n a b) :
    0 < b-a ∧ b-a < n := by
  obtain ⟨h₁,h₂,_⟩ := h
  omega

theorem reflected_gap {n a b : ℕ} (h : a < b) (hb : b < n) :
    (n-1-a)-(n-1-b) = b-a := by omega

theorem equal_value {n a b c d : ℕ} (h : hardest n a b) (g : hardest n c d) :
    win n (two a b) = win n (two c d) :=
  le_antisymm (h.2.2 c d g.1 g.2.1) (g.2.2 a b h.1 h.2.1)

end Stopping.Switch
end
