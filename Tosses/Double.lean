import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Algebra.BigOperators.Group.List.Basic

/-! EE-524 · How much does doubling the die cost? -/

noncomputable section
namespace Tosses.Double

def residue (m n : ℕ) :=
  ((List.range (n+1)).map fun j => (n.choose j) % m).sum
def waitCost (m h : ℕ) :=
  ((List.range h).map fun n => (residue m n : ℝ)/2^n).sum
def errorSq (m q h : ℕ) :=
  (q : ℝ)*(waitCost (2*m) h - waitCost m h - 1)^2
def scale (m q : ℕ) := 2^q ≤ m ∧ m < 2^(q+1)
def oneMoreToss : Prop :=
  (∃ C : ℝ, ∀ m q, 1 ≤ q → scale m q → ∃ H, ∀ h, H ≤ h → errorSq m q h ≤ C) ∧
  (∀ Q, ∃ m q, Q ≤ q ∧ scale m q ∧ ∃ δ : ℝ, 0 < δ ∧ ∃ H, ∀ h, H ≤ h → 1/16 + δ ≤ errorSq m q h)

-- Supporting lemmas
theorem parity (m x : ℕ) (p : 0 < m) :
    x%(2*m) = x%m ∨ x%(2*m) = x%m+m := by
  have h : x%(2*m)%m = x%m := Nat.mod_mod_of_dvd x (by exact dvd_mul_left m 2)
  have b := Nat.mod_lt x (show 0 < 2*m by omega)
  by_cases t : x%(2*m) < m
  · left
    rwa [Nat.mod_eq_of_lt t] at h
  · right
    rw [Nat.mod_eq_sub_mod (by omega), Nat.mod_eq_of_lt (by omega)] at h
    omega
theorem small : residue 2 3 = 4 ∧ residue 4 4 = 4 := by decide +kernel
theorem offset (m h : ℕ) : waitCost m (h+1) =
    waitCost m h + (residue m h : ℝ)/2^h := by
  unfold waitCost
  rw [List.range_succ, List.map_append, List.sum_append]
  simp
theorem encase (m n : ℕ) (p : 0 < m) : residue m n ≤ (n+1)*m := by
  have h (xs : List ℕ) :
      (xs.map (fun j => n.choose j % m)).sum ≤ xs.length*m := by
    induction xs with
    | nil => simp
    | cons a t ih =>
      simp only [List.map_cons, List.sum_cons, List.length_cons, Nat.add_mul, one_mul]
      have := Nat.mod_lt (n.choose a) p
      omega
  simpa [residue] using h (List.range (n+1))

end Tosses.Double
end
