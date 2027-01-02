import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Data.Real.Sqrt
import Mathlib.Tactic.FieldSimp

/-! EE-599 · What does a limit on the slope cost? -/

noncomputable section
namespace Leveling.Capped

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
def optimum (m : ℕ) := sSup (values m)
def deficit (m : ℕ) := Real.sqrt ((m:ℝ)/12) - optimum m
def lossFromSlopes : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, 3 ≤ N ∧
    ∀ m ≥ N, 1/6 - ε ≤ deficit m

-- Supporting lemmas
def a : Pile := [2,2,1,0,0,0]
def b : Pile := [2,1,1,0,0,1]
def c : Pile := [2,1,0,2,0,0]
def e : Pile := [2,1,0,0,2,0]
def lottery : Law := [(a,1/12),(b,1/3),(c,1/12),(e,1/2)]
theorem scores :
    steps a = 27 ∧ steps b = 21 ∧ steps c = 17 ∧ steps e = 19 := by decide +kernel
theorem sixMoments : feasible 6 lottery := by
  refine ⟨?_, ?_, ?_⟩
  · have h : a ∈ piles 6 (6-1) ∧ b ∈ piles 6 (6-1) ∧ c ∈ piles 6 (6-1) ∧ e ∈ piles 6 (6-1) := by
      decide +kernel
    intro z hz
    simp only [lottery,List.mem_cons,List.not_mem_nil,or_false] at hz
    rcases hz with rfl | rfl | rfl | rfl
    · exact ⟨h.1, by decide, by norm_num⟩
    · exact ⟨h.2.1, by decide, by norm_num⟩
    · exact ⟨h.2.2.1, by decide, by norm_num⟩
    · exact ⟨h.2.2.2, by decide, by norm_num⟩
  · norm_num [mass,lottery]
  · intro d hd he
    have hd' : d = 1 ∨ d = 2 ∨ d = 3 ∨ d = 4 ∨ d = 5 := by omega
    rcases hd' with rfl | rfl | rfl | rfl | rfl <;>
      norm_num [moment, mean, lottery, correlations, site, a, b, c, e, List.range_succ]

theorem lowerSix : 121/216 ∈ values 6 := by
  refine ⟨lottery, sixMoments, ?_⟩
  norm_num [value, mean, lottery, scores.1, scores.2.1, scores.2.2.1, scores.2.2.2]

def checkCost (v : Pile) :=
  decide (within v = true → 4*steps v + 8*correlations v 1 + 14*correlations v 2 + 9*correlations v 3 ≤ 184)
set_option maxHeartbeats 20000000 in
theorem checked : (piles 6 5).all checkCost = true := by decide +kernel

theorem averageBound (μ : Law) (h : admissible 6 μ) :
    4*mean μ steps + 8*moment μ 1 + 14*moment μ 2 + 9*moment μ 3 ≤ 184*mass μ := by
  induction μ with
  | nil => simp [mean, moment, mass]
  | cons z zs ih =>
    have hz := h z (List.mem_cons_self ..)
    have ht := ih (fun y hy => h y (List.mem_cons_of_mem z hy))
    have hv := List.all_eq_true.mp checked z.1 hz.1
    simp only [checkCost,decide_eq_true_eq] at hv
    have hr : 4*(steps z.1 : ℝ) + 8*correlations z.1 1 + 14*correlations z.1 2 + 9*correlations z.1 3 ≤ 184 := by
      exact_mod_cast hv hz.2.1
    have hw := mul_le_mul_of_nonneg_left hr hz.2.2
    simp only [mass,moment,mean,List.map_cons,List.sum_cons] at ht ⊢
    linarith

theorem upperSix (x : ℝ) (hx : x ∈ values 6) : x ≤ 121/216 := by
  obtain ⟨μ,h,rfl⟩ := hx
  have hp := averageBound μ h.1
  have h1 := h.2.2 1 (by decide) (by decide)
  have h2 := h.2.2 2 (by decide) (by decide)
  have h3 := h.2.2 3 (by decide) (by decide)
  rw [h.2.1] at hp
  norm_num [value] at h1 h2 h3 ⊢
  linarith

theorem exactSix : optimum 6 = 121/216 := by
  apply le_antisymm
  · exact csSup_le ⟨_,lowerSix⟩ upperSix
  · exact le_csSup ⟨_, fun _ hx => upperSix _ hx⟩ lowerSix

-- A scalar estimate for two heights one short step apart.
def residual (A u : ℝ) := (u-A)^2 - 2*(max (A/2-u) 0)^2

theorem ordered (A u v d : ℝ) (hu : 0 ≤ u) (hv : u ≤ v) (hd : d ≤ A)
    (alt : d = v-u ∨ d = v+u) :
    d^2 ≤ 2*(residual A u + residual A v) := by
  unfold residual
  by_cases h : u ≤ A/2
  · rw [max_eq_left (by linarith : 0 ≤ A/2-u)]
    by_cases j : v ≤ A/2
    · rw [max_eq_left (by linarith : 0 ≤ A/2-v)]
      have hn : 0 ≤ d := by rcases alt with rfl | rfl <;> linarith
      nlinarith [mul_nonneg (show 0 ≤ A-2*u by linarith) (show 0 ≤ A+2*u by linarith),
        mul_nonneg (show 0 ≤ A-2*v by linarith) (show 0 ≤ A+2*v by linarith)]
    · rw [max_eq_right (by linarith : A/2-v ≤ 0)]
      rcases alt with rfl | rfl
      · nlinarith [mul_nonneg (show 0 ≤ A+u-v by linarith)
          (show 0 ≤ 3*A-3*u-v by linarith)]
      · nlinarith [mul_nonneg (show 0 ≤ A-u-v by linarith)
          (show 0 ≤ 3*A+3*u-v by linarith)]
  · rw [max_eq_right (by linarith : A/2-u ≤ 0), max_eq_right (by linarith : A/2-v ≤ 0)]
    rcases alt with rfl | rfl
    · nlinarith [sq_nonneg (u+v-2*A)]
    · linarith

theorem slopeBound (A x y : ℝ) (hd : |x-y| ≤ A) :
    (x-y)^2 ≤ 2*(residual A |x| + residual A |y|) := by
  have choices : |x-y| = |y|-|x| ∨ |x-y| = |x|-|y| ∨ |x-y| = |x|+|y| := by
    simp only [abs_eq_max_neg, max_def]
    split_ifs <;> first | left; linarith | right; left; linarith | right; right; linarith
  rw [← sq_abs]
  rcases le_total |x| |y| with h | h
  · apply ordered _ _ _ _ (abs_nonneg _) h hd
    rcases choices with a | a | a <;> first | left; linarith [abs_nonneg (x-y)] | right; linarith
  · rw [add_comm (residual A |x|)]
    apply ordered _ _ _ _ (abs_nonneg _) h hd
    rcases choices with a | a | a <;> first | left; linarith [abs_nonneg (x-y)] | right; linarith

end Leveling.Capped
end
