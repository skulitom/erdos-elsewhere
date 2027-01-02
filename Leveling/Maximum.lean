import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Data.Real.Sqrt
import Mathlib.Tactic.FieldSimp

/-! EE-600 · One last lap to level the circle. -/

noncomputable section
namespace Leveling.Maximum

abbrev Pile := List ℕ
abbrev Law := List (Pile × ℝ)

def site (a : Pile) (i : ℕ) := a[i%a.length]?.getD 0

def correlations (a : Pile) (d : ℕ) :=
  ((List.range a.length).map fun i => site a i * site a (i+d)).sum

def piles : ℕ → ℕ → List Pile
  | 0, k => if k = 0 then [[]] else []
  | n+1, k => (List.range (k+1)).flatMap fun j => (piles n (k-j)).map (j :: ·)

-- Height on the edge entering i, in units of 1/m.
def height (v : Pile) (i : ℕ) : ℤ :=
  (v.length:ℤ) * (v.take i).sum - (i:ℤ) * ((v.length:ℤ)-1)
def costAt (v : Pile) (k : ℕ) :=
  ((List.range v.length).map fun i => (height v i - height v k).natAbs).sum
def steps (v : Pile) :=
  (List.range v.length).foldl (fun z i => min z (costAt v i)) (costAt v 0)

def mean (μ : Law) (f : Pile → ℕ) : ℝ := (μ.map fun z => z.2*(f z.1 : ℝ)).sum
def moment (μ : Law) (d : ℕ) := mean μ (fun a => correlations a d)
def admissible (m : ℕ) (μ : Law) : Prop :=
  ∀ z ∈ μ, z.1 ∈ piles m (m-1) ∧ 0 ≤ z.2
def mass (μ : Law) := (μ.map Prod.snd).sum
def feasible (m : ℕ) (μ : Law) : Prop :=
  admissible m μ ∧ mass μ = 1 ∧
  ∀ d : ℕ, 1 ≤ d → d < m →
    (m : ℝ)*moment μ d = ((m : ℝ)-1)*((m : ℝ)-2)
def value (m : ℕ) (μ : Law) := mean μ steps / (m : ℝ)^2
def values (m : ℕ) := {x : ℝ | ∃ μ, feasible m μ ∧ value m μ = x}
def optimum (m : ℕ) := sSup (values m)
def deficit (m : ℕ) := Real.sqrt ((m:ℝ) / 12) - optimum m
def limitingLoss : Prop :=
  ∃ c : ℝ, 0 < c ∧ ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, 3 ≤ N ∧
    ∀ m ≥ N, |deficit m - c| < ε

-- Supporting lemmas
def a : Pile := [2,1,0,0,1]
def b : Pile := [2,0,2,0,0]
def c : Pile := [1,1,1,1,0]
def lottery : Law := [(a,12/25),(b,9/25),(c,4/25)]
theorem entering : (List.range 5).map (height a) = [0,6,7,3,-1] := by decide +kernel
theorem cuts : (List.range 5).map (costAt a) = [17,17,20,14,20] := by decide +kernel
theorem scores : steps a = 14 ∧ steps b = 12 ∧ steps c = 6 := by decide +kernel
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

theorem lowerFive : 12/25 ∈ values 5 := by
  refine ⟨lottery, fiveMoments, ?_⟩
  norm_num [value, mean, lottery, scores.1, scores.2.1, scores.2.2]

def checkCost (v : Pile) :=
  decide (steps v + 4*correlations v 1 + 6*correlations v 2 ≤ 36)
set_option maxHeartbeats 10000000 in
theorem checked : (piles 5 4).all checkCost = true := by decide +kernel

theorem averageBound (μ : Law) (h : admissible 5 μ) :
    mean μ steps + 4*moment μ 1 + 6*moment μ 2 ≤ 36*mass μ := by
  induction μ with
  | nil => simp [mean, moment, mass]
  | cons z zs ih =>
    have hz := h z (List.mem_cons_self ..)
    have ht := ih (fun y hy => h y (List.mem_cons_of_mem z hy))
    have hv := List.all_eq_true.mp checked z.1 hz.1
    simp only [checkCost,decide_eq_true_eq] at hv
    have hr : (steps z.1 : ℝ) + 4*correlations z.1 1 + 6*correlations z.1 2 ≤ 36 := by
      exact_mod_cast hv
    have hw := mul_le_mul_of_nonneg_left hr hz.2
    simp only [mass,moment,mean,List.map_cons,List.sum_cons] at ht ⊢
    linarith

theorem upperFive (x : ℝ) (hx : x ∈ values 5) : x ≤ 12/25 := by
  obtain ⟨μ,h,rfl⟩ := hx
  have hp := averageBound μ h.1
  have h1 := h.2.2 1 (by decide) (by decide)
  have h2 := h.2.2 2 (by decide) (by decide)
  rw [h.2.1] at hp
  norm_num [value] at h1 h2 ⊢
  linarith

theorem exactFive : optimum 5 = 12/25 := by
  apply le_antisymm
  · exact csSup_le ⟨_,lowerFive⟩ upperFive
  · exact le_csSup ⟨_, fun _ hx => upperFive _ hx⟩ lowerFive

theorem rootScale (m : ℝ) (hm : 0 < m) :
    m/12 - (m-1)*(m^2-1)/(12*m^2) = (m^2+m-1)/(12*m^2) := by
  field_simp
  ring

theorem lagIdentity (m d : ℝ) (hm : 0 < m) :
    (m-1)*(d/m)*(1-d/m) = (m-1)*d*(m-d)/m^2 := by
  have h : 1-d/m = (m-d)/m := by rw [sub_div,div_self hm.ne']
  rw [h]
  ring

theorem wavePower (d K V : ℝ) (hd : 0 < d) (hk : 1 < K) :
    3/(4*d^2*(1-1/K^2)) * (4*d^2*(V*(1-1/K^2)/3)) = V := by
  have k2 : 1 < K^2 := by nlinarith
  have h : 1-1/K^2 ≠ 0 := by
    have hlt : 1 / K^2 < 1 := (div_lt_iff₀ (by linarith : 0 < K^2)).2 (by linarith)
    linarith
  generalize hz : 1-1/K^2 = z at *
  field_simp
  ring

end Leveling.Maximum
end
