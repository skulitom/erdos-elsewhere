import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-163 · Gifts on a tape. -/

noncomputable section
namespace Baskets.Ribbon

abbrev Row := List ℕ

def ranking (m : ℕ) (p : Row) : Prop :=
  p.length = 3*m ∧ p.Nodup ∧ ∀ g ∈ p, g < 3*m

def equalSize (m : ℕ) (a : Row) : Prop :=
  a.length = 3*m ∧ (∀ x ∈ a, x < 3) ∧ ∀ i ∈ List.range 3, a.count i = m

def owners (a p : Row) := p.map fun g => a[g]?.getD 3

def accepts (a p : Row) (i : ℕ) : Prop :=
  ∀ k ∈ List.range (p.length+1), ∀ j ∈ List.range 3,
    ((owners a p).take k).count j ≤ ((owners a p).take k).count i + 1

def fair (m : ℕ) (p q r a : Row) : Prop :=
  equalSize m a ∧ accepts a p 0 ∧ accepts a q 1 ∧ accepts a r 2

def cuts : Row → ℕ
  | [] => 0
  | [_] => 0
  | x :: y :: rest => (if x = y then 0 else 1) + cuts (y :: rest)

def fewCuts : Prop :=
  ∀ m : ℕ, ∀ p q r, ranking m p → ranking m q → ranking m r →
    ∃ a, fair m p q r a ∧ cuts a ≤ 2*m

-- Supporting lemmas
theorem ceiling (a : Row) : cuts a ≤ a.length - 1 := by
  induction a with
  | nil => decide
  | cons x xs ih =>
    cases xs with
    | nil => simp [cuts]
    | cons y t =>
      rw [cuts]
      simp only [List.length_cons] at *
      split <;> omega

theorem three : fair 2 [0,1,2,3,4,5] [0,2,3,1,4,5] [0,3,1,2,4,5] [0,0,1,2,2,1] ∧
    cuts [0,0,1,2,2,1] = 3 := by unfold fair equalSize accepts; decide +kernel

theorem snake : fair 3 (List.range 9) (List.range 9) (List.range 9)
    [0,1,2,2,1,0,0,1,2] ∧ cuts [0,1,2,2,1,0,0,1,2] = 6 := by
  unfold fair equalSize accepts; decide +kernel

end Baskets.Ribbon
end
