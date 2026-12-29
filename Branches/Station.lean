import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-! EE-016 · The moving station. -/

noncomputable section

namespace Branches.Station

/-- A distance table on any collection of marked points, scaled to diameter
at most one. The four-point condition says it is a tree metric. -/
structure Tree (α : Type) where
  dist : α → α → ℝ
  nonneg : ∀ x y, 0 ≤ dist x y
  zero : ∀ x y, dist x y = 0 ↔ x = y
  symm : ∀ x y, dist x y = dist y x
  triangle : ∀ x y z, dist x z ≤ dist x y + dist y z
  small : ∀ x y, dist x y ≤ 1
  four : ∀ a b c d, dist a b + dist c d ≤
    max (dist a c + dist b d) (dist a d + dist b c)

variable {α : Type} {n : ℕ}

/-- Directional derivative of one term, divided by the common positive
factor (q+1) * dist(x,y)^q when y ≠ x. The exponent in the cost is p=q+1.
The positive sign means the path to t starts away from y. -/
def slope (T : Tree α) (q : ℝ) (x y t : α) : ℝ :=
  let a := (T.dist x t / T.dist x y) ^ q
  if T.dist y t = T.dist x y + T.dist x t then a else -a

/-- Test every branch represented among the marks. The derivative criterion
is equivalent to minimizing over the entire geometric realization. -/
def optimal (T : Tree α) (town : Fin n → α) (w : Fin n → ℝ) (q : ℝ) (x : α) : Prop :=
  ∀ y, x ≠ y → 0 ≤ ∑ i, w i * slope T q x y (town i)

/-- Does every increasing finite list of exponents cost at most half a
diameter in total station travel? The sample includes m+1 positions. -/
def halfTrip : Prop :=
  ∀ (β : Type) (T : Tree β) (N : ℕ) (town : Fin (N+1) → β) (w : Fin (N+1) → ℝ),
    (∀ i, 0 < w i) → ∀ (m : ℕ) (q : ℕ → ℝ) (x : ℕ → β),
    (∀ j ≤ m, 0 < q j ∧ optimal T town w (q j) (x j)) →
    (∀ j < m, q j < q (j+1)) →
    (∑ j ∈ Finset.range m, T.dist (x j) (x (j+1))) ≤ 1/2

-- Supporting lemmas

theorem small_power {a b q : ℝ} (ha : 0 ≤ a) (h : a < b) (hq : 0 < q) :
    (a/b)^q < 1 := by
  have hb := lt_of_le_of_lt ha h
  simpa using Real.rpow_lt_rpow (div_nonneg ha hb.le) ((div_lt_one hb).2 h) hq

theorem large_power {a b q : ℝ} (hb : 0 < b) (h : b ≤ a) (hq : 0 < q) :
    1 ≤ (a/b)^q := by
  simpa using Real.rpow_le_rpow (by norm_num : (0:ℝ) ≤ 1) ((one_le_div hb).2 h) hq.le

/-- A town on the x side of a long path pulls harder from y in normalized
units, even if the exponents are different. -/
theorem outside (T : Tree α) {q r : ℝ} (hq : 0 < q) (hr : 0 < r)
    {x y t : α} (h : 1/2 < T.dist x y)
    (he : T.dist y t = T.dist x y + T.dist x t) :
    slope T q x y t + slope T r y x t < 0 := by
  have h₁ := small_power (T.nonneg x t) (show T.dist x t < T.dist x y by
    linarith [T.small y t]) hq
  have h₂ := large_power (show 0 < T.dist x y by linarith)
    (show T.dist x y ≤ T.dist y t by linarith [T.nonneg x t]) hr
  have ne : T.dist x t ≠ T.dist x y + T.dist y t := by linarith
  simp only [slope, T.symm y x, if_pos he, if_neg ne]
  linarith

theorem opposing_slopes (T : Tree α) {q r : ℝ} (hq : 0 < q) (hr : 0 < r)
    {x y : α} (h : 1/2 < T.dist x y) (t : α) :
    slope T q x y t + slope T r y x t < 0 := by
  by_cases he : T.dist y t = T.dist x y + T.dist x t
  · exact outside T hq hr h he
  by_cases hf : T.dist x t = T.dist y x + T.dist y t
  · rw [add_comm]
    exact outside T hr hq (by rwa [T.symm y x]) hf
  have hxy : 0 < T.dist x y := by linarith
  have hxt : 0 < T.dist x t := by
    apply lt_of_le_of_ne (T.nonneg x t)
    intro hz
    have eq := (T.zero x t).1 hz.symm
    subst t
    exact he (by rw [T.symm y x, ← hz, add_zero])
  have h₁ := Real.rpow_pos_of_pos (div_pos hxt hxy) q
  have h₂ := Real.rpow_nonneg (div_nonneg (T.nonneg y t) (T.nonneg y x)) r
  simp only [slope, if_neg he, if_neg hf]
  linarith

/-- The full half-diameter bound for any pair of station locations. -/
theorem one_trip (T : Tree α) {town : Fin (n+1) → α} {w : Fin (n+1) → ℝ}
    (hw : ∀ i, 0 < w i) {q r : ℝ} (hq : 0 < q) (hr : 0 < r)
    {x y : α} (hx : optimal T town w q x) (hy : optimal T town w r y) :
    T.dist x y ≤ 1/2 := by
  by_contra! h
  have hne : x ≠ y := fun e => by linarith [(T.zero x y).2 e]
  have lower := add_nonneg (hx y hne) (hy x hne.symm)
  rw [← Finset.sum_add_distrib] at lower
  apply not_lt_of_ge lower
  apply Finset.sum_neg
  · intro i _
    rw [← mul_add]
    exact mul_neg_of_pos_of_neg (hw i) (opposing_slopes T hq hr h _)
  · exact ⟨0, Finset.mem_univ _⟩

/-- On a star, a later arm with population a must compete against the
previous one of population b. Here L and M are the two arm lengths. -/
theorem peak_bound {a b L M s q : ℝ} (ha : 0 < a) (hab : a ≤ b)
    (hs : 0 ≤ s) (hL : s ≤ L) (hM : 0 ≤ M) (hq : 0 < q)
    (balance : b * (M+s)^q ≤ a * (L-s)^q) :
    2*s ≤ L-M := by
  by_contra! h
  have strict := Real.rpow_lt_rpow (sub_nonneg.mpr hL)
    (show L-s < M+s by linarith) hq
  have le := mul_le_mul_of_nonneg_right hab (Real.rpow_nonneg (add_nonneg hM hs) q)
  exact (not_lt_of_ge (le.trans balance)) (mul_lt_mul_of_pos_left strict ha)

/-- The three-town example at cost exponent p=3. -/
theorem tripod_balance :
    4 * ((4:ℝ) - 2/13)^2 = 16 * (1 + 2/13)^2 + (6 + 2/13)^2 := by
  norm_num

end Branches.Station

end
