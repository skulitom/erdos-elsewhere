import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-575 · When does every degree elevation help? -/

noncomputable section
namespace Bernstein.Flat

-- k! times the degree-k coefficient of (1-z)^i (1+z)^(n-i).
def pair (t : ℤ) (n : ℕ) : ℕ → ℤ × ℤ
  | 0 => (1,t)
  | k+1 =>
    let P := pair t n k
    (P.2,t*P.2-((k:ℤ)+1)*((n:ℤ)-k)*P.1)

def raw (k n i : ℕ) := (pair ((n:ℤ)-2*i) n k).1

def leftmost (k n : ℕ) :=
  (List.range (n/2+1)).foldl (fun j i =>
    if raw k n i < raw k n j then i else j) 0

def low (k n : ℕ) := raw k n (leftmost k n)

def liftBy (k n : ℕ) : ℝ := -(low k n : ℝ) / raw k n 0

def strictImprovement : Prop :=
  ∀ d n : ℕ, 4 ≤ d → 6*d ≤ n → liftBy (2*d) (n+1) < liftBy (2*d) n

-- Supporting lemmas
theorem adjacent : raw 8 23 3 = raw 8 23 4 := by decide +kernel
theorem prior : leftmost 8 23 = 3 := by decide +kernel
theorem after : leftmost 8 24 = 4 := by decide +kernel
theorem plateau : low 8 23 * raw 8 24 0 = low 8 24 * raw 8 23 0 := by decide +kernel
theorem improvement : low 8 24 * raw 8 25 0 < low 8 25 * raw 8 24 0 := by decide +kernel
theorem blend (a b w : ℝ) (ha : 0 < a) (hb : 0 ≤ b)
    (hw : 0 < w) (hu : w ≤ 1) : 0 < w*a + (1-w)*b := by
  nlinarith [mul_pos hw ha, mul_nonneg (sub_nonneg.mpr hu) hb]

end Bernstein.Flat
end
