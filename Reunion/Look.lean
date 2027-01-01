import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-098 · The price of a second look. -/

noncomputable section
namespace Reunion.Look

abbrev Walk := List ℤ

def paths : ℕ → List Walk
  | 0 => [[]]
  | k+1 => (paths k).flatMap fun w => [1 :: w, (-1) :: w]

def bridges (n : ℕ) : List Walk := (paths (2*n)).filter fun w => w.sum == 0

def height (w : Walk) (t : ℕ) := (w.take t).sum

def payoff (t : ℕ) (now : ℤ → Bool) (later : ℤ → ℕ) (w : Walk) : ℤ :=
  let h := height w t
  if now h then h else max 0 (height w (later h))

def score (n t : ℕ) (now : ℤ → Bool) (later : ℤ → ℕ) :=
  ((bridges n).map (payoff t now later)).sum

def priceOfFlexibility : Prop :=
  ∀ n ≥ 4, ∀ t u : ℕ, 0 < t → t < u → u < 2*n → ∀ stop : ℤ → Bool,
    ∃ (s : ℕ) (takeNow : ℤ → Bool) (later : ℤ → ℕ),
      0 < s ∧ (∀ h, s < later h ∧ later h < 2*n) ∧
      61 * score n t stop (fun _ => u) ≤ 60 * score n s takeNow later

-- Supporting lemmas
theorem path_count (k : ℕ) : (paths k).length = 2^k := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [paths, pow_succ, ← ih]
    generalize paths k = xs
    induction xs with
    | nil => rfl
    | cons a as ht =>
      rw [List.flatMap_cons, List.length_append, ht, List.length_cons]
      change 2 + as.length * 2 = (as.length + 1) * 2
      omega

theorem wait_for_zero (t : ℕ) (w : Walk) (now : ℤ → Bool) (later : ℤ → ℕ)
    (h : now (height w t) = false) : 0 ≤ payoff t now later w := by
  simp [payoff, h]

theorem three_bridges : (bridges 3).length = 20 := by decide +kernel

theorem return_on_zero :
    payoff 2 (fun x => decide (0 < x)) (fun x => if x = 0 then 5 else 7)
      [1,-1,1,1,1,-1,-1,-1] = 3 := by decide +kernel

theorem fourth_margin : 61 * 58 < (60:ℕ) * (5 + 2*12 + 30) := by decide

end Reunion.Look
end
