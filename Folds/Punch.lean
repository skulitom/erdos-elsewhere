import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-065 · One punch. -/

noncomputable section
namespace Folds.Punch

abbrev Word := List Bool

def base (n : ℕ) : List Word :=
  (List.range n).map fun i =>
    List.replicate i false ++ [true] ++ List.replicate (n-1-i) false

def grow (w : Word) (a : ℕ) : Word := (w.take a).reverse ++ w

def photos : ℕ → ℕ → List Word
  | 0, n => base n
  | k+1, n => base n ++ (List.range (n/2)).flatMap fun i =>
    (photos k (n-(i+1))).flatMap fun w =>
      [grow w (i+1), (grow w.reverse (i+1)).reverse]

def number (n : ℕ) := ((photos n n).eraseDups).length

def belowThreeHalves : Prop :=
  ∃ N : ℕ, ∀ n ≥ N, number n * 2^n < 3^n

-- Supporting lemmas
theorem base_count (n : ℕ) : (base n).length = n := by simp [base]

theorem length_grow (w : Word) (a : ℕ) (h : a ≤ w.length) :
    (grow w a).length = w.length+a := by
  simp [grow, Nat.min_eq_left h, Nat.add_comm]

theorem add_three (t : Word) : grow (false :: true :: false :: t) 3 =
    false :: true :: false :: false :: true :: false :: t := by rfl

theorem add_five (t : Word) : grow (grow (false :: true :: false :: t) 1) 4 =
    false :: true :: false :: false :: false :: false :: true :: false :: t := by rfl

end Folds.Punch
end
