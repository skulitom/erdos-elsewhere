import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Complex.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.NormNum

/-! EE-117 · Every piece of a sign sequence. -/

noncomputable section
namespace Keys.Windows

abbrev Word := ℕ → ℂ

def signed (a : Word) : Prop := ∀ j, a j = 1 ∨ a j = -1

def wave (a : Word) (n : ℕ) (z : ℂ) := ∑ j ∈ Finset.range n, a j * z^j

def allWindows : Prop :=
  ∃ a : Word, signed a ∧ ∀ s m : ℕ, ∀ z : ℂ, Complex.normSq z = 1 →
    Complex.normSq (wave (fun j => a (s+j)) m z) ≤ 6 * (m : ℝ)

-- Supporting lemmas
theorem join (p q z : ℂ) (m : ℕ) (h : Complex.normSq z = 1) :
    Complex.normSq (p + z^m*q) + Complex.normSq (p - z^m*q) =
      2 * (Complex.normSq p + Complex.normSq q) := by
  rw [Complex.normSq_add, Complex.normSq_sub, Complex.normSq_mul, map_pow, h, one_pow]
  ring

theorem shifted (a : Word) (ha : signed a) (s : ℕ) : signed (fun i => a (s+i)) :=
  fun i => ha (s+i)

theorem singleton (a : Word) (ha : signed a) (z : ℂ) :
    Complex.normSq (wave a 1 z) = 1 := by
  rcases ha 0 with h | h <;> simp [wave,h]

end Keys.Windows
end
