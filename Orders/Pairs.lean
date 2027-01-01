import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.List.Permutation

/-! EE-060 · Comparisons in parallel. -/

noncomputable section
namespace Orders.Pairs

abbrev OrderData := ℕ → ℕ → Bool

/-- Labels are in one fixed linear extension. -/
def ordered (n : ℕ) (r : OrderData) : Prop :=
  (∀ i < n, ∀ j < n, r i j = true → i < j) ∧
  (∀ i < n, ∀ j < n, ∀ k < n, r i j = true → r j k = true → r i k = true)

def prior (w : List ℕ) (i j : ℕ) : Bool := decide (w.idxOf i < w.idxOf j)

def rankings (n : ℕ) (r : OrderData) : List (List ℕ) :=
  (List.range n).permutations'.filter fun w =>
    (List.range n).all fun i =>
      (List.range n).all fun j => !(r i j) || prior w i j

def count (n : ℕ) (r : OrderData) (i j : ℕ) : ℕ :=
  ((rankings n r).filter fun w => prior w i j).length

abbrev antichain (n : ℕ) (r : OrderData) (a : List ℕ) : Prop :=
  a.Nodup ∧ (∀ i ∈ a, i < n) ∧ (∀ i ∈ a, ∀ j ∈ a, r i j = false)

def parallelPairs : Prop :=
  ∀ n : ℕ, ∀ r : OrderData, ordered n r → ∀ a : List ℕ, antichain n r a →
    ∃ m : List (ℕ × ℕ), m.length = a.length/2 ∧
      (m.flatMap fun z => [z.1,z.2]).Nodup ∧
      ∀ z ∈ m, z.1 < n ∧ z.2 < n ∧
        (rankings n r).length ≤ 4*count n r z.1 z.2 ∧
        (rankings n r).length ≤ 4*count n r z.2 z.1

-- Supporting lemmas
def three : OrderData := fun i j => i == 0 && j == 2

theorem three_orders : (rankings 3 three).length = 3 := by decide +kernel

theorem counts : count 3 three 0 1 = 2 ∧ count 3 three 1 0 = 1 := by decide +kernel

theorem upper_quarter (a b : ℕ) (h : a+b ≤ 4*b) : 4*a ≤ 3*(a+b) := by omega

end Orders.Pairs
end
