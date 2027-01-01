import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-242 · A trend that approaches full speed. -/

noncomputable section
namespace Trends.Repeated

abbrev Steps := List Bool

def bridge (n : ℕ) (w : Steps) : Prop := w.length = 2*n ∧ w.count true = n

def h (w : Steps) (i : ℕ) : ℤ := 2*((w.take i).count true : ℤ) - i

def ramp (n : ℕ) : Steps :=
  List.replicate (n/2) false ++ List.replicate n true ++ List.replicate (n-n/2) false

def passes (w : Steps) (a b : ℤ) (i j : ℕ) : Bool :=
  let x := min i j
  let y := max i j
  i != j && a*((y : ℤ)-x) < b*(h w y - h w x)

def rows (w : Steps) (a b : ℤ) :=
  let idx := List.range (w.length+1)
  idx.map fun i => (idx.filter fun j => passes w a b i j).length

def above (w : Steps) (a b : ℤ) : Bool :=
  w.length+1 < 2*((rows w a b).filter fun k => 2*k > w.length).length

def rowMaximum : Prop :=
  ∀ n : ℕ, 2 ≤ n →
    let k : ℤ := ((n+1)/2 : ℕ)
    (∀ w, bridge n w → above w (k-1) (k+1) = false) ∧
    (∃ w, bridge n w ∧ ∀ a b : ℤ, 0 < b → a*(k+1) < b*(k-1) → above w a b = true)

-- Supporting lemmas
theorem downBudget (k u d : ℤ) :
    (k-1)*(u+d) < (k+1)*(u-d) ↔ k*d < u := by
  constructor <;> intro h <;> nlinarith

theorem legal : (ramp 5).length = 10 ∧ (ramp 5).count true = 5 := by decide +kernel

theorem beatsThird : above (ramp 5) 1 3 = true := by decide +kernel
theorem stops : above (ramp 5) 1 2 = false := by decide +kernel

end Trends.Repeated
end
