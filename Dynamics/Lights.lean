import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-! EE-011 · Before the lights go out. -/

namespace Dynamics.Lights

abbrev Row := ℕ → Bool

/-- Read around the ring repeatedly. A smaller period is allowed. -/
def onRing (n : ℕ) (x : Row) : Prop := ∀ i, x (i+n) = x i

def step (x : Row) : Row := fun i => xor (x i) (x (i+1))

def frame (x : Row) : ℕ → Row
  | 0 => x
  | t+1 => step (frame x t)

def weight (n : ℕ) (x : Row) : ℕ := ∑ i ∈ Finset.range n, (x i).toNat

def score (n : ℕ) (x : Row) : ℕ := ∑ t ∈ Finset.range n, weight n (frame x t)

/-- Take the first n bits of 101101101… and wrap those around the ring. -/
def bright (n : ℕ) : Row := fun i => decide ((i % n) % 3 ≠ 1)

def invert (x : Row) : Row := fun i => !(x i)

def rotation (n : ℕ) (x y : Row) : Prop :=
  ∃ d < n, ∀ i, x i = y (i+d)

/-- With the rotations of the bright pattern excluded, does its inverse win? -/
def runnerUp : Prop :=
  ∀ k : ℕ, 2 ≤ k → ∀ x : Row, onRing (2^k) x → ¬rotation (2^k) x (bright (2^k)) →
    score (2^k) x ≤ score (2^k) (invert (bright (2^k)))

/-- Starting at 32 lamps, does every tie come from rotating the inverse? -/
def rigid : Prop :=
  ∀ k : ℕ, 5 ≤ k → ∀ x : Row, onRing (2^k) x →
    score (2^k) x = score (2^k) (invert (bright (2^k))) →
    rotation (2^k) x (invert (bright (2^k)))

-- Supporting lemmas

private theorem cancel (a b c : Bool) : xor (xor a b) (xor b c) = xor a c := by
  cases a <;> cases b <;> cases c <;> rfl

/-- After a power of two steps only the two endpoints matter. -/
theorem jump (x : Row) (k t i : ℕ) :
    frame x (t + 2^k) i = xor (frame x t i) (frame x t (i + 2^k)) := by
  induction k generalizing t i with
  | zero => rw [pow_zero]; rfl
  | succ k ih =>
    rw [pow_succ, Nat.mul_two, ← Nat.add_assoc, ih, ih, ih, cancel, Nat.add_assoc i]

theorem dark (k : ℕ) {x : Row} (h : onRing (2^k) x) :
    frame x (2^k) = fun _ => false := by
  funext i
  have e := jump x k 0 i
  rw [Nat.zero_add, frame, h i] at e
  rw [e]
  cases x i <;> rfl

/-- Inverting every bit affects only the initial frame. -/
theorem same_tail (x : Row) (t : ℕ) : frame (invert x) (t+1) = frame x (t+1) := by
  induction t with
  | zero =>
    funext i
    simp only [frame, step, invert]
    cases x i <;> cases x (i+1) <;> rfl
  | succ t ih => exact congrArg step ih

theorem inverse_score (n : ℕ) (x : Row) :
    score (n+1) (invert x) + 2 * weight (n+1) x = score (n+1) x + (n+1) := by
  have hw : weight (n+1) (invert x) + weight (n+1) x = n+1 := by
    unfold weight
    rw [← Finset.sum_add_distrib]
    have e (i : ℕ) : (invert x i).toNat + (x i).toNat = 1 := by
      unfold invert
      cases x i <;> rfl
    simp [e]
  unfold score
  rw [Finset.sum_range_succ', Finset.sum_range_succ']
  simp only [same_tail]
  simp only [frame]
  omega

/-- Read one parity of the ring, with offset b. -/
def half (x : Row) (b : ℕ) : Row := fun i => x (2*i+b)

theorem even_times (x : Row) (b t : ℕ) :
    half (frame x (2*t)) b = frame (half x b) t := by
  induction t with
  | zero => rfl
  | succ t ih =>
    change half (frame x (2*(t+1))) b = step (frame (half x b) t)
    rw [Nat.mul_succ, ← ih]
    funext i
    unfold step half
    rw [show 2*t + 2 = 2*t + 2^1 by rfl, jump]
    rw [show 2*(i+1)+b = 2*i+b+2^1 by omega]

private theorem pairs (f : ℕ → ℕ) (m : ℕ) :
    ∑ i ∈ Finset.range (2*m), f i =
    (∑ i ∈ Finset.range m, f (2*i)) + ∑ i ∈ Finset.range m, f (2*i+1) := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [Nat.mul_succ, Finset.sum_range_succ, Finset.sum_range_succ, ih,
        Finset.sum_range_succ, Finset.sum_range_succ]
    omega

private theorem even_score (x : Row) (m : ℕ) :
    ∑ t ∈ Finset.range m, weight (2*m) (frame x (2*t)) =
    score m (half x 0) + score m (half x 1) := by
  unfold score
  rw [← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro t _
  rw [← even_times, ← even_times]
  exact pairs (fun i => (frame x (2*t) i).toNat) m

/-- Partition the space-time square by the parities of time and position. -/
theorem split_score (x : Row) (m : ℕ) :
    score (2*m) x = score m (half x 0) + score m (half x 1) +
      (score m (half (step x) 0) + score m (half (step x) 1)) := by
  have tail (t : ℕ) : frame x (t+1) = frame (step x) t := by
    induction t with
    | zero => rfl
    | succ t ih => exact congrArg step ih
  rw [score, pairs, even_score]
  simp only [tail, even_score]

end Dynamics.Lights
