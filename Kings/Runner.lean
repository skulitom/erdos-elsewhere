import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-594 · How much does the smallest slip cost? -/

noncomputable section
namespace Kings.Runner

abbrev Cell := ℕ × ℕ

def sites (n : ℕ) := (List.range n).flatMap fun i => (List.range n).map fun j => (i,j)

def close (a b : ℕ) := a ≤ b+1 ∧ b ≤ a+1
def step (x y : Cell) := close x.1 y.1 ∧ close x.2 y.2

def score (n : ℕ) (f : Cell → ℤ) :=
  (n:ℤ)^2 * ((sites n).map fun x => f x ^ 2).sum - ((sites n).map f).sum ^ 2

def secondBest : Prop :=
  ∀ n : ℕ, 2 ≤ n → ∀ f : Cell → ℤ,
    (∀ x ∈ sites n, ∀ y ∈ sites n, step x y → |f x - f y| ≤ 1) →
    let top := (n:ℤ)^4*((n:ℤ)^2-1)
    12*score n f = top ∨ 12*(score n f + (n:ℤ)^2*((n:ℤ)-2)+1) ≤ top

-- Supporting lemmas
def ramp (x : Cell) : ℤ := x.1
def bent (x : Cell) : ℤ := if x = (3,0) then 2 else ramp x

theorem full : score 4 ramp = 320 := by decide +kernel
theorem changed : score 4 bent = 287 := by decide +kernel
theorem price : score 4 ramp - score 4 bent = 4^2*(4-2)+1 := by decide +kernel
theorem loss (N S Q v : ℤ) :
    N*Q-S^2-(N*(Q-2*v+1)-(S-1)^2) = N*(2*v-1)-2*S+1 := by ring
theorem single (n S : ℤ) (h : 2*S=n^2*(n-1)) :
    n^2*(2*(n-1)-1)-2*S+1 = n^2*(n-2)+1 := by linarith

end Kings.Runner
end
