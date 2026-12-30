import Mathlib.Data.Real.Basic
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-026 · ABBA and BAAB. -/

namespace Words.Nest

abbrev Word := List Bool

/-- A scattered occurrence is specified by its increasing list of positions. -/
def occ : Word → Word → ℕ
  | [], _ => 1
  | _::_, [] => 0
  | a::p, b::w => occ (a::p) w + if a = b then occ p w else 0

def score (w : Word) : ℕ :=
  min (occ [false,true,true,false] w) (occ [true,false,false,true] w)

def balanced (n : ℕ) (w : Word) : Prop :=
  w.count false = n ∧ w.count true = n

def blocks (n j : ℕ) : Word :=
  List.replicate (n-j) false ++ List.replicate j true ++
    List.replicate j false ++ List.replicate (n-j) true

def sharp : Prop :=
  ∀ n ≥ 3, ∀ w : Word, balanced n w → ∃ j, 0 < j ∧ j < n ∧
    2 * score w ≤ (n-j)*j*j*(j-1)

def unique : Prop :=
  ∀ n ≥ 3, ∀ w : Word, balanced n w →
    (∀ u, balanced n u → score u ≤ score w) →
      ∃ j, 0 < j ∧ j < n ∧ (w = blocks n j ∨ w = (blocks n j).map Bool.not)

-- Supporting lemmas

theorem complement (p w : Word) :
    occ (p.map Bool.not) (w.map Bool.not) = occ p w := by
  induction w generalizing p with
  | nil => cases p <;> rfl
  | cons b w ih =>
    cases p with
    | nil => rfl
    | cons a p =>
      have h := ih (a::p)
      rw [List.map_cons] at h
      conv_rhs => rw [occ]
      rw [List.map_cons, List.map_cons, occ, h, ih]
      cases a <;> cases b <;> rfl

theorem exchange (w : Word) : score (w.map Bool.not) = score w := by
  have f := complement [false,true,true,false] w
  have g := complement [true,false,false,true] w
  simp only [List.map_cons, List.map_nil, Bool.not_true, Bool.not_false] at f g
  unfold score
  rw [f,g,min_comm]

theorem legal {n j : ℕ} (h : j ≤ n) : balanced n (blocks n j) := by
  simp [balanced, blocks, List.count_replicate, h]

theorem skip_run {a b : Bool} (h : a ≠ b) (n : ℕ) (p w : Word) :
    occ (a::p) (List.replicate n b ++ w) = occ (a::p) w := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [List.replicate_succ, List.cons_append, occ, if_neg h, add_zero, ih]

theorem single_run (a : Bool) (n : ℕ) (w : Word) :
    occ [a] (List.replicate n a ++ w) = n + occ [a] w := by
  induction n with
  | zero => simp
  | succ n ih =>
    simp only [List.replicate_succ, List.cons_append, occ, ite_true, ih]
    omega

theorem first_run {a b : Bool} (h : b ≠ a) (n : ℕ) (p w : Word) :
    occ (a::b::p) (List.replicate n a ++ w) =
      occ (a::b::p) w + n * occ (b::p) w := by
  induction n with
  | zero => simp
  | succ n ih =>
    simp only [List.replicate_succ, List.cons_append, occ, ite_true, ih, skip_run h]
    ring

theorem double_run {a b : Bool} (h : b ≠ a) (n : ℕ) (p w : Word) :
    occ (a::a::b::p) (List.replicate n a ++ w) =
      occ (a::a::b::p) w + n * occ (a::b::p) w + n.choose 2 * occ (b::p) w := by
  induction n with
  | zero => simp
  | succ n ih =>
    simp only [List.replicate_succ, List.cons_append, occ, ite_true, ih, first_run h,
      Nat.choose_succ_succ n 1, Nat.choose_one_right]
    ring

theorem formula (n j : ℕ) : 2*score (blocks n j) = (n-j)*j*j*(j-1) := by
  have h : j.choose 2 * 2 = j*(j-1) := by
    cases j with
    | zero => rfl
    | succ j => simpa using (Nat.succ_mul_choose_eq j 1).symm
  unfold score blocks
  rw [← List.append_nil (List.replicate (n-j) true)]
  have ft : false ≠ true := by decide
  have tf : true ≠ false := by decide
  simp only [List.append_assoc, skip_run ft, skip_run tf, first_run ft, first_run tf,
    double_run ft, double_run tf, single_run, occ, add_zero, zero_add, mul_zero]
  rw [show (n-j)*(j.choose 2*j) = j*(j.choose 2*(n-j)) by ring, min_self]
  calc
    _ = j*(n-j)*(j.choose 2 * 2) := by ring
    _ = _ := by rw [h]; ring

theorem example_eight : score (blocks 8 6) = 180 := by decide +kernel

/-- In the two-point case L and R are distances from the mean. -/
theorem two_points {m a b L R : ℝ} (hl : L ≤ m) (hr : R ≤ m)
    (hw : 0 < L+R) (ha : a = m^2 + L*R)
    (hb : (m-b)*(L+R) = L*R) (hp : 0 ≤ L*R) :
    a*b ≤ m^3 := by
  have h : m*(L+R) ≤ a := by nlinarith [mul_nonneg (sub_nonneg.mpr hl) (sub_nonneg.mpr hr)]
  apply le_of_mul_le_mul_right _ hw
  rw [ha] at h ⊢
  nlinarith only [mul_le_mul_of_nonneg_right h hp,
    congrArg (fun x => (m^2+L*R)*x) hb]

/-- If t² is the mean, the smaller second moment a is at most t³. -/
theorem smaller {a b t : ℝ} (ha : 0 ≤ a) (hab : a ≤ b)
    (ht : 0 ≤ t) (h : a*b ≤ t^6) : a ≤ t^3 := by
  nlinarith [mul_le_mul_of_nonneg_left hab ha, pow_nonneg ht 3]

theorem weighted {a b t n : ℝ} (ha : 0 < a) (hu : a ≤ t^3)
    (hl : t^3 ≤ n*a) (h : a*b ≤ t^6) :
    n*a+b ≤ (n+1)*t^3 := by
  apply le_of_mul_le_mul_left _ ha
  nlinarith only [h, mul_nonneg (sub_nonneg.mpr hu) (sub_nonneg.mpr hl)]

theorem relax {a b t n : ℝ} (ha : 0 < a) (hu : a ≤ t^3)
    (hl : t^3 ≤ n*a) (h : a*b ≤ t^6) :
    n*(a-(t^2)^2) - (t^2-b) ≤ (1-t)*t^2*(n*t-1) := by
  linarith only [weighted ha hu hl h]

theorem asymptotic (t : ℝ) : (1-t)*t^3 ≤ 27/256 := by
  have h : 0 ≤ 16*t^2+8*t+3 := by nlinarith [sq_nonneg (4*t+1)]
  nlinarith only [mul_nonneg (sq_nonneg (4*t-3)) h]

end Words.Nest
