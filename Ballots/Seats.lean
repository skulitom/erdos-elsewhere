import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fin.VecNotation
import Mathlib.Data.Real.Sqrt
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-! EE-013 · A list for any size. -/

noncomputable section

namespace Ballots.Seats

/-- The n+1 candidates occupy a line. A list assigns each a distinct rank, starting at 0. -/
abbrev Order (n : ℕ) := Fin (n+1) → Fin (n+1)

/-- Each of the w i voters on gap i approves its two endpoints. -/
def coverage {n : ℕ} (w : Fin n → ℕ) (p : Order n) (k : ℕ) : ℕ :=
  ∑ i : Fin n, if (p i.castSucc).val < k ∨ (p i.succ).val < k then w i else 0

/-- A single list must perform well against every competing list, at every size. -/
def guarantees (c : ℝ) : Prop :=
  ∀ (n : ℕ) (w : Fin n → ℕ), ∃ p : Order n, Function.Injective p ∧
    ∀ k ≤ n+1, ∀ q : Order n, Function.Injective q →
      c * coverage w q k ≤ (coverage w p k : ℝ)

def ratio : ℝ := (1 + Real.sqrt 5) / 4

/-- Can one always attain this factor simultaneously? -/
def oneList : Prop := guarantees ratio

-- Supporting lemmas

/-- The two middle gaps have weight a and the outer gaps weight b. -/
def trap (a b : ℕ) : Fin 4 → ℕ := ![b, a, a, b]

theorem trap_score (a b : ℕ) (p : Order 4) (k : ℕ) :
    coverage (trap a b) p k =
      (if (p 0).val < k ∨ (p 1).val < k then b else 0) +
      ((if (p 1).val < k ∨ (p 2).val < k then a else 0) +
      ((if (p 2).val < k ∨ (p 3).val < k then a else 0) +
      (if (p 3).val < k ∨ (p 4).val < k then b else 0))) := by
  simp only [coverage, Fin.sum_univ_succ, Finset.univ_eq_empty, Finset.sum_empty, add_zero]
  rfl

/-- Starting away from the middle imposes a loss at one seat. -/
theorem first_seat (a b : ℕ) (p : Order 4) (hp : Function.Injective p)
    (h : (p 2).val ≠ 0) : coverage (trap a b) p 1 ≤ a+b := by
  have h₁ := hp.ne (show (0 : Fin 5) ≠ 3 by decide)
  have h₂ := hp.ne (show (0 : Fin 5) ≠ 4 by decide)
  have h₃ := hp.ne (show (1 : Fin 5) ≠ 3 by decide)
  have h₄ := hp.ne (show (1 : Fin 5) ≠ 4 by decide)
  rw [trap_score]
  split_ifs <;> omega

/-- Starting in the middle leaves an outer gap uncovered at two seats. -/
theorem second_seat (a b : ℕ) (p : Order 4) (hp : Function.Injective p)
    (h : (p 2).val = 0) : coverage (trap a b) p 2 ≤ 2*a+b := by
  have h₁ := hp.ne (show (0 : Fin 5) ≠ 3 by decide)
  have h₂ := hp.ne (show (0 : Fin 5) ≠ 4 by decide)
  have h₃ := hp.ne (show (1 : Fin 5) ≠ 3 by decide)
  have h₄ := hp.ne (show (1 : Fin 5) ≠ 4 by decide)
  have u₁ := hp.ne (show (0 : Fin 5) ≠ 2 by decide)
  have u₂ := hp.ne (show (1 : Fin 5) ≠ 2 by decide)
  have u₃ := hp.ne (show (3 : Fin 5) ≠ 2 by decide)
  have u₄ := hp.ne (show (4 : Fin 5) ≠ 2 by decide)
  rw [trap_score]
  split_ifs <;> omega

theorem tradeoff {c : ℝ} (hc : guarantees c) (a b : ℕ) :
    c * (2 * (a : ℝ)) ≤ a + (b : ℝ) ∨
    c * (2 * ((a : ℝ) + b)) ≤ 2*a + (b : ℝ) := by
  obtain ⟨p, hp, h⟩ := hc 4 (trap a b)
  by_cases mid : (p 2).val = 0
  · right
    let q : Order 4 := ![2,0,3,1,4]
    have hi : Function.Injective q := by unfold Function.Injective q; decide
    have eq : coverage (trap a b) q 2 = 2*(a+b) := by
      rw [trap_score]
      simp +decide [q]
      omega
    have bound := h 2 (by decide) q hi
    rw [eq] at bound
    have upper : (coverage (trap a b) p 2 : ℝ) ≤ 2*a + (b : ℝ) := by
      exact_mod_cast second_seat a b p hp mid
    push_cast at bound
    exact bound.trans upper
  · left
    let q : Order 4 := ![2,1,0,3,4]
    have hi : Function.Injective q := by unfold Function.Injective q; decide
    have eq : coverage (trap a b) q 1 = 2*a := by
      rw [trap_score]
      simp +decide [q]
      omega
    have bound := h 1 (by decide) q hi
    rw [eq] at bound
    have upper : (coverage (trap a b) p 1 : ℝ) ≤ a + (b : ℝ) := by
      exact_mod_cast first_seat a b p hp mid
    push_cast at bound
    exact bound.trans upper

theorem ratio_identity : 4 * ratio^2 = 2 * ratio + 1 := by
  unfold ratio
  nlinarith [Real.sq_sqrt (show (0 : ℝ) ≤ 5 by norm_num)]

/-- Even with whole voters, five candidates rule out any larger factor. -/
theorem upper_bound {c : ℝ} (hc : guarantees c) : c ≤ ratio := by
  by_contra! high
  have pos : 0 < 2 * ratio - 1 := by
    unfold ratio
    nlinarith [Real.sq_sqrt (show (0 : ℝ) ≤ 5 by norm_num),
      Real.sqrt_nonneg 5]
  have gap : 0 < 2 * (c - ratio) := by linarith
  obtain ⟨a, ha⟩ := exists_nat_gt (1 / (2 * (c - ratio)))
  have ha' := (div_lt_iff₀ gap).mp ha
  have ha₀ : 0 < (a : ℝ) := lt_trans (one_div_pos.mpr gap) ha
  let b := ⌈(2 * ratio - 1) * a⌉₊
  have hb : (2 * ratio - 1) * a ≤ (b : ℝ) := Nat.le_ceil _
  have hb' : (b : ℝ) < (2 * ratio - 1) * a + 1 :=
    Nat.ceil_lt_add_one (mul_pos pos ha₀).le
  rcases tradeoff hc a b with h | h
  · linarith
  · have hs : 0 < (a : ℝ) + b := add_pos_of_pos_of_nonneg ha₀ (Nat.cast_nonneg _)
    have h₁ := mul_lt_mul_of_pos_right high (show 0 < 2 * ((a : ℝ) + b) by linarith)
    have h₂ := mul_le_mul_of_nonneg_left hb pos.le
    have h₃ := congrArg (fun z : ℝ => z * a) ratio_identity
    dsimp at h₃
    linarith

/-- The middle greedy block wins at least half of a two-block challenge.
Keep the better of its two neighbors as well. -/
theorem middle_block (left mid right x y : ℕ)
    (hx : x ≤ mid) (hy : y ≤ mid) (hall : x + y ≤ left + mid + right) :
    3 * (x + y) ≤ 4 * (mid + max left right) := by
  omega

/-- Dropping one lightest block out of at least four loses at most a quarter. -/
theorem drop_lightest (total light r : ℕ)
    (hr : 3 ≤ r) (h : (r+1) * light ≤ total) :
    3 * total ≤ 4 * (total - light) := by
  have h' : 4 * light ≤ total :=
    le_trans (Nat.mul_le_mul_right light (show 4 ≤ r+1 by omega)) h
  omega

end Ballots.Seats

end
