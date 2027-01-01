import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-383 · The information lost in reflection. -/

noncomputable section
namespace Linkages.Profiles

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

def realized (n : ℕ) (a b : List ℕ) :=
  ∃ M v, allowed M v ∧ v.length+1 = n ∧ profile M v = a ∧ betti M v = b
def manyProfiles : Prop :=
  ∀ N : ℕ, ∃ n : ℕ, 5 ≤ n ∧ N ≤ n ∧ ∃ b : List ℕ, ∃ vs : List (List ℕ),
    vs.Nodup ∧ (∀ a ∈ vs, realized n a b) ∧ 2^n ≤ vs.length^4

-- Supporting lemmas
theorem first : profile 2 [1,1,1,1,1] = [1,5,0,0] := by decide +kernel
theorem second : profile 4 [1,1,2,2,3] = [1,4,1,0] := by decide +kernel
theorem third : profile 6 [1,2,2,4,4] = [1,3,2,0] := by decide +kernel
theorem same : betti 2 [1,1,1,1,1] = [1,5,5,1] ∧
    betti 4 [1,1,2,2,3] = [1,5,5,1] ∧ betti 6 [1,2,2,4,4] = [1,5,5,1] := by
  unfold betti
  rw [first,second,third]
  decide +kernel

end Linkages.Profiles
end
