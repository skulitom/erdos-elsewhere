import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-491 · How far apart can twins be?. -/

noncomputable section
namespace Rounds.Runs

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

def dist (u v : Word) := ((u.zip v).filter fun p => p.1 != p.2).length
def twins (r n : ℕ) (u v : Word) :=
  u.length = n ∧ v.length = n ∧ same r u v = true
def farthest : Prop :=
  ∀ r n : ℕ, 2 ≤ r → 2^(r+1) ≤ n+2 →
    let h := n+4-2^(r+1)
    (∃ u v, twins r n u v ∧ dist u v = h) ∧
    ∀ u v, twins r n u v → dist u v ≤ h
def u := zeros 2 ++ [false,true,false,true] ++ zeros 2
def v := zeros 2 ++ [true,false,true,false] ++ zeros 2

-- Supporting lemmas
theorem different : dist u v = 4 := by decide +kernel
theorem common : u.take 2 = v.take 2 ∧ u.drop 6 = v.drop 6 := by decide +kernel
theorem spans : u.length = 8 ∧ v.length = 8 := by decide +kernel
set_option maxHeartbeats 1600000 in
theorem agrees : same 2 u v = true := by decide +kernel

end Rounds.Runs
end
