import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-017 · The longest leg. -/

noncomputable section

namespace Branches.Leg

/-- The leaves below a rooted edge form a nonempty proper cluster. -/
structure Edge (n : ℕ) where
  side : Fin n → Bool
  weight : ℝ
  pos : 0 < weight
  split : (∃ i, side i = true) ∧ (∃ j, side j = false)

variable {n : ℕ}

def below (a b : Edge n) : Prop := ∀ i, a.side i = true → b.side i = true

/-- Nested or disjoint clusters, with a pendant edge for every leaf.
Repeating a cluster subdivides the corresponding edge. -/
structure Tree (n : ℕ) where
  edges : List (Edge n)
  laminar : ∀ a ∈ edges, ∀ b ∈ edges,
    below a b ∨ below b a ∨ ∀ i, a.side i = true → b.side i = false
  tips : ∀ i, ∃ a ∈ edges, ∀ j, a.side j = true ↔ j = i

def toll (e : Edge n) (i j : Fin n) : ℝ :=
  if e.side i = e.side j then 0 else e.weight

def distance (T : Tree n) (i j : Fin n) : ℝ :=
  (T.edges.map fun e => toll e i j).sum

def length (T : Tree n) : ℝ := (T.edges.map Edge.weight).sum

/-- Visit each leaf once and return to the first. Only indices 0 to n matter. -/
structure Tour (n : ℕ) where
  stop : ℕ → Fin n
  visits : ∀ i, ∃ t < n, stop t = i
  once : ∀ t < n, ∀ s < n, stop t = stop s → t = s
  back : stop n = stop 0

def cost (T : Tree n) (p : Tour n) : ℝ :=
  ∑ t ∈ Finset.range n, distance T (p.stop t) (p.stop (t+1))

def feasible (T : Tree n) (B : ℝ) (p : Tour n) : Prop :=
  ∀ t < n, distance T (p.stop t) (p.stop (t+1)) ≤ B

/-- Any feasible cap can be retained while bounding the total cost.
In particular we may use the smallest feasible cap. -/
def four : Prop :=
  ∀ n ≥ 2, ∀ (T : Tree n) (B : ℝ), (∃ p, feasible T B p) →
    ∃ p, feasible T B p ∧ cost T p ≤ 4 * length T

/-- For 2m leaves the double-star examples suggest a sharper factor. -/
def finiteBound : Prop :=
  ∀ m ≥ 2, ∀ (T : Tree (2*m)) (B : ℝ), (∃ p, feasible T B p) →
    ∃ p, feasible T B p ∧ ((m : ℝ)+1) * cost T p ≤ 4 * m * length T

-- Supporting lemmas

theorem toll_triangle (e : Edge n) (i j k : Fin n) :
    toll e i k ≤ toll e i j + toll e j k := by
  have := e.pos
  unfold toll
  cases e.side i <;> cases e.side j <;> cases e.side k <;> simp <;> linarith

theorem path_bound (e : Edge n) (p : Tour n) (t r : ℕ) :
    toll e (p.stop t) (p.stop (t+r)) ≤
    ∑ j ∈ Finset.range r, toll e (p.stop (t+j)) (p.stop (t+j+1)) := by
  induction r with
  | zero => simp [toll]
  | succ r ih =>
    rw [Finset.sum_range_succ, ← Nat.add_assoc]
    exact (toll_triangle e _ (p.stop (t+r)) _).trans (add_le_add_right ih _)

theorem crosses_twice (e : Edge n) (p : Tour n) :
    2 * e.weight ≤ ∑ j ∈ Finset.range n, toll e (p.stop j) (p.stop (j+1)) := by
  obtain ⟨i, hi⟩ : ∃ i, e.side i ≠ e.side (p.stop 0) := by
    obtain ⟨⟨a, ha⟩, ⟨b, hb⟩⟩ := e.split
    cases e.side (p.stop 0)
    · exact ⟨a, by simp [ha]⟩
    · exact ⟨b, by simp [hb]⟩
  obtain ⟨t, ht, hi'⟩ := p.visits i
  have toCut := path_bound e p 0 t
  have fromCut := path_bound e p t (n-t)
  have he : t + (n-t) = n := by omega
  simp only [Nat.zero_add] at toCut
  rw [he, p.back] at fromCut
  rw [hi', toll, if_neg (Ne.symm hi)] at toCut
  rw [hi', toll, if_neg hi] at fromCut
  conv => rhs; arg 1; rw [← he]
  rw [Finset.sum_range_add, two_mul]
  exact add_le_add toCut fromCut

theorem lower (T : Tree n) (p : Tour n) : 2 * length T ≤ cost T p := by
  unfold length cost distance
  induction T.edges with
  | nil => simp
  | cons e l ih =>
    simp only [List.map_cons, List.sum_cons, mul_add, Finset.sum_add_distrib]
    exact add_le_add (crosses_twice e p) ih

/-- Two legs from the left hub to the right, with lengths a+r+b and c+r+d.
When both replacement legs fit the cap, reconnecting saves 2r. -/
theorem uncross (a b c d r : ℝ) (hr : 0 < r) :
    (a+c)+(b+d) < (a+r+b)+(c+r+d) := by linarith

/-- For crossings with both start distances at least B/2, blocked
reconnection requires the starting leaves to be more than B apart. -/
theorem separate {a b c d x y B : ℝ}
    (hab : a+b ≤ B) (hcd : c+d ≤ B) (ha : B ≤ 2*a) (hc : B ≤ 2*c)
    (hy : y ≤ b+d) (blocked : B < x ∨ B < y) : B < x := by
  rcases blocked with h | h
  · exact h
  · linarith

/-- If reconnection is blocked, at least one spoke on the first leg
is longer than the bridge. -/
theorem long_spoke {a b c d r B : ℝ} (hc : 0 ≤ c) (hd : 0 ≤ d)
    (h : c+r+d ≤ B) (blocked : B < a+c ∨ B < b+d) :
    r < a ∨ r < b := by
  rcases blocked with l | l
  · left; linarith
  · right; linarith

/-- With s legs in each direction and a bound W ≥ (s+1)r on tree length,
the cost of reusing the bridge satisfies the proposed finite inequality. -/
theorem bridge_bound {s m r W : ℝ} (hs : 1 ≤ s) (hm : s ≤ m)
    (hr : 0 ≤ r) (hw : (s+1)*r ≤ W) :
    (m+1) * (2*W+2*(s-1)*r) ≤ 4*m*W := by
  have ht := mul_nonneg (sub_nonneg.mpr (hs.trans hm)) (sub_nonneg.mpr hw)
  have hu := mul_nonneg (sub_nonneg.mpr hm) hr
  nlinarith

/-- Exact gap in the proposed bound for bridge 1−2ε, left spokes 1
and right spokes ε. The alternating tour uses 2m cross legs. -/
theorem example_gap (m ε : ℝ) :
    4*m*(m + m*ε + 1 - 2*ε) - (m+1)*(2*m*(2-ε)) = 6*m*(m-1)*ε := by ring

end Branches.Leg

end
