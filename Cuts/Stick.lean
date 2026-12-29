import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# EE-004 · The announced cut

A stick of length x must be reduced to pieces of length at most one.
Each independent uniform ratio is announced before selecting a piece.
-/

open MeasureTheory Set Filter
open scoped Topology

noncomputable section

namespace Cuts.Stick

/-- Split exactly one piece. Even a short piece is eligible until the game ends. -/
def successors (s : List ℝ) (u : ℝ) : Set (List ℝ) :=
  {t | ∃ (l r : List ℝ) (y : ℝ), s = l ++ y :: r ∧
    t = l ++ (u * y) :: ((1 - u) * y) :: r}

/-- Minimum expected cost with the number of paid cuts capped at h.
The minimum is inside the integral because the ratio is visible first.
In any unfinished state the set of successors is nonempty and finite. -/
def capped : ℕ → List ℝ → ℝ
  | 0, _ => 0
  | h + 1, s =>
    if ∀ y ∈ s, y ≤ 1 then 0 else
      1 + ∫ u in Ioo (0 : ℝ) 1, sInf (capped h '' successors s u)

/-- Value for a single starting stick, removing the horizon cap. -/
def cost (x : ℝ) : ℝ := sSup (Set.range fun h : ℕ => capped h [x])

/-- EE-004. Which real number c is the asymptotic cost per unit length? -/
def limitIs (c : ℝ) : Prop := Tendsto (fun x : ℝ => cost x / x) atTop (𝓝 c)

-- Supporting lemmas

/-- Each cut adds exactly one piece and preserves the total length. -/
theorem cut_invariants {s t : List ℝ} {u : ℝ} (h : t ∈ successors s u) :
    t.length = s.length + 1 ∧ t.sum = s.sum := by
  obtain ⟨l, r, y, rfl, rfl⟩ := h
  constructor
  · simp [Nat.add_assoc]
  · simp only [List.sum_append, List.sum_cons]
    ring

/-- A finished state incurs no cost, regardless of the horizon. -/
theorem finished (h : ℕ) (s : List ℝ) (hs : ∀ y ∈ s, y ≤ 1) :
    capped h s = 0 := by
  cases h with
  | zero => rfl
  | succ k => rw [capped, if_pos hs]

/-- The unit threshold is inclusive. -/
theorem short_stick (x : ℝ) (hx : x ≤ 1) : cost x = 0 := by
  have h : (fun k : ℕ => capped k [x]) = fun _ => 0 :=
    funext fun k => finished k [x] (by simpa using hx)
  rw [cost, h]
  simp

/-- If there is only one stick, the first choice is forced. -/
theorem first_cut (x : ℝ) (hx : 1 < x) (k : ℕ) :
    capped (k+1) [x] = 1 + ∫ u in Ioo (0 : ℝ) 1, capped k [u*x, (1-u)*x] := by
  have h : ¬ (∀ y ∈ [x], y ≤ (1 : ℝ)) := by simpa using hx
  have hs (u : ℝ) : successors [x] u = {[u*x, (1-u)*x]} := by
    ext t
    constructor
    · rintro ⟨l, r, y, hl, rfl⟩
      cases l with
      | nil =>
        simp at hl
        obtain ⟨rfl, rfl⟩ := hl
        simp
      | cons a l =>
        have hlen := congrArg List.length hl
        simp at hlen
    · intro ht
      exact ⟨[], [], x, rfl, ht⟩
  rw [capped, if_neg h]
  simp only [hs, Set.image_singleton, csInf_singleton]

/-- A cut producing two finished leaves pays one unit of charge through
its unused length and the positive part of the announced score. -/
theorem cherry_charge (q y : ℝ) (hq : q ≤ 1/2) (hy : 0 ≤ y)
    (h : (1-q)*y ≤ 1) :
    1 ≤ (9/2) * (2-y) + max 0 (16*q-7) := by
  by_cases hs : q ≤ 7/16
  · have hlen : y ≤ 16/9 := by nlinarith
    linarith [le_max_left (0 : ℝ) (16*q-7)]
  · have hlen : y ≤ 2 := by nlinarith
    have hw : (16/9)*(1-2*q) ≤ 2-y := by
      nlinarith [mul_nonneg (show 0 ≤ q-7/16 by linarith) (show 0 ≤ 2-y by linarith)]
    linarith [le_max_right (0 : ℝ) (16*q-7)]

/-- Combine expected counts. Here n is expected cuts, c expected cherries,
and w expected waste. The two inequalities are proved in the note. -/
theorem lower_from_counts (x n c w : ℝ) (hw : w = n+1-x)
    (h₁ : n/2 ≤ 4*c-1+w) (h₂ : c ≤ (9/2)*w+n/16) :
    (76*x-72)/75 ≤ n := by
  linarith

/-- Expected remaining work if each piece is selected before seeing the ratio. -/
def blind (x : ℝ) : ℝ := if x ≤ 1 then 0 else 2*x - 1

/-- On the relevant interval, a lopsided cut drops the blind cost by 2qy. -/
theorem blind_drop (q y : ℝ) (hq : q < 1/4) (h₁ : 4/3 ≤ y) (h₂ : y ≤ 4) :
    blind y - blind (q*y) - blind ((1-q)*y) = 2*q*y := by
  have hl : q*y ≤ 1 := by nlinarith
  have hr : ¬ (1-q)*y ≤ 1 := by nlinarith
  have hy : ¬ y ≤ 1 := by linarith
  rw [blind, if_neg hy, blind, if_pos hl, blind, if_neg hr]
  ring

/-- On a small announced ratio the longer sibling gives a strictly
larger reduction in the blind continuation cost. -/
theorem sibling_gain (q a b : ℝ) (h₀ : 0 < q) (hq : q < 1/4)
    (ha : 4/3 ≤ a) (hab : a < b) (hb : b ≤ 4) :
    blind a + blind (q*b) + blind ((1-q)*b) <
      blind b + blind (q*a) + blind ((1-q)*a) := by
  have h₁ := blind_drop q a hq ha (hab.le.trans hb)
  have h₂ := blind_drop q b hq (ha.trans hab.le) hb
  nlinarith [mul_pos h₀ (sub_pos.mpr hab)]

end Cuts.Stick

end
