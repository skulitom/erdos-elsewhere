import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-075 · Trade three steps. -/

noncomputable section
namespace Chains.Count

abbrev Vec := ℕ × ℕ
abbrev Path := List Vec

def det (u v : Vec) : ℤ := (u.1 : ℤ)*v.2 - (u.2 : ℤ)*v.1

def valid (n : ℕ) (p : Path) : Prop :=
  (p.map Prod.fst).sum = n ∧ (p.map Prod.snd).sum = n ∧
  (∀ u ∈ p, 0 < u.1 ∧ 0 < u.2) ∧ p.Pairwise (fun u v => 0 < det u v)

def longest (n : ℕ) (p : Path) : Prop :=
  valid n p ∧ ∀ q : Path, valid n q → q.length ≤ p.length

def removed (p q : Path) := (p.filter fun u => !(q.contains u)).length

inductive Journey (n : ℕ) : Path → Path → Prop where
  | stop (p : Path) : Journey n p p
  | next {p q r : Path} : Journey n p q → longest n r → removed q r ≤ 3 → Journey n p r

def tripleMoves : Prop :=
  ∀ n : ℕ, 0 < n → ∀ p q : Path, longest n p → longest n q → Journey n p q

-- Supporting lemmas
def one : Path := [(4,1),(2,1),(1,1),(2,3),(1,2),(1,3)]
def two : Path := [(3,1),(2,1),(3,2),(1,1),(1,2),(1,4)]

theorem first_route : valid 11 one := by
  simp [valid, one, det, List.pairwise_cons]

theorem second_route : valid 11 two := by
  simp [valid, two, det, List.pairwise_cons]

theorem exactly_three : removed one two = 3 ∧ removed two one = 3 := by decide +kernel

theorem trade (h : longest 11 two) : Journey 11 one two :=
  .next (.stop one) h (le_of_eq exactly_three.1)

theorem same_size {p q : Path} {n : ℕ} (h : longest n p) (g : longest n q) :
    p.length = q.length := le_antisymm (g.2 p h.1) (h.2 q g.1)

end Chains.Count
end
