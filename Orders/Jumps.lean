import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.List.Permutation

/-! EE-061 · How many neighbors can trade places?. -/

noncomputable section
namespace Orders.Jumps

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

def freePair (r : OrderData) (i j : ℕ) : Bool :=
  i != j && !(r i j) && !(r j i)

def unknowns (n : ℕ) (r : OrderData) : ℕ :=
  ((List.range n).map fun j => ((List.range j).filter fun i => freePair r i j).length).sum

def jumps (r : OrderData) (w : List ℕ) : ℕ :=
  ((w.zip w.tail).filter fun z => freePair r z.1 z.2).length

def jumpTotal (n : ℕ) (r : OrderData) := ((rankings n r).map (jumps r)).sum

def chainUnion (n : ℕ) (r : OrderData) : Prop :=
  ∀ i < n, ∀ j < n, ∀ k < n,
    freePair r i j = false → freePair r j k = false → freePair r i k = false

def jumpMinimum : Prop :=
  ∀ n : ℕ, 1 ≤ n → ∀ r : OrderData, ordered n r →
    let goal := 2 * unknowns n r * (rankings n r).length
    goal ≤ n * jumpTotal n r ∧ (goal = n * jumpTotal n r ↔ chainUnion n r)

-- Supporting lemmas
def fork : OrderData := fun i j => i == 0 && j != 0
def link : OrderData := fun i j => i == 0 && j == 2

theorem incomparable : unknowns 3 fork = 1 ∧ unknowns 3 link = 2 := by decide +kernel

theorem fork_example : jumpTotal 3 fork = 2 ∧ (rankings 3 fork).length = 2 := by
  decide +kernel

theorem isolated_example : jumpTotal 3 link = 4 ∧ (rankings 3 link).length = 3 := by
  decide +kernel

end Orders.Jumps
end
