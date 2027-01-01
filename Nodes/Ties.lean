import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Factorial.Basic

/-! EE-354 · Six readings in sixteen ways. -/

noncomputable section
namespace Nodes.Ties

def legal (n d : ℕ) (v : List ℕ) : Prop :=
  v.length = d+1 ∧ v.Pairwise (· < ·) ∧ ∀ x ∈ v, x ≤ n
def row (v : List ℕ) (x : ℕ) : ℕ :=
  (v.map fun y => if x = y then 1 else x-y+(y-x)).foldl (· * ·) 1
-- Scale by n! which is divisible by each row product on a legal grid.
def mass (n : ℕ) (v : List ℕ) :=
  (v.map fun x => n.factorial / row v x).sum
def optimal (n d : ℕ) (v : List ℕ) : Prop :=
  legal n d v ∧ ∀ w, legal n d w → mass n v ≤ mass n w

def fewTies : Prop :=
  ∀ n d : ℕ, 6 ≤ d → d ≤ n →
    ∀ vs : List (List ℕ), vs.Nodup → (∀ v ∈ vs, optimal n d v) → vs.length < 2^(d-1)

-- Supporting lemmas
def poly (u : ℤ) := u^5 - 1445*u^3 + 417244*u
def sample (x : ℕ) := poly ((x : ℤ)-34)
theorem bounded : ((List.range 69).all fun x => (sample x).natAbs ≤ 2827440) = true := by
  decide +kernel
theorem top : (List.range 69).filter (fun x => sample x == 2827440) = [6,7,44,45,68] := by
  decide +kernel
theorem bottom : (List.range 69).filter (fun x => sample x == -2827440) = [0,23,24,61,62] := by
  decide +kernel
theorem oddPoly (u : ℤ) : poly (-u) = -poly u := by unfold poly; ring
theorem sampleMass : mass 68 [0,6,23,44,61,68] * 2827440 = Nat.factorial 68 := by
  decide +kernel

end Nodes.Ties
end
