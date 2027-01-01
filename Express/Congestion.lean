import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-154 · The busiest mile. -/

noncomputable section
namespace Express.Congestion

abbrev Network := List (ℕ × ℕ)

def valid (n : ℕ) (e : Network) : Prop :=
  e.Nodup ∧ ∀ a ∈ e, a.1 < a.2 ∧ a.2 < n

def connects (n : ℕ) (e : Network) : Prop :=
  ∀ i j : ℕ, i < j → j < n →
    (i,j) ∈ e ∨ ∃ k : ℕ, i < k ∧ k < j ∧ (i,k) ∈ e ∧ (k,j) ∈ e

def loadAt (e : Network) (k : ℕ) :=
  (e.filter (fun a => decide (a.1 < k ∧ k ≤ a.2))).length

def strictBottleneck : Prop :=
  ∃ ε : ℝ, 0 < ε ∧ ∃ N : ℕ, ∀ n ≥ N, ∀ e, valid n e → connects n e →
    ∃ k : ℕ, 0 < k ∧ k < n ∧ (1/2+ε)*n ≤ loadAt e k

-- Supporting lemmas
theorem dichotomy (n k : ℕ) (e : Network) (h : connects n e) :
    (∀ i < k, ∃ y, (i,y) ∈ e ∧ k ≤ y) ∨
    (∀ j : ℕ, k ≤ j → j < n → ∃ x, (x,j) ∈ e ∧ x < k) := by
  by_cases first : ∀ i < k, ∃ y, (i,y) ∈ e ∧ k ≤ y
  · exact Or.inl first
  right
  push_neg at first
  obtain ⟨i,hi,hout⟩ := first
  intro j hj hn
  rcases h i j (by omega) hn with direct | ⟨m,_,_,a,b⟩
  · exact ⟨i,direct,hi⟩
  · exact ⟨m,b,hout m a⟩

theorem both_levels (N k : ℕ) (h : k < N/2) :
    k + min k (N/2-1-k) ≤ N/2 := by omega

theorem sum_bound (N : ℝ) : N/2 + 2*(N/4)/3 = 2*N/3 := by ring

end Express.Congestion
end
