import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-155 · How many stops fit?. -/

noncomputable section
namespace Express.Departures

abbrev Network := List (ℕ × ℕ)

def valid (n : ℕ) (e : Network) : Prop :=
  e.Nodup ∧ ∀ a ∈ e, a.1 < a.2 ∧ a.2 < n

def connects (n : ℕ) (e : Network) : Prop :=
  ∀ i j : ℕ, i < j → j < n →
    (i,j) ∈ e ∨ ∃ k : ℕ, i < k ∧ k < j ∧ (i,k) ∈ e ∧ (k,j) ∈ e

def departures (e : Network) (i : ℕ) := (e.filter (fun a => a.1 == i)).length

def saturated : Prop :=
  ∀ d : ℕ, 1 ≤ d → ∃ e, valid (d^2+d+1) e ∧ connects (d^2+d+1) e ∧
    ∀ i < d^2+d+1, departures e i ≤ d

-- Supporting lemmas
def trial : Network :=
  [(0,1),(0,4),(0,8),(1,2),(1,3),(1,7),
   (2,3),(2,5),(2,9),(3,4),(3,6),(3,11),
   (4,5),(4,6),(4,10),(5,6),(5,7),(5,8),
   (6,7),(6,8),(6,9),(7,8),(7,10),(7,12),
   (8,9),(8,11),(8,12),(9,10),(9,11),(9,12),
   (10,11),(10,12),(11,12)]

theorem forward : valid 13 trial := by unfold valid; decide +kernel
theorem budget : ∀ i : Fin 13, departures trial i.val ≤ 3 := by decide +kernel

set_option maxHeartbeats 1400000 in
theorem reachable : connects 13 trial := by
  have h : ∀ i j : Fin 13, i.val < j.val →
      (i.val,j.val) ∈ trial ∨ ∃ k ∈ List.range 13, i.val < k ∧ k < j.val ∧
        (i.val,k) ∈ trial ∧ (k,j.val) ∈ trial := by decide +kernel
  intro i j hi hj
  rcases h ⟨i,by omega⟩ ⟨j,hj⟩ hi with a | ⟨k,_,g⟩
  · exact Or.inl a
  · exact Or.inr ⟨k,g⟩

theorem three : ∃ e, valid 13 e ∧ connects 13 e ∧ ∀ i < 13, departures e i ≤ 3 :=
  ⟨trial,forward,reachable,fun i h => budget ⟨i,h⟩⟩

end Express.Departures
end
