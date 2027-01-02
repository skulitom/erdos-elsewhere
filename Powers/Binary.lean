import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.NormNum

/-! EE-431 · Branches at every level. -/

noncomputable section
namespace Powers.Binary

abbrev Parents := ℕ → ℕ
def up (p : Parents) : ℕ → ℕ → List ℕ
  | 0, i => [i]
  | fuel+1, i => if i = 0 then [0] else i :: up p fuel (p i)
def diff (s t : List ℕ) := (s.filter fun i => !t.contains i).length
def dist (n : ℕ) (p : Parents) (i j : ℕ) :=
  diff (up p n i) (up p n j) + diff (up p n j) (up p n i)
def admissible (n : ℕ) (p : Parents) (q : ℝ) : Prop :=
  ∀ x : ℕ → ℝ, ((List.range n).map x).sum = 0 →
  ((List.range n).map fun i => ((List.range n).map fun j =>
    x i * x j * (dist n p i j : ℝ)^q).sum).sum ≤ 0
def power (n : ℕ) (p : Parents) :=
  sSup {q : ℝ | 1 ≤ q ∧ q ≤ 2 ∧ admissible n p q}

def parent (i : ℕ) := (i-1)/2
def size (h : ℕ) := 2^(h+1)-1
def binaryRate : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ h : ℕ, N ≤ h →
    |2^h * (power (size h) parent - 1) / (h:ℝ) - 2| < ε

-- Supporting lemmas
theorem children (i : ℕ) : parent (2*i+1) = i ∧ parent (2*i+2) = i := by
  unfold parent
  omega
theorem opposite : dist (size 3) parent 7 14 = 6 := by decide +kernel
theorem siblings : dist (size 3) parent 7 8 = 2 := by decide +kernel
theorem population (h : ℕ) : size (h+1) = 2*size h+1 := by
  unfold size
  have : 0 < 2^(h+1) := Nat.pow_pos (by decide)
  rw [pow_succ 2 (h+1)]
  omega

end Powers.Binary
end
