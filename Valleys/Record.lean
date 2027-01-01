import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.List.Permutation
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-! EE-247 · Missing a very long bar. -/

noncomputable section
namespace Valleys.Record

abbrev Line := List ℕ
abbrev Diagram := List (ℕ × ℕ)

-- Stop at the first lower vertex. An empty side costs the sentinel n.
def seek (n x : ℕ) : ℕ → Line → ℕ
  | _, [] => n
  | z, y::ys => if y < x then z else seek n x (max y z) ys

def death (p : Line) (x : ℕ) : ℕ :=
  let i := p.idxOf x
  min (seek p.length x x (p.take i).reverse)
      (seek p.length x x (p.drop (i+1)))

def bars (p : Line) : Diagram :=
  (List.range p.length).filterMap fun x =>
    let d := death p x
    if 0 < x ∧ x < d then some (x,d) else none

def paths (n : ℕ) : List Line := (List.range n).permutations'

def favorable (k : ℕ) :=
  ((paths (2*k-1)).filter fun p => (bars p).all fun b => b.2-b.1 < k-1).length

def prob (k : ℕ) : ℝ := (favorable k : ℝ) / (Nat.factorial (2*k-1) : ℝ)

def deepTail : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ K : ℕ, ∀ k ≥ K,
    |(Real.log (4^k * prob k))^3 / (k : ℝ) - 27*Real.pi^2| < ε

-- Supporting lemmas
theorem firstCount : favorable 2 = 4 := by decide +kernel
theorem high : bars [1,4,2,3,0] = [(1,4),(2,3)] := by decide +kernel
theorem low : bars [0,2,1,3,4] = [(1,2)] := by decide +kernel
theorem scale (k x : ℝ) (h : k*x^3 = Real.pi) :
    k*(3*x)^3 = 27*Real.pi := by
  calc
    _ = 27*(k*x^3) := by ring
    _ = _ := by rw [h]

end Valleys.Record
end
