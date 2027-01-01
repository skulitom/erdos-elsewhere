import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-127 · Split the box office. -/

noncomputable section
namespace Tickets.Drawers

abbrev Bill := Fin 3
abbrev Line := List Bill

def S (w : Line) (j : ℕ) : ℤ :=
  ((w.take j).count 1 : ℤ) - ((w.take j).count 0 : ℤ)

def T (w : Line) (i : ℕ) : ℤ :=
  ((w.take i).count 2 : ℤ) - ((w.take i).count 1 : ℤ)

def safe (r : ℕ) (w : Line) : Prop :=
  ∀ i j : ℕ, i ≤ j → j ≤ w.length → S w j + 2*T w i ≤ (r:ℤ)

def balanced (n : ℕ) (w : Line) : Prop :=
  w.length = 3*n ∧ ∀ x : Bill, w.count x = n

def assigned (k : ℕ) (rows split : List Line) : Prop :=
  List.Forall₂ List.Perm rows split ∧
  ∀ i < k, safe 2 (split.map fun row => row[i]?.getD 0)

def twoInEach : Prop :=
  ∀ k : ℕ, 1 ≤ k → ∀ rows : List Line, (∀ row ∈ rows, row.length = k) →
    (∃ n, balanced n rows.flatten) → safe 0 rows.flatten →
      ∃ split, assigned k rows split

-- Supporting lemmas
theorem three_suffice (w : Line)
    (a : ∀ j ≤ w.length, S w j ≤ 1) (b : ∀ i ≤ w.length, T w i ≤ 1) :
    safe 3 w := by
  intro i j hij hj
  have h := a j hj
  have g := b i (hij.trans hj)
  omega

theorem must_find_two (w : Line) (h : safe 0 w) (he : S w w.length = 0)
    (i : ℕ) (hi : i ≤ w.length) : T w i ≤ 0 := by
  have := h i w.length hi le_rfl
  omega

theorem bad_drawer : ¬safe 1 [0,2,1] := by
  intro h
  have := h 2 3 (by decide) (by decide)
  exact (by decide +kernel : ¬ (S [0,2,1] 3 + 2*T [0,2,1] 2 ≤ (1:ℤ))) this

end Tickets.Drawers
end
