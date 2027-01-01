import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Range

/-! EE-110 · The total length of a weighing plan. -/

noncomputable section
namespace Scales.Wire

abbrev Arc := ℕ × ℕ
abbrev Plan := List Arc

def allowed (n : ℕ) (a : Arc) : Prop :=
  a.1 < n ∧ 0 < a.2 ∧ a.2 ≤ n

def reading (n : ℕ) (a : Arc) (s : Finset ℕ) : ℕ :=
  (s.filter fun i => (n+i-a.1) % n < a.2).card

def planOK (h m : ℕ) (t : Plan) : Prop :=
  t.length = (h-1)*m ∧ (∀ a ∈ t, allowed (h*m) a) ∧
  ∀ s u : Finset ℕ, s ⊆ Finset.range (h*m) → u ⊆ Finset.range (h*m) →
    s.card = h-1 → u.card = h-1 →
    (∀ a ∈ t, reading (h*m) a s = reading (h*m) a u) → s = u

def cost (t : Plan) := (t.map Prod.snd).sum

def evenLengthLaw : Prop :=
  ∀ h m : ℕ, 4 ≤ h → h % 2 = 0 → 3 ≤ m →
    (∃ t, planOK h m t ∧ cost t = 2*((h-1)*m)+(m-2)) ∧
    ∀ t, planOK h m t → 2*((h-1)*m)+(m-2) ≤ cost t

-- Supporting lemmas
theorem charge (t : Plan) (h : ∀ a ∈ t, 2 ≤ a.2) :
    2*t.length ≤ cost t := by
  induction t with
  | nil => simp [cost]
  | cons a t ih =>
    have he := h a (by simp)
    have hb := ih (fun b hb => h b (by simp [hb]))
    simp only [cost, List.map_cons, List.sum_cons, List.length_cons] at *
    omega

theorem wrap_example : reading 16 (15,2) {0,1,15} = 2 := by
  unfold reading
  decide +kernel

def trial : Plan := [(0,2),(2,2),(4,2),(11,2),(13,2),(15,2),
  (3,2),(5,3),(8,2),(7,2),(9,3),(12,2)]

theorem example_cost : trial.length = 12 ∧ cost trial = 26 := by decide +kernel
theorem example_arcs : ∀ a ∈ trial, allowed 16 a := by
  simp [trial, allowed]

end Scales.Wire
end
