import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-! EE-526 · The gap moves to the edge. -/

noncomputable section
namespace Splines.Noise

abbrev Row := ℕ → ℝ

-- h records gap lengths, y the readings, p one sixth of the second derivatives.
def curve (n : ℕ) (h y p : Row) : Prop :=
  p 0 = 0 ∧ p n = 0 ∧ ∀ i : ℕ, i+1 < n →
    h i * p i + 2*(h i+h (i+1))*p (i+1) + h (i+1)*p (i+2) =
      (y (i+2)-y (i+1))/h (i+1) - (y (i+1)-y i)/h i

def midpoint (h y p : Row) (i : ℕ) :=
  (y i+y (i+1))/2 - 3*(h i)^2*(p i+p (i+1))/8

def single (j : ℕ) (r : ℝ) : Row := fun i => if i = j then r else 1

def card (j : ℕ) : Row := fun i => if i = j then 1 else 0
def variance (n i : ℕ) (r : ℝ) (z : Row) (u : ℝ) :=
  let h := single i r
  (∀ j, j ≤ n → ∃ p, curve n h (card j) p ∧ z j = midpoint h (card j) p i) ∧
    u = ((List.range (n+1)).map fun j => (z j)^2).sum

def transition : Prop :=
  ∀ n : ℕ, 5 ≤ n → ∃ t : ℝ, 2 < t ∧ t < 5 ∧
    ∀ r : ℝ, 1 ≤ r → ∀ i : ℕ, i < n →
      ∀ z w u a b c, variance n 0 r z a → variance n (n/2) r w b →
        variance n i r u c →
        (r < t → a < b ∧ c ≤ b) ∧
        (r = t → a = b ∧ c ≤ b) ∧ (t < r → b < a ∧ c ≤ a)

-- Supporting lemmas
theorem unit (i : ℕ) : card i i = 1 := by simp [card]
theorem central : ((360:ℝ)^2+2160^2+5520^2+5520^2+2160^2+360^2)/7440^2 =
    79/62 := by norm_num
theorem side : ((1896:ℝ)^2+4944^2+2160^2+576^2+144^2+24^2)/5136^2 =
    28695/22898 := by norm_num
theorem two : (28695:ℝ)/22898 < 79/62 := by norm_num
theorem three : (60611:ℝ)/29584 < 12553585/5999648 := by norm_num

end Splines.Noise
end
