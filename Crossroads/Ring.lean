import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Lattice
import Mathlib.Data.Real.Sqrt

/-! EE-300 · One last hole on the ring. -/

noncomputable section
namespace Crossroads.Ring

abbrev Pile := List ℕ
abbrev Law := List (Pile × ℝ)

def site (a : Pile) (i : ℕ) := a[i%a.length]?.getD 0

def correlations (a : Pile) (d : ℕ) :=
  ((List.range a.length).map fun i => site a i * site a (i+d)).sum

-- Least action on the cycle. A comparison vector need not be a legal firing order.
def settles (a u : Pile) : Bool :=
  u.length == a.length && (List.range a.length).all fun i =>
    site a i + site u (i+a.length-1) + site u (i+1) ≤ 1+2*site u i

def cost (a : Pile) := sInf {t : ℕ | ∃ u : Pile, settles a u = true ∧ u.sum = t}
def mean (μ : Law) (f : Pile → ℕ) : ℝ := (μ.map fun z => z.2*(f z.1 : ℝ)).sum

-- Count laws lift to labelled laws by uniform rotation and label permutation.
def feasible (m : ℕ) (μ : Law) : Prop :=
  (∀ z ∈ μ, z.1.length = m ∧ z.1.sum = m-1 ∧ 0 ≤ z.2) ∧
  (μ.map Prod.snd).sum = 1 ∧
  ∀ d : ℕ, 1 ≤ d → d < m →
    (m : ℝ)*mean μ (fun a => correlations a d) = ((m : ℝ)-1)*((m : ℝ)-2)

def optimum (m : ℕ) := sSup {x : ℝ | ∃ μ, feasible m μ ∧ mean μ cost = x}

def correction (m : ℕ) :=
  ((m : ℝ)^2*Real.sqrt m/12 - optimum m)/(m : ℝ)^2

def ringCorrection : Prop :=
  ∃ c : ℝ, ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, 3 ≤ N ∧ ∀ m ≥ N, |correction m - c| < ε

-- Supporting lemmas
def piles : ℕ → ℕ → List Pile
  | 0, k => if k = 0 then [[]] else []
  | n+1, k => (List.range (k+1)).flatMap fun j => (piles n (k-j)).map (j :: ·)

def trial (a : Pile) := (List.range 4).map fun i =>
  if 2 ≤ site a i ∨ (site a i = 1 ∧ (2 ≤ site a (i+3) ∨ 2 ≤ site a (i+1))) then 1 else 0

def checkFour (a : Pile) : Bool :=
  settles a (trial a) && 2*(trial a).sum + 3*correlations a 1 + 2*correlations a 2 ≤ 10

theorem fourCount : (piles 4 3).length = 20 := by decide +kernel
set_option maxHeartbeats 4000000 in
theorem fourCheck : (piles 4 3).all checkFour = true := by decide +kernel

theorem fourBound (a : Pile) (ha : a ∈ piles 4 3) :
    2*cost a + 3*correlations a 1 + 2*correlations a 2 ≤ 10 := by
  have h := List.all_eq_true.mp fourCheck a ha
  simp only [checkFour, Bool.and_eq_true, decide_eq_true_eq] at h
  have hmin : cost a ≤ (trial a).sum := Nat.sInf_le ⟨trial a, h.1, rfl⟩
  omega

def a5 : Pile := [2,1,1,0,0]
def b5 : Pile := [2,0,2,0,0]
def u5 : Pile := [1,1,1,0,0]

theorem twoPiles : settles a5 u5 = true ∧ settles b5 u5 = true ∧ u5.sum = 3 := by
  decide +kernel
theorem moments : 4*correlations a5 1 + correlations b5 1 = 12 ∧
    4*correlations a5 2 + correlations b5 2 = 12 := by decide +kernel
theorem forced (x y z : ℕ) (h₀ : 2 ≤ 1+2*x)
    (h₁ : 1+x ≤ 1+2*y) (h₂ : 1+y ≤ 1+2*z) : 3 ≤ x+y+z := by omega
theorem forcedApart (x y z : ℕ) (h₀ : 2 ≤ 1+2*x)
    (h₁ : x+z ≤ 1+2*y) (h₂ : 2 ≤ 1+2*z) : 3 ≤ x+y+z := by omega

def kernel (m d : ℝ) := (m^2-1)/12-d*(m-d)/2
theorem away (m d : ℝ) : 2*kernel m d - kernel m (d-1) - kernel m (d+1) = -1 := by
  unfold kernel
  ring
theorem source (m : ℝ) : 2*kernel m 0 - kernel m 1 - kernel m (m-1) = m-1 := by
  unfold kernel
  ring

end Crossroads.Ring
end
