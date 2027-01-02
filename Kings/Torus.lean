import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-! EE-595 · Does a tent maximize variance on the wrapped board? -/

noncomputable section
namespace Kings.Torus

abbrev Cell := ℕ × ℕ

def sites (n : ℕ) := (List.range n).flatMap fun i => (List.range n).map fun j => (i,j)

def near (n i j : ℕ) := i = j ∨ (i+1)%n = j ∨ (j+1)%n = i
def step (n : ℕ) (x y : Cell) := near n x.1 y.1 ∧ near n x.2 y.2

def score (n : ℕ) (f : Cell → ℝ) :=
  (n:ℝ)^2 * ((sites n).map fun x => f x ^ 2).sum - ((sites n).map f).sum ^ 2

def tent (n : ℕ) (x : Cell) : ℝ := (min x.1 (n-x.1) : ℕ)

def wraps : Prop :=
  ∀ n : ℕ, 4 ≤ n → ∀ f : Cell → ℝ,
    (∀ x ∈ sites n, ∀ y ∈ sites n, step n x y → |f x - f y| ≤ 1) →
    score n f ≤ score n (tent n)

-- Supporting lemmas
def patch (x : Cell) : ℝ := if x.1 < 2 ∧ x.2 < 2 then 1 else 0

theorem small : score 3 (tent 3) = 18 := by
  norm_num [score,sites,tent,List.range_succ]
theorem better : score 3 patch = 20 := by
  norm_num [score,sites,patch,List.range_succ]
theorem possible (u v : Cell) : |patch u - patch v| ≤ 1 := by
  unfold patch
  split_ifs <;> norm_num
theorem turn : step 5 (4,4) (0,0) := by
  simp [step,near]
theorem symmetry (n i : ℕ) (h : i ≤ n) :
    min i (n-i) = min (n-i) (n-(n-i)) := by
  rw [Nat.sub_sub_self h,min_comm]

end Kings.Torus
end
