import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Complex.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.NormNum

/-! EE-371 · A change of shape at twelve. -/

noncomputable section
namespace Critical.Moment

abbrev Points := List ℂ

def half (n : ℕ) (v : Points) : Prop :=
  v.length = n ∧ v.Nodup ∧ ∀ a ∈ v, a^(2*n) = 1
-- On this grid the two regular choices are characterized by constant nth power.
def irregular (n : ℕ) (v : Points) : Prop :=
  ∃ a ∈ v, ∃ b ∈ v, a^n ≠ b^n

def value : Points → ℂ → ℂ
  | [], _ => 1
  | a::v, z => (z-a)*value v z
-- Product rule for the monic polynomial.
def slope : Points → ℂ → ℂ
  | [], _ => 0
  | a::v, z => value v z + (z-a)*slope v z
def sq (z : ℂ) : ℝ := z.re^2 + z.im^2

def criticalList (v cs : Points) : Prop :=
  cs.length + 1 = v.length ∧ ∀ z, slope v z = (v.length : ℂ) * value cs z
def moment (cs : Points) := (cs.map sq).sum
def momentBound : Prop :=
  ∀ m : ℕ, 6 ≤ m → ∀ v, half (2*m) v → irregular (2*m) v →
    ∀ cs, criticalList v cs → (m : ℝ)^m ≤ 2*(moment cs)^m

-- Supporting lemmas
theorem add (a b : Points) : moment (a++b) = moment a + moment b := by
  simp [moment]
theorem zeros (j : ℕ) : moment (List.replicate j 0) = 0 := by
  induction j with
  | zero => rfl
  | succ j ih =>
    rw [List.replicate_succ]
    change sq 0 + moment (List.replicate j 0) = 0
    rw [ih]; simp [sq]
theorem ringSum (cs : Points) (r : ℝ) (h : ∀ z ∈ cs, sq z = r) :
    moment cs = cs.length * r := by
  induction cs with
  | nil => simp [moment]
  | cons z zs ih =>
    have hz := h z (by simp)
    have hs := ih (fun x hx => h x (by simp [hx]))
    change sq z + moment zs = _
    rw [hz,hs]; simp; ring
theorem equality (m : ℕ) (r : ℝ) (hr : 2*r^m = 1) :
    2*((m : ℝ)*r)^m = (m : ℝ)^m := by
  rw [mul_pow, mul_left_comm, hr, mul_one]

end Critical.Moment
end
