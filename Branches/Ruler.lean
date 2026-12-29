import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-018 · One missing ruler. -/

namespace Branches.Ruler

/-- Heap indices. Node 1 is the root and the children of i are 2i and 2i+1.
The bit at each nonroot node specifies the sign of its incoming unit step. -/
abbrev Row := ℕ → Bool

def pos (r : Row) : ℕ → ℕ → ℤ
  | 0, _ => 0
  | h+1, x => pos r h (x/2) + (if r x then 1 else -1)

/-- Ascend both paths until they meet. The two input nodes are at depth h. -/
def dist : ℕ → ℕ → ℕ → ℕ
  | 0, _, _ => 0
  | h+1, x, y => if x = y then 0 else 2 + dist h (x/2) (y/2)

def exactOn (h x y : ℕ) (r : Row) : Bool :=
  decide ((pos r h x - pos r h y).natAbs = dist h x y)

def hits (h x y : ℕ) (rs : List Row) : ℕ := (rs.filter (exactOn h x y)).length

/-- Leaf i has heap index 2^h+i. Different rulers may carry the same signs. -/
def robust (h : ℕ) (rs : List Row) : Prop :=
  ∀ i j : Fin (2^h), i < j → 2 ≤ hits h (2^h+i.val) (2^h+j.val) rs

/-- Does the excess over 3h/2 stay bounded? -/
def boundedExcess : Prop :=
  ∃ C : ℕ, ∀ h : ℕ, 1 ≤ h → ∃ rs, robust h rs ∧ 2 * rs.length ≤ 3*h+C

/-- Together with the lower bound in the note, this asks for limit 3/2. -/
def slope : Prop :=
  ∀ d : ℕ, 0 < d → ∃ H : ℕ, ∀ h : ℕ, H ≤ h →
    ∃ rs, robust h rs ∧ 2*d * rs.length ≤ (3*d+1)*h

-- Supporting lemmas

theorem survives {h : ℕ} {a b : List Row} {r : Row}
    (hr : robust h (a ++ r :: b)) (i j : Fin (2^h)) (hij : i < j) :
    1 ≤ hits h (2^h+i.val) (2^h+j.val) (a ++ b) := by
  have hh := hr i j hij
  simp only [hits, List.filter_append, List.length_append, List.filter_cons] at *
  split at hh
  · rw [List.length_cons] at hh
    omega
  · omega

theorem excess_implies_slope (hb : boundedExcess) : slope := by
  obtain ⟨C, hc⟩ := hb
  intro d _
  refine ⟨d*C+1, ?_⟩
  intro h hh
  obtain ⟨rs, hr, hs⟩ := hc h (by omega)
  refine ⟨rs, hr, ?_⟩
  nlinarith [Nat.mul_le_mul_left d hs]

/-- Low bit first, beginning with the edge to node 2. -/
def readRow (code : ℕ) : Row := fun x => code.testBit (x-2)

def demo : List Row := [15410,13866,11546,14502,7254].map readRow

set_option maxHeartbeats 1200000 in
theorem five_rulers : robust 3 demo := by
  unfold robust
  decide +kernel

/-- Chord of x² between t/2 and t. -/
noncomputable def chord (t x : ℝ) : ℝ := (3*t*x - t^2)/2

theorem above_square (t a : ℝ) (ha : t/2 ≤ a) (hu : a ≤ t) :
    a^2 ≤ chord t a := by
  unfold chord
  nlinarith [mul_nonneg (sub_nonneg.mpr ha) (sub_nonneg.mpr hu)]

theorem below_square (t a : ℝ) (ht : 0 ≤ t) (ha : a ≤ t/2 ∨ t ≤ a) :
    chord t a ≤ a^2 := by
  unfold chord
  rcases ha with h | h
  · nlinarith [mul_nonneg (sub_nonneg.mpr h) (show 0 ≤ t-a by linarith)]
  · nlinarith [mul_nonneg (sub_nonneg.mpr h) (show 0 ≤ a-t/2 by linarith)]

theorem halve (t a : ℝ) : 4 * chord (t/2) (a/2) = chord t a := by
  unfold chord
  ring

theorem same_direction (t a b A B : ℝ) (ha : chord t a ≤ A) (hb : chord t b ≤ B) :
    chord t ((a+b)/2) ≤ (A+B)/2 := by
  unfold chord at *
  linarith

/-- The value B of the interpolant at b dominates both adjacent chords. -/
theorem opposite_directions (t a b B : ℝ) (ha : t/2 ≤ a) (hu : a ≤ t)
    (hb : chord t b ≤ B) (hb' : chord (t/2) b ≤ B) :
    3*a*b ≤ chord t a + 2*B := by
  unfold chord at *
  by_cases h : b ≤ t/2
  · nlinarith [mul_nonneg (sub_nonneg.mpr ha) (sub_nonneg.mpr h)]
  · nlinarith [mul_nonneg (sub_nonneg.mpr hu) (sub_nonneg.mpr (le_of_not_ge h))]

theorem fork_charge (a b A B P : ℝ) (hr : 3*a*b ≤ A + 2*B) (hp : 4*P = A) :
    P + 3/4*(a*b) ≤ (A+B)/2 := by linarith

theorem root_reserve (a b P : ℝ) (hb : b ≤ a) (ha : 0 ≤ a) (hp : a^2 ≤ 4*P) :
    a*b ≤ 4*P := by nlinarith

theorem total_bound (h m reserve : ℝ) (hh : reserve + (3/4)*(2*h) ≤ m)
    (hr : 2 ≤ 4*reserve) : 3*h+1 ≤ 2*m := by linarith

end Branches.Ruler
