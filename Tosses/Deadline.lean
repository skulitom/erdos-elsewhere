import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Algebra.BigOperators.Group.List.Basic

/-! EE-521 · Paying every face the same. -/

noncomputable section
namespace Tosses.Deadline

def mass (n r : ℕ) :=
  ((List.range (r+1)).map fun j => n.choose j * 2^j).sum

def canPay (n m h : ℕ) : Prop :=
  ∃ a : ℕ → ℕ → ℕ,
    (∀ j : ℕ, j ≤ n → ((List.range m).map fun i => a i j).sum ≤ n.choose j) ∧
    (∀ i : ℕ, i < m → ((List.range (n+1)).map fun j => a i j * 2^j).sum = h)

def firstScale : Prop :=
  ∀ n m r : ℕ, 2 ≤ m → (m+1)*2^n ≤ 3^n → r ≤ n →
    m*2^r ≤ mass n r → (∀ j, j < r → mass n j < m*2^j) →
    let h := (3^n/(m*2^r))*2^r
    canPay n m h ∧ ∀ y, canPay n m y → y ≤ h

-- Supporting lemmas
theorem atZero (n : ℕ) : mass n 0 = 1 := by
  simp [mass, show List.range 1 = [0] from rfl]
theorem oneMore (n r : ℕ) : mass n (r+1) = mass n r + n.choose (r+1)*2^(r+1) := by
  unfold mass
  rw [List.range_succ, List.map_append, List.sum_append]
  simp
theorem step : mass 6 1 = 13 ∧ mass 6 2 = 73 := by decide +kernel
theorem block : (3^6/(10*2^2))*2^2 = (72:ℕ) := by decide
theorem insufficient : mass 6 1 < 10*2^1 ∧ 10*2^2 ≤ mass 6 2 := by decide +kernel

end Tosses.Deadline
end
