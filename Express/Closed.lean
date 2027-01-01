import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-156 · One transfer stop closes. -/

noncomputable section
namespace Express.Closed

abbrev Network := List (ℕ × ℕ)

def valid (n : ℕ) (e : Network) : Prop :=
  e.Nodup ∧ ∀ a ∈ e, a.1 < a.2 ∧ a.2 < n

def robust (n : ℕ) (e : Network) : Prop :=
  ∀ i j : ℕ, i < j → j < n →
    (i,j) ∈ e ∨ ∃ k l : ℕ, i < k ∧ k < l ∧ l < j ∧
      (i,k) ∈ e ∧ (k,j) ∈ e ∧ (i,l) ∈ e ∧ (l,j) ∈ e

def twoHubs : Prop :=
  ∃ C : ℕ, ∀ d : ℕ, ∀ e, valid (2^d) e → robust (2^d) e →
    2*(2^d)*d ≤ e.length + C*2^d

-- Supporting lemmas
theorem forced (n : ℕ) (e : Network) (h : robust n e) (i j : ℕ) (a : i < j)
    (b : j ≤ i+2) (c : j < n) : (i,j) ∈ e := by
  rcases h i j a c with x | ⟨k,l,y,z,w,_⟩
  · exact x
  · omega

theorem still_open (n : ℕ) (e : Network) (h : robust n e) (i j : ℕ) (a : i < j)
    (b : j < n) (x : ℕ) :
    (i,j) ∈ e ∨ ∃ k, k ≠ x ∧ (i,k) ∈ e ∧ (k,j) ∈ e := by
  rcases h i j a b with u | ⟨k,l,_,hkl,_,p,q,r,s⟩
  · exact Or.inl u
  by_cases hk : k = x
  · exact Or.inr ⟨l,by omega,r,s⟩
  · exact Or.inr ⟨k,hk,p,q⟩

def seven : Network := [(0,1),(1,2),(2,3),(3,4),(4,5),(5,6),(0,2),(1,3),(2,4),
                         (3,5),(4,6),(0,4),(1,5),(2,6)]

theorem fourteen : valid 7 seven ∧ seven.length = 14 := by unfold valid; decide +kernel

end Express.Closed
end
