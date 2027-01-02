import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-502 · Three equal runs. -/

noncomputable section
namespace Loops.Area

abbrev Marks := List ℕ
abbrev marked (m n : ℕ) (s : Marks) : Prop :=
  s.length = n ∧ s.Pairwise (· < ·) ∧ ∀ i ∈ s, i < m

def everyPair (f : ℕ → ℕ → ℕ) : Marks → List ℕ
  | [] => []
  | j::js => js.map (f j) ++ everyPair f js

-- For i < j < k the third piece crosses the seam at 0.
def results (m : ℕ) (f : ℕ → ℕ → ℕ → ℕ) : Marks → List ℕ
  | [] => []
  | i::xs => everyPair (fun j k => f (j-i) (k-j) (m+i-k)) xs ++ results m f xs

def weight (a b c : ℕ) := (b+c-a)*(a+c-b)*(a+b-c)
def score (m : ℕ) (s : Marks) := (results m weight s).sum
def blocks (L k : ℕ) : Marks :=
  (List.range 3).flatMap fun j => (List.range k).map fun i => j*L+i
def price (L k : ℕ) := k^3*L*(L^2+1-k^2)
def threeBlocks : Prop :=
  ∀ L k : ℕ, 1 ≤ k → 2*k ≤ L →
    score (3*L) (blocks L k) = price L k ∧
    ∀ s, marked (3*L) (3*k) s → score (3*L) s ≤ price L k

-- Supporting lemmas
theorem symmetry (a b c : ℕ) : weight a b c = weight b c a := by
  unfold weight
  rw [Nat.add_comm c a, Nat.add_comm b a]
  ring
theorem flat (a b c : ℕ) (h : b+c ≤ a) : weight a b c = 0 := by
  simp [weight, Nat.sub_eq_zero_of_le h]
theorem cubic (L x y : ℤ) :
    (L-2*x)*(L-2*y)*(L+2*(x+y)) =
      L^3-2*L*(x^2+y^2+(x+y)^2)+8*x*y*(x+y) := by ring
theorem first : blocks 4 2 = [0,1,4,5,8,9] := by decide +kernel
theorem twelve : score 12 (blocks 4 2) = 416 ∧ price 4 2 = 416 := by decide +kernel
theorem alternate : score 12 [0,2,4,6,8,10] = 128 := by decide +kernel

end Loops.Area
end
