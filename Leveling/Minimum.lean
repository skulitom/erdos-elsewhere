import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.FieldSimp

/-! EE-598 · How cheap is transport without triples? -/

noncomputable section
namespace Leveling.Minimum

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
def within (v : Pile) := v.all (fun n => n ≤ 2)
def admissible (m : ℕ) (μ : Law) : Prop :=
  ∀ z ∈ μ, z.1 ∈ piles m (m-1) ∧ within z.1 = true ∧ 0 ≤ z.2
def mass (μ : Law) := (μ.map Prod.snd).sum
def feasible (m : ℕ) (μ : Law) : Prop :=
  admissible m μ ∧ mass μ = 1 ∧
  ∀ d : ℕ, 1 ≤ d → d < m →
    (m : ℝ)*moment μ d = ((m : ℝ)-1)*((m : ℝ)-2)
def value (m : ℕ) (μ : Law) := mean μ steps / (m : ℝ)^2
def values (m : ℕ) := {x : ℝ | ∃ μ, feasible m μ ∧ value m μ = x}
def optimum (m : ℕ) := sInf (values m)
def zetaThree := ∑' n : ℕ, 1 / ((n:ℝ)+1)^3

def triangularConstant : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, 3 ≤ N ∧ ∀ m ≥ N,
    |optimum m / Real.log m - Real.pi^2 / (28*zetaThree)| < ε

-- Supporting lemmas
def a : Pile := [2,2,0,0,0]
def b : Pile := [2,0,1,1,0]
def c : Pile := [1,1,1,1,0]
def lottery : Law := [(a,9/25),(b,12/25),(c,4/25)]
theorem heights : (List.range 5).map (height b) = [0,6,2,3,4] := by decide +kernel
theorem scores : steps a = 16 ∧ steps b = 8 ∧ steps c = 6 := by decide +kernel
theorem fiveMoments : feasible 5 lottery := by
  refine ⟨?_, ?_, ?_⟩
  · have h : a ∈ piles 5 (5-1) ∧ b ∈ piles 5 (5-1) ∧ c ∈ piles 5 (5-1) := by
      decide +kernel
    intro z hz
    simp only [lottery,List.mem_cons,List.not_mem_nil,or_false] at hz
    rcases hz with rfl | rfl | rfl
    · exact ⟨h.1, by decide, by norm_num⟩
    · exact ⟨h.2.1, by decide, by norm_num⟩
    · exact ⟨h.2.2, by decide, by norm_num⟩
  · norm_num [mass,lottery]
  · intro d hd he
    have hd' : d = 1 ∨ d = 2 ∨ d = 3 ∨ d = 4 := by omega
    rcases hd' with rfl | rfl | rfl | rfl <;>
      norm_num [moment, mean, lottery, correlations, site, a, b, c, List.range_succ]

theorem attained : 264/625 ∈ values 5 := by
  refine ⟨lottery, fiveMoments, ?_⟩
  norm_num [value, mean, lottery, scores.1, scores.2.1, scores.2.2]

def checkCost (v : Pile) :=
  decide (within v = true → 144 ≤ 5*steps v + 16*correlations v 1 + 22*correlations v 2)
set_option maxHeartbeats 10000000 in
theorem checked : (piles 5 4).all checkCost = true := by decide +kernel

theorem averageBound (μ : Law) (h : admissible 5 μ) :
    144*mass μ ≤ 5*mean μ steps + 16*moment μ 1 + 22*moment μ 2 := by
  induction μ with
  | nil => simp [mean, moment, mass]
  | cons z zs ih =>
    have hz := h z (List.mem_cons_self ..)
    have ht := ih (fun y hy => h y (List.mem_cons_of_mem z hy))
    have hv := List.all_eq_true.mp checked z.1 hz.1
    simp only [checkCost,decide_eq_true_eq] at hv
    have hr : 144 ≤ 5*(steps z.1 : ℝ) + 16*correlations z.1 1 + 22*correlations z.1 2 := by
      exact_mod_cast hv hz.2.1
    have hw := mul_le_mul_of_nonneg_left hr hz.2.2
    simp only [mass,moment,mean,List.map_cons,List.sum_cons] at ht ⊢
    linarith

theorem lowerFive (x : ℝ) (hx : x ∈ values 5) : 264/625 ≤ x := by
  obtain ⟨μ,h,rfl⟩ := hx
  have hp := averageBound μ h.1
  have h1 := h.2.2 1 (by decide) (by decide)
  have h2 := h.2.2 2 (by decide) (by decide)
  rw [h.2.1] at hp
  norm_num [value] at h1 h2 ⊢
  linarith

theorem exactFive : optimum 5 = 264/625 := by
  apply le_antisymm
  · exact csInf_le ⟨_, fun _ hx => lowerFive _ hx⟩ attained
  · exact le_csInf ⟨_,attained⟩ lowerFive

-- Clear the denominators in a cross term of the sorted-gap argument.
def gapWeight (m i : ℕ) := min i (m-i)

theorem endFactor (m : ℕ) (hm : 3 ≤ m) :
    m^2*(m/2-1) ≤ 2*(m*m/4)*(m-2) := by
  obtain ⟨k,hk,h⟩ : ∃ k : ℕ, 1 ≤ k ∧ (m = 2*k ∨ m = 2*k+1) :=
    ⟨m/2,by omega,by omega⟩
  rcases h with rfl | rfl
  · rw [show 2*k*(2*k)/4 = k^2 by rw [show 2*k*(2*k) = k^2*4 by ring]; simp]
    rw [show 2*k/2-1 = k-1 by omega,show 2*k-2 = 2*(k-1) by omega]
    exact le_of_eq (by ring)
  · have sq : (2*k+1)*(2*k+1)/4 = k^2+k := by
      rw [show (2*k+1)*(2*k+1) = 4*(k^2+k)+1 by ring]
      omega
    rw [sq, show (2*k+1)/2-1 = k-1 by omega,show 2*k+1-2 = 2*(k-1)+1 by omega]
    have hu : k-1+1=k := by omega
    nlinarith [show k-1 ≤ k by omega, Nat.zero_le (k^2)]

theorem gapCharge (m i j : ℕ) (hm : 3 ≤ m) (hi : 1 ≤ i) (hi' : i < m) :
    m^2*(gapWeight m j-gapWeight m i)*(gapWeight m i*gapWeight m j) ≤
      2*(m*m/4)*(m-2)*(min i j*(m-max i j)) := by
  have hg : gapWeight m j-gapWeight m i ≤ m/2-1 := by
    unfold gapWeight
    omega
  have hpair : gapWeight m i*gapWeight m j ≤ min i j*(m-max i j) := by
    unfold gapWeight
    rcases le_total i j with h | h
    · rw [min_eq_left h,max_eq_right h]
      exact Nat.mul_le_mul (min_le_left ..) (min_le_right ..)
    · rw [min_eq_right h,max_eq_left h,Nat.mul_comm (min i (m-i))]
      exact Nat.mul_le_mul (min_le_left ..) (min_le_right ..)
  exact Nat.mul_le_mul (le_trans (Nat.mul_le_mul_left _ hg) (endFactor m hm)) hpair

end Leveling.Minimum
end
