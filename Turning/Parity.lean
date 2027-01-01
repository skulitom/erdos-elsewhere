import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FieldSimp

/-! EE-083 · A parity test for nearly centered turns. -/

noncomputable section
namespace Turning.Parity

abbrev RootsAt := ℕ → ℝ

def ordered (n : ℕ) (x : RootsAt) : Prop :=
  ∀ i j : ℕ, i < j → j < n → x i < x j

def force (n : ℕ) (x : RootsAt) (t : ℝ) : ℝ :=
  ((List.range n).map fun i => 1/(t-x i)).sum

def mid (x : RootsAt) (i : ℕ) := (x i + x (i+1))/2

def bias (n : ℕ) (x : RootsAt) (i : ℕ) := force n x (mid x i)

def centers (n : ℕ) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ x : RootsAt, ordered n x ∧
    ∀ i < n-1, ∃ c : ℝ, x i < c ∧ c < x (i+1) ∧ force n x c = 0 ∧
      |c - mid x i| < ε * (x (i+1) - x i)

def evenOnly : Prop := ∀ n : ℕ, 2 ≤ n → (centers n ↔ n % 2 = 0)

-- Supporting lemmas
def limiting (t : ℝ) := 2/t + 1/(t-1) + 1/(t-3/2) + 2/(t-5/2)

theorem left : limiting (1/2) = 0 := by norm_num [limiting]

theorem middle : limiting (5/4) = 0 := by norm_num [limiting]

theorem right : limiting 2 = 0 := by norm_num [limiting]

theorem three_bound {a : ℝ} (ha : 0 < a) (hb : a ≤ 1) :
    0 < 1/(a+4/7) + 1/(4/7) + 1/(4/7-1) := by
  have h := one_div_le_one_div_of_le (by linarith : 0 < a+4/7)
    (by linarith : a+4/7 ≤ 11/7)
  linarith

theorem gap_error (c : ℝ) (h : 4/7 < c) : 1/14 < c - 1/2 := by linarith

end Turning.Parity
end
