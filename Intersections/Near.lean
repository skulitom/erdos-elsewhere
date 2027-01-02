import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FieldSimp

/-! EE-499 · How close is the next occupied site? -/

noncomputable section
namespace Intersections.Near

abbrev Pile := List ℕ
abbrev Law := List (Pile × ℝ)

def site (a : Pile) (i : ℕ) := a[i%a.length]?.getD 0

def correlations (a : Pile) (d : ℕ) :=
  ((List.range a.length).map fun i => site a i * site a (i+d)).sum

def piles : ℕ → ℕ → List Pile
  | 0, k => if k = 0 then [[]] else []
  | n+1, k => (List.range (k+1)).flatMap fun j => (piles n (k-j)).map (j :: ·)


-- A visitor starting at i counts empty sites before the first occupied one.
def waitAt (a : Pile) (i : ℕ) :=
  ((List.range a.length).takeWhile fun j => site a (i+j) == 0).length
def steps (a : Pile) := ((List.range a.length).map (waitAt a)).sum

def mean (μ : Law) (f : Pile → ℕ) : ℝ := (μ.map fun z => z.2*(f z.1 : ℝ)).sum
def moment (μ : Law) (d : ℕ) := mean μ (fun a => correlations a d)
def admissible (m : ℕ) (μ : Law) : Prop :=
  ∀ z ∈ μ, z.1 ∈ piles m (m-1) ∧ 0 ≤ z.2
def mass (μ : Law) := (μ.map Prod.snd).sum
def feasible (m : ℕ) (μ : Law) : Prop :=
  admissible m μ ∧ mass μ = 1 ∧
  ∀ d : ℕ, 1 ≤ d → d < m →
    (m : ℝ)*moment μ d = ((m : ℝ)-1)*((m : ℝ)-2)
def value (m : ℕ) (μ : Law) := mean μ steps / (m : ℝ)

-- Ordered triples of distinct labels at i, i+d and i+e.
def triples (a : Pile) (d e : ℕ) :=
  ((List.range a.length).map fun i =>
    site a i * (site a (i+d) - (if d = 0 then 1 else 0)) *
      (site a (i+e) - (if e = 0 then 1 else 0) - (if e = d then 1 else 0))).sum
def independent (m : ℕ) (μ : Law) : Prop :=
  feasible m μ ∧ ∀ d < m, ∀ e < m,
    (m : ℝ)^2 * mean μ (fun a => triples a d e) =
      ((m : ℝ)-1)*((m : ℝ)-2)*((m : ℝ)-3)
def forecast (x : ℝ) := 1/3 + 3/(2*x) - 29/(6*x^2) + 5/x^3
def shortestWait : Prop :=
  ∀ m : ℕ, 12 ≤ m →
    (IsLeast {x | ∃ μ, independent m μ ∧ value m μ = x} (forecast m) ↔ m%6 ≠ 3)

-- Supporting lemmas
-- Integer scaling by 24 keeps the local bound exact.
def portion (x : ℕ) : ℤ := -12 - 3*((x : ℤ)-1)*(x-3)*(x-4)
def edge (x y : ℕ) : ℤ :=
  portion x + portion y + (x : ℤ)*y*(36 - 7*((x : ℤ)+y))
def available (x y : ℕ) : ℤ :=
  (if x = 0 then 12 else 0) + (if y = 0 then 12 else 0) +
    (if x = 0 ∧ y = 0 then 24 else 0)

theorem portion_bound (x : ℕ) (hx : 0 < x) : portion x ≤ -12 := by
  by_cases h : x ≤ 3
  · have : x = 1 ∨ x = 2 ∨ x = 3 := by omega
    rcases this with rfl | rfl | rfl <;> decide
  · have a : 0 ≤ (x : ℤ)-1 := by omega
    have b : 0 ≤ (x : ℤ)-3 := by omega
    have c : 0 ≤ (x : ℤ)-4 := by omega
    unfold portion
    linarith [mul_nonneg (mul_nonneg a b) c]

theorem edge_symm (x y : ℕ) : edge x y = edge y x := by
  unfold edge
  ring

theorem zero_positive (y : ℕ) (hy : 0 < y) : edge 0 y ≤ 12 := by
  have h : portion 0 = 24 := by decide
  simp only [edge, h, Nat.cast_zero, zero_mul, add_zero]
  linarith [portion_bound y hy]

theorem occupied (x y : ℕ) (hx : 0 < x) (hy : 0 < y) : edge x y ≤ 0 := by
  by_cases h : x+y ≤ 5
  · have a : x = 1 ∨ x = 2 ∨ x = 3 ∨ x = 4 := by omega
    have b : y = 1 ∨ y = 2 ∨ y = 3 ∨ y = 4 := by omega
    rcases a with rfl | rfl | rfl | rfl <;>
      rcases b with rfl | rfl | rfl | rfl <;> decide
  · have a : 36 - 7*((x : ℤ)+y) ≤ 0 := by omega
    have b : 0 ≤ (x : ℤ)*y := mul_nonneg (by omega) (by omega)
    unfold edge
    linarith [portion_bound x hx, portion_bound y hy, mul_nonpos_of_nonneg_of_nonpos b a]

theorem local_bound (x y : ℕ) : edge x y ≤ available x y := by
  match x,y with
  | 0,0 => decide
  | 0,y+1 => simpa [available] using zero_positive (y+1) (by omega)
  | x+1,0 =>
      rw [edge_symm]
      simpa [available] using zero_positive (x+1) (by omega)
  | x+1,y+1 => simpa [available] using occupied (x+1) (y+1) (by omega) (by omega)

theorem falling (x y : ℕ) :
    edge x y = 48 - 36*((x : ℤ)+y) +
      15*((x : ℤ)*(x-1)+ (y : ℤ)*(y-1)) -
      3*((x : ℤ)*(x-1)*(x-2)+(y : ℤ)*(y-1)*(y-2)) +
      22*(x : ℤ)*y - 7*(x : ℤ)*y*((x : ℤ)+y-2) := by
  unfold edge portion
  ring

theorem reduce_moments (x : ℝ) (hx : x ≠ 0) :
    (3-x + (13/6)*((x-1)*(x-2)/x) - (5/6)*((x-1)*(x-2)*(x-3)/x^2))/x =
      forecast x := by
  unfold forecast
  field_simp
  ring

-- At equality the allowed positive-positive edges are 12 and 13.
theorem fours_vanish (X Y doubles fours : ℝ)
    (h₁ : 2*doubles = X-Y)
    (h₂ : 2*doubles - 12*fours = X-Y) : fours = 0 := by
  linarith

theorem obstruction (m s d t : ℕ) (hm : m%6 = 3)
    (hs : 2*s ≤ m) (hn : 1+s+2*d+3*t = m) : 5 ≤ m-2*s+2*d := by
  omega

theorem strictly_less (x : ℝ) (hx : 3 ≤ x) :
    x-2*(x-1)+3*((x-1)*(x-2)/x)-2*((x-1)*(x-2)*(x-3)/x^2) < 5 := by
  have h : 0 < x := by linarith
  have hv : x-2*(x-1)+3*((x-1)*(x-2)/x)-2*((x-1)*(x-2)*(x-3)/x^2) =
      5 - (16*x-12)/x^2 := by
    field_simp
    ring
  rw [hv]
  exact sub_lt_self 5 (div_pos (by linarith) (pow_pos h _))

end Intersections.Near
end
