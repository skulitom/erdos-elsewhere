import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-200 · The last empty space. -/

noncomputable section
namespace Homecoming.Vacancy

abbrev Choices := List ℕ
abbrev Law := List (ℝ × Choices)

def drive (m : ℕ) : Choices → Choices → ℕ
  | _, [] => 0
  | taken, x :: rest =>
    let d := ((List.range m).find? fun j => !taken.contains ((x+j)%m)).getD m
    d + drive m (((x+d)%m)::taken) rest

def mean (μ : Law) (f : Choices → ℝ) := (μ.map fun p => p.1*f p.2).sum

def legal (m : ℕ) (μ : Law) : Prop :=
  (∀ p ∈ μ, 0 ≤ p.1 ∧ p.2.length = m-1 ∧ ∀ x ∈ p.2, x < m) ∧
  mean μ (fun _ => 1) = 1 ∧
  (∀ i < m-1, ∀ a < m,
    (m : ℝ)*mean μ (fun w => if w[i]? = some a then 1 else 0) = 1) ∧
  ∀ i j : ℕ, i < j → j < m-1 → ∀ a < m, ∀ b < m,
    (m : ℝ)^2 * mean μ (fun w =>
      if w[i]? = some a ∧ w[j]? = some b then 1 else 0) = 1

def traffic : Prop :=
  ∃ C : ℝ, 0 < C ∧ ∀ m : ℕ, 2 ≤ m → ∀ μ, legal m μ →
    (mean μ (fun w => (drive m [] w : ℝ)))^2 ≤ C*(m : ℝ)^3

-- Supporting lemmas
def pairs (m j : ℕ) (w : Choices) :=
  (w.flatMap fun x => w.filter fun y => (x+j)%m == y).length -
    if j = 0 then w.length else 0

def data (w : Choices) := (drive 5 [] w, pairs 5 0 w, pairs 5 1 w)

theorem table : data [0,0,1,2] = (3,2,3) ∧ data [0,0,2,2] = (2,4,0) := by
  decide +kernel

set_option maxHeartbeats 4500000 in
theorem five : ∀ a b c d : Fin 5,
    let w := [a.val,b.val,c.val,d.val]
    drive 5 [] w + 2 ≤ pairs 5 0 w + pairs 5 1 w := by decide +kernel

/-! A small attaining distribution. -/

/-- The law assigning mass 1/50 to each row, counting repetitions. -/
def uniform50 (xs : List Choices) : Law := xs.map fun w => ((1/50 : ℝ), w)

theorem sampleMean (xs : List Choices) (f : Choices → ℕ) :
    mean (uniform50 xs) (fun w => (f w : ℝ)) = ((xs.map f).sum : ℝ)/50 := by
  induction xs with
  | nil => simp [mean,uniform50]
  | cons w xs ih =>
    simp only [mean, uniform50, List.map_cons, List.sum_cons, Nat.cast_add] at ih ⊢
    rw [ih]
    ring

/-- Ten labeled rows and their five rotations. -/
def starts : List Choices :=
  let patterns : List Choices := [[0,0,1,2],[0,0,2,1],[0,1,0,2],[0,1,4,4],[0,2,0,1],
                                 [0,2,2,0],[0,3,3,0],[0,3,4,3],[0,4,1,4],[0,4,3,3]]
  (List.range 5).flatMap fun r => patterns.map fun w => w.map fun x => (x+r)%5

def single (i a : ℕ) (w : Choices) : ℕ := if w[i]? = some a then 1 else 0

def joint (i j a b : ℕ) (w : Choices) : ℕ :=
  if w[i]? = some a ∧ w[j]? = some b then 1 else 0

theorem marginals : ∀ i : Fin 4, ∀ a : Fin 5,
    (starts.map (single i a)).sum = 10 := by decide +kernel

set_option maxHeartbeats 3000000 in
theorem joints : ∀ i j : Fin 4, i < j → ∀ a b : Fin 5,
    (starts.map (joint i j a b)).sum = 2 := by decide +kernel

theorem allowed : legal 5 (uniform50 starts) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro p hp
    obtain ⟨w,hw,rfl⟩ := List.mem_map.mp hp
    have good : ∀ w ∈ starts, w.length = 4 ∧ ∀ x ∈ w, x < 5 := by decide +kernel
    exact ⟨by norm_num, good w hw⟩
  · have h := sampleMean starts (fun _ => 1)
    have count : (starts.map fun _ => (1:ℕ)).sum = 50 := by decide +kernel
    rw [count] at h
    norm_num at h
    exact h
  · intro i hi a ha
    have h := sampleMean starts (single i a)
    rw [marginals ⟨i,hi⟩ ⟨a,ha⟩] at h
    norm_num [single] at h ⊢
    linarith
  · intro i j hij hj a ha b hb
    have h := sampleMean starts (joint i j a b)
    rw [joints ⟨i,lt_trans hij hj⟩ ⟨j,hj⟩ hij ⟨a,ha⟩ ⟨b,hb⟩] at h
    norm_num [joint] at h ⊢
    linarith

theorem attains : mean (uniform50 starts) (fun w => (drive 5 [] w : ℝ)) = 14/5 := by
  rw [sampleMean]
  have h : (starts.map (drive 5 [])).sum = 140 := by decide +kernel
  rw [h]
  norm_num

/-! The matching bound for any legal law, with no symmetry assumptions. -/

def expected (μ : Law) (f : Choices → ℕ) := mean μ fun w => (f w : ℝ)

theorem additive (μ : Law) (f g : Choices → ℕ) :
    expected μ (fun w => f w + g w) = expected μ f + expected μ g := by
  induction μ with
  | nil => simp [expected,mean]
  | cons p μ ih =>
    simp only [expected, mean, List.map_cons, List.sum_cons, Nat.cast_add] at ih ⊢
    rw [ih]
    ring

/-- Each unordered pair of drivers earns two for a tie, one for adjacency. -/
def edge (i j a : ℕ) (w : Choices) :=
  let b := (a+1)%5
  joint i j a a w + joint i j a a w + joint i j a b w + joint i j b a w

def reward (i j : ℕ) (w : Choices) :=
  edge i j 0 w + edge i j 1 w + edge i j 2 w + edge i j 3 w + edge i j 4 w

def score (w : Choices) :=
  reward 0 1 w + reward 0 2 w + reward 0 3 w + reward 1 2 w + reward 1 3 w + reward 2 3 w

theorem rewardMean {μ : Law} (h : legal 5 μ) (i j : ℕ) (hij : i < j) (hj : j < 4) :
    expected μ (reward i j) = 4/5 := by
  have one (a b : ℕ) (ha : a < 5) (hb : b < 5) : expected μ (joint i j a b) = 1/25 := by
    have t := h.2.2.2 i j hij hj a ha b hb
    norm_num [expected,joint] at t ⊢
    linarith
  have four (a : ℕ) (ha : a < 5) : expected μ (edge i j a) = 4/25 := by
    have hb : (a+1)%5 < 5 := Nat.mod_lt _ (by decide)
    unfold edge
    simp only [additive, one a a ha ha, one a _ ha hb, one _ a hb ha]
    norm_num
  unfold reward
  simp only [additive, four 0 (by decide), four 1 (by decide), four 2 (by decide),
    four 3 (by decide), four 4 (by decide)]
  norm_num

theorem scoreMean {μ : Law} (h : legal 5 μ) : expected μ score = 24/5 := by
  unfold score
  simp only [additive, rewardMean h 0 1 (by decide) (by decide),
    rewardMean h 0 2 (by decide) (by decide), rewardMean h 0 3 (by decide) (by decide),
    rewardMean h 1 2 (by decide) (by decide), rewardMean h 1 3 (by decide) (by decide),
    rewardMean h 2 3 (by decide) (by decide)]
  norm_num

set_option maxHeartbeats 8500000 in
theorem countScore : ∀ a b c d : Fin 5,
    let w := [a.val,b.val,c.val,d.val]
    pairs 5 0 w + pairs 5 1 w = score w := by decide +kernel

theorem comparison (w : Choices) (len : w.length = 4) (sites : ∀ x ∈ w, x < 5) :
    drive 5 [] w + 2 ≤ score w := by
  match w with
  | a :: b :: c :: d :: [] =>
    simp at sites
    let i : Fin 5 := ⟨a,sites.1⟩
    let j : Fin 5 := ⟨b,sites.2.1⟩
    let k : Fin 5 := ⟨c,sites.2.2.1⟩
    let l : Fin 5 := ⟨d,sites.2.2.2⟩
    exact (five i j k l).trans_eq (countScore i j k l)
  | [] | [_] | [_,_] | [_,_,_] | _::_::_::_::_::_ => simp at len

theorem maximumFive {μ : Law} (h : legal 5 μ) :
    mean μ (fun w => (drive 5 [] w : ℝ)) ≤ 14/5 := by
  have combine (ν : Law) (ok : ∀ p ∈ ν, 0 ≤ p.1 ∧ p.2.length = 4 ∧ ∀ x ∈ p.2, x < 5) :
      mean ν (fun w => (drive 5 [] w : ℝ)) + 2*mean ν (fun _ => 1) ≤ expected ν score := by
    induction ν with
    | nil => simp [mean,expected]
    | cons p ν ih =>
      have g := ok p (by simp)
      have t : (drive 5 [] p.2 : ℝ) + 2 ≤ score p.2 := by
        exact_mod_cast comparison p.2 g.2.1 g.2.2
      have step := mul_le_mul_of_nonneg_left t g.1
      have rest := ih fun q hq => ok q (List.mem_cons_of_mem _ hq)
      simp only [expected, mean, List.map_cons, List.sum_cons] at rest ⊢
      linarith
  have bound := combine μ h.1
  rw [h.2.1,scoreMean h] at bound
  linarith

/-- Sharp optimum for four drivers at five sites. -/
theorem exactFive :
    (∃ μ, legal 5 μ ∧ mean μ (fun w => (drive 5 [] w : ℝ)) = 14/5) ∧
    (∀ μ, legal 5 μ → mean μ (fun w => (drive 5 [] w : ℝ)) ≤ 14/5) :=
  ⟨⟨uniform50 starts,allowed,attains⟩, fun _ h => maximumFive h⟩

end Homecoming.Vacancy
end
