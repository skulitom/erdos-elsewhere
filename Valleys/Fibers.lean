import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.List.Permutation
import Mathlib.Data.Nat.Factorial.Basic

/-! EE-245 · How many landscapes share a barcode?. -/

noncomputable section
namespace Valleys.Fibers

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

def fiber (n : ℕ) (b : Diagram) := ((paths n).filter fun p => bars p == b).length

def proposal (n r : ℕ) := (2*r)^(n+1-2*r)*2^(r-1)*Nat.factorial (r-1)

def largestFiber : Prop :=
  ∀ n r : ℕ, 1 ≤ r → 2*r ≤ n+1 →
    (∀ b : Diagram, b.length+1 = r → fiber n b ≤ proposal n r) ∧
    (∃ b : Diagram, b.length+1 = r ∧ fiber n b = proposal n r)

-- Supporting lemmas
theorem exampleBars : bars [0,4,1,3,2] = [(1,4),(2,3)] := by decide +kernel
theorem reflection : bars [2,3,1,4,0] = [(1,4),(2,3)] := by decide +kernel
theorem empty : fiber 3 [] = 4 := by decide +kernel
theorem single : fiber 3 [(1,2)] = proposal 3 2 := by decide +kernel

end Valleys.Fibers
end
