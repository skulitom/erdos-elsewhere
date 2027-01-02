import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.NormNum

/-! EE-429 · Three long arms. -/

noncomputable section
namespace Powers.Tripod

abbrev Parents := ℕ → ℕ
def up (p : Parents) : ℕ → ℕ → List ℕ
  | 0, i => [i]
  | fuel+1, i => if i = 0 then [0] else i :: up p fuel (p i)
def diff (s t : List ℕ) := (s.filter fun i => !t.contains i).length
def dist (n : ℕ) (p : Parents) (i j : ℕ) :=
  diff (up p n i) (up p n j) + diff (up p n j) (up p n i)
def admissible (n : ℕ) (p : Parents) (q : ℝ) : Prop :=
  ∀ x : ℕ → ℝ, ((List.range n).map x).sum = 0 →
  ((List.range n).map fun i => ((List.range n).map fun j =>
    x i * x j * (dist n p i j : ℝ)^q).sum).sum ≤ 0
def power (n : ℕ) (p : Parents) :=
  sSup {q : ℝ | 1 ≤ q ∧ q ≤ 2 ∧ admissible n p q}

def parent (i : ℕ) := i-3
def tripod (m : ℕ) := power (3*m+1) parent
def tripodCorrection : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ m : ℕ, N ≤ m →
    |(Real.log m)^2 * (tripod m - 4/3) - Real.pi^3 / Real.sqrt 3| < ε

-- Supporting lemmas
theorem sameRay : dist 10 parent 1 7 = 2 := by decide +kernel
theorem across : dist 10 parent 7 8 = 6 := by decide +kernel
def form (t : ℝ) := 6*t - 18
theorem threshold (t : ℝ) : form t ≤ 0 ↔ t ≤ 3 := by unfold form; constructor <;> intro h <;> linarith
theorem ends : form 2 < 0 ∧ 0 < form 4 := by norm_num [form]
theorem test (a b : ℝ) (h : a + 3*b = 0) (t : ℝ) :
    6*a*b + 6*t*b^2 = b^2*form t := by
  unfold form
  rw [show a = -3*b by linarith]
  ring

end Powers.Tripod
end
