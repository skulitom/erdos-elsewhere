import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.FieldSimp

/-! EE-500 · The longest walk to the next token. -/

noncomputable section
namespace Intersections.Far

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
def values (m : ℕ) := {x : ℝ | ∃ μ, feasible m μ ∧ value m μ = x}
def optimum (m : ℕ) := sSup (values m)
def remainder (m : ℕ) := optimum m - (4/Real.pi^2) * Real.log m
def longestWait : Prop :=
  ∃ c : ℝ, ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, 3 ≤ N ∧
    ∀ m ≥ N, |remainder m - c| < ε

-- Supporting lemmas
def a : Pile := [2,2,0,0,0]
def b : Pile := [2,0,2,0,0]
def c : Pile := [1,1,1,1,0]
def lottery : Law := [(a,3/10),(b,3/10),(c,2/5)]
theorem startingPoints :
    (List.range 5).map (waitAt a) = [0,0,3,2,1] := by decide +kernel
theorem scores : steps a = 6 ∧ steps b = 4 ∧ steps c = 1 := by decide +kernel
theorem fiveMoments : feasible 5 lottery := by
  refine ⟨?_, ?_, ?_⟩
  · have h : a ∈ piles 5 (5-1) ∧ b ∈ piles 5 (5-1) ∧ c ∈ piles 5 (5-1) := by
      decide +kernel
    intro z hz
    simp only [lottery,List.mem_cons,List.not_mem_nil,or_false] at hz
    rcases hz with rfl | rfl | rfl
    · exact ⟨h.1, by norm_num⟩
    · exact ⟨h.2.1, by norm_num⟩
    · exact ⟨h.2.2, by norm_num⟩
  · norm_num [mass,lottery]
  · intro d hd he
    have hd' : d = 1 ∨ d = 2 ∨ d = 3 ∨ d = 4 := by omega
    rcases hd' with rfl | rfl | rfl | rfl <;>
      norm_num [moment, mean, lottery, correlations, site, a, b, c, List.range_succ]

theorem lowerFive : 17/25 ∈ values 5 := by
  refine ⟨lottery, fiveMoments, ?_⟩
  norm_num [value, mean, lottery, scores.1, scores.2.1, scores.2.2]

def checkCost (v : Pile) :=
  decide (4*steps v + 7*correlations v 1 + 9*correlations v 2 ≤ 52)
set_option maxHeartbeats 10000000 in
theorem checked : (piles 5 4).all checkCost = true := by decide +kernel

theorem averageBound (μ : Law) (h : admissible 5 μ) :
    4*mean μ steps + 7*moment μ 1 + 9*moment μ 2 ≤ 52*mass μ := by
  induction μ with
  | nil => simp [mean, moment, mass]
  | cons z zs ih =>
    have hz := h z (List.mem_cons_self ..)
    have ht := ih (fun y hy => h y (List.mem_cons_of_mem z hy))
    have hv := List.all_eq_true.mp checked z.1 hz.1
    simp only [checkCost,decide_eq_true_eq] at hv
    have hr : 4*(steps z.1 : ℝ) + 7*correlations z.1 1 + 9*correlations z.1 2 ≤ 52 := by
      exact_mod_cast hv
    have hw := mul_le_mul_of_nonneg_left hr hz.2
    simp only [mass,moment,mean,List.map_cons,List.sum_cons] at ht ⊢
    linarith

theorem upperFive (x : ℝ) (hx : x ∈ values 5) : x ≤ 17/25 := by
  obtain ⟨μ,h,rfl⟩ := hx
  have hp := averageBound μ h.1
  have h1 := h.2.2 1 (by decide) (by decide)
  have h2 := h.2.2 2 (by decide) (by decide)
  rw [h.2.1] at hp
  norm_num [value] at h1 h2 ⊢
  linarith

theorem exactFive : optimum 5 = 17/25 := by
  apply le_antisymm
  · exact csSup_le ⟨_,lowerFive⟩ upperFive
  · exact le_csSup ⟨_, fun _ hx => upperFive _ hx⟩ lowerFive

-- Two scalar identities used in the block construction.
-- The Schur complement of a positive pivot stays nonnegative on a test vector.
theorem repair (A B C : ℝ) (h : 0 < A)
    (nonneg : ∀ t : ℝ, 0 ≤ C + 2*t*B + t^2*A) : 0 ≤ C - B^2/A := by
  have he : C - B^2/A = C + 2*(-B/A)*B + (-B/A)^2*A := by
    field_simp
    ring
  rw [he]
  exact nonneg _

-- Convert the repaired count covariance to ordered distinct-label pair counts.
-- Here e is 1 on the diagonal and 0 off the diagonal.
theorem pairCount (b L e : ℝ) (hb : 0 < b) :
    L^2 + L*(e-1/b) - e*L = (b*L)*(b*L-1)/b^2 := by
  field_simp
  ring

end Intersections.Far
end
