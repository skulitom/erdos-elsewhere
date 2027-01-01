import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.List.Permutation
import Mathlib.Data.Nat.Factorial.Basic

/-! EE-246 · How rarely do two floods agree?. -/

noncomputable section
namespace Valleys.Agreement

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

def matchCount (n : ℕ) :=
  let bs := (paths n).map bars
  (bs.map fun b => bs.count b).sum

def harmonic : ℕ → ℝ
  | 0 => 0
  | n+1 => harmonic n + 1/((n : ℝ)+1)

def prob (n : ℕ) : ℝ := (matchCount n : ℝ) / (Nat.factorial n : ℝ)^2

def agreementRate : Prop :=
  ∀ ε : ℝ, 0 < ε → ε < 16 → ∃ N : ℕ, ∀ n ≥ N,
    (16-ε)^n < (harmonic n)^ (2*n) * prob n ∧
    (harmonic n)^ (2*n) * prob n < (16+ε)^n

-- Supporting lemmas
theorem one : matchCount 1 = 1 := by decide +kernel
theorem two : matchCount 2 = 4 := by decide +kernel
theorem three : matchCount 3 = 20 := by decide +kernel
theorem mergeDifference (j : ℤ) :
    2*j*(j+1)*(2*j+1) - 2*(j-1)*j*(2*j-1) = 3*(4*j^2) := by ring

end Valleys.Agreement
end
