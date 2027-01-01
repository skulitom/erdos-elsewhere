import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.List.Permutation

/-! EE-063 · Where do two rankings disagree?. -/

noncomputable section
namespace Orders.Distance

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

def unknowns (n : ℕ) (r : OrderData) : ℕ :=
  ((List.range n).map fun j => ((List.range j).filter fun i => !r i j).length).sum

def numerator (n : ℕ) (r : OrderData) : ℕ :=
  ((List.range n).map fun j =>
    ((List.range j).map fun i => 2*count n r i j*count n r j i).sum).sum

def denominator (n : ℕ) (r : OrderData) : ℕ :=
  unknowns n r * (rankings n r).length^2

def twins (n : ℕ) : OrderData := fun i j =>
  decide (i < j ∧ (i < n/2 ↔ j < n/2))

def twoChains : Prop :=
  ∀ n : ℕ, 2 ≤ n → ∀ r : OrderData, ordered n r → 0 < unknowns n r →
    numerator n (twins n) * denominator n r ≤ numerator n r * denominator n (twins n)

-- Supporting lemmas
theorem pair_bound (a b : ℕ) : 4*a*b ≤ (a+b)^2 := by
  rcases le_total a b with h | h
  · obtain ⟨c,rfl⟩ := Nat.exists_eq_add_of_le h
    nlinarith
  · obtain ⟨c,rfl⟩ := Nat.exists_eq_add_of_le h
    nlinarith

theorem three_extensions : (rankings 3 (twins 3)).length = 3 := by decide +kernel

theorem three_distance :
    numerator 3 (twins 3) = 8 ∧ denominator 3 (twins 3) = 18 := by decide +kernel

end Orders.Distance
end
