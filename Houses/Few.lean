import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-510 · The fewest legal histories. -/

noncomputable section
namespace Houses.Few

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

def sparse (d x y : ℕ) := List.replicate (d-2) 1 ++ [x,y]
def minimum : Prop :=
  ∀ v : List ℕ, 3 ≤ v.length → population v →
    ∃ x y : ℕ, 0 < x ∧ 0 < y ∧ (sparse v.length x y).sum = v.sum ∧
      ways (sparse v.length x y) ≤ ways v

-- Supporting lemmas
theorem size (d x y : ℕ) (hd : 2 ≤ d) : (sparse d x y).length = d := by
  simp [sparse]
  omega
theorem at_end (m a u : ℕ) (h : 0 < m) : within m m a u = true ↔ a = u := by
  simp only [within, decide_eq_true_eq, ← Nat.mul_succ, Nat.mul_lt_mul_left h]
  omega
theorem tiny : ways (sparse 3 1 2) = 8 := by decide +kernel
set_option maxHeartbeats 2500000 in
theorem small : ways (sparse 3 2 3) = 16 ∧ ways (sparse 3 1 4) = 18 := by decide +kernel

end Houses.Few
end
