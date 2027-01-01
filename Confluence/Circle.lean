import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Data.Nat.Factorial.Basic

/-! EE-400 · One cut on the circle. -/

noncomputable section
namespace Confluence.Circle

abbrev Pile := List ℕ
abbrev Law := List (Pile × ℝ)

def site (a : Pile) (i : ℕ) := a[i%a.length]?.getD 0

def correlations (a : Pile) (d : ℕ) :=
  ((List.range a.length).map fun i => site a i * site a (i+d)).sum

def piles : ℕ → ℕ → List Pile
  | 0, k => if k = 0 then [[]] else []
  | n+1, k => (List.range (k+1)).flatMap fun j => (piles n (k-j)).map (j :: ·)


-- Use uncentered heights. Subtract the energy of the chord at the end.
def height (v : Pile) (i : ℕ) := (v.take i).sum
def push (v : Pile) (j : ℕ) : List ℕ → List ℕ
  | y::x::xs =>
    if (height v y-height v x)*(j-y) > (height v j-height v y)*(y-x)
    then j::y::x::xs else push v j (x::xs)
  | xs => j::xs
def hull (v : Pile) := (List.range (v.length+1)).foldl (fun st j => push v j st) []
-- Each run divides the length factorial.
def units (v : Pile) : List ℕ → ℕ
  | y::x::xs => (height v y-height v x)^2 * (v.length.factorial / (y-x)) +
    units v (x::xs)
  | _ => 0
def raw (v : Pile) := units v (hull v)
def turns (v : Pile) := (List.range v.length).map fun k => v.drop k ++ v.take k
-- The mean centered score multiplied by m * m!.
def scaled (v : Pile) :=
  ((turns v).map raw).sum - v.sum^2 * v.length.factorial

def mean (μ : Law) (f : Pile → ℕ) : ℝ := (μ.map fun z => z.2*(f z.1 : ℝ)).sum
def moment (μ : Law) (d : ℕ) := mean μ (fun a => correlations a d)
def admissible (m : ℕ) (μ : Law) : Prop :=
  ∀ z ∈ μ, z.1 ∈ piles m (m-1) ∧ 0 ≤ z.2
def mass (μ : Law) := (μ.map Prod.snd).sum
def feasible (m : ℕ) (μ : Law) : Prop :=
  admissible m μ ∧ mass μ = 1 ∧
  ∀ d : ℕ, 1 ≤ d → d < m →
    (m : ℝ)*moment μ d = ((m : ℝ)-1)*((m : ℝ)-2)
def value (m : ℕ) (μ : Law) := mean μ scaled / (m * m.factorial : ℕ)
def values (m : ℕ) := {x : ℝ | ∃ μ, feasible m μ ∧ value m μ = x}
def optimum (m : ℕ) := sSup (values m)
def limitConstant : Prop :=
  ∃ c : ℝ, 0 < c ∧ ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, 3 ≤ N ∧
    ∀ m ≥ N, |optimum m / (Real.log m)^3 - c| < ε

-- Supporting lemmas
def a : Pile := [3,0,0,1,0]
def b : Pile := [2,0,1,1,0]
def c : Pile := [2,0,0,1,1]
def lottery : Law := [(a,1/10),(b,3/20),(c,3/4)]
theorem cutExample : hull a = [5,4,1,0] := by decide +kernel
theorem scores : scaled a = 1284 ∧ scaled b = 404 ∧ scaled c = 764 := by decide +kernel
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

theorem lowerFive : 127/100 ∈ values 5 := by
  refine ⟨lottery, fiveMoments, ?_⟩
  norm_num [value, mean, lottery, scores.1, scores.2.1, scores.2.2, Nat.factorial]

def checkCost (v : Pile) :=
  decide (scaled v + 350*correlations v 1 + 530*correlations v 2 ≤ 2874)
set_option maxHeartbeats 10000000 in
theorem checked : (piles 5 4).all checkCost = true := by decide +kernel

theorem averageBound (μ : Law) (h : admissible 5 μ) :
    mean μ scaled + 350*moment μ 1 + 530*moment μ 2 ≤ 2874*mass μ := by
  induction μ with
  | nil => simp [mean, moment, mass]
  | cons z zs ih =>
    have hz := h z (List.mem_cons_self ..)
    have ht := ih (fun y hy => h y (List.mem_cons_of_mem z hy))
    have hv := List.all_eq_true.mp checked z.1 hz.1
    simp only [checkCost,decide_eq_true_eq] at hv
    have hr : (scaled z.1 : ℝ) + 350*correlations z.1 1 + 530*correlations z.1 2 ≤ 2874 := by
      exact_mod_cast hv
    have hw := mul_le_mul_of_nonneg_left hr hz.2
    simp only [mass,moment,mean,List.map_cons,List.sum_cons] at ht ⊢
    linarith

theorem upperFive (x : ℝ) (hx : x ∈ values 5) : x ≤ 127/100 := by
  obtain ⟨μ,h,rfl⟩ := hx
  have hp := averageBound μ h.1
  have h1 := h.2.2 1 (by decide) (by decide)
  have h2 := h.2.2 2 (by decide) (by decide)
  rw [h.2.1] at hp
  norm_num [value, Nat.factorial] at h1 h2 ⊢
  linarith

theorem exactFive : optimum 5 = 127/100 := by
  apply le_antisymm
  · exact csSup_le ⟨_,lowerFive⟩ upperFive
  · exact le_csSup ⟨_, fun _ hx => upperFive _ hx⟩ lowerFive

end Confluence.Circle
end
