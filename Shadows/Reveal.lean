import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Fintype.Perm
import Mathlib.Data.Finset.Max

/-! EE-031 · How many can you hide?. -/

noncomputable section
namespace Shadows.Reveal

open Finset

abbrev Board (n : ℕ) := Equiv.Perm (Fin n)

def height {n : ℕ} (b : Bool) (j : Fin n) : Fin n := if b then j.rev else j

def line {n : ℕ} (p : Board n) (b : Bool) (t : ℕ) :=
  univ.filter fun i : Fin n => i.val + (height b (p i)).val = t

def same {n : ℕ} (p q : Board n) := ∀ b t, (line p b t).card = (line q b t).card

def forced {n : ℕ} (p : Board n) (H : Finset (Fin n)) :=
  ∀ q : Board n, same p q → (∀ i ∉ H, q i = p i) → q = p

def three_fifths : Prop :=
  ∃ N : ℕ, ∀ n ≥ N, ∀ p : Board n, ∃ H, forced p H ∧ n^3 ≤ H.card^5

-- Supporting lemmas

theorem downgrade {n : ℕ} {p : Board n} {H K : Finset (Fin n)} (h : forced p H)
    (s : K ⊆ H) : forced p K := by
  intro q a g
  exact h q a fun i hi => g i (fun k => hi (s k))

theorem partner {n : ℕ} {p q : Board n} (h : same p q) (b : Bool) (i : Fin n)
    (hi : q i ≠ p i) :
    ∃ j, q j ≠ p j ∧ j.val + (height b (q j)).val = i.val + (height b (p i)).val := by
  let t := i.val + (height b (p i)).val
  by_cases hq : i ∈ line q b t
  · exact ⟨i, hi, (mem_filter.mp hq).2⟩
  have hn : ¬line q b t ⊆ line p b t := by
    intro s
    have e := eq_of_subset_of_card_le s (h b t).le
    exact hq (e.symm ▸ mem_filter.mpr ⟨mem_univ i,rfl⟩)
  obtain ⟨j,hj,g⟩ := not_subset.mp hn
  have hj' := (mem_filter.mp hj).2
  refine ⟨j, fun he => g ?_, hj'⟩
  exact mem_filter.mpr ⟨mem_univ j, by rwa [he] at hj'⟩

theorem monotone_hidden {n : ℕ} (p : Board n) (H : Finset (Fin n)) (b : Bool)
    (mono : ∀ i ∈ H, ∀ j ∈ H, i ≤ j → height b (p i) ≤ height b (p j)) :
    forced p H := by
  intro q h known
  let D := univ.filter fun i => q i ≠ p i
  by_cases ne : D.Nonempty
  · let i := D.max' ne
    have hi : i ∈ D := max'_mem D ne
    have part (k) (hk : k ∈ D) : k ∈ H := by
      by_contra no
      exact (mem_filter.mp hk).2 (known k no)
    obtain ⟨j,hj,e⟩ := partner h b i (mem_filter.mp hi).2
    have ji : j ≤ i := le_max' D j (mem_filter.mpr ⟨mem_univ j,hj⟩)
    let k := p.symm (q j)
    have he : p k = q j := p.apply_symm_apply _
    have hk : k ∈ D := by
      refine mem_filter.mpr ⟨mem_univ k,fun eq => ?_⟩
      have eq' : k = j := q.injective (eq.trans he)
      exact hj (by rw [← he,eq'])
    have hm := mono k (part k hk) i (part i hi) (le_max' D k hk)
    rw [he] at hm
    have ji' : j = i := by omega
    subst j
    have eq : height b (q i) = height b (p i) := by omega
    cases b <;> simp [height] at eq
    · exact (hj eq).elim
    · exact (hj eq).elim
  · apply Equiv.ext
    intro i
    by_contra bad
    exact ne ⟨i, mem_filter.mpr ⟨mem_univ i,bad⟩⟩

end Shadows.Reveal
end
