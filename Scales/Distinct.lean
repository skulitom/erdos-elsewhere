import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Finset.Powerset
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-! EE-112 · Half the coins are heavy. -/

noncomputable section
namespace Scales.Distinct

abbrev Query := ℕ × ℕ
abbrev Plan := List Query

def fits (n : ℕ) (q : Query) : Prop := q.1 < q.2 ∧ q.2 ≤ n

def hit (q : Query) (i : ℕ) : ℕ := if q.1 ≤ i ∧ i < q.2 then 1 else 0

def singles (t : Plan) (i : ℕ) := t.map fun q => hit q i

def separates (n : ℕ) (t : Plan) : Prop :=
  ∀ i j : ℕ, i < n → j < n → singles t i = singles t j → i = j

def report (t : Plan) (s : Finset ℕ) :=
  t.map fun q => s.sum (hit q)

def count (q : ℕ) (t : Plan) :=
  (((Finset.range (2*q)).powersetCard q).image (report t)).card

def fewestReports : Prop :=
  ∀ q : ℕ, 0 < q → ∀ t : Plan, t.length = q → (∀ a ∈ t, fits (2*q) a) →
    separates (2*q) t → 3^q + 1 ≤ 2 * count q t

-- Supporting lemmas
theorem unchanged (t : Plan) (i : ℕ) (h : ∀ a ∈ t, a.1 ≠ i+1 ∧ a.2 ≠ i+1) :
    singles t i = singles t (i+1) := by
  unfold singles
  refine List.map_congr_left ?_
  intro a ha
  have := h a ha
  unfold hit
  split_ifs <;> omega

theorem necessary (n : ℕ) (t : Plan) (s : separates n t) (i : ℕ) (hi : i+1 < n) :
    ∃ a ∈ t, a.1 = i+1 ∨ a.2 = i+1 := by
  by_contra! h
  have := s i (i+1) (by omega) hi (unchanged t i h)
  omega

def halves : Plan := [(0,4),(1,5),(2,6),(3,7)]

theorem opposite : report halves {0,1,4,5} = report halves {0,2,4,6} := by
  decide +kernel

end Scales.Distinct
end
