import Mathlib.Data.Nat.Basic
import Mathlib.Tactic.ByContra

/-! EE-024 · One broken tile. -/

namespace Words.Hop

/-- Only the indicated finite prefixes of the sequences matter.
Number positions from zero. -/
abbrev Row := ℕ → Bool

def steps (k : ℕ) (p : ℕ → ℕ) : Prop :=
  ∀ i, i+1 < k → p i + 2 ≤ p (i+1) ∧ p (i+1) ≤ p i + 3

def robust (n k : ℕ) (w : Row) : Prop :=
  ∀ z < n, ∀ x : Row, ∃ p : ℕ → ℕ, steps k p ∧
    ∀ i < k, p i < n ∧ p i ≠ z ∧ w (p i) = x i

def sharp : Prop :=
  ∀ (k n : ℕ), 0 < k → 0 < n → ∀ w : Row, robust n k w → 4*k ≤ n

def alternating (i : ℕ) : Bool := decide (i % 2 = 1)

/-- Are the only length 4k solutions, up to complement, the alternating
row and the row obtained by complementing its second half? -/
def onlyTwo : Prop :=
  ∀ k ≥ 3, ∀ w : Row, robust (4*k) k w →
    ∃ a b : Bool, ∀ i < 4*k, w i = (if i < 2*k then a else b) ^^ alternating i

-- Supporting lemmas

def path (x : Row) : ℕ → ℕ
  | 0 => if x 0 then 1 else 0
  | i+1 => path x i + if x (i+1) = x i then 2 else 3

theorem jump (x : Row) (i : ℕ) :
    path x i + 2 ≤ path x (i+1) ∧ path x (i+1) ≤ path x i + 3 := by
  rw [path]
  split <;> omega

theorem span (x : Row) {i j : ℕ} (h : i ≤ j) :
    path x i + 2*(j-i) ≤ path x j ∧ path x j ≤ path x i + 3*(j-i) := by
  induction j, h using Nat.le_induction with
  | base => simp
  | succ j _ ih =>
    have := jump x j
    omega

theorem latest (x : Row) (j : ℕ) : path x j ≤ 1+3*j := by
  have h := span x (Nat.zero_le j)
  rw [path] at h
  split at h <;> omega

theorem parity (x : Row) (i : ℕ) : alternating (path x i) = x i := by
  unfold alternating
  induction i with
  | zero => rw [path]; cases x 0 <;> decide
  | succ i ih =>
    rw [path]
    cases h : x i <;> cases g : x (i+1) <;> simp [h,g] at * <;> omega

theorem shift (x : Row) (i d : ℕ) : alternating (path x i + 2*d) = x i := by
  rw [← parity x i]
  unfold alternating
  have h : (path x i + 2*d) % 2 = path x i % 2 := by omega
  rw [h]

/-- If a broken tile z hits every admissible even translate, the index
of the hit must decrease by at least one at every shift. -/
theorem blocked {k : ℕ} (x : Row) (z : ℕ)
    (bad : ∀ d, (∀ i < k, path x i + 2*d < 4*k) →
      ∃ t < k, path x t + 2*d = z)
    {t₀ : ℕ} (ht : t₀ < k) (hz : path x t₀ = z) (d : ℕ) (hd : d ≤ k) :
    ∃ t, t+d ≤ t₀ ∧ path x t + 2*d = z := by
  induction d with
  | zero => exact ⟨t₀, by omega, by simpa using hz⟩
  | succ d ih =>
    obtain ⟨t, ht', he⟩ := ih (by omega)
    have fits (i : ℕ) (hi : i < k) : path x i + 2*(d+1) < 4*k := by
      have h := latest x t
      rcases le_total i t₀ with l|l
      · have := span x l
        omega
      · have := span x l
        omega
    obtain ⟨u, _, hu⟩ := bad (d+1) fits
    have hut : u < t := by
      by_contra! h
      have := span x h
      omega
    exact ⟨u, by omega, hu⟩

theorem four (k : ℕ) : robust (4*k) k alternating := by
  intro z _ x
  have good : ∃ d, ∀ i < k, path x i + 2*d < 4*k ∧ path x i + 2*d ≠ z := by
    by_contra! h
    have bad (d : ℕ) (fits : ∀ i < k, path x i + 2*d < 4*k) :
        ∃ i < k, path x i + 2*d = z := by
      obtain ⟨i, hi, he⟩ := h d
      exact ⟨i, hi, he (fits i hi)⟩
    obtain ⟨t, ht, he⟩ := bad 0 (fun i hi => by have := latest x i; omega)
    obtain ⟨u, hu, _⟩ := blocked x z bad ht (by simpa using he) k le_rfl
    omega
  obtain ⟨d, hd⟩ := good
  refine ⟨fun i => path x i + 2*d, ?_, ?_⟩
  · intro i _
    have := jump x i
    dsimp
    omega
  · exact fun i hi => ⟨(hd i hi).1,(hd i hi).2,shift x i d⟩

theorem adversary {p : ℕ → ℕ} {k : ℕ} (w : Row) (hp : steps k p)
    (miss : ∀ i < k, w (p i) ≠ w (3*i)) {j : ℕ} (hj : j < k) :
    3*j < p j := by
  induction j with
  | zero =>
    have h : p 0 ≠ 3*0 := fun e => miss 0 hj (congrArg w e)
    omega
  | succ j ih =>
    have h : p (j+1) ≠ 3*(j+1) := fun e => miss (j+1) hj (congrArg w e)
    have := hp j hj
    specialize ih (by omega)
    omega

theorem three {k n : ℕ} (hk : 0 < k) (hn : 0 < n) (w : Row) (h : robust n k w) :
    3*k ≤ n := by
  obtain ⟨p,hp,hx⟩ := h (n-1) (by omega) (fun i => !(w (3*i)))
  have hm (i : ℕ) (hi : i < k) : w (p i) ≠ w (3*i) := by
    rw [(hx i hi).2.2]
    cases w (3*i) <;> decide
  have hl := adversary w hp hm (show k-1 < k by omega)
  have := hx (k-1) (by omega)
  omega

end Words.Hop
