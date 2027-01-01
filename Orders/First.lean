import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.List.Permutation

/-! EE-062 · First or first on average?. -/

noncomputable section
namespace Orders.First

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

def firsts (n : ℕ) (r : OrderData) (x : ℕ) : ℕ :=
  ((rankings n r).filter fun w => w.head? == some x).length

def rankSum (n : ℕ) (r : OrderData) (x : ℕ) : ℕ :=
  ((rankings n r).map fun w => w.idxOf x + 1).sum

def enough (n a b : ℕ) : Prop :=
  b ≤ 2*a ∧ b^2 ≤ 4*n*(2*a-b)^2

def firstFactor : Prop :=
  ∀ n : ℕ, 1 ≤ n → ∀ r : OrderData, ordered n r → ∀ x < n,
    (∀ i < n, rankSum n r x ≤ rankSum n r i) →
    ∀ y < n, enough n (firsts n r x) (firsts n r y)

-- Supporting lemmas
theorem weaker_half (n a b : ℕ) (h : enough n a b) : b ≤ 2*a := h.1

theorem tie_example : enough 7 60 72 := by
  unfold enough
  decide

theorem family_ranks (a b r : ℕ) (h : 2*(a+1) = (r+1)*(b+1)) :
    (a+b+1)*(r+1)*(b+1) = 2*(a+b+1)*(a+1) := by
  rw [Nat.mul_assoc, ← h]
  ring

theorem family_ratio (t : ℕ) :
    (t+1)^2 = t^2 + 2*t + 1 := by ring

end Orders.First
end
