import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Nat.Log
import Mathlib.Data.List.Range

/-! EE-015 · Nobody got a place right. -/

namespace Ballots.Ranks

/-- p i is the position of contestant i. Only the first n entries matter.
A ballot is a permutation on this interval without a fixed point. -/
abbrev Rank := ℕ → ℕ

def misses (n : ℕ) (p : Rank) : Prop :=
  (∀ i < n, p i < n ∧ p i ≠ i) ∧
  ∀ i < n, ∀ j < n, p i = p j → i = j

def reverses (i j : ℕ) (p : Rank) : ℕ := if p j < p i then 1 else 0

def dissent (P : List Rank) (i j : ℕ) : ℕ :=
  (P.map (reverses i j)).sum

/-- Each pair of contestants has at most b dissenters. Judges may repeat. -/
def panel (n b : ℕ) (P : List Rank) : Prop :=
  (∀ p ∈ P, misses n p) ∧ ∀ i j, i < j → j < n → dissent P i j ≤ b

/-- For even n ≥ 4, is the excess over n at most logarithmic? -/
def logarithmic : Prop :=
  ∃ C : ℕ, ∀ h : ℕ, 2 ≤ h → ∀ P, panel (2*h) 3 P →
    P.length ≤ 2*h + C * Nat.log 2 (2*h)

/-- Can every panel be bounded by the size of the explicit construction? -/
def sharp : Prop :=
  ∀ h : ℕ, 2 ≤ h → ∀ P, panel (2*h) 3 P →
    P.length ≤ 2*h + Nat.log 2 (2*h)

-- Supporting lemmas

theorem combine {n a b : ℕ} {P Q : List Rank} (hp : panel n a P)
    (hq : panel n b Q) : panel n (a+b) (P ++ Q) := by
  constructor
  · intro p h
    rcases List.mem_append.mp h with h | h
    · exact hp.1 p h
    · exact hq.1 p h
  intro i j hij hj
  simpa [dissent] using Nat.add_le_add (hp.2 i j hij hj) (hq.2 i j hij hj)

/-- Positions 0, 1, 3, 5, ... end at 2h−1 in h comparisons. -/
def probe (t : ℕ) : ℕ := 2*t-1

theorem must_reverse {h : ℕ} (hh : 0 < h) {p : Rank} (hp : misses (2*h) p) :
    ∃ t < h, p (probe (t+1)) < p (probe t) := by
  by_contra no
  have step (t : ℕ) (ht : t < h) : p (probe t) < p (probe (t+1)) := by
    have e : p (probe t) ≠ p (probe (t+1)) := by
      intro eq
      have := hp.2 (probe t) (by unfold probe; omega) (probe (t+1))
        (by unfold probe; omega) eq
      unfold probe at this
      omega
    exact lt_of_le_of_ne (le_of_not_gt fun hlt => no ⟨t, ht, hlt⟩) e
  have above (t : ℕ) (ht : t ≤ h) : probe t < p (probe t) := by
    induction t with
    | zero =>
      have := (hp.1 0 (by omega)).2
      change 0 < p 0
      omega
    | succ t ih =>
      have prev := ih (by omega)
      have up := step t ht
      have ne := (hp.1 (probe (t+1)) (by unfold probe; omega)).2
      unfold probe at *
      omega
  have last := above h le_rfl
  have bound := (hp.1 (probe h) (by unfold probe; omega)).1
  unfold probe at *
  omega

theorem charge {h : ℕ} (hh : 0 < h) (P : List Rank)
    (hp : ∀ p ∈ P, misses (2*h) p) :
    P.length ≤ ∑ t ∈ Finset.range h, dissent P (probe t) (probe (t+1)) := by
  induction P with
  | nil => simp
  | cons p ps ih =>
    obtain ⟨t, ht, hr⟩ := must_reverse hh (hp p (by simp))
    have one : 1 ≤ ∑ s ∈ Finset.range h, reverses (probe s) (probe (s+1)) p := by
      have q := Finset.single_le_sum (f := fun s => reverses (probe s) (probe (s+1)) p)
        (fun _ _ => Nat.zero_le _) (Finset.mem_range.mpr ht)
      simpa only [reverses, if_pos hr] using q
    have rest := ih (fun x hx => hp x (by simp [hx]))
    simp only [List.length_cons, dissent, List.map_cons, List.sum_cons, Finset.sum_add_distrib]
    exact (Nat.add_comm ps.length 1).le.trans (Nat.add_le_add one rest)

theorem upper_bound {h b : ℕ} (hh : 0 < h) {P : List Rank} (hp : panel (2*h) b P) :
    P.length ≤ h*b := by
  refine (charge hh P hp.1).trans ?_
  have bound : ∑ t ∈ Finset.range h, dissent P (probe t) (probe (t+1)) ≤
      ∑ _ ∈ Finset.range h, b := by
    apply Finset.sum_le_sum
    intro t ht
    have := Finset.mem_range.mp ht
    apply hp.2 <;> unfold probe <;> omega
  simpa using bound

/-- Put k+1 first, k last and keep the others in order. -/
def ends (n k : ℕ) : Rank := fun i =>
  if i < k then i+1 else if i = k then n-1 else if i = k+1 then 0 else i-1

def pairs : Rank := fun i => if i%2 = 0 then i+1 else i-1

theorem ends_miss {n k : ℕ} (hk : k+1 < n) : misses n (ends n k) := by
  constructor
  · intro i hi
    unfold ends
    split_ifs <;> omega
  · intro i hi j hj e
    unfold ends at e
    split_ifs at e <;> omega

theorem pairs_miss (h : ℕ) : misses (2*h) pairs := by
  constructor
  · intro i hi
    unfold pairs
    split_ifs <;> omega
  · intro i hi j hj
    unfold pairs
    split_ifs <;> omega

/-- For each pair i < j only k=i or k=j−1 can reverse it. -/
theorem ends_votes {n k i j : ℕ} (hk : k+1 < n) (hij : i < j) (hj : j < n) :
    reverses i j (ends n k) = if k=i ∨ k+1=j then 1 else 0 := by
  unfold reverses ends
  split_ifs <;> omega

def base (n : ℕ) : List Rank := (List.range (n-1)).map (ends n) ++ [pairs]

private theorem count_once (r u : ℕ) :
    ((List.range r).map (fun k => if k=u then 1 else 0 : ℕ → ℕ)).sum ≤ 1 := by
  induction r with
  | zero => simp
  | succ r ih =>
    rw [List.range_succ, List.map_append, List.sum_append]
    by_cases e : r = u
    · subst u
      have hz : ((List.range r).map (fun k => if k=r then 1 else 0 : ℕ → ℕ)).sum = 0 := by
        rw [List.sum_eq_zero]
        intro a ha
        obtain ⟨k, hk, rfl⟩ := List.mem_map.mp ha
        simp [ne_of_lt (List.mem_range.mp hk)]
      simp [hz]
    · simpa [e] using ih

theorem two_dissenters (h : ℕ) (hh : 0 < h) :
    panel (2*h) 2 (base (2*h)) ∧ (base (2*h)).length = 2*h := by
  refine ⟨⟨?_, ?_⟩, ?_⟩
  · intro p hp
    rcases List.mem_append.mp hp with hmem | hmem
    · obtain ⟨k, hk, rfl⟩ := List.mem_map.mp hmem
      have := List.mem_range.mp hk
      exact ends_miss (by omega)
    · have : p = pairs := List.mem_singleton.mp hmem
      exact this.symm ▸ pairs_miss h
  · intro i j hij hj
    let l := List.range (2*h-1)
    let f := fun k : ℕ => if k=i then 1 else 0
    let g := fun k : ℕ => if k=j-1 then 1 else 0
    let r := fun k => reverses i j (ends (2*h) k)
    have hf : (l.map f).sum ≤ 1 := count_once _ _
    have hg : (l.map g).sum ≤ 1 := count_once _ _
    have he (k : ℕ) (hk : k ∈ l) : r k = if k=i ∨ k+1=j then 1 else 0 :=
      ends_votes (by have := List.mem_range.mp hk; omega) hij hj
    change dissent ((l.map (ends (2*h))) ++ [pairs]) i j ≤ 2
    simp only [dissent, List.map_append, List.map_map, List.sum_append, List.map_cons,
      List.map_nil, List.sum_cons, List.sum_nil, Nat.add_zero]
    change (l.map r).sum + reverses i j pairs ≤ 2
    by_cases adj : j=i+1
    · have eq : l.map r = l.map f := by
        apply List.map_congr_left
        intro k hk
        rw [he k hk]
        unfold f
        split_ifs <;> omega
      rw [eq]
      unfold reverses
      split <;> omega
    · have eq : l.map r = l.map (fun k => f k + g k) := by
        apply List.map_congr_left
        intro k hk
        rw [he k hk]
        unfold f g
        split_ifs <;> omega
      have zero : reverses i j pairs = 0 := by unfold reverses pairs; split_ifs <;> omega
      rw [eq, zero, List.sum_map_add]
      omega
  · simp [base]
    omega

/-- Double each contestant into two consecutive copies. -/
def double (p : Rank) : Rank := fun i => 2 * p (i/2) + i%2

theorem double_miss {n : ℕ} {p : Rank} (hp : misses n p) : misses (2*n) (double p) := by
  constructor
  · intro i hi
    have := hp.1 (i/2) (by omega)
    unfold double
    omega
  · intro i hi j hj e
    unfold double at e
    have : i/2 = j/2 := hp.2 _ (by omega) _ (by omega) (by omega)
    omega

theorem double_panel {n : ℕ} {P : List Rank} (hp : panel n 1 P) :
    panel (2*n) 1 (pairs :: P.map double) := by
  constructor
  · intro p h
    rcases List.mem_cons.mp h with rfl | h
    · exact pairs_miss n
    obtain ⟨q,hq,rfl⟩ := List.mem_map.mp h
    exact double_miss (hp.1 q hq)
  intro i j hij hj
  simp only [dissent, List.map_cons, List.sum_cons, List.map_map]
  by_cases eq : i/2 = j/2
  · have zero : reverses i j ∘ double = fun _ => 0 := by
      funext p
      simp only [Function.comp_apply, reverses, double, eq]
      split <;> omega
    rw [zero]
    have empty (l : List Rank) : (l.map fun _ => (0 : ℕ)).sum = 0 := by
      induction l <;> simp_all only [List.map_nil, List.sum_nil, List.map_cons,
        List.sum_cons, Nat.zero_add]
    rw [empty]
    unfold reverses
    split <;> omega
  · have same : P.map (reverses i j ∘ double) = P.map (reverses (i/2) (j/2)) := by
      apply List.map_congr_left
      intro p h
      have ne : p (i/2) ≠ p (j/2) := fun e =>
        eq (hp.1 p h |>.2 _ (by omega) _ (by omega) e)
      simp only [Function.comp_apply, reverses, double]
      split_ifs <;> omega
    have zero : reverses i j pairs = 0 := by unfold reverses pairs; split_ifs <;> omega
    rw [zero, same, Nat.zero_add]
    exact hp.2 _ _ (by omega) (by omega)

theorem binary (k : ℕ) : ∃ P, panel (2^k) 1 P ∧ P.length = k := by
  induction k with
  | zero => exact ⟨[], by simp [panel, dissent], rfl⟩
  | succ k ih =>
    obtain ⟨P, hp, hl⟩ := ih
    rw [pow_succ, Nat.mul_comm]
    exact ⟨_, double_panel hp, by simp [hl]⟩

theorem power_lower (k : ℕ) :
    ∃ P, panel (2^(k+1)) 3 P ∧ P.length = 2^(k+1) + (k+1) := by
  obtain ⟨Q, hq, eq⟩ := binary (k+1)
  obtain ⟨hp, ep⟩ := two_dissenters (2^k) (by exact Nat.pow_pos (by decide))
  have e : 2 * 2^k = 2^(k+1) := by rw [pow_succ, Nat.mul_comm]
  rw [e] at hp ep
  exact ⟨_, combine hp hq, by rw [List.length_append, ep, eq]⟩

end Ballots.Ranks
