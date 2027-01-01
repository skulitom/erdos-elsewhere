import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.List.Permutation

/-! EE-096 · A little more likely to cycle. -/

noncomputable section
namespace Reunion.Cycle

abbrev Relation := ℕ → ℕ → Bool

def admissible (n : ℕ) (r : Relation) : Prop :=
  (∀ i < n, r i i = false) ∧
  (∀ i < n, ∀ j < n, ∀ k < n, r i j = true → r j k = true → r i k = true) ∧
  (∀ i < 3, ∀ j < 3, r i j = false)

def earlier (w : List ℕ) (i j : ℕ) : Bool := decide (w.idxOf i < w.idxOf j)

def orders (n : ℕ) (r : Relation) : List (List ℕ) :=
  (List.range n).permutations'.filter fun w =>
    (List.range n).all fun i =>
      (List.range n).all fun j => !(r i j) || earlier w i j

def triple (ws : List (List ℕ)) (i j k : ℕ) : ℕ :=
  (ws.filter fun w => earlier w i j && earlier w j k).length

def cycles (ws : List (List ℕ)) : ℕ :=
  let p := triple ws
  6 * (p 0 1 2 * p 1 2 0 * p 2 0 1 + p 0 2 1 * p 2 1 0 * p 1 0 2)

def cycleBound : Prop :=
  ∀ n ≥ 3, ∀ r : Relation, admissible n r →
    16 * cycles (orders n r) ≤ (orders n r).length ^ 3

-- Supporting lemmas
theorem free_baseline :
    18 * cycles (orders 3 (fun _ _ => false)) =
      (orders 3 (fun _ _ => false)).length ^ 3 := by decide +kernel

theorem rotation_excess (s : ℝ) :
    6 * ((s/3)^3 + ((1-s)/3)^3) = 1/18 + (2*s-1)^2/6 := by ring

theorem excess_nonnegative (s : ℝ) :
    1/18 ≤ 6 * ((s/3)^3 + ((1-s)/3)^3) := by
  rw [rotation_excess]
  linarith [sq_nonneg (2*s-1)]

theorem example_size : 3*234 + 3*243 = (1431 : ℕ) := by decide

theorem exact_gain :
    6 * ((234:ℝ)^3+243^3) / 1431^3 = 1/18 + 1/16854 := by norm_num

theorem example_below : 16 * (6 * (234^3+243^3)) < (1431:ℕ)^3 := by decide

end Reunion.Cycle
end
