import Mathlib.Tactic.FinCases

/-! EE-009 · Five cups. All amounts are stored in units of 1 / 2^t. -/

namespace Dynamics.Cups

abbrev State := Fin 5 → ℕ

def start (i : Fin 5) : State := fun j => if j = i then 1 else 0

/-- Move to units half as large. The two selected cups share a numerator. -/
def split (x : State) (i j : Fin 5) : State :=
  fun k => if k = i ∨ k = j then x i + x j else 2 * x k

/-- The initially full cup is free to choose, so the observed cup can be fixed. -/
inductive Reach : ℕ → State → Prop where
  | initial (i : Fin 5) : Reach 0 (start i)
  | move {t : ℕ} {x : State} (hx : Reach t x) (i j : Fin 5) (h : i ≠ j) :
      Reach (t+1) (split x i j)

/-- At an even time, cup 0 holds the nearest available grid point to 1/5. -/
def hit (t : ℕ) (x : State) : Prop :=
  5 * x 0 + 1 = 2^t ∨ 5 * x 0 = 2^t + 1

def close (x : State) : Prop := ∀ i j, x i ≤ x j + 4

/-- Is a hit possible at every even time, with a fresh schedule for each? -/
def oneCup : Prop := ∀ k : ℕ, ∃ x, Reach (2*k) x ∧ hit (2*k) x

/-- Can the spread be made at most four grid units at every time? -/
def allCups : Prop := ∀ t : ℕ, ∃ x, Reach t x ∧ close x

-- Supporting lemmas

/-- The total amount is one, expressed in the units at time t. -/
theorem conserved {t : ℕ} {x : State} (h : Reach t x) :
    x 0 + x 1 + x 2 + x 3 + x 4 = 2^t := by
  induction h with
  | initial i => fin_cases i <;> decide
  | move hx i j hij ih =>
    rw [Nat.pow_succ, ← ih]
    fin_cases i <;> fin_cases j <;> first | exact (hij rfl).elim | (simp +decide [split]; omega)

/-- Odd numerators can only come from mixing one odd with one even. -/
theorem odd_step {x : State} {i j k : Fin 5} (h : split x i j k % 2 = 1) :
    (k = i ∨ k = j) ∧ x i % 2 ≠ x j % 2 := by
  unfold split at h
  split at h
  · exact ⟨by assumption, by omega⟩
  · omega

/-- The obstruction used when an old cup survives two consecutive moves. -/
theorem two_step_obstruction (p a b c q n : ℕ) (hs : 2*p+a+b+c = n)
    (hm : q = p+a+2*b) (he : 4*q+4*p = 4*n) : b = c := by
  omega

/-- Four splits equalize cups 1 to 4, leaving cup 0 alone. -/
theorem balance_four {t : ℕ} {x : State} (hx : Reach t x) :
    ∃ y, Reach (t+4) y ∧ y 0 = 16 * x 0 ∧
      ∀ i, i ≠ 0 → y i = 4 * (x 1 + x 2 + x 3 + x 4) := by
  have h₁ := Reach.move hx 1 2 (by decide)
  have h₂ := Reach.move h₁ 3 4 (by decide)
  have h₃ := Reach.move h₂ 1 3 (by decide)
  have h₄ := Reach.move h₃ 2 4 (by decide)
  refine ⟨_, h₄, ?_, ?_⟩
  · simp +decide [split]
    omega
  · intro i hi
    fin_cases i <;> first | exact (hi rfl).elim | (simp +decide [split]; omega)

/-- A hit controls the spread both four and five moves later. -/
theorem hit_to_close {t : ℕ} {x : State} (hx : Reach t x) (hh : hit t x) :
    (∃ y, Reach (t+4) y ∧ close y) ∧ (∃ z, Reach (t+5) z ∧ close z) := by
  obtain ⟨y, hy, h₀, hrest⟩ := balance_four hx
  have hs := conserved hx
  unfold hit at hh
  constructor
  · refine ⟨y, hy, ?_⟩
    intro i j
    have values (a : Fin 5) : y a = y 0 ∨ y a = y 1 := by
      by_cases ha : a = 0
      · exact Or.inl (congrArg y ha)
      · exact Or.inr ((hrest a ha).trans (hrest 1 (by decide)).symm)
    have := hrest 1 (by decide)
    have hi := values i
    have hj := values j
    omega
  · refine ⟨_, Reach.move hy 0 1 (by decide), ?_⟩
    intro i j
    have h₁ := hrest 1 (by decide)
    unfold split
    split_ifs with hi hj hj
    · omega
    · have := hrest j (fun e => hj (Or.inl e))
      omega
    · have := hrest i (fun e => hi (Or.inl e))
      omega
    · have hᵢ := hrest i (fun e => hi (Or.inl e))
      have hⱼ := hrest j (fun e => hj (Or.inl e))
      omega

theorem one_implies_all (h : oneCup) : allCups := by
  intro t
  have h₀ := Reach.initial 0
  have h₁ := Reach.move h₀ 0 1 (by decide)
  have h₂ := Reach.move h₁ 0 2 (by decide)
  have h₃ := Reach.move h₂ 1 3 (by decide)
  by_cases ht : t < 4
  · have cases : t = 0 ∨ t = 1 ∨ t = 2 ∨ t = 3 := by omega
    rcases cases with rfl | rfl | rfl | rfl
    · exact ⟨_, h₀, by unfold close; decide⟩
    · exact ⟨_, h₁, by unfold close; decide⟩
    · exact ⟨_, h₂, by unfold close; decide⟩
    · exact ⟨_, h₃, by unfold close; decide⟩
  let k := (t - 4) / 2
  obtain ⟨x, hx, hh⟩ := h k
  have both := hit_to_close hx hh
  have cases : t = 2*k + 4 ∨ t = 2*k + 5 := by unfold k; omega
  rcases cases with he | he
  · rw [he]
    exact both.1
  · rw [he]
    exact both.2

end Dynamics.Cups
