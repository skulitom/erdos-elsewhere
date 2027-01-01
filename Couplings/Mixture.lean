import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-! EE-059 · Which die was chosen?. -/

noncomputable section
namespace Couplings.Mixture

structure Die where
  a : ℝ
  b : ℝ
  c : ℝ
  d : ℝ

def valid (q : Die) : Prop :=
  0 ≤ q.a ∧ 0 ≤ q.b ∧ 0 ≤ q.c ∧ 0 ≤ q.d ∧ q.a+q.b+q.c+q.d = 1

def pgf (q : Die) (z : ℝ) := q.a + q.b*z + q.c*z^2 + q.d*z^3

def bin (p : ℝ) : Die :=
  ⟨(1-p)^3, 3*p*(1-p)^2, 3*p^2*(1-p), p^3⟩

abbrev Mix := List (ℝ × Die)

def passes (L : Mix) (k : ℕ) : Prop :=
  ∀ z : ℝ, (3*(k:ℝ)+1) * (L.map fun r => r.1 * (pgf r.2 z)^k).sum =
    ((List.range (3*k+1)).map fun i => z^i).sum

def finiteTest : Prop :=
  ∃ K : ℕ, 1 ≤ K ∧ ∀ L : Mix, (L.map Prod.fst).sum = 1 →
    (∀ r ∈ L, 0 < r.1 ∧ valid r.2) →
    (∀ k : ℕ, 1 ≤ k → k ≤ K → passes L k) →
    ∀ r ∈ L, ∃ p : ℝ, 0 ≤ p ∧ p ≤ 1 ∧ r.2 = bin p

-- Supporting lemmas
theorem factorization (p z : ℝ) : pgf (bin p) z = (1-p+p*z)^3 := by
  unfold pgf bin
  dsimp
  ring

theorem bin_identity (p : ℝ) : (bin p).b^2 = 3*(bin p).a*(bin p).c := by
  simp only [bin]
  ring

theorem uniform_outside (p : ℝ) : (⟨1/4,1/4,1/4,1/4⟩ : Die) ≠ bin p := by
  intro h
  have t := bin_identity p
  rw [← h] at t
  norm_num at t

end Couplings.Mixture
end
