import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-126 · Where to open the line. -/

noncomputable section
namespace Tickets.Circle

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

def bestOpening : Prop :=
  ∀ n : ℕ, 1 ≤ n → ∀ w : Line, balanced n w →
    ∃ j < w.length, safe ((2*n+2)/3) (w.drop j ++ w.take j)

-- Supporting lemmas
theorem three_blocks (x n : ℕ) : (2*n+2)/3 ≤ max x (2*(n-x)) := by omega

theorem best_split (n : ℕ) :
    max ((2*n+2)/3) (2*(n-(2*n+2)/3)) = (2*n+2)/3 := by omega

theorem no_shortage (n : ℕ) (w : Line)
    (h : ∀ i ≤ w.length, T w i ≤ 0) (g : ∀ j ≤ w.length, S w j ≤ (n:ℤ)) :
    safe n w := by
  intro i j hij hj
  have := h i (hij.trans hj)
  have := g j hj
  omega

end Tickets.Circle
end
