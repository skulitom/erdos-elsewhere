import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-139 · A common ruler for the rows. -/

noncomputable section
namespace Mosaics.Coordinates

def allowed (n K r : ℕ) : Prop :=
  0 < r ∧ r ∣ K ∧ n ≤ 2*r^2 ∧ r^2 ≤ 2*n

def smallRuler : Prop :=
  ∃ C : ℕ, ∀ n d : ℕ, 4 ≤ n → n ≤ 2^d →
    ∃ K : ℕ, 0 < K ∧ K^2 ≤ C*n*d^2 ∧
    ∃ rows : List ℕ, rows.sum = n ∧ ∀ r ∈ rows, allowed n K r

-- Supporting lemmas
theorem first_size (m n : ℕ) (hm : 3 ≤ m) (h : m^2 ≤ n) (g : n < (m+1)^2) :
    allowed n (m*(m+1)) m := by
  exact ⟨by omega,dvd_mul_right _ _,by nlinarith,by omega⟩

theorem second_size (m n : ℕ) (hm : 3 ≤ m) (h : m^2 ≤ n) (g : n < (m+1)^2) :
    allowed n (m*(m+1)) (m+1) := by
  exact ⟨by omega,dvd_mul_left _ _,by omega,by nlinarith⟩

theorem example_sum : (25:ℕ)*30+5*35+2*42 = 1009 := by decide

theorem admissible : allowed 1009 210 30 ∧ allowed 1009 210 35 ∧ allowed 1009 210 42 := by
  unfold allowed
  decide

end Mosaics.Coordinates
end
