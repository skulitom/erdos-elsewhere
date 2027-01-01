import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-177 · Keep every old sample. -/

noncomputable section
namespace Quadrature.Nested

def moment (s : List ℝ) (k : ℕ) := (s.map (· ^ k)).sum

def level (j : ℕ) (s : List ℝ) : Prop :=
  s.Nodup ∧ (∀ x ∈ s, 0 < x ∧ x ≤ 1) ∧ 2*s.length = 4^j ∧
    ∀ k : ℕ, 2*k ≤ 2^j → (2*(k : ℝ)+1)*moment s k = s.length

def ladder : Prop :=
  ∃ s : ℕ → List ℝ, ∀ j : ℕ, 1 ≤ j →
    level j (s j) ∧ ∀ x ∈ s j, x ∈ s (j+1)

-- Supporting lemmas
def start : List ℝ := [15/90,45/90]
def later : List ℝ := start ++ [1/90,2/90,4/90,37/90,62/90,74/90]

theorem retained : ∀ x ∈ start, x ∈ later := by
  intro x h
  exact List.mem_append.mpr (Or.inl h)

theorem first : level 1 start := by
  unfold level
  refine ⟨?_,?_,rfl,?_⟩
  · norm_num [start,List.nodup_cons]
  · simp [start]; norm_num
  · intro k hk
    have : k = 0 ∨ k = 1 := by norm_num at hk; omega
    rcases this with h|h <;> subst k <;> norm_num [start,moment]

set_option maxHeartbeats 1200000 in
theorem second : level 2 later := by
  unfold level
  refine ⟨?_,?_,rfl,?_⟩
  · norm_num [later,start,List.nodup_cons]
  · simp [later,start]; norm_num
  · intro k hk
    have : k = 0 ∨ k = 1 ∨ k = 2 := by norm_num at hk; omega
    rcases this with h|h|h <;> subst k <;> norm_num [later,start,moment]

theorem remainder (m n x y a : ℝ) (h : a*x = m) (g : a*y = n) :
    a*(y-x) = n-m := by rw [mul_sub,g,h]

end Quadrature.Nested
end
