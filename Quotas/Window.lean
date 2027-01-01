import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Factorial.Basic

/-! EE-222 · Can one quota be enough?. -/

noncomputable section
namespace Quotas.Window

def coalitions : List ℕ → List (ℕ × ℕ)
  | [] => [(0,0)]
  | x::t =>
    let c := coalitions t
    c ++ c.map fun p => (p.1+x,p.2+1)

def votes (x : ℕ) (a : List ℕ) (q : ℕ) :=
  ((coalitions a).map fun p =>
    if p.1 < q ∧ q ≤ p.1+x then p.2.factorial * (a.length-p.2).factorial else 0).sum

def score (w : List ℕ) (i q : ℕ) := votes (w[i]?.getD 0) (w.eraseIdx i) q

def gap (a b : ℕ) := (a-b)+(b-a)

def distance (w : List ℕ) (q : ℕ) :=
  ((List.range w.length).map fun i =>
    gap (w.sum*score w i q) ((w[i]?.getD 0)*w.length.factorial)).sum

def oneQuota : Prop :=
  ∀ w : List ℕ, (∀ x ∈ w, 0 < x) → ∀ M ∈ w, (∀ x ∈ w, x ≤ M) →
    ∃ q, 1 ≤ q ∧ q ≤ w.sum ∧ distance w q ≤ M*w.length.factorial

-- Supporting lemmas
theorem parity : ([1,2,3,4,5].map (score [1,2,2] 0)) = [2,0,2,0,2] := by
  decide +kernel
theorem cost : ([1,2,3,4,5].map (distance [1,2,2])) = [8,12,8,12,8] := by
  decide +kernel
theorem larger : score [1,2,2] 1 2 = 3 := by decide +kernel
theorem asymptotic (r : ℝ) : 2*((2*r+1)-(r+1)) = 2*r := by ring

end Quotas.Window
end
