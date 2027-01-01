import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Logic.Equiv.Basic

/-! EE-136 · Delete a book and replay. -/

noncomputable section
namespace Shelves.Placement

abbrev Trace := List ℕ

def twice (n : ℕ) (w : Trace) : Prop :=
  w.length = 2*n ∧ (∀ x ∈ w, x < n) ∧ ∀ x < n, w.count x = 2

def untilNext (w : Trace) (i : ℕ) : Trace :=
  (w.drop (i+1) ++ w.take i).takeWhile (fun x => x != w[i]?.getD 0)

def rank (w : Trace) (i : ℕ) := (untilNext w i).eraseDups.length + 1

def readings (w : Trace) := (List.range w.length).map (rank w)

def record (w : Trace) := (readings w.reverse).reverse

def card (w : Trace) (j : ℕ) := record (w.filter (fun x => x != j))

def cyclic (u v : Trace) : Prop :=
  ∃ j ∈ List.range (v.length+1), u = v.drop j ++ v.take j

def sameDeck (n : ℕ) (u v : Trace) : Prop :=
  ∃ f : Equiv.Perm (Fin n), ∀ i : Fin n, cyclic (card u i.val) (card v (f i).val)

def eventualRecovery : Prop :=
  ∃ N : ℕ, ∀ n ≥ N, ∀ u v, twice n u → twice n v →
    sameDeck n u v → cyclic (record u) (record v)

-- Supporting lemmas
def a : Trace := [0,1,2,3,4,5,0,6,1,7,4,2,3,6,5,7]
def b : Trace := [0,1,2,3,4,5,0,6,1,7,3,4,2,6,5,7]

theorem same_length (u v : Trace) (h : cyclic u v) : u.length = v.length := by
  obtain ⟨j,_,rfl⟩ := h
  simp only [List.length_append,List.length_drop,List.length_take]
  omega

theorem card_a : cyclic (card a 0) (card b 0) := by
  unfold cyclic
  decide +kernel

theorem different : ¬cyclic (record a) (record b) := by
  unfold cyclic
  decide +kernel

def permute (i : Fin 8) : Fin 8 :=
  match i.val with
  | 1 => 5
  | 5 => 1
  | 2 => 3
  | 3 => 4
  | 4 => 2
  | 6 => 7
  | 7 => 6
  | _ => 0

theorem bijection : Function.Bijective permute := by
  have h : ∀ i j : Fin 8, permute i = permute j → i = j := by decide +kernel
  have g : ∀ i : Fin 8, permute (permute (permute (permute (permute (permute i))))) = i := by
    decide +kernel
  exact ⟨fun {_ _} he => h _ _ he, fun i => ⟨_,g i⟩⟩

set_option maxHeartbeats 1400000 in
theorem collision : sameDeck 8 a b := by
  refine ⟨Equiv.ofBijective permute bijection,?_⟩
  change ∀ i : Fin 8, cyclic (card a i.val) (card b (permute i).val)
  unfold cyclic
  decide +kernel

theorem eight_books : twice 8 a ∧ twice 8 b := by
  have h : ∀ i : Fin 8, a.count i.val = 2 ∧ b.count i.val = 2 := by decide +kernel
  exact ⟨⟨rfl,by decide,fun x hx => (h ⟨x,hx⟩).1⟩,
    ⟨rfl,by decide,fun x hx => (h ⟨x,hx⟩).2⟩⟩

end Shelves.Placement
end
