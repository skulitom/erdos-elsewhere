import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-511 · Which three populations allow the most orders? -/

noncomputable section
namespace Houses.Many

def within (m t a u : ℕ) : Bool :=
  decide (t*a < m*(u+1) ∧ m*u < t*a+m)

def valid (v w : List ℕ) :=
  (List.range v.length).all fun i =>
    within v.sum w.length (v[i]?.getD 0) (w.count i)

def extend (v : List ℕ) : ℕ → List ℕ → ℕ
  | 0, _ => 1
  | k+1, w => ((List.range v.length).map fun i =>
      if valid v (i::w) then extend v k (i::w) else 0).sum

def ways (v : List ℕ) := extend v v.sum []

def population (v : List ℕ) : Prop := ∀ x ∈ v, 0 < x

def triple (m : ℕ) :=
  if m = 5 ∨ m = 14 ∨ m%12 = 8 then [m/3,m/3+1,m/3+1] else [m/3,m/3,m - 2*(m/3)]

def most : Prop :=
  ∀ a b c : ℕ, 1 ≤ a → a ≤ b → b ≤ c →
    let m := a+b+c
    (m%3 ≠ 0 → ways [a,b,c] ≤ ways (triple m)) ∧
    (∃ x y : ℕ, 0 < x ∧ 0 < y ∧ x+x+y = m ∧ ways [a,b,c] ≤ ways [x,x,y])

-- Supporting lemmas
theorem sums (m : ℕ) : (triple m).sum = m := by
  unfold triple
  split <;> simp <;> omega
theorem uneven : triple 11 = [3,3,5] := by decide +kernel
theorem first : ways [1,1,2] = 8 := by decide +kernel
set_option maxHeartbeats 1200000 in
theorem next : ways [1,2,2] = 20 ∧ ways [1,1,3] = 16 := by decide +kernel

end Houses.Many
end
