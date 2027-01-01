import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-153 · The price of one transfer. -/

noncomputable section
namespace Express.Miles

abbrev Network := List (ℕ × ℕ)

def valid (n : ℕ) (e : Network) : Prop :=
  e.Nodup ∧ ∀ a ∈ e, a.1 < a.2 ∧ a.2 < n

def connects (n : ℕ) (e : Network) : Prop :=
  ∀ i j : ℕ, i < j → j < n →
    (i,j) ∈ e ∨ ∃ k : ℕ, i < k ∧ k < j ∧ (i,k) ∈ e ∧ (k,j) ∈ e

def miles (e : Network) := (e.map fun a => a.2 - a.1).sum

def middleCost : Prop :=
  ∀ d : ℕ, 1 ≤ d → ∀ e, valid (2^d-1) e → connects (2^d-1) e →
    2^(d-1) * (2^d-1-d) ≤ miles e

-- Supporting lemmas
theorem neighbors (n : ℕ) (e : Network) (h : connects n e) (i : ℕ) (hi : i+1 < n) :
    (i,i+1) ∈ e := by
  rcases h i (i+1) (by omega) hi with a | ⟨k,hk,gk,_⟩
  · exact a
  · omega

def price : ℕ → ℕ
  | 0 => 0
  | k+1 => 2 * price k + 2^k * (2^k - 1)

theorem formula (d : ℕ) : 2 * price d + 2^d * (1+d) = 2^d * 2^d := by
  induction d with
  | zero => rfl
  | succ k ih =>
    have h : 1 ≤ (2:ℕ)^k := Nat.one_le_pow _ _ (by decide)
    have hg : 2^k - 1 + 1 = (2:ℕ)^k := by omega
    rw [price,pow_succ]
    nlinarith [congrArg ((2:ℕ)^k * ·) hg]

theorem seven : price 3 = 16 := by decide

end Express.Miles
end
