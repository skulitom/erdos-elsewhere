import Mathlib.Data.Real.Basic
import Mathlib.Data.Nat.Log
import Mathlib.Data.Nat.Lattice
import Mathlib.Data.Fintype.Fin
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-! EE-012 · The dissenting ballot. Lower ranks are preferred. -/

namespace Ballots.Dissent

abbrev Rank (n : ℕ) := Fin n → ℕ

/-- The clockwise path from i to j has length between 1 and d. -/
def edge {n : ℕ} (d : ℕ) (i j : Fin n) : Prop :=
  ∃ s : ℕ, 1 ≤ s ∧ s ≤ d ∧ (i.val + s = j.val ∨ i.val + s = n + j.val)

def vote {n : ℕ} (a : Rank n) (i j : Fin n) : ℕ := if a j < a i then 1 else 0

def dissent {n : ℕ} (p : List (Rank n)) (i j : Fin n) : ℕ :=
  (p.map (fun a => vote a i j)).sum

/-- K is a positive allowance in units of 1/(3 · electorate size). -/
def admissible {n : ℕ} (d K : ℕ) (p : List (Rank n)) : Prop :=
  0 < K ∧ 0 < p.length ∧ (∀ a ∈ p, Function.Injective a) ∧
  ∀ i j, edge d i j → 3 * dissent p i j ≤ p.length + K

/-- All rotations of the two reference orders. For n = 2d+1 the inverse
of a step of d is −2 modulo n. The parameter r shifts the ranks. -/
def reference (n r : ℕ) (skip : Bool) : Rank n :=
  fun i => (r + if skip then 2 * (n - i.val) else i.val) % n

def kendall {n : ℕ} (a b : Rank n) : ℕ :=
  ∑ i : Fin n, ∑ j : Fin n, if a i < a j ∧ b j < b i then 1 else 0

noncomputable def distance {n : ℕ} (a : Rank n) : ℕ :=
  sInf {k : ℕ | ∃ (r : ℕ) (skip : Bool), r < n ∧ kendall a (reference n r skip) = k}

/-- Total distance divided by the size, tolerance and logarithmic factors.
Mean distance divided by K/(3 · length) is 3 · total distance / K. -/
noncomputable def ratio {n : ℕ} (p : List (Rank n)) (K : ℕ) : ℝ :=
  (3 : ℝ) * ((p.map distance).sum : ℕ) / ((K : ℝ) * n^2 * Nat.log 2 n)

/-- Does the supremum of the normalized ratios converge to L?
Quantify over upper and lower approximations to avoid assuming attainment. -/
def limitIs (L : ℝ) : Prop :=
  ∀ δ : ℝ, 0 < δ → ∃ N : ℕ, ∀ d : ℕ, 2 ≤ d → N ≤ d →
    (∀ (p : List (Rank (2*d+1))) (K : ℕ), admissible d K p → ratio p K ≤ L + δ) ∧
    (∃ (p : List (Rank (2*d+1))) (K : ℕ), admissible d K p ∧ L - δ ≤ ratio p K)

def converges : Prop := ∃ L, limitIs L

-- Supporting lemmas

def forward (d : ℕ) : Rank (2*d+1) := fun i => i.val

def middle (d : ℕ) : Rank (2*d+1) :=
  fun i => if i.val < d then i.val+d+1 else i.val-d

def skipOrder (d : ℕ) : Rank (2*d+1) :=
  fun i => if i.val < d then 2*(d-1-i.val)+1 else 2*(2*d-i.val)

def demo (d : ℕ) : List (Rank (2*d+1)) := [forward d, middle d, skipOrder d]

theorem demo_valid (d : ℕ) : ∀ a ∈ demo d, Function.Injective a := by
  intro a ha
  simp only [demo, List.mem_cons, List.not_mem_nil, or_false] at ha
  rcases ha with rfl | rfl | rfl
  · exact fun _ _ h => Fin.ext h
  · intro i j he
    apply Fin.ext
    unfold middle at he
    split_ifs at he <;> omega
  · intro i j he
    apply Fin.ext
    unfold skipOrder at he
    split_ifs at he <;> omega

/-- Exactly one of the three voters dissents on each required comparison. -/
theorem demo_votes (d : ℕ) (i j : Fin (2*d+1)) (h : edge d i j) :
    dissent (demo d) i j = 1 := by
  obtain ⟨s, hs, hd, he⟩ := h
  simp only [dissent, demo, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil,
    vote, forward, middle, skipOrder]
  split_ifs <;> omega

def bad {n : ℕ} (a : Rank n) (i j k : Fin n) : ℕ :=
  if vote a i j + vote a j k + vote a k i = 2 then 1 else 0

def badCount {n : ℕ} (p : List (Rank n)) (i j k : Fin n) : ℕ :=
  (p.map (fun a => bad a i j k)).sum

theorem triangle_vote {n : ℕ} {a : Rank n} (ha : Function.Injective a)
    {i j k : Fin n} (hij : i ≠ j) (hjk : j ≠ k) (hki : k ≠ i) :
    vote a i j + vote a j k + vote a k i = 1 + bad a i j k := by
  have := ha.ne hij
  have := ha.ne hjk
  have := ha.ne hki
  unfold bad vote
  split_ifs <;> omega

theorem triangle_sum {n : ℕ} (p : List (Rank n)) (hp : ∀ a ∈ p, Function.Injective a)
    {i j k : Fin n} (hij : i ≠ j) (hjk : j ≠ k) (hki : k ≠ i) :
    dissent p i j + dissent p j k + dissent p k i = p.length + badCount p i j k := by
  induction p with
  | nil => rfl
  | cons a p ih =>
    have hl := triangle_vote (hp a (by simp)) hij hjk hki
    specialize ih (fun b hb => hp b (by simp [hb]))
    simp only [dissent, badCount, List.map_cons, List.sum_cons, List.length_cons] at *
    omega

/-- The excess dissents on a directed triangle count precisely the voters
whose circular reading disagrees with the cycle. K may also be zero. -/
theorem triangle_bound {d K : ℕ} (p : List (Rank (2*d+1)))
    (hp : ∀ a ∈ p, Function.Injective a)
    (hq : ∀ i j, edge d i j → 3 * dissent p i j ≤ p.length + K)
    {i j k : Fin (2*d+1)} (hij : edge d i j) (hjk : edge d j k) (hki : edge d k i) :
    badCount p i j k ≤ K := by
  have distinct {u v : Fin (2*d+1)} (h : edge d u v) : u ≠ v := by
    obtain ⟨s, hs, hd, he⟩ := h
    intro huv
    subst v
    omega
  have := triangle_sum p hp (distinct hij) (distinct hjk) (distinct hki)
  have := hq _ _ hij
  have := hq _ _ hjk
  have := hq _ _ hki
  omega

end Ballots.Dissent
