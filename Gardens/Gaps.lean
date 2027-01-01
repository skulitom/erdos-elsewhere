import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Data.Fintype.Pi

/-! EE-116 · The last bare stretch. -/

noncomputable section
namespace Gardens.Gaps

open Filter Topology
open scoped Classical

def delta (n a b : ℕ) : ℕ :=
  min (a-b + (b-a)) (n - (a-b + (b-a)))

def hit {k n : ℕ} (p : Fin k → Fin n) (a : ℕ) : Prop :=
  ∃ i, delta n (p i).val a ≤ i.val

def shortGaps {k n : ℕ} (p : Fin k → Fin n) (x : ℝ) : Prop :=
  ∀ a : Fin n, ∃ j : ℕ, (k : ℝ)*j ≤ x*n ∧ hit p ((a.val+j)%n)

def plans (k n : ℕ) := (Finset.univ : Finset (Fin k → Fin n)).filter Function.Injective

def prob (k n : ℕ) (x : ℝ) : ℝ :=
  (((plans k n).filter (fun p => shortGaps p x)).card : ℝ) / (plans k n).card

def bareRunLimit : Prop :=
  ∀ n : ℕ → ℕ, (∀ k, k ≤ n k) → ∀ L : ℝ, 0 < L →
    Tendsto (fun k : ℕ => k * Real.exp (-((k:ℝ)^2 / n k))) atTop (𝓝 L) →
    ∀ x : ℝ, 0 ≤ x →
      Tendsto (fun k => prob k (n k) x) atTop (𝓝 (Real.exp (-L * Real.exp (-x))))

-- Supporting lemmas
theorem monotone {k n : ℕ} (p : Fin k → Fin n) (x y : ℝ) (h : x ≤ y)
    (hx : shortGaps p x) : shortGaps p y := by
  intro a
  obtain ⟨j,hj,hp⟩ := hx a
  exact ⟨j,hj.trans (mul_le_mul_of_nonneg_right h (by positivity)),hp⟩

theorem zero_event {k n : ℕ} (hk : 0 < k) (p : Fin k → Fin n) :
    shortGaps p 0 ↔ ∀ a : Fin n, hit p a.val := by
  constructor
  · intro h a
    obtain ⟨j,hj,hp⟩ := h a
    have hz : j = 0 := by
      by_contra he
      have hpos : (0:ℝ) < (k:ℝ)*j := by positivity
      linarith
    simpa [hz,Nat.mod_eq_of_lt a.isLt] using hp
  · intro h a
    exact ⟨0,by simp,by simpa [Nat.mod_eq_of_lt a.isLt] using h a⟩

theorem zero_value (L : ℝ) : Real.exp (-L * Real.exp (-0)) = Real.exp (-L) := by simp

end Gardens.Gaps
end
