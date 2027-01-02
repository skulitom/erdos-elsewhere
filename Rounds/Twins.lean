import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-489 · The shortest indistinguishable pair. -/

noncomputable section
namespace Rounds.Twins

abbrev Word := List Bool
def covers (recall : Word → Word → Bool) (u v : Word) :=
  (List.range u.length).all fun i => (List.range v.length).any fun j =>
    u[i]? == v[j]? && recall (u.take i) (v.take j) &&
      recall (u.drop (i+1)) (v.drop (j+1))
def same : ℕ → Word → Word → Bool
  | 0, _, _ => true
  | r+1, u, v => covers (same r) u v && covers (same r) v u
def zeros (n : ℕ) := List.replicate n false
def ones (n : ℕ) := List.replicate n true

def marker (k : ℕ) := zeros k ++ [true] ++ zeros (k+1)
def modelPair (k : ℕ) (u v : Word) :=
  ∃ flip : Bool,
    let a := (marker k).map fun x => x != flip
    (u = a ∧ v = a.reverse) ∨ (v = a ∧ u = a.reverse)
def firstTwins : Prop :=
  ∀ r : ℕ, 3 ≤ r →
    let k := 2^r-2
    same r (marker k) (marker k).reverse = true ∧
    ∀ u v : Word, u ≠ v → u.length = v.length → same r u v = true →
      2^(r+1)-2 ≤ u.length ∧ (u.length = 2^(r+1)-2 → modelPair k u v)

-- Supporting lemmas
theorem length (k : ℕ) : (marker k).length = 2*k+2 := by
  simp [marker, zeros]
  omega
theorem shallow : same 1 [false,true] [true,false] = true := by decide +kernel
theorem distinguish : same 2 [false,true] [true,false] = false := by decide +kernel
set_option maxHeartbeats 1200000 in
theorem hidden : same 2 (marker 2) (marker 2).reverse = true := by decide +kernel

end Rounds.Twins
end
