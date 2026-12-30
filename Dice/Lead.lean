import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-! EE-020 · The changing favorite. -/

namespace Dice.Lead

/-- Read the labels from highest to lowest. Each letter identifies its die. -/
def size (w : List Bool) : ℕ := w.count true * w.count false

/-- How many ordered outcomes of k rolls of each die does side b win?
The difference counts the outcomes containing the top label at least once. -/
def wins (b : Bool) (k : ℕ) : List Bool → ℕ
  | [] => 0
  | c :: w => wins b k w + if c = b then size (c :: w)^k - size w^k else 0

def possible (r n : ℕ) : Prop :=
  0 < n ∧ ∃ (w : List Bool) (k : ℕ → ℕ) (b : ℕ → Bool),
    w.count true = n ∧ w.count false = n ∧ 0 < k 0 ∧
    (∀ i < r, k i < k (i+1) ∧ b i ≠ b (i+1)) ∧
    ∀ i ≤ r, 3 * size w ^ k i ≤ 4 * wins (b i) (k i) w

def least (r n : ℕ) : Prop := possible r n ∧ ∀ m, possible r m → n ≤ m

/-- Must the least numbers of faces be asymptotic to a geometric sequence? -/
def geometric : Prop :=
  ∃ (N : ℕ → ℕ) (C q : ℝ), (∀ r, least r (N r)) ∧ 0 < C ∧ 1 < q ∧
    ∀ ε : ℝ, 0 < ε → ∃ R : ℕ, ∀ r ≥ R, |(N r : ℝ) / (C * q^r) - 1| < ε

-- Supporting lemmas

theorem size_cons_le (b : Bool) (w : List Bool) : size w ≤ size (b :: w) := by
  cases b <;> simp [size, List.count_cons, Nat.mul_add, Nat.add_mul]

theorem total (b : Bool) {k : ℕ} (hk : 0 < k) (w : List Bool) :
    wins b k w + wins (!b) k w = size w ^ k := by
  induction w with
  | nil => simp [wins, size, zero_pow hk.ne']
  | cons c w ih =>
    have h := Nat.pow_le_pow_left (size_cons_le c w) k
    cases c <;> cases b <;> simp only [wins, Bool.not_true, Bool.not_false,
      if_true, Bool.false_eq_true, Bool.true_eq_false, if_false] at * <;> omega

theorem at_most (b : Bool) {k : ℕ} (hk : 0 < k) (w : List Bool) :
    (wins b k w : ℝ) ≤ (size w : ℝ)^k := by
  have h := total b hk w
  exact_mod_cast (show wins b k w ≤ size w ^ k by omega)

noncomputable section

/-- In comparing two roll counts, the slope changes sign at a. -/
def gap (s t : ℕ) (a x : ℝ) := s * x^t - t * a^(t-s) * x^s

theorem slope {s t : ℕ} (hs : 0 < s) (hst : s < t) (a x : ℝ) :
    HasDerivAt (gap s t a) (s * (t : ℝ) * x^(s-1) * (x^(t-s) - a^(t-s))) x := by
  have h := ((hasDerivAt_pow t x).const_mul (s : ℝ)).sub
    ((hasDerivAt_pow s x).const_mul ((t : ℝ) * a^(t-s)))
  rw [show t-1 = s-1+(t-s) by omega, pow_add] at h
  convert h using 1
  ring

theorem decreasing {s t : ℕ} (hs : 0 < s) (hst : s < t) (a : ℝ) :
    AntitoneOn (gap s t a) (Set.Icc 0 a) := by
  refine antitoneOn_of_hasDerivWithinAt_nonpos (convex_Icc _ _)
    (fun x _ => (slope hs hst a x).continuousAt.continuousWithinAt)
    (fun x _ => (slope hs hst a x).hasDerivWithinAt) ?_
  intro x hx
  have ⟨hx0, hxa⟩ := interior_subset hx
  exact mul_nonpos_of_nonneg_of_nonpos (by positivity)
    (sub_nonpos.mpr (pow_le_pow_left₀ hx0 hxa _))

theorem increasing {s t : ℕ} (hs : 0 < s) (hst : s < t) {a : ℝ} (ha : 0 ≤ a) :
    MonotoneOn (gap s t a) (Set.Ici a) := by
  refine monotoneOn_of_hasDerivWithinAt_nonneg (convex_Ici _)
    (fun x _ => (slope hs hst a x).continuousAt.continuousWithinAt)
    (fun x _ => (slope hs hst a x).hasDerivWithinAt) ?_
  intro x hx
  have hxa : a ≤ x := interior_subset hx
  have hx0 := le_trans ha hxa
  exact mul_nonneg (by positivity) (sub_nonneg.mpr (pow_le_pow_left₀ ha hxa _))

/-- Sum the increments of gap on any selection of steps of the word.
Taking all positive increments gives an upper bound regardless of color. -/
theorem envelope {s t : ℕ} (hs : 0 < s) (hst : s < t) {a : ℝ} (ha : 0 ≤ a)
    (b : Bool) (w : List Bool) :
    s * (wins b t w : ℝ) - t * a^(t-s) * (wins b s w : ℝ) ≤
      gap s t a (max a (size w)) - gap s t a a := by
  induction w with
  | nil => simp [size, wins, max_eq_left ha]
  | cons c w ih =>
    have hm : (size w : ℝ) ≤ size (c :: w) := by exact_mod_cast size_cons_le c w
    have hi := increasing hs hst ha
    rw [wins, wins]
    by_cases hc : c = b
    · simp only [if_pos hc, Nat.cast_add, Nat.cast_sub (Nat.pow_le_pow_left (size_cons_le c w) _),
        Nat.cast_pow]
      have hstep : gap s t a (size (c :: w)) - gap s t a (size w) ≤
          gap s t a (max a (size (c :: w))) - gap s t a (max a (size w)) := by
        rcases le_total a (size w : ℝ) with h|h
        · rw [max_eq_right h, max_eq_right (h.trans hm)]
        · rw [max_eq_left h]
          have lo := decreasing hs hst a (show (size w : ℝ) ∈ Set.Icc 0 a from
            ⟨by positivity, h⟩) ⟨ha, le_rfl⟩ h
          rcases le_total a (size (c :: w) : ℝ) with k|k
          · rw [max_eq_right k]
            linarith
          · rw [max_eq_left k]
            have := decreasing hs hst a ⟨by positivity,h⟩ ⟨by positivity,k⟩ hm
            linarith
      unfold gap at *
      linarith
    · simp only [if_neg hc, add_zero]
      have h := hi (show max a (size w) ∈ Set.Ici a from Set.mem_Ici.mpr (le_max_left _ _))
        (show max a (size (c :: w)) ∈ Set.Ici a from Set.mem_Ici.mpr (le_max_left _ _)) (max_le_max le_rfl hm)
      linarith

/-- An upper interval of the same s-mass has at least as much t-mass. -/
theorem rearrange {s t : ℕ} (hs : 0 < s) (hst : s < t) {a u : ℝ}
    (ha : 0 ≤ a) (hu : a ≤ u) (b : Bool) (w : List Bool)
    (hw : (size w : ℝ) ≤ u) (small : (wins b s w : ℝ) ≤ u^s - a^s) :
    (wins b t w : ℝ) ≤ u^t - a^t := by
  have h := envelope hs hst ha b w
  have h' := increasing hs hst ha (show max a (size w) ∈ Set.Ici a from Set.mem_Ici.mpr (le_max_left _ _))
    (show u ∈ Set.Ici a from hu) (max_le hu hw)
  have hc := mul_le_mul_of_nonneg_left small (show 0 ≤ (t : ℝ) * a^(t-s) by positivity)
  apply le_of_mul_le_mul_left _ (show 0 < (s : ℝ) by positivity)
  unfold gap at h h'
  linarith

theorem small_table {k : ℕ} (h : 0 < k) (h' : k < 12) :
    (1:ℝ)/4 ≤ (41/42:ℝ)^k - (61/84:ℝ)^k ∧
    (41/42:ℝ)^k - (61/84:ℝ)^k < 3/4 := by
  interval_cases k <;> norm_num

/-- At most 42 faces. The side without the top label cannot come
from a quarter or less to three quarters or more. -/
theorem no_comeback {s t : ℕ} (hs : 0 < s) (hst : s < t)
    (b : Bool) (w : List Bool) (M : ℝ) (hM : 0 < M)
    (hw : (size w : ℝ) ≤ 41/42 * M)
    (small : 4 * (wins b s w : ℝ) ≤ M^s) :
    4 * (wins b t w : ℝ) < 3 * M^t := by
  have ht := hs.trans hst
  by_cases h : t < 12
  · have hl := mul_le_mul_of_nonneg_right (small_table hs (hst.trans h)).1
      (show 0 ≤ M^s by positivity)
    have hu := mul_lt_mul_of_pos_right (small_table ht h).2 (show 0 < M^t by positivity)
    have g := rearrange hs hst (show (0:ℝ) ≤ 61/84*M by positivity)
      (show 61/84*M ≤ 41/42*M by linarith) b w hw
      (by rw [mul_pow, mul_pow]; linarith)
    rw [mul_pow, mul_pow] at g
    linarith
  · have hpow := pow_le_pow_of_le_one (show (0:ℝ) ≤ 41/42 by norm_num)
      (show (41:ℝ)/42 ≤ 1 by norm_num) (le_of_not_gt h)
    have hu := mul_lt_mul_of_pos_right
      (lt_of_le_of_lt hpow (show (41/42:ℝ)^12 < 3/4 by norm_num))
      (show 0 < M^t by positivity)
    have g := (at_most b ht w).trans (pow_le_pow_left₀ (by positivity) hw t)
    rw [mul_pow] at g
    linarith

theorem top_required {s t : ℕ} (hs : 0 < s) (hst : s < t)
    {n : ℕ} (hn : 0 < n) (hn' : n ≤ 42) {c : Bool} {w : List Bool}
    (ha : (c :: w).count true = n) (hb : (c :: w).count false = n)
    {a b : Bool} (hab : a ≠ b)
    (first : 3 * size (c :: w)^s ≤ 4 * wins a s (c :: w))
    (second : 3 * size (c :: w)^t ≤ 4 * wins b t (c :: w)) : c = b := by
  by_contra h
  have hsum : wins a s (c :: w) + wins b s (c :: w) = size (c :: w)^s := by
    have e : b = !a := by cases a <;> cases b <;> simp_all
    rw [e, total _ hs]
  have he : size (c :: w) = n*n := by simp [size, ha, hb]
  have hw : size w + n = n*n := by
    cases c <;> simp [List.count_cons] at ha hb <;> unfold size <;> nlinarith
  have hm : (size w : ℝ) ≤ 41/42 * (↑(n*n) : ℝ) := by
    have le : 42 * size w ≤ 41 * (n*n) := by nlinarith
    have g : (42:ℝ) * size w ≤ 41 * (↑(n*n) : ℝ) := by exact_mod_cast le
    linarith
  have hh : 4 * wins b s w ≤ (n*n)^s := by
    rw [he, wins.eq_2 b s c w, if_neg h] at hsum
    rw [he] at first
    omega
  rw [he, wins, if_neg h, add_zero] at second
  have g := no_comeback hs hst b w (↑(n*n) : ℝ) (by positivity) hm (by exact_mod_cast hh)
  exact (not_le_of_gt g) (by exact_mod_cast second)

theorem two_lower {n : ℕ} (h : possible 2 n) : 43 ≤ n := by
  obtain ⟨hn, w, k, b, ha, hb, hk, step, fav⟩ := h
  by_contra! h'
  cases w with
  | nil => simp at ha; omega
  | cons c w =>
    have h₀ := step 0 (by decide)
    have h₁ := step 1 (by decide)
    have t₁ := top_required hk h₀.1 hn (by omega) ha hb h₀.2
      (fav 0 (by decide)) (fav 1 (by decide))
    have t₂ := top_required (hk.trans h₀.1) h₁.1 hn (by omega) ha hb h₁.2
      (fav 1 (by decide)) (fav 2 (by decide))
    exact h₁.2 (t₁.symm.trans t₂)

/-- One A, eleven B, forty-two A and thirty-two B, in descending order. -/
def exampleWord : List Bool := true :: (List.replicate 11 false ++
  List.replicate 42 true ++ List.replicate 32 false)

set_option maxHeartbeats 1400000 in
theorem two_upper : possible 2 43 := by
  refine ⟨by decide, exampleWord, (fun i => if i = 0 then 1 else if i = 1 then 9 else 64),
    (fun i => decide (i ≠ 1)), by decide, by decide, by decide, ?_, ?_⟩
  · intro i hi
    interval_cases i <;> decide
  · intro i hi
    interval_cases i <;> decide +kernel

theorem two_exact : least 2 43 := ⟨two_upper, fun _ h => two_lower h⟩

end

end Dice.Lead
