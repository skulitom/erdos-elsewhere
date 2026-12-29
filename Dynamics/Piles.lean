import Mathlib.Data.Multiset.Range
import Mathlib.Data.Multiset.Dedup
import Mathlib.Data.Multiset.Bind
import Mathlib.Algebra.BigOperators.Group.Multiset.Basic

/-! EE-010 · One of each height. -/

namespace Dynamics.Piles

/-- Store a pile of positive height h as h-1. Empty piles disappear. -/
def pile : ℕ → Multiset ℕ
  | 0 => 0
  | h+1 => {h}

def mass (p : Multiset ℕ) : ℕ := (p.map Nat.succ).sum

/-- The selected piles lose one card each. Unselected copies stay put. -/
def step (p : Multiset ℕ) : Multiset ℕ :=
  p - p.dedup + p.dedup.bind pile + pile p.dedup.card

def settledAfter (p : Multiset ℕ) (t : ℕ) : Prop :=
  step (step^[t] p) = step^[t] p

def triangular (k : ℕ) : ℕ := k * (k+1) / 2

/-- Does the single pile uniquely maximize settling time, with the maximum
equal to the largest triangular number strictly below the deck size? -/
def sharpSchedule : Prop :=
  ∀ n k : ℕ, triangular k < n → n ≤ triangular (k+1) →
    (∀ p, mass p = n → settledAfter p (triangular k)) ∧
    (∀ t < triangular k, ¬ settledAfter (pile n) t) ∧
    (∀ p, mass p = n → p ≠ pile n → ∃ t < triangular k, settledAfter p t)

-- Supporting lemmas

theorem mass_pile (h : ℕ) : mass (pile h) = h := by
  cases h <;> simp [pile, mass]

theorem mass_add (p q : Multiset ℕ) : mass (p + q) = mass p + mass q := by
  simp [mass]

theorem peel (p : Multiset ℕ) : mass (p.bind pile) + p.card = mass p := by
  induction p using Multiset.induction_on with
  | empty => simp [mass]
  | cons a p ih =>
    rw [Multiset.cons_bind, mass_add, mass_pile, Multiset.card_cons]
    have h : mass (a ::ₘ p) = (a+1) + mass p := by simp [mass]
    omega

theorem mass_step (p : Multiset ℕ) : mass (step p) = mass p := by
  rw [step, mass_add, mass_add, mass_pile, add_assoc, peel, ← mass_add,
    Multiset.sub_add_cancel (Multiset.dedup_le _)]

/-- A gap is a missing height with a taller pile above it. -/
def gap (p : Multiset ℕ) (i : ℕ) : Prop := i ∉ p ∧ ∃ j ∈ p, i < j

theorem gap_back {p : Multiset ℕ} {i : ℕ} (h : gap (step p) i) :
    gap p (i+1) := by
  obtain ⟨ha, j, hj, hij⟩ := h
  have miss : i+1 ∉ p := by
    intro hi
    apply ha
    apply Multiset.mem_add.mpr
    left
    apply Multiset.mem_add.mpr
    right
    exact Multiset.mem_bind.mpr ⟨i+1, Multiset.mem_dedup.mpr hi, by simp [pile]⟩
  refine ⟨miss, ?_⟩
  by_contra ht
  have bound : p.dedup ≤ Multiset.range (i+1) := by
    apply (Multiset.le_iff_subset (Multiset.nodup_dedup _)).mpr
    intro a ha
    have hap := Multiset.mem_dedup.mp ha
    have hn : a ≠ i+1 := by rintro rfl; contradiction
    have hl : ¬ i+1 < a := fun h => ht ⟨a,hap,h⟩
    exact Multiset.mem_range.mpr (by omega)
  rw [step, Multiset.mem_add, Multiset.mem_add] at hj
  rcases hj with (hj | hj) | hj
  · have hmem := Multiset.mem_of_le (Multiset.sub_le_self ..) hj
    have hj' := Multiset.mem_range.mp (Multiset.mem_of_le bound (Multiset.mem_dedup.mpr hmem))
    omega
  · obtain ⟨a,ha,hj⟩ := Multiset.mem_bind.mp hj
    have hl := Multiset.mem_range.mp (Multiset.mem_of_le bound ha)
    cases a <;> simp [pile] at hj
    omega
  · have hd := Multiset.card_le_card bound
    rw [Multiset.card_range] at hd
    cases h : p.dedup.card <;> simp [h, pile] at hj
    omega

theorem peel_range (k : ℕ) : (Multiset.range (k+1)).bind pile = Multiset.range k := by
  induction k with
  | zero => simp [pile]
  | succ k ih =>
    rw [Multiset.range_succ, Multiset.cons_bind, ih, pile, Multiset.singleton_add,
      Multiset.range_succ]

theorem fixed_of_no_gap {p : Multiset ℕ} (h : ∀ i, ¬ gap p i) : step p = p := by
  have eq : p.dedup = Multiset.range p.dedup.card := by
    apply Multiset.eq_of_le_of_card_le _ (by simp)
    apply (Multiset.le_iff_subset (Multiset.nodup_dedup _)).mpr
    intro a ha
    have lower : Multiset.range (a+1) ≤ p.dedup := by
      apply (Multiset.le_iff_subset (Multiset.nodup_range _)).mpr
      intro i hi
      have hil := Multiset.mem_range.mp hi
      by_cases e : i = a
      · exact e.symm ▸ ha
      apply Multiset.mem_dedup.mpr
      exact of_not_not (fun hn => h i ⟨hn,a,Multiset.mem_dedup.mp ha,by omega⟩)
    have hcard := Multiset.card_le_card lower
    rw [Multiset.card_range] at hcard
    exact Multiset.mem_range.mpr hcard
  have restore : p.dedup.bind pile + pile p.dedup.card = p.dedup := by
    conv => lhs; lhs; arg 1; rw [eq]
    conv => rhs; rw [eq]
    cases p.dedup.card with
    | zero => simp [pile]
    | succ k => rw [peel_range, pile, Multiset.add_comm, Multiset.singleton_add, Multiset.range_succ]
  rw [step, Multiset.add_assoc, restore, Multiset.sub_add_cancel (Multiset.dedup_le _)]

theorem gap_iterate {p : Multiset ℕ} {t i : ℕ} (h : gap (step^[t] p) i) :
    gap p (i+t) := by
  induction t generalizing i with
  | zero => exact h
  | succ t ih =>
    rw [Function.iterate_succ_apply'] at h
    rw [show i+t.succ = (i+1)+t by omega]
    exact ih (gap_back h)

theorem fixed_iff_no_gap (p : Multiset ℕ) : step p = p ↔ ∀ i, ¬ gap p i := by
  refine ⟨?_, fixed_of_no_gap⟩
  intro hp i hi
  have hfix : step^[mass p] p = p := Function.iterate_fixed hp _
  have h := gap_iterate (p := p) (t := mass p) (i := i) (by rwa [hfix])
  obtain ⟨_,a,ha,hlt⟩ := h
  obtain ⟨q,rfl⟩ := Multiset.exists_cons_of_mem ha
  have e : mass (a ::ₘ q) = a+1 + mass q := by simp [mass]
  omega

/-- If the highest pile has height at most t+1, the game settles by time t. -/
theorem height_bound {p : Multiset ℕ} {t : ℕ} (hm : ∀ a ∈ p, a ≤ t) :
    settledAfter p t := by
  apply fixed_of_no_gap
  intro i hi
  obtain ⟨_,a,ha,hlt⟩ := gap_iterate hi
  have := hm a ha
  omega

end Dynamics.Piles
