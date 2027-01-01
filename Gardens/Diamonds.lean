import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-115 · A square garden without edges. -/

noncomputable section
namespace Gardens.Diamonds

def delta (n a b : ℕ) : ℕ :=
  min (a-b + (b-a)) (n - (a-b + (b-a)))

def reaches (n : ℕ) (p : ℕ × ℕ) (i x y : ℕ) : Prop :=
  delta n p.1 x + delta n p.2 y ≤ i

def covers (k n : ℕ) (p : ℕ → ℕ × ℕ) : Prop :=
  (∀ i < k, (p i).1 < n ∧ (p i).2 < n) ∧
  ∀ x < n, ∀ y < n, ∃ i < k, reaches n (p i) i x y

def quadraticWaste : Prop :=
  ∃ C : ℕ, ∀ k : ℕ, 1 ≤ k → ∃ n : ℕ, 1 ≤ n ∧
    2*k^3+k ≤ 3*(n^2+C*k^2) ∧ ∃ p, covers k n p

-- Supporting lemmas
def volume : ℕ → ℕ
  | 0 => 0
  | k+1 => volume k + (2*k^2+2*k+1)

theorem cubic (k : ℕ) : 3 * volume k = 2*k^3+k := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [volume, mul_add, ih]
    ring

theorem symmetric (n a b : ℕ) : delta n a b = delta n b a := by
  unfold delta
  rw [Nat.add_comm (a-b) (b-a)]

theorem wrapped : reaches 11 (0,0) 5 8 9 := by unfold reaches delta; decide
theorem spare : volume 6 = 12^2+2 := by decide

end Gardens.Diamonds
end
