import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Factorial.Basic

/-! EE-356 · A shortest improving slide. -/

noncomputable section
namespace Nodes.Descent

def legal (n d : ℕ) (v : List ℕ) : Prop :=
  v.length = d+1 ∧ v.Pairwise (· < ·) ∧ ∀ x ∈ v, x ≤ n
def row (v : List ℕ) (x : ℕ) : ℕ :=
  (v.map fun y => if x = y then 1 else x-y+(y-x)).foldl (· * ·) 1
-- Scale by n! which is divisible by each row product on a legal grid.
def mass (n : ℕ) (v : List ℕ) :=
  (v.map fun x => n.factorial / row v x).sum
def optimal (n d : ℕ) (v : List ℕ) : Prop :=
  legal n d v ∧ ∀ w, legal n d w → mass n v ≤ mass n w

def dist : List ℕ → List ℕ → ℕ
  | x::v, y::w => (x-y+(y-x)) + dist v w
  | _, _ => 0
def ends (n : ℕ) (v : List ℕ) := v.head? = some 0 ∧ v.getLast? = some n

def noDetour : Prop :=
  ∀ n d : ℕ, 1 ≤ d → d ≤ n → ∀ v, legal n d v → ends n v → ¬optimal n d v →
    ∃ w, legal n d w ∧ ends n w ∧ dist v w = 1 ∧ mass n w < mass n v ∧
      ∃ u, optimal n d u ∧ ∀ z, optimal n d z → dist w u < dist v z

-- Supporting lemmas
def initial := [0,5,7,8,10]
def bestDrop := [0,5,7,9,10]
def closer := [0,4,7,8,10]
theorem costs : mass 10 initial = 199584 ∧ mass 10 bestDrop = 137088 ∧
    mass 10 closer = 138600 := by decide +kernel
theorem moves : dist initial closer = 1 ∧ dist initial bestDrop = 1 := by decide +kernel
theorem stuck : dist initial [0,2,5,8,10] = 5 ∧ dist bestDrop [0,2,5,9,10] = 5 := by
  decide +kernel
theorem progress : dist closer [0,2,5,8,10] = 4 := by decide +kernel

end Nodes.Descent
end
