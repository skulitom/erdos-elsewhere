import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Factorial.Basic

/-! EE-221 · Stop partway through the quotas. -/

noncomputable section
namespace Quotas.Prefix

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

def discrepancy (w : List ℕ) (h : ℕ) :=
  ((List.range w.length).map fun i =>
    gap (w.sum*((List.range h).map fun q => score w i (q+1)).sum)
      (h*(w[i]?.getD 0)*w.length.factorial)).sum

def quarter : Prop :=
  ∀ w : List ℕ, (∀ x ∈ w, 0 < x) → ∀ M ∈ w, (∀ x ∈ w, x ≤ M) →
    ∀ h, 1 ≤ h → h ≤ w.sum →
    4 * discrepancy w h ≤ M*w.sum*w.length.factorial

-- Supporting lemmas
theorem two : discrepancy [1,1,1,5] 2 = 192 := by decide +kernel
theorem full : discrepancy [1,1,1,5] 8 = 0 := by decide +kernel
theorem half (h : ℝ) : h*(2*h-h) = (2*h)^2/4 := by ring
theorem bound (x m : ℝ) : 4*x*(m-x) ≤ m^2 := by nlinarith [sq_nonneg (m-2*x)]

end Quotas.Prefix
end
