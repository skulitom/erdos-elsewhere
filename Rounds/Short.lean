import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-490 · No long runs to count. -/

noncomputable section
namespace Rounds.Short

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

def brief : Word → Bool
  | a::b::c::v => (!(a == b && b == c)) && brief (b::c::v)
  | _ => true
def twins (r n : ℕ) := ∃ u v : Word, u.length = n ∧ v.length = n ∧
  u ≠ v ∧ brief u = true ∧ brief v = true ∧ same r u v = true
def shortRuns : Prop :=
  ∀ r : ℕ, 3 ≤ r → twins r (2^(r+2)-14) ∧
    ∀ n < 2^(r+2)-14, ¬ twins r n
def u : Word := [false,true,false,true,false,true]
def v : Word := [false,true,true,false,false,true]

-- Supporting lemmas
theorem bounded : brief u = true ∧ brief v = true := by decide +kernel
theorem forbidden : brief [false,false,false,true] = false := by decide +kernel
theorem different : u ≠ v := by decide
set_option maxHeartbeats 1200000 in
theorem indistinguishable : same 2 u v = true := by decide +kernel
theorem size (k : ℕ) (h : 8 ≤ k) : (k-8)+2+(k-8) = 2*k-14 := by omega

end Rounds.Short
end
