import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-381 · Fewest cycles with comparable bars. -/

noncomputable section
namespace Linkages.Budget

abbrev Bars := List ℕ
-- M is the distinguished maximum. The list contains all remaining lengths.
def allowed (M : ℕ) (v : Bars) : Prop :=
  0 < M ∧ (∀ x ∈ v, 0 < x ∧ x ≤ M) ∧ M < v.sum ∧ (M+v.sum)%2 = 1
-- Multiplicities record choices of labeled bars.
def table : Bars → List (ℕ × ℕ)
  | [] => [(0,0)]
  | x::v =>
    let tailTable := table v
    tailTable ++ tailTable.map (fun p => (p.1+1,p.2+x))
def profile (M : ℕ) (v : Bars) : List ℕ :=
  (List.range (v.length-1)).map fun j =>
    ((table v).filter fun p => p.1 == j && 2*(p.2+M) < M+v.sum).length
def betti (M : ℕ) (v : Bars) :=
  let a := profile M v
  List.zipWith (·+·) a a.reverse

def standard (n : ℕ) : Bars :=
  if n%2 = 0 then List.replicate (n-1) 1 else List.replicate (n-2) 1 ++ [2]
def leastTotal : Prop :=
  ∀ M v, allowed M v → 5 ≤ v.length + 1 → (∀ x ∈ v, M ≤ 2*x) →
    (betti 2 (standard (v.length+1))).sum ≤ (betti M v).sum

-- Supporting lemmas
theorem five : betti 2 (standard 5) = [1,6,1] := by decide +kernel
theorem six : profile 2 (standard 6) = [1,5,0,0] := by decide +kernel
theorem sixRanks : betti 2 (standard 6) = [1,5,5,1] := by decide +kernel
theorem seven : betti 2 (standard 7) = [1,6,20,6,1] := by decide +kernel

end Linkages.Budget
end
