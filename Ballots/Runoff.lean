import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Finset.Max
import Mathlib.Data.Fintype.Card
import Mathlib.Order.Fin.Basic
import Mathlib.Algebra.Algebra.Defs

/-! EE-014 · The last ballot. -/

noncomputable section

namespace Ballots.Runoff

variable {n : ℕ}

/-- A strict complete ranking assigns the lowest rank to the favorite. -/
abbrev Ranking (n : ℕ) := Equiv.Perm (Fin n)

def first (b : Ranking n) (s : Finset (Fin n)) : Option (Fin n) :=
  if h : s.Nonempty then some (s.exists_min_image b h).choose else none

def point (b : Ranking n) (s : Finset (Fin n)) (i : Fin n) : ℕ :=
  if first b s = some i then 1 else 0

def votes (p : List (Ranking n)) (s : Finset (Fin n)) (i : Fin n) : ℕ :=
  (p.map fun b => point b s i).sum

def lastPlace (p : List (Ranking n)) (s : Finset (Fin n)) (i : Fin n) : Prop :=
  i ∈ s ∧ ∀ j ∈ s, j ≠ i → votes p s i < votes p s j

/-- Run until one candidate remains. A tied minimum makes a run invalid. -/
inductive Wins (p : List (Ranking n)) : Finset (Fin n) → Fin n → Prop
  | done (w : Fin n) : Wins p {w} w
  | drop {s : Finset (Fin n)} {i w : Fin n} (hl : lastPlace p s i)
      (next : Wins p (s.erase i) w) : Wins p s w

/-- At least n−2 distinct winners, each with its own choice of final ballot. -/
def flexible (p : List (Ranking n)) : Prop :=
  ∃ u : Finset (Fin n), n ≤ u.card + 2 ∧
    ∀ w ∈ u, ∃ b : Ranking n, Wins (b :: p) Finset.univ w

/-- Is a quadratic number of voters enough? The total includes the last voter. -/
def quadratic : Prop :=
  ∃ K : ℕ, ∀ n : ℕ, 5 ≤ n → ∃ p : List (Ranking n),
    flexible p ∧ p.length + 1 ≤ K * n^2

/-- Together with the lower bound this asks whether 4 N(n) / n² tends to one. -/
def asymptotic : Prop :=
  ∀ d : ℕ, 0 < d → ∃ N : ℕ, ∀ n : ℕ, N ≤ n → ∃ p : List (Ranking n),
    flexible p ∧ 4*d*(p.length + 1) ≤ (d+1)*n^2

-- Supporting lemmas

theorem first_spec (b : Ranking n) (s : Finset (Fin n)) (h : s.Nonempty) :
    ∃ i ∈ s, first b s = some i ∧ ∀ j ∈ s, b i ≤ b j := by
  unfold first
  rw [dif_pos h]
  exact ⟨_, (s.exists_min_image b h).choose_spec.1, rfl,
    (s.exists_min_image b h).choose_spec.2⟩

theorem first_stays (b : Ranking n) {s t : Finset (Fin n)} {i : Fin n}
    (ht : t ⊆ s) (hi : i ∈ t) (h : first b s = some i) : first b t = some i := by
  obtain ⟨j, _, hj, hmin⟩ := first_spec b s ⟨i, ht hi⟩
  obtain ⟨k, hk, hfst, least⟩ := first_spec b t ⟨i, hi⟩
  have : j = i := Option.some.inj (hj.symm.trans h)
  subst j
  have e : k = i := b.injective (le_antisymm (least i hi) (hmin k (ht hk)))
  exact hfst.trans (congrArg some e)

theorem votes_mono (p : List (Ranking n)) {s t : Finset (Fin n)} {i : Fin n}
    (ht : t ⊆ s) (hi : i ∈ t) : votes p s i ≤ votes p t i := by
  induction p with
  | nil => simp [votes]
  | cons b p ih =>
    change point b s i + votes p s i ≤ point b t i + votes p t i
    apply Nat.add_le_add _ ih
    by_cases h : first b s = some i
    · simp [point, h, first_stays b ht hi h]
    · simp [point, h]

theorem total (p : List (Ranking n)) (s : Finset (Fin n)) (h : s.Nonempty) :
    ∑ i ∈ s, votes p s i = p.length := by
  induction p with
  | nil => simp [votes]
  | cons b p ih =>
    obtain ⟨i, hi, hf, _⟩ := first_spec b s h
    have e : ∑ j ∈ s, point b s j = 1 := by
      rw [← Finset.add_sum_erase _ _ hi]
      have z : ∑ j ∈ s.erase i, point b s j = 0 := by
        refine Finset.sum_eq_zero fun j hj => ?_
        simp [point, hf, (Finset.mem_erase.mp hj).1.symm]
      rw [z]
      simp [point, hf]
    change ∑ j ∈ s, (point b s j + votes p s j) = p.length + 1
    rw [Finset.sum_add_distrib, e, ih, Nat.add_comm]

theorem minimum_rises {p : List (Ranking n)} {s : Finset (Fin n)} {i j : Fin n}
    (hl : lastPlace p s i) (hj : j ∈ s.erase i) :
    votes p s i < votes p (s.erase i) j := by
  obtain ⟨hne, hm⟩ := Finset.mem_erase.mp hj
  exact lt_of_lt_of_le (hl.2 j hm hne) (votes_mono p (Finset.erase_subset _ _) hj)

/-- At a stage with k survivors, at most one can have just the minimum. -/
theorem stage_bound {p : List (Ranking n)} {s : Finset (Fin n)} {w : Fin n}
    (hw : Wins p s w) (r : ℕ) (hr : ∀ j ∈ s, r ≤ votes p s j)
    (k : ℕ) (hk : 1 ≤ k) (hs : k ≤ s.card) :
    k * (r + (s.card-k) + 1) ≤ p.length + 1 := by
  induction hw generalizing r k with
  | done w =>
    rw [Finset.card_singleton] at hs ⊢
    have h := hr w (Finset.mem_singleton_self _)
    have eq := total p {w} (Finset.singleton_nonempty _)
    rw [Finset.sum_singleton] at eq
    have ek : k = 1 := by omega
    rw [ek, one_mul]
    omega
  | @drop s i w hl _ ih =>
    have he := Finset.card_erase_of_mem hl.1
    by_cases h : k = s.card
    · have hsum : ∑ _j ∈ s.erase i, (r+1) ≤ ∑ j ∈ s.erase i, votes p s j := by
        apply Finset.sum_le_sum
        intro j hj
        obtain ⟨hne, hm⟩ := Finset.mem_erase.mp hj
        exact lt_of_le_of_lt (hr i hl.1) (hl.2 j hm hne)
      rw [Finset.sum_const, smul_eq_mul] at hsum
      have eq := total p s ⟨i, hl.1⟩
      rw [← Finset.add_sum_erase _ _ hl.1] at eq
      have hcard : k = (s.erase i).card + 1 := by omega
      rw [← h, Nat.sub_self, Nat.add_zero, hcard, Nat.add_mul, one_mul]
      have := hr i hl.1
      omega
    · have up (j) (hj : j ∈ s.erase i) : r+1 ≤ votes p (s.erase i) j :=
        lt_of_le_of_lt (hr i hl.1) (minimum_rises hl hj)
      rw [show r + (s.card-k) = (r+1) + ((s.erase i).card-k) by omega]
      exact ih (r+1) up k hk (by omega)

theorem electorate_bound {p : List (Ranking n)} (hn : 5 ≤ n) (hp : flexible p)
    (k : ℕ) (hk : 1 ≤ k) (hkn : k ≤ n) :
    k * (n-k+1) ≤ p.length + 2 := by
  obtain ⟨u, hu, h⟩ := hp
  obtain ⟨w, hw⟩ := Finset.card_pos.mp (show 0 < u.card by omega)
  obtain ⟨b, hb⟩ := h w hw
  have e := stage_bound hb 0 (fun _ _ => Nat.zero_le _) k hk (by simpa)
  simpa using e

/-- Divergent first eliminations force a tied pair in the fixed profile. -/
theorem branch {p : List (Ranking n)} {s : Finset (Fin n)}
    {a b : Ranking n} {i j : Fin n} (hi : lastPlace (a :: p) s i)
    (hj : lastPlace (b :: p) s j) (hne : i ≠ j) :
    votes p s i = votes p s j ∧ first a s = some j ∧ first b s = some i := by
  have u := hi.2 j hj.1 hne.symm
  have v := hj.2 i hi.1 hne
  change point a s i + votes p s i < point a s j + votes p s j at u
  change point b s j + votes p s j < point b s i + votes p s i at v
  unfold point at u v
  split_ifs at u v <;> first | omega | exact ⟨by omega, by assumption, by assumption⟩

end Ballots.Runoff
