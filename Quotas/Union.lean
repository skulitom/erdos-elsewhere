import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Factorial.Basic

/-! EE-223 · Joining two votes. -/

noncomputable section
namespace Quotas.Union

def coalitions : List ℕ → List (ℕ × ℕ)
  | [] => [(0,0)]
  | x::t =>
    let c := coalitions t
    c ++ c.map fun p => (p.1+x,p.2+1)

def votes (x : ℕ) (a : List ℕ) (q : ℕ) :=
  ((coalitions a).map fun p =>
    if p.1 < q ∧ q ≤ p.1+x then p.2.factorial * (a.length-p.2).factorial else 0).sum


def delta (a b : ℕ) (w : List ℕ) (q : ℕ) :=
  let before := votes a (b::w) q + votes b (a::w) q
  let after := (w.length+2)*votes (a+b) w q
  (before-after)+(after-before)

def variation (a b : ℕ) (w : List ℕ) :=
  ((List.range (a+b+w.sum)).map fun j => delta a b w (j+1)).sum

def totalChange : Prop :=
  ∀ a b : ℕ, 0 < a → 0 < b → ∀ w : List ℕ, (∀ x ∈ w, 0 < x) →
    variation a b w ≤ min a b * (w.length+2).factorial

-- Supporting lemmas
theorem first : delta 1 1 [2,2,2,2] 1 = 96 := by decide +kernel
theorem center : delta 1 1 [2,2,2,2] 5 = 0 := by decide +kernel

set_option maxHeartbeats 1400000 in
theorem change : 5*variation 1 1 [2,2,2,2] = 4*Nat.factorial 6 := by decide +kernel

theorem symmetric (a b : ℕ) (w : List ℕ) (q : ℕ) : delta a b w q = delta b a w q := by
  unfold delta
  rw [add_comm a b, add_comm (votes a (b::w) q)]

end Quotas.Union
end
