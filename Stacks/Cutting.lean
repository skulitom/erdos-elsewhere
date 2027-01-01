import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.List.Permutation

/-! EE-313 · The most stubborn circular deck. -/

noncomputable section
namespace Stacks.Cutting

abbrev Deck := List ℕ
def feed : Deck → Deck → Deck
  | [], s => s
  | x::xs, s => s.takeWhile (· < x) ++ feed xs (x :: s.dropWhile (· < x))
def pass (v : Deck) := feed v []
def depth (v : Deck) : ℕ → Deck → ℕ
  | 0, _ => 0
  | k+1, w => if w = v then 0 else depth v k (pass w) + 1
def times (v : Deck) :=
  (List.range v.length).map fun i =>
    depth (List.range v.length) v.length (v.drop i ++ v.take i)
def worst (n : ℕ) :=
  ((List.range n).permutations'.map fun v => (times v).foldl min n).foldl max 0

def triangularSaving : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n ≥ N, |((n - worst n : ℕ) : ℝ)^2 / n - 2| < ε

-- Supporting lemmas
def circle := [0,4,5,1,6,2,7,3]
theorem deck : circle.Perm (List.range 8) := by decide +kernel
theorem profile : times circle = [4,6,5,4,4,4,4,4] := by decide +kernel
theorem minimum : (times circle).foldl min 8 = 4 := by
  rw [profile]
  decide +kernel
theorem obstruction (n k : ℕ) (h : 2*n ≤ k*(k+1)) : 2*n-k ≤ k^2 := by
  rw [mul_add, mul_one, ← pow_two] at h
  omega

end Stacks.Cutting
end
