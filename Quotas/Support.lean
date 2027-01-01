import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Factorial.Basic

/-! EE-224 · A lottery of quotas. -/

noncomputable section
namespace Quotas.Support

def coalitions : List ℕ → List (ℕ × ℕ)
  | [] => [(0,0)]
  | x::t =>
    let c := coalitions t
    c ++ c.map fun p => (p.1+x,p.2+1)

def votes (x : ℕ) (a : List ℕ) (q : ℕ) :=
  ((coalitions a).map fun p =>
    if p.1 < q ∧ q ≤ p.1+x then p.2.factorial * (a.length-p.2).factorial else 0).sum

def score (w : List ℕ) (i q : ℕ) := votes (w[i]?.getD 0) (w.eraseIdx i) q

def voters (n : ℕ) := (List.range n).map Nat.succ
abbrev Law := List (ℕ × ℝ)

def fair (w : List ℕ) (μ : Law) : Prop :=
  (μ.map Prod.fst).Nodup ∧ (μ.map Prod.snd).sum = 1 ∧
  (∀ a ∈ μ, 0 < a.1 ∧ a.1 ≤ w.sum ∧ 0 < a.2) ∧
  ∀ i < w.length,
    (w.sum : ℝ) * (μ.map fun a => a.2 * (score w i a.1 : ℝ)).sum =
      ((w[i]?.getD 0 : ℕ) : ℝ) * (w.length.factorial : ℝ)

def support : Prop :=
  ∃ C N : ℕ, ∀ n ≥ N, ∀ μ, fair (voters n) μ → n ≤ C*μ.length

-- Supporting lemmas
def column (q : ℕ) := (List.range 5).map fun i => score (voters 5) i q

theorem one : column 1 = [24,24,24,24,24] := by decide +kernel
theorem seven : column 7 = [4,14,24,34,44] := by decide +kernel

theorem mixture : ∀ i ∈ List.range 5, 15 * (score (voters 5) i 1 +
    4 * score (voters 5) i 7) = (i+1)*600 := by decide +kernel

theorem insufficient : ∀ q ∈ List.range 15,
    ¬ (∀ i ∈ List.range 5, 15*score (voters 5) i (q+1) = (i+1)*120) := by
  decide +kernel

end Quotas.Support
end
