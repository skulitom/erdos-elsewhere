import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Algebra.Group.Prod

/-! EE-099 · How big is the news?. -/

noncomputable section
namespace Reunion.Messages

abbrev Vector2 := ℝ × ℝ
abbrev News := List Vector2

def sq (v : Vector2) := v.1^2 + v.2^2

def block (v : News) (k j : ℕ) := ((v.drop (j * 2^k)).take (2^k)).sum

def under (v : News) (d : ℕ) (b : ℝ) : Prop :=
  0 ≤ b ∧ ∀ k ≤ d+1, ∀ j < 2^(d+1-k), sq (block v k j) ≤ b^2

def asymptoticLoad : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ D : ℕ, ∀ d ≥ D, ∀ v : News,
    v.length = 2^(d+1) → v.sum = (0,0) → (∀ a ∈ v, sq a ≤ 1) →
      ∃ w : News, w.Perm v ∧ under w d (2 - (4-ε) / (2:ℝ)^d)

-- Supporting lemmas
theorem variance (v z : Vector2) :
    sq (v-z) = sq v - sq z - 2*((v.1-z.1)*z.1 + (v.2-z.2)*z.2) := by
  simp [sq]
  ring

theorem rounding_step (a : ℝ) : (2-2*a)/2+1 = 2-2*(a/2) := by ring

theorem forced_pair (m p : ℕ) (h : p = m+1) (hcap : p ≤ m) : False := by omega

theorem collinear_total (m : ℝ) (hm : 0 < m) :
    (m+1)*((m-1)/(m+1)) + (m-1)*(-1) = 0 := by
  have hp : m+1 ≠ 0 := by linarith
  rw [mul_div_cancel₀ _ hp]
  ring

theorem planar_gain : (6/5:ℝ)^2 < 666/400 := by norm_num

theorem inclined_pair :
    sq (((8/20,0) : Vector2) + (13/20,15/20)) = 666/400 := by norm_num [sq]

theorem four_sum :
    sq (((8/20,0) : Vector2) + (13/20,15/20) + (-1,0) + (13/20,-15/20)) =
      (7/10:ℝ)^2 := by norm_num [sq]

end Reunion.Messages
end
