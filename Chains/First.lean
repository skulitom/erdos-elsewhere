import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-074 · A popular first step. -/

noncomputable section
namespace Chains.First

abbrev Vec := ℕ × ℕ
abbrev Path := List Vec

def det (u v : Vec) : ℤ := (u.1 : ℤ)*v.2 - (u.2 : ℤ)*v.1

def valid (n : ℕ) (p : Path) : Prop :=
  (p.map Prod.fst).sum = n ∧ (p.map Prod.snd).sum = n ∧
  (∀ u ∈ p, 0 < u.1 ∧ 0 < u.2) ∧ p.Pairwise (fun u v => 0 < det u v)

def longest (n : ℕ) (p : Path) : Prop :=
  valid n p ∧ ∀ q : Path, valid n q → q.length ≤ p.length

def votes (u : Vec) (s : List Path) := (s.filter fun p => p.head? == some u).length

def popularStart : Prop :=
  ∀ n : ℕ, 0 < n → ∀ s : List Path, s.Nodup →
    (∀ p : Path, p ∈ s ↔ longest n p) → ∃ u : Vec, 2*s.length ≤ 7*votes u s

-- Supporting lemmas
theorem votes_le (u : Vec) (s : List Path) : votes u s ≤ s.length :=
  List.length_filter_le _ _

theorem votes_cons (u : Vec) (p : Path) (s : List Path) :
    votes u ((u :: p) :: s) = votes u s + 1 := by simp [votes]

theorem body_nonempty {p : Path} {n : ℕ} (hn : 0 < n) (h : valid n p) :
    p ≠ [] := by
  intro e
  subst p
  have hs := h.1
  simp at hs
  omega

theorem triple_a : valid 6 [(2,1),(1,1),(3,4)] := by
  simp [valid, det, List.pairwise_cons]

theorem triple_b : valid 6 [(2,1),(2,2),(2,3)] := by
  simp [valid, det, List.pairwise_cons]

end Chains.First
end
