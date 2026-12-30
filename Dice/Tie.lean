import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Topology.Algebra.InfiniteSum.Real
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-! EE-023 · Room for two. -/

noncomputable section

namespace Dice.Tie

/-- s j is the probability of a score at least j. -/
structure Die where
  s : ℕ → ℝ
  one : s 0 = 1
  nonneg : ∀ j, 0 ≤ s j
  down : Antitone s
  vanish : ∀ ε : ℝ, 0 < ε → ∃ j, s j < ε

/-- With k+2 players, the contribution of this score to the probability
of exactly two winners, divided by k+2. Here x and y are successive tails. -/
def cell (k : ℕ) (x y : ℝ) := ((k:ℝ)+1)/2 * (x-y)^2 * (1-x)^k

def part (D : Die) (k j : ℕ) := cell k (D.s j) (D.s (j+1))

def chance (D : Die) (k : ℕ) : ℝ := ((k:ℝ)+2) * ∑' j, part D k j

/-- The lower limit of these probabilities is at least p. -/
def guarantees (D : Die) (p : ℝ) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ K : ℕ, ∀ k ≥ K, p - ε ≤ chance D k

def beats : Prop := ∃ D : Die, ∃ p : ℝ, 201/1000 < p ∧ guarantees D p

def geometric : Prop :=
  ∃ (D : Die) (r : ℝ), 0 < r ∧ r < 1 ∧ (∀ j, D.s j = r^j) ∧
    ∀ (E : Die) (p : ℝ), guarantees E p → guarantees D p

-- Supporting lemmas

open Real Finset Filter

/-- A rational approximation just above the critical ratio. -/
def a : ℝ := 28467/100000
def C : ℝ := a*(1-a)

theorem constants : 0 < a ∧ a < 1/2 ∧ 0 < C ∧ C < 203633/1000000 := by
  norm_num [C,a]

/-- Ten Taylor terms at half the required argument suffice. -/
theorem log_test : (1-a)/(2*a) ≤ -log a := by
  have ha := constants.1
  let z := (1-a)/(4*a)
  have e : exp z ≤ 1874253/1000000 := by
    refine (Real.exp_bound' (x := z) (by norm_num [z,a]) (by norm_num [z,a])
      (n := 10) (by decide)).trans ?_
    norm_num [z, a, sum_range_succ, Nat.factorial]
  rw [← Real.exp_le_exp, Real.exp_neg, Real.exp_log ha]
  rw [show (1-a)/(2*a) = z+z by unfold z; ring, Real.exp_add]
  exact le_trans (mul_self_le_mul_self (Real.exp_pos _).le e) (by norm_num [a])

def loss (x : ℝ) := -C * log x - (1-x)^2/2

theorem loss_slope {x : ℝ} (hx : 0 < x) :
    HasDerivAt loss ((x-a)*(1-a-x)/x) x := by
  have h := ((Real.hasDerivAt_log hx.ne').const_mul (-C)).sub
    (((((hasDerivAt_id' x).const_sub (1:ℝ))).pow 2).div_const 2)
  convert h using 1
  unfold C
  field_simp
  ring

theorem ratio_bound {r : ℝ} (hr : 0 < r) (hr' : r ≤ 1) :
    (1-r)^2/2 ≤ C * (-log r) := by
  obtain ⟨ha, hm, _, _⟩ := constants
  have trend : 0 ≤ loss r := by
    have anchor : 0 ≤ loss a := by
      have h := (div_le_iff₀ (by positivity : (0:ℝ) < 2*a)).mp log_test
      unfold loss C
      linarith only [mul_le_mul_of_nonneg_right h (by linarith : 0 ≤ 1-a)]
    have endpt : loss 1 = 0 := by simp [loss]
    rcases le_total r a with h|h
    · have down : AntitoneOn loss (Set.Icc r a) := by
        have pos {x : ℝ} (hx : x ∈ Set.Icc r a) := hr.trans_le hx.1
        refine antitoneOn_of_hasDerivWithinAt_nonpos (convex_Icc _ _)
          (fun _ hx => (loss_slope (pos hx)).continuousAt.continuousWithinAt)
          (fun _ hx => (loss_slope (pos (interior_subset hx))).hasDerivWithinAt) ?_
        intro x hx
        obtain ⟨h₁,h₂⟩ := interior_subset hx
        exact div_nonpos_of_nonpos_of_nonneg
          (mul_nonpos_of_nonpos_of_nonneg (by linarith) (by linarith)) (by linarith)
      exact anchor.trans (down ⟨le_rfl,h⟩ ⟨h,le_rfl⟩ h)
    rcases le_total r (1-a) with k|k
    · have up : MonotoneOn loss (Set.Icc a r) := by
        have pos {x : ℝ} (hx : x ∈ Set.Icc a r) := ha.trans_le hx.1
        refine monotoneOn_of_hasDerivWithinAt_nonneg (convex_Icc _ _)
          (fun _ hx => (loss_slope (pos hx)).continuousAt.continuousWithinAt)
          (fun _ hx => (loss_slope (pos (interior_subset hx))).hasDerivWithinAt) ?_
        intro x hx
        obtain ⟨h₁,h₂⟩ := interior_subset hx
        exact div_nonneg (mul_nonneg (by linarith) (by linarith)) (by linarith)
      exact anchor.trans (up ⟨le_rfl,h⟩ ⟨h,le_rfl⟩ h)
    · have down : AntitoneOn loss (Set.Icc r 1) := by
        have pos {x : ℝ} (hx : x ∈ Set.Icc r 1) := hr.trans_le hx.1
        refine antitoneOn_of_hasDerivWithinAt_nonpos (convex_Icc _ _)
          (fun _ hx => (loss_slope (pos hx)).continuousAt.continuousWithinAt)
          (fun _ hx => (loss_slope (pos (interior_subset hx))).hasDerivWithinAt) ?_
        intro x hx
        obtain ⟨h₁,h₂⟩ := interior_subset hx
        exact div_nonpos_of_nonpos_of_nonneg
          (mul_nonpos_of_nonneg_of_nonpos (by linarith) (by linarith)) (by linarith)
      exact endpt.ge.trans (down ⟨le_rfl,hr'⟩ ⟨hr',le_rfl⟩ hr')
  unfold loss at trend
  linarith

def column (N : ℕ) (x y : ℝ) := ∑ k ∈ range N, cell k x y

theorem column_formula (N : ℕ) (x y : ℝ) :
    2 * x^2 * column N x y = (x-y)^2 * (1-(1+N*x)*(1-x)^N) := by
  unfold column
  induction N with
  | zero => simp
  | succ n ih =>
    rw [sum_range_succ, mul_add, ih, pow_succ, Nat.cast_succ]
    unfold cell
    ring

theorem column_bound (N : ℕ) {x y : ℝ} (hx : 0 < x) (hx' : x ≤ 1) :
    column N x y ≤ (1-y/x)^2/2 := by
  apply le_of_mul_le_mul_left _ (show 0 < 2*x^2 by positivity)
  rw [column_formula, show 2*x^2*((1-y/x)^2/2) = (x-y)^2 by field_simp; ring]
  have h : 0 ≤ (1+N*x)*(1-x)^N :=
    mul_nonneg (by positivity) (pow_nonneg (by linarith) _)
  nlinarith only [mul_nonneg (sq_nonneg (x-y)) h]

theorem small_column (N : ℕ) {x y : ℝ} (hy : 0 ≤ y) (hyx : y ≤ x) (hx : x ≤ 1) :
    column N x y ≤ (((N:ℝ)+2)*x)^2/2 - (((N:ℝ)+2)*y)^2/2 := by
  have h0 := hy.trans hyx
  have h1 : (x-y)^2 ≤ x^2-y^2 := by nlinarith
  have h2 : 0 ≤ x^2-y^2 := (sq_nonneg _).trans h1
  have h : column N x y ≤ ∑ _k ∈ range N, ((N:ℝ)+2)/2 * (x^2-y^2) := by
    apply sum_le_sum
    intro k hk
    have hk' : (k:ℝ) < N := by exact_mod_cast mem_range.mp hk
    have p : (1-x)^k ≤ 1 := pow_le_one₀ (by linarith) (by linarith)
    unfold cell
    refine le_trans (mul_le_of_le_one_right (by positivity) p) ?_
    exact mul_le_mul (by linarith) h1 (sq_nonneg _) (by positivity)
  rw [sum_const, card_range, nsmul_eq_mul] at h
  linarith only [h, mul_nonneg (show 0 ≤ (N:ℝ)+2 by positivity) h2]

/-- A logarithmic budget until the remaining tail is small, then a
quadratic budget. Crossing the threshold can cost at most one half. -/
def budget (N : ℕ) (x : ℝ) : ℝ :=
  if 1 ≤ ((N:ℝ)+2)*x then 1 + C * log (((N:ℝ)+2)*x) else (((N:ℝ)+2)*x)^2/2

theorem budget_nonneg (N : ℕ) (x : ℝ) : 0 ≤ budget N x := by
  unfold budget
  split
  · next h => exact add_nonneg zero_le_one (mul_nonneg constants.2.2.1.le (log_nonneg h))
  · positivity

theorem budget_step (N : ℕ) {x y : ℝ} (hy : 0 ≤ y) (hyx : y ≤ x) (hx : x ≤ 1) :
    column N x y ≤ budget N x - budget N y := by
  have hN : 0 < (N:ℝ)+2 := by positivity
  unfold budget
  by_cases l : 1 ≤ ((N:ℝ)+2)*y
  · have l' := l.trans (mul_le_mul_of_nonneg_left hyx hN.le)
    have py : 0 < y := lt_of_le_of_ne hy (by intro h; rw [← h,mul_zero] at l; linarith)
    have px := py.trans_le hyx
    rw [if_pos l', if_pos l, log_mul hN.ne' px.ne', log_mul hN.ne' py.ne']
    have h := ratio_bound (div_pos py px) ((div_le_one px).mpr hyx)
    rw [log_div py.ne' px.ne'] at h
    exact (column_bound N px hx).trans (by linarith)
  rw [if_neg l]
  by_cases u : 1 ≤ ((N:ℝ)+2)*x
  · rw [if_pos u]
    have px : 0 < x := lt_of_le_of_ne (hy.trans hyx) (by intro h; rw [← h,mul_zero] at u; linarith)
    have ratio := div_nonneg hy px.le
    have hratio := (div_le_one px).mpr hyx
    have s : (1-y/x)^2 ≤ 1 := by nlinarith
    have t : (((N:ℝ)+2)*y)^2 ≤ 1 :=
      pow_le_one₀ (mul_nonneg hN.le hy) (le_of_not_ge l)
    linarith only [column_bound (y := y) N px hx, s, t, mul_nonneg constants.2.2.1.le (log_nonneg u)]
  · rw [if_neg u]
    exact small_column N hy hyx hx

theorem finite_budget (D : Die) (N J : ℕ) :
    (∑ k ∈ range N, ∑ j ∈ range J, part D k j) ≤ 1 + C * log ((N:ℝ)+2) := by
  rw [sum_comm]
  have h (j : ℕ) (hj : j ∈ range J) :
      ∑ k ∈ range N, part D k j ≤ budget N (D.s j) - budget N (D.s (j+1)) :=
    budget_step _ (D.nonneg _) (D.down (Nat.le_succ j)) ((D.down (Nat.zero_le j)).trans_eq D.one)
  apply (sum_le_sum h).trans
  rw [sum_range_sub' (fun j => budget N (D.s j))]
  apply (sub_le_self _ (budget_nonneg _ _)).trans
  rw [D.one, budget, mul_one, if_pos (by linarith [(Nat.cast_nonneg (α := ℝ) N)])]

theorem part_nonneg (D : Die) (k j : ℕ) : 0 ≤ part D k j := by
  have h := sub_nonneg.mpr ((D.down (Nat.zero_le j)).trans_eq D.one)
  unfold part cell
  positivity

theorem row_summable (D : Die) (k : ℕ) : Summable (part D k) := by
  refine summable_of_sum_range_le (part_nonneg D k)
    (c := 1 + C * log (((k+1:ℕ):ℝ)+2)) fun J => ?_
  apply le_trans _ (finite_budget D (k+1) J)
  exact single_le_sum (f := fun i => ∑ j ∈ range J, part D i j)
    (fun i _ => sum_nonneg fun j _ => part_nonneg D i j) (mem_range.mpr k.lt_succ_self)

def total (D : Die) (N : ℕ) := ∑ k ∈ range N, ∑' j, part D k j

theorem total_bound (D : Die) (N : ℕ) : total D N ≤ 1 + C * log ((N:ℝ)+2) := by
  have h := tendsto_finset_sum (range N) (fun k _ => (row_summable D k).hasSum.tendsto_sum_nat)
  exact le_of_tendsto' h (finite_budget D N)

theorem total_nonneg (D : Die) (N : ℕ) : 0 ≤ total D N := by
  exact sum_nonneg fun k _ => tsum_nonneg (part_nonneg D k)

theorem total_lower (D : Die) {q : ℝ} (hq : 0 ≤ q) (K : ℕ)
    (h : ∀ k ≥ K, q ≤ chance D k) (N : ℕ) :
    q * (log ((N:ℝ)+2) - log ((K:ℝ)+2)) ≤ total D N := by
  have short (n : ℕ) (hn : n ≤ K) : q * (log ((n:ℝ)+2) - log ((K:ℝ)+2)) ≤ total D n := by
    apply le_trans _ (total_nonneg D n)
    exact mul_nonpos_of_nonneg_of_nonpos hq (sub_nonpos.mpr
      (Real.log_le_log (by positivity) (by gcongr)))
  induction N with
  | zero => exact short 0 (Nat.zero_le _)
  | succ n ih =>
    by_cases hn : n < K
    · exact short _ hn
    have m := h n (le_of_not_gt hn)
    unfold chance at m
    have p : 0 < (n:ℝ)+2 := by positivity
    have p' : 0 < (n:ℝ)+1+2 := by positivity
    have e := log_le_sub_one_of_pos (div_pos p' p)
    rw [log_div p'.ne' p.ne'] at e
    have ee : ((n:ℝ)+1+2)/((n:ℝ)+2)-1 = 1/((n:ℝ)+2) := by field_simp
    rw [ee] at e
    have step := mul_le_mul_of_nonneg_left e hq
    rw [mul_one_div] at step
    have i := step.trans ((div_le_iff₀' p).mpr m)
    unfold total at *
    rw [sum_range_succ, Nat.cast_succ]
    linarith

theorem universal {p : ℝ} {D : Die} (h : guarantees D p) : p ≤ C := by
  by_contra! hp
  let q := p - (p-C)/2
  obtain ⟨K,hK⟩ := h ((p-C)/2) (by linarith)
  have hq : C < q := by unfold q; linarith
  have g (N : ℕ) : (q-C)*log ((N:ℝ)+2) ≤ 1 + q*log ((K:ℝ)+2) := by
    linarith only [total_lower D (constants.2.2.1.trans hq).le K hK N, total_bound D N]
  obtain ⟨N,hN⟩ := exists_nat_gt (exp ((1 + q*log ((K:ℝ)+2))/(q-C)))
  have ineq := (Real.lt_log_iff_exp_lt (show 0 < (N:ℝ)+2 by positivity)).mpr
    (show exp ((1 + q*log ((K:ℝ)+2))/(q-C)) < (N:ℝ)+2 by linarith)
  exact (not_lt_of_ge (g N)) ((div_lt_iff₀' (sub_pos.mpr hq)).mp ineq)

end Dice.Tie

end
