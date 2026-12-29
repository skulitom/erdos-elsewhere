import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.Topology.EMetricSpace.BoundedVariation
import Mathlib.Analysis.Convex.Hull

/-!
# One Lap · Research questions

The targets below are definitions of propositions. Each can be investigated
without assuming any of the other targets. A proposed value for an unknown
constant is an explicit argument to the corresponding proposition.
-/

open MeasureTheory Set Filter
open scoped Topology

noncomputable section

namespace OneLap.Arc

/-- The unit circle is represented by the half-open interval [0,1). -/
def uniform : Measure ℝ := volume.restrict (Ico 0 1)

/-- The coordinate laws are uniform. Any two distinct coordinates have
the product law, specified here on measurable rectangles. -/
def admissible {n : ℕ} (μ : Measure (Fin n → ℝ)) : Prop :=
  IsProbabilityMeasure μ ∧
  (∀ (i : Fin n) (s : Set ℝ), MeasurableSet s → μ {x | x i ∈ s} = uniform s) ∧
  ∀ (i j : Fin n), i ≠ j → ∀ (s t : Set ℝ), MeasurableSet s → MeasurableSet t →
    μ {x | x i ∈ s ∧ x j ∈ t} = uniform s * uniform t

/-- Testing all integer lifts includes arcs crossing the origin. -/
def gap {n : ℕ} (x : Fin n → ℝ) : ℝ :=
  sSup {r ∈ Icc (0 : ℝ) 1 | ∃ a : ℝ, ∀ (i : Fin n) (z : ℤ),
    x i + (z : ℝ) ∉ Ioo a (a + r)}

def optimum (n : ℕ) : ℝ :=
  sSup {v : ℝ | ∃ μ : Measure (Fin n → ℝ), admissible μ ∧ v = ∫ x, gap x ∂μ}

/-- EE-001. For which L does the normalized value converge to L? -/
def limitIs (L : ℝ) : Prop :=
  Tendsto (fun n : ℕ => Real.sqrt (n : ℝ) * optimum n) atTop (𝓝 L)

def converges : Prop := ∃ L, limitIs L

end OneLap.Arc

namespace OneLap.Track

abbrev Plane := EuclideanSpace ℝ (Fin 2)

/-- A single circuit parametrized by arc length. Variation on any
subinterval is its length, even across a corner of a polygon. -/
def isCircuit (K : Set Plane) (γ : ℝ → Plane) : Prop :=
  IsCompact K ∧ Convex ℝ K ∧ (interior K).Nonempty ∧
  Continuous γ ∧ Function.Periodic γ 1 ∧ Set.InjOn γ (Ico 0 1) ∧
  Set.range γ = frontier K ∧
  ∀ a b : ℝ, a ≤ b → eVariationOn γ (Icc a b) = ENNReal.ofReal (b - a)

def mark (γ : ℝ → Plane) (t : ℝ) : Plane :=
  (1 / 2 : ℝ) • (γ t + γ (t + 1 / 2))

def area (γ : ℝ → Plane) : ℝ :=
  (volume (convexHull ℝ (Set.range (mark γ)))).toReal

/-- EE-002. The upper bound and its rigidity question are separate. -/
def bound : Prop :=
  ∀ (K : Set Plane) (γ : ℝ → Plane), isCircuit K γ → area γ ≤ Real.sqrt 3 / 576

def rigid : Prop :=
  ∀ (K : Set Plane) (γ : ℝ → Plane), isCircuit K γ → area γ = Real.sqrt 3 / 576 →
    ∃ a b c : Plane, K = convexHull ℝ {a, b, c} ∧
      dist a b = 1 / 3 ∧ dist b c = 1 / 3 ∧ dist c a = 1 / 3

end OneLap.Track

namespace OneLap.Grid

def isTrail (f : ℝ → ℝ) : Prop :=
  Function.Periodic f 1 ∧ ∀ s t : ℝ, |f s - f t| ≤ |s - t|

def error (f : ℝ → ℝ) (n : ℕ) (t : ℝ) : ℝ :=
  (∑ j ∈ Finset.range n, f (t + (j : ℝ) / n)) -
    n * ∫ x in Ioc (0 : ℝ) 1, f x

/-- Choose t after f and before the grid size. Exponents start at zero. -/
def works (indices : Set ℕ) (C : ℝ) : Prop :=
  0 ≤ C ∧ ∀ f, isTrail f → ∃ t ∈ Ico (0 : ℝ) 1,
    ∀ k ∈ indices, |error f (2 ^ k) t| ≤ C

/-- EE-003. Find C and decide whether a finite prefix already forces it. -/
def sharp (C : ℝ) : Prop := IsLeast {c | works univ c} C

def stabilizes : Prop :=
  ∃ (m : ℕ) (C : ℝ), 0 < m ∧ sharp C ∧ IsLeast {c | works (Iio m) c} C

end OneLap.Grid

end
