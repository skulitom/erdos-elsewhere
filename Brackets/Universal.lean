import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.List.Permutation
import Mathlib.Logic.Function.Iterate

/-! EE-152 · A short list of draws. -/

noncomputable section
namespace Brackets.Universal

abbrev Rule := ℕ → ℕ → Bool
abbrev Seed := List ℕ

def tournament (n : ℕ) (t : Rule) : Prop :=
  ∀ i < n, ∀ j < n, i ≠ j → t j i = !(t i j)

def draw (d : ℕ) (w : Seed) : Prop := w.Perm (List.range (2^d))

def roundOf (t : Rule) : Seed → Seed
  | a::b::w => (if t a b then a else b) :: roundOf t w
  | w => w

def champion (t : Rule) (d : ℕ) (w : Seed) := ((roundOf t)^[d] w).headD 0

def wins (n : ℕ) (t : Rule) (i : ℕ) :=
  ((List.range n).filter fun j => i != j && t i j).length

def evenField (n : ℕ) (t : Rule) : Prop :=
  tournament n t ∧ ∀ i < n, wins n t i = n/2 ∨ wins n t i + 1 = n/2

def covers (d : ℕ) (family : List Seed) : Prop :=
  (∀ w ∈ family, draw d w) ∧ ∀ t, evenField (2^d) t → ∀ i < 2^d,
    (∃ w, draw d w ∧ champion t d w = i) → ∃ w ∈ family, champion t d w = i

def universalDraws : Prop :=
  ∃ C : ℕ, ∀ d : ℕ, 1 ≤ d → ∃ family : List Seed,
    family.length ≤ C * (2^d)^2 ∧ covers d family

-- Supporting lemmas
theorem enlarge (d : ℕ) (a b : List Seed) (ha : covers d a)
    (hb : ∀ w ∈ b, draw d w) (h : ∀ w ∈ a, w ∈ b) : covers d b := by
  refine ⟨hb,?_⟩
  intro t ht i hi hw
  obtain ⟨w,hm,he⟩ := ha.2 t ht i hi hw
  exact ⟨w,h w hm,he⟩

def trial : Rule := fun i j =>
  if min i j = 0 ∧ max i j = 3 then decide (j < i) else decide (i < j)

theorem forced : [champion trial 2 [0,1,2,3],champion trial 2 [0,2,1,3],
    champion trial 2 [0,3,1,2]] = [0,0,1] := by decide +kernel

theorem eight_brackets : 40320 = 315 * 2^7 ∧ 1024 = 8 * (2:ℕ)^7 := by decide

end Brackets.Universal
end
