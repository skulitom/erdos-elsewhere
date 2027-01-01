import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.NormNum

/-! EE-289 · Three surviving segments. -/

noncomputable section
namespace Frames.Survival

abbrev V := ℝ × ℝ
def len2 (u : V) := u.1^2+u.2^2
def det (u v : V) := u.1*v.2-u.2*v.1
def dot (u v : V) := u.1*v.1+u.2*v.2

def triple (u v w : V) := |det u v| + |det v w| + |det w u|

def survivingTriple : Prop :=
  ∀ n : ℕ, 4 ≤ n → ∀ v : ℕ → V,
    ((List.range n).map fun i => len2 (v i)).sum = n →
    ∃ i j k : ℕ, i < j ∧ j < k ∧ k < n ∧
      triple (v i) (v j) (v k) ≤
        2*Real.sin (Real.pi/n) + Real.sin (2*Real.pi/n)

-- Supporting lemmas
theorem lagrange (u v : V) : det u v ^ 2 + dot u v ^ 2 = len2 u * len2 v := by
  unfold det dot len2
  ring
theorem stretch (u v : V) (r : ℝ) :
    det (r*u.1,r*u.2) (r*v.1,r*v.2) = r^2*det u v := by
  unfold det
  ring
theorem budget :
    len2 (1,-2) + len2 (1,2) + len2 (2,-1) + len2 (2,1) = 20 := by norm_num [len2]
theorem sample :
    triple (1,-2) (1,2) (2,-1) = 12 ∧ triple (1,-2) (1,2) (2,1) = 12 ∧
    triple (1,-2) (2,-1) (2,1) = 12 ∧ triple (1,2) (2,-1) (2,1) = 12 := by
  norm_num [triple, det]

end Frames.Survival
end
