import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-492 · One frame for every word. -/

noncomputable section
namespace Rounds.Hidden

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

def frame (r : ℕ) (g : Word) :=
  ∀ u : Word, same r (g ++ u ++ g.reverse) (g ++ g.reverse) = true
def shortFrame : Prop := ∃ g : Word, g.length ≤ 100000000 ∧ frame 4 g
def sample : Word := [false,true,false,true]

-- Supporting lemmas
theorem low : 4320*4321 = (18666720:ℕ) := by decide
theorem high : 124+4320*4321+2*4321*80328 = (712861420:ℕ) := by decide
theorem empty (g : Word) : (g ++ [] ++ g.reverse).length = 2*g.length := by
  simp
  omega
set_option maxHeartbeats 1800000 in
theorem bit : same 2 (sample ++ [true] ++ sample.reverse) (sample ++ sample.reverse) =
    true := by decide +kernel

end Rounds.Hidden
end
