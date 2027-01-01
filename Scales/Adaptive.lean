import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-109 · Two heavy coins in a row. -/

noncomputable section
namespace Scales.Adaptive

abbrev Pair := ℕ × ℕ
abbrev Query := ℕ × ℕ
abbrev Plan := List Query

def possible (n : ℕ) (p : Pair) : Prop := p.1 < p.2 ∧ p.2 < n

def fits (n : ℕ) (q : Query) : Prop := q.1 < q.2 ∧ q.2 ≤ n

def hit (q : Query) (i : ℕ) : ℕ := if q.1 ≤ i ∧ i < q.2 then 1 else 0

def weigh (q : Query) (p : Pair) := hit q p.1 + hit q p.2

def can (n : ℕ) : ℕ → (Pair → Prop) → Prop
  | 0, S => ∀ p q, S p → S q → p = q
  | d+1, S => ∃ q, fits n q ∧ ∀ a : ℕ, a ≤ 2 →
      can n d (fun p => S p ∧ weigh q p = a)

def threePerTwoBits : Prop :=
  ∃ c : ℕ, ∀ d : ℕ, can (4^d) (3*d+c) (possible (4^d))

-- Supporting lemmas
theorem range_bound (q : Query) (p : Pair) : weigh q p ≤ 2 := by
  unfold weigh hit
  split_ifs <;> omega

theorem monotone (n d : ℕ) (S T : Pair → Prop) (h : ∀ p, T p → S p)
    (hs : can n d S) : can n d T := by
  induction d generalizing S T with
  | zero => exact fun p q hp hq => hs p q (h p hp) (h q hq)
  | succ d ih =>
    obtain ⟨q, hq, ht⟩ := hs
    exact ⟨q,hq,fun a ha => ih _ _ (fun p hp => ⟨h p hp.1,hp.2⟩) (ht a ha)⟩

theorem two_done : can 2 0 (possible 2) := by
  intro p q hp hq
  unfold possible at *
  exact Prod.ext (by omega) (by omega)

theorem three_need_more : ¬can 3 0 (possible 3) := by
  intro h
  have e := h (0,1) (0,2) (by unfold possible; decide) (by unfold possible; decide)
  exact (by decide : (0,1) ≠ ((0,2) : Pair)) e

end Scales.Adaptive
end
