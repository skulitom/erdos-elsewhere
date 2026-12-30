import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-022 · The red team. -/

namespace Dice.Team

/-- (label, number of faces). A run of consecutive faces on the same die
may be compressed to a single label. Different dice must never tie. -/
abbrev Die := List (ℕ × ℕ)

def sumOn (f : ℕ → ℤ) : Die → ℤ
  | [] => 0
  | (x,m) :: d => m * f x + sumOn f d

def below (d : Die) (x : ℕ) : ℤ := sumOn (fun t => if t < x then 1 else 0) d

def faces (d : Die) : ℤ := sumOn (fun _ => 1) d

def apart (a b : Die) : Prop := ∀ u ∈ a, ∀ v ∈ b, u.1 ≠ v.1

def pair (a b : Die) : ℤ := sumOn (below b) a

def triple (a b c : Die) : ℤ := sumOn (fun x => below b x * below c x) a

def first (a b c d : Die) : ℤ :=
  sumOn (fun x => below b x * below c x * below d x) a

/-- Test every smaller game in which a takes part, for a's chance to win. -/
def tests (n : ℤ) (a b c d : Die) : Prop :=
  faces a = n ∧ apart a b ∧ apart a c ∧ apart a d ∧
  2 * pair a b = n^2 ∧ 2 * pair a c = n^2 ∧ 2 * pair a d = n^2 ∧
  3 * triple a b c = n^3 ∧ 3 * triple a b d = n^3 ∧ 3 * triple a c d = n^3

def fair (n : ℤ) (a b c d : Die) : Prop :=
  0 < n ∧ tests n a b c d ∧ tests n b a c d ∧ tests n c a b d ∧ tests n d a b c

def red (a b c d : Die) : ℤ := first a b c d + first b a c d

def fiftyThree : Prop :=
  ∃ n a b c d, fair n a b c d ∧ 53 * n^4 ≤ 100 * red a b c d

def upper (p : ℝ) : Prop :=
  ∀ n a b c d, fair n a b c d → (red a b c d : ℝ) ≤ p * (n : ℝ)^4

def sharp (p : ℝ) : Prop := upper p ∧ ∀ q : ℝ, upper q → p ≤ q

-- Supporting lemmas

theorem below_mono (d : Die) : Monotone (below d) := by
  intro x y h
  unfold below
  induction d with
  | nil => exact le_rfl
  | cons e d ih =>
    rcases e with ⟨t,m⟩
    simp only [sumOn]
    apply add_le_add _ ih
    apply mul_le_mul_of_nonneg_left _ (by omega)
    split_ifs <;> omega

theorem below_faces (d : Die) (x : ℕ) : below d x ≤ faces d := by
  unfold below faces
  induction d with
  | nil => exact le_rfl
  | cons e d ih =>
    rcases e with ⟨t,m⟩
    simp only [sumOn]
    apply add_le_add _ ih
    split_ifs <;> simp

variable {w f g : ℕ → ℤ}

theorem cross (hw : ∀ x, 0 ≤ w x) (hf : Monotone f) (hg : Monotone g)
    (x : ℕ) (a : Die) :
    0 ≤ f x * g x * sumOn w a + sumOn (fun y => w y * f y * g y) a -
      f x * sumOn (fun y => w y * g y) a - g x * sumOn (fun y => w y * f y) a := by
  induction a with
  | nil => simp [sumOn]
  | cons e a ih =>
    rcases e with ⟨y,m⟩
    have h : 0 ≤ (f x - f y) * (g x - g y) := by
      rcases le_total x y with h|h
      · exact mul_nonneg_of_nonpos_of_nonpos (sub_nonpos.mpr (hf h)) (sub_nonpos.mpr (hg h))
      · exact mul_nonneg (sub_nonneg.mpr (hf h)) (sub_nonneg.mpr (hg h))
    simp only [sumOn]
    linarith only [ih, mul_nonneg (mul_nonneg (show (0:ℤ) ≤ m by omega) (hw y)) h]

/-- Weighted Chebyshev inequality for two increasing face counts. -/
theorem covariance (hw : ∀ x, 0 ≤ w x) (hf : Monotone f) (hg : Monotone g)
    (a : Die) :
    sumOn (fun x => w x * f x) a * sumOn (fun x => w x * g x) a ≤
    sumOn w a * sumOn (fun x => w x * f x * g x) a := by
  induction a with
  | nil => simp [sumOn]
  | cons e a ih =>
    rcases e with ⟨x,m⟩
    simp only [sumOn]
    have h := mul_nonneg (mul_nonneg (show (0:ℤ) ≤ m by omega) (hw x)) (cross hw hf hg x a)
    linarith only [ih,h]

theorem difference (n : ℤ) (b a : Die) (f : ℕ → ℤ) :
    sumOn (fun x => (n - below b x) * f x) a =
      n * sumOn f a - sumOn (fun x => below b x * f x) a := by
  induction a with
  | nil => simp [sumOn]
  | cons e a ih =>
    rcases e with ⟨x,m⟩
    simp only [sumOn]
    rw [ih]
    ring

/-- Weight each face of a by the number of ways it loses to b. -/
theorem tilted (a b c d : Die) (n : ℤ) (hb : faces b = n) :
    (n * pair a c - triple a b c) * (n * pair a d - triple a b d) ≤
    (n * faces a - pair a b) * (n * triple a c d - first a b c d) := by
  have hw (x : ℕ) : 0 ≤ n - below b x := sub_nonneg.mpr ((below_faces b x).trans_eq hb)
  have h := covariance hw (below_mono c) (below_mono d) a
  have h₁ := difference n b a (fun _ => 1)
  simp only [mul_one] at h₁
  simp only [mul_assoc] at h
  rw [difference, difference, h₁, difference] at h
  simpa only [pair, triple, faces, first, mul_assoc] using h

theorem individual {n : ℤ} {a b c d : Die} (hn : 0 < n) (h : tests n a b c d)
    (hb : faces b = n) : 18 * first a b c d ≤ 5 * n^4 := by
  obtain ⟨ha,_,_,_,ab,ac,ad,abc,abd,acd⟩ := h
  have t := tilted a b c d n hb
  have p : 6 * (n * pair a c - triple a b c) = n^3 := by
    linarith only [congrArg (n * ·) ac,abc]
  have q : 6 * (n * pair a d - triple a b d) = n^3 := by
    linarith only [congrArg (n * ·) ad,abd]
  have r : 2 * (n * faces a - pair a b) = n^2 := by rw [ha]; linarith
  have u : 3 * (n * triple a c d - first a b c d) = n^4 - 3 * first a b c d := by
    linarith only [congrArg (n * ·) acd]
  have pq := congrArg₂ (fun x y : ℤ => x*y) p q
  have ru := congrArg₂ (fun x y : ℤ => x*y) r u
  apply le_of_mul_le_mul_left _ (show 0 < n^2 by positivity)
  dsimp only at pq ru
  linarith only [t,pq,ru]

theorem team_cap {n : ℤ} {a b c d : Die} (h : fair n a b c d) :
    9 * red a b c d ≤ 5 * n^4 := by
  obtain ⟨hn,ha,hb,_⟩ := h
  unfold red
  linarith [individual hn ha hb.1, individual hn hb ha.1]

set_option maxHeartbeats 2000000 in
theorem six :
    ∃ a b c d, fair 6 a b c d ∧ red a b c d = 660 := by
  refine ⟨[(2,1),(7,1),(10,1),(15,1),(18,1),(23,1)],
    [(4,1),(5,1),(11,1),(14,1),(17,1),(24,1)],
    [(3,1),(6,1),(9,1),(16,1),(19,1),(22,1)],
    [(1,1),(8,1),(12,1),(13,1),(20,1),(21,1)], ?_⟩
  unfold fair tests apart
  decide +kernel

set_option maxHeartbeats 2000000 in
theorem large_example :
    ∃ a b c d, fair 120 a b c d ∧ 48 * red a b c d = 25 * (120:ℤ)^4 := by
  refine ⟨[(8,90),(20,30)],
    [(4,40),(12,48),(16,32)],
    [(1,10),(3,10),(5,10),(7,10),(9,10),(11,10),(13,25),(15,25),(17,5),(19,5)],
    [(2,20),(6,20),(10,20),(14,50),(18,10)], ?_⟩
  unfold fair tests apart
  decide +kernel

end Dice.Team
