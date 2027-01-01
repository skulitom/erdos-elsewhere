import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-165 · Everyone meets on camera. -/

noncomputable section
namespace Runners.Clock

def position (b : ℕ → ℤ) (i t : ℕ) : ℤ := b i + (i : ℤ)*t

def gap (b : ℕ → ℤ) (i : ℕ) := b i - b (i+1)

def complete (n : ℕ) (b : ℕ → ℤ) : Prop :=
  (∀ i j : ℕ, i < j → j < n → ∃ t ≤ 2*n-4, position b i t = position b j t) ∧
  ∀ i j k t : ℕ, i < j → j < k → k < n →
    position b i t = position b j t → position b j t ≠ position b k t

def rigid : Prop :=
  ∀ n : ℕ, 3 ≤ n → ∀ b, complete n b →
    (∀ i : ℕ, i+1 < n → gap b i = 2*(i : ℤ)) ∨
    (∀ i : ℕ, i+1 < n → gap b i = 2*(n : ℤ)-4-2*i)

-- Supporting lemmas
def parabola (i : ℕ) : ℤ := -(i : ℤ)*(i-1 : ℤ)

theorem adjacent (b : ℕ → ℤ) (i t : ℕ) :
    position b i t = position b (i+1) t ↔ gap b i = (t : ℤ) := by
  unfold position gap
  push_cast
  constructor <;> intro h <;> linarith

theorem slope (i : ℕ) : gap parabola i = 2*(i : ℤ) := by
  unfold gap parabola; push_cast; ring

theorem meeting (i j t : ℕ) (h : i < j) :
    position parabola i t = position parabola j t ↔ (t : ℤ) = i+(j : ℤ)-1 := by
  have hne : (i : ℤ) - j ≠ 0 := by omega
  unfold position parabola
  constructor
  · intro he
    have eq : ((i : ℤ)-j)*((t : ℤ)-i-j+1) = 0 := by linarith
    have := (mul_eq_zero.mp eq).resolve_left hne
    omega
  · intro he; rw [he]; ring

theorem exampleFilm (n : ℕ) : complete n parabola := by
  constructor
  · intro i j h hj
    exact ⟨i+j-1, by omega, (meeting i j _ h).mpr (by omega)⟩
  · intro i j k t hi hj _ a b
    have := (meeting i j t hi).mp a
    have := (meeting j k t hj).mp b
    omega

end Runners.Clock
end
