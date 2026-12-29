import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
import Mathlib.Data.Fintype.Option
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Real.Archimedean
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-019 · Two maps, one pair. -/

open scoped Classical
noncomputable section

namespace Branches.Twins

/-- Root a finite tree and record the set of labels below each edge.
Subdivide edges at marked points first. Several labels may share a point. -/
structure Map (α : Type) where
  count : ℕ
  side : Fin count → Set α
  len : Fin count → ℝ
  positive : ∀ e, 0 < len e
  nested : ∀ e f, side e ⊆ side f ∨ side f ⊆ side e ∨ Disjoint (side e) (side f)

variable {α : Type}

def length (T : Map α) : ℝ := ∑ e, T.len e

def crosses (s : Set α) (x y : α) : Prop := ¬ (x ∈ s ↔ y ∈ s)

def dist (T : Map α) (x y : α) : ℝ :=
  ∑ e, if crosses (T.side e) x y then T.len e else 0

def separated (S T : Map α) : Prop :=
  ∀ x y, x ≠ y → 2 ≤ dist S x y + dist T x y

/-- Can more than k²+1 labels be separated on two maps of length at most k? -/
def sharp : Prop :=
  ∀ (k : ℕ), 2 ≤ k → ∀ (α : Type) [Fintype α] (S T : Map α),
    length S ≤ k → length T ≤ k → separated S T → Fintype.card α ≤ k^2+1

/-- Does the leading constant equal one even if the proposed exact bound fails? -/
def leading : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ K : ℕ, ∀ k : ℕ, K ≤ k → ∀ (α : Type) [Fintype α] (S T : Map α),
    length S ≤ k → length T ≤ k → separated S T →
    (Fintype.card α : ℝ) ≤ (1+ε)*(k : ℝ)^2

-- Supporting lemmas

variable {k : ℕ}

/-- None means the hub. Each other name selects a unit spoke. -/
def star (f : α → Option (Fin k)) : Map α where
  count := k
  side i := {x | f x = some i}
  len _ := 1
  positive _ := zero_lt_one
  nested := by
    intro i j
    by_cases h : i = j
    · subst j
      exact Or.inl (Set.Subset.refl _)
    right; right
    apply Set.disjoint_left.mpr
    intro x hi hj
    exact h (Option.some.inj (Eq.trans (Eq.symm hi) hj))

theorem star_length (f : α → Option (Fin k)) : length (star f) = k := by
  simp [length, star]

theorem star_dist (f : α → Option (Fin k)) (x y : α) :
    dist (star f) x y =
      if f x = f y then 0 else
        (if f x = none then 0 else 1) + (if f y = none then 0 else 1) := by
  simp only [dist, star, crosses, Set.mem_setOf_eq]
  cases hx : f x with
  | none => cases hy : f y <;> simp [Finset.sum_ite_eq]
  | some i =>
    cases hy : f y with
    | none => simp [Finset.sum_ite_eq]
    | some j =>
      by_cases h : i = j
      · subst j; simp
      have split (e : Fin k) :
          (if ¬ (some i = some e ↔ some j = some e) then (1 : ℝ) else 0) =
          (if i=e then 1 else 0) + (if j=e then 1 else 0) := by
        by_cases hi : i = e
        · subst e; simp [Ne.symm h]
        by_cases hj : j = e <;> simp [hi,hj]
      simp_rw [split]
      simp [Finset.sum_add_distrib, Finset.sum_ite_eq, h]

abbrev Label (k : ℕ) := Option (Fin k × Fin k)

theorem grid_size (k : ℕ) : Fintype.card (Label k) = k^2+1 := by
  simp [Label, sq]

theorem grid_separated (k : ℕ) :
    separated (star (fun x : Label k => x.map Prod.fst))
      (star (fun x : Label k => x.map Prod.snd)) := by
  intro x y h
  rw [star_dist, star_dist]
  cases x with
  | none =>
    cases y with
    | none => exact (h rfl).elim
    | some y => simp; linarith
  | some x =>
    cases y with
    | none => simp; linarith
    | some y =>
      by_cases he : x.1 = y.1
      · have hf : x.2 ≠ y.2 := fun hf => h (congrArg some (Prod.ext he hf))
        simp [he, hf]
        linarith
      · by_cases hf : x.2 = y.2 <;> simp [he, hf] <;> linarith

/-- Assign each point to one of k edge pieces of diameter at most one.
Only a single distinguished piece can contain points a full unit apart. -/
def edgeBins (T : Map α) (f : α → Fin k) (a : Fin k) : Prop :=
  ∀ x y, f x = f y → dist T x y ≤ 1 ∧ (1 ≤ dist T x y → f x = a)

/-- If a bin in each factor is a closed unit segment, then a saturated
pair in that bin must be at its endpoints, specified here by a bit. -/
theorem unit_bound [Fintype α] {S T : Map α} (sep : separated S T)
    {f g : α → Fin k} {a b : Fin k} (hf : edgeBins S f a) (hg : edgeBins T g b)
    (bit : α → Bool)
    (ends : ∀ x y, f x = a → f y = a → 1 ≤ dist S x y → bit x ≠ bit y) :
    Fintype.card α ≤ k^2+1 := by
  let code : α → Label k := fun x =>
    if f x = a ∧ g x = b ∧ bit x = true then none else some (f x, g x)
  have inj : Function.Injective code := by
    intro x y e
    by_contra ne
    have eq : f x = f y ∧ g x = g y := by
      unfold code at e
      split_ifs at e with ex ey ey
      · exact ⟨ex.1.trans ey.1.symm, ex.2.1.trans ey.2.1.symm⟩
      · exact Prod.mk.inj (Option.some.inj e)
    obtain ⟨hs, ha⟩ := hf x y eq.1
    obtain ⟨ht, hb⟩ := hg x y eq.2
    have h := sep x y ne
    have ax := ha (by linarith)
    have bx := hb (by linarith)
    have ay := eq.1.symm.trans ax
    have by' := eq.2.symm.trans bx
    have bn := ends x y ax ay (by linarith)
    cases ex : bit x <;> cases ey : bit y <;> simp [code, ax, bx, ay, by', ex, ey] at e bn
  rw [← grid_size]
  exact Fintype.card_le_of_injective code inj

/-- A half-open unit square in the two transformed tour coordinates. -/
theorem box_bound (a b c d : ℝ) (ha : |a-b| < 1) (hc : |c-d| < 1) :
    |(a+c)-(b+d)| + |(a-c)-(b-d)| < 2 := by
  rw [abs_lt] at ha hc
  rw [abs_eq_max_neg, abs_eq_max_neg]
  rcases le_total 0 (a+c-(b+d)) with h | h <;>
    rcases le_total 0 (a-c-(b-d)) with g | g
  · rw [max_eq_left (by linarith), max_eq_left (by linarith)]; linarith
  · rw [max_eq_left (by linarith), max_eq_right (by linarith)]; linarith
  · rw [max_eq_right (by linarith), max_eq_left (by linarith)]; linarith
  · rw [max_eq_right (by linarith), max_eq_right (by linarith)]; linarith

private def bin {m : ℕ} (z : ℝ) (h0 : 0 ≤ z) (hz : z < (m : ℝ)) : Fin m :=
  ⟨⌊z⌋₊, (Nat.floor_lt h0).mpr hz⟩

private theorem same_bin {m : ℕ} {x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y)
    (ex : x < (m : ℝ)) (ey : y < (m : ℝ)) (h : bin x hx ex = bin y hy ey) :
    |x-y| < 1 := by
  have e : ⌊x⌋₊ = ⌊y⌋₊ := congrArg Fin.val h
  have lo := Nat.floor_le hx
  have hi := Nat.lt_floor_add_one x
  rw [e] at lo hi
  rw [abs_lt]
  constructor <;> linarith [Nat.floor_le hy, Nat.lt_floor_add_one y]

/-- Packing bound once the two closed tour coordinates have been put in
the fundamental rectangle described in the note. -/
theorem tour_bound [Fintype α] {S T : Map α} (sep : separated S T)
    (u v : α → ℝ) (hu : ∀ x, 0 ≤ u x ∧ u x < (k : ℝ))
    (hv : ∀ x, 0 ≤ v x ∧ v x < ((2*k : ℕ) : ℝ))
    (hs : ∀ x y, dist S x y ≤ |(u x + v x)-(u y + v y)|)
    (ht : ∀ x y, dist T x y ≤ |(u x - v x)-(u y - v y)|) :
    Fintype.card α ≤ 2*k^2 := by
  let code : α → Fin k × Fin (2*k) := fun x =>
    (bin (u x) (hu x).1 (hu x).2, bin (v x) (hv x).1 (hv x).2)
  have inj : Function.Injective code := by
    intro x y e
    by_contra ne
    obtain ⟨a,b⟩ := Prod.mk.inj e
    have lu := same_bin (hu x).1 (hu y).1 (hu x).2 (hu y).2 a
    have lv := same_bin (hv x).1 (hv y).1 (hv x).2 (hv y).2 b
    exact (not_lt_of_ge ((sep x y ne).trans (add_le_add (hs x y) (ht x y))))
      (box_bound _ _ _ _ lu lv)
  have h := Fintype.card_le_of_injective code inj
  rw [Fintype.card_prod, Fintype.card_fin, Fintype.card_fin] at h
  exact h.trans_eq (by ring)

end Branches.Twins

end
