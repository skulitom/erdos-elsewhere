import Mathlib.Data.Real.Basic

/-! EE-027 · The price of a palindrome. -/

namespace Words.Mirror

abbrev Word := ℕ → Bool

/-- Compare t outer pairs moving inwards from positions i and j. -/
def scan (w : Word) (i j : ℕ) : ℕ → ℕ
  | 0 => 0
  | t+1 => (if w i = w j then 0 else 1) + scan w (i+1) (j-1) t

def err (w : Word) (i n : ℕ) : ℕ := scan w i (i+n-1) (n/2)

def price (w : Word) (i : ℕ) : List ℕ → ℕ
  | [] => 0
  | n::rest => 1 + err w i n + price w (i+n) rest

def cuts (n : ℕ) (part : List ℕ) : Prop :=
  part.sum = n ∧ ∀ k ∈ part, 0 < k

def rate : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n ≥ N, ∀ w : Word, ∃ p, cuts n p ∧
    (price w 0 p : ℝ) ≤ (5/22 + ε)*n

def bounded : Prop :=
  ∃ C : ℕ, ∀ n : ℕ, ∀ w : Word, ∃ p, cuts n p ∧ 22*price w 0 p ≤ 5*n + C

-- Supporting lemmas

def tile (i : ℕ) : Bool := decide (i%22 ∈ [3,6,8,9,10,14,16,17,19,20,21])

def v (i : ℕ) : ℕ := [20,16,11,6,1,18,13,8,3,20,15,10,5,0,17,12,7,2,19,14,9,4][i%22]'(by simp; omega)

def bonus (i : ℕ) : ℕ := if i%22 = 0 then 1 else 0

theorem split_scan (w : Word) (i j a b : ℕ) :
    scan w i j (a+b) = scan w i j a + scan w (i+a) (j-a) b := by
  induction a generalizing i j with
  | zero => simp [scan]
  | succ a ih =>
    rw [Nat.succ_add, scan, scan, ih, ← add_assoc]
    rw [show i+1+a = i+(a+1) by omega, show j-1-a = j-(a+1) by omega]

theorem periodic {i j u r t : ℕ} (hi : i%22 = u%22) (hj : j%22 = r%22)
    (ht : t ≤ j+1) (hr : t ≤ r+1) :
    scan tile i j t = scan tile u r t := by
  induction t generalizing i j u r with
  | zero => rfl
  | succ t ih =>
    rw [scan, scan, show tile i = tile u by simp [tile, hi],
      show tile j = tile r by simp [tile, hj]]
    congr 1
    by_cases h : t = 0
    · subst t; rfl
    exact ih (by omega) (by omega) (by omega) (by omega)

theorem phase {i j : ℕ} (hi : i%22 = j%22) (n : ℕ) :
    err tile i n = err tile j n := by
  cases n with
  | zero => rfl
  | succ n => exact periodic hi (by omega) (by omega) (by omega)

set_option maxHeartbeats 16000000 in
theorem short : ∀ (i : Fin 22) (n : Fin 44),
    5*n.val + v (i.val+n.val) + bonus i.val ≤
      22*(1+err tile i.val n.val) + v i.val := by decide +kernel

set_option maxHeartbeats 16000000 in
theorem outer : ∀ (i j : Fin 22), 10 ≤ scan tile i.val (j.val+22) 22 := by decide +kernel

theorem peel (i n : ℕ) :
    err tile i (n+44) = scan tile i (i+n+43) 22 + err tile i n := by
  unfold err
  rw [show i+(n+44)-1 = i+n+43 by omega, show (n+44)/2 = 22+n/2 by omega,
    split_scan, show i+n+43-22 = i+22+n-1 by omega]
  exact congrArg _ (phase (i:=i+22) (j:=i) (by omega) n)

theorem layer (i n : ℕ) : 10 ≤ scan tile i (i+n+43) 22 := by
  let x : Fin 22 := ⟨i%22, by omega⟩
  let y : Fin 22 := ⟨(i+n+43)%22, by omega⟩
  have h := outer x y
  rw [periodic (u:=i) (r:=i+n+43) (by dsimp [x]; omega)
    (by dsimp [y]; omega) (by omega) (by omega)] at h
  exact h

theorem v_phase {i j : ℕ} (hi : i%22 = j%22) : v i = v j := by
  simp [v, hi]

theorem piece (i n : ℕ) : 5*n + v (i+n) + bonus i ≤ 22*(1+err tile i n) + v i := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases hn : n < 44
    · have h := short ⟨i%22, by omega⟩ ⟨n, hn⟩
      dsimp only at h
      rwa [v_phase (i:=i%22+n) (j:=i+n) (by omega),
        v_phase (i:=i%22) (j:=i) (by omega),
        show bonus (i%22) = bonus i by simp [bonus],
        phase (i:=i%22) (j:=i) (by omega) n] at h
    · obtain ⟨r, rfl⟩ : ∃ r, n = r + 44 := ⟨n-44, by omega⟩
      rw [peel, v_phase (i:=i+(r+44)) (j:=i+r) (by omega)]
      have := layer i r
      specialize ih r (by omega)
      omega

theorem telescope (p : List ℕ) (i : ℕ) :
    5*p.sum + v (i+p.sum) ≤ 22*price tile i p + v i := by
  induction p generalizing i with
  | nil => simp [price]
  | cons a p ih =>
    rw [List.sum_cons, price, ← add_assoc i]
    have := piece i a
    specialize ih (i+a)
    omega

theorem lower {m : ℕ} (hm : 0 < m) {p : List ℕ} (h : cuts (22*m) p) :
    5*m+1 ≤ price tile 0 p := by
  have len := h.1
  cases p with
  | nil => simp at len; omega
  | cons n p =>
    rw [List.sum_cons] at len
    have a := piece 0 n
    have b := telescope p n
    rw [zero_add, show bonus 0 = 1 by rfl] at a
    rw [len, v_phase (i:=22*m) (j:=0) (by omega)] at b
    rw [price, zero_add]
    omega

/-- After the first two and before the last three letters, the
remaining middle has just 5m + 3 mismatches in m+1 periods. -/
theorem middle (m : ℕ) : err tile 2 (22*m+17) = 5*m+3 := by
  induction m using Nat.strong_induction_on with
  | h m ih =>
    match m with
    | 0 => decide +kernel
    | 1 => decide +kernel
    | k+2 =>
      rw [show 22*(k+2)+17 = (22*k+17)+44 by omega, peel, ih k (by omega)]
      have h : scan tile 2 (2+(22*k+17)+43) 22 = 10 := by
        rw [periodic (u:=2) (r:=40) rfl (by omega) (by omega) (by omega)]
        decide +kernel
      omega

theorem exact_price {m : ℕ} (hm : 0 < m) :
    (∃ p, cuts (22*m) p ∧ price tile 0 p = 5*m+1) ∧
      ∀ p, cuts (22*m) p → 5*m+1 ≤ price tile 0 p := by
  obtain ⟨r,rfl⟩ : ∃ r, m = r+1 := ⟨m-1, by omega⟩
  refine ⟨⟨[2,22*r+17,3], ?_, ?_⟩, fun _ h => lower hm h⟩
  · simp [cuts]; omega
  · simp only [price, zero_add, middle, phase (i:=2+(22*r+17)) (j:=19) (by omega)]
    have h : err tile 19 3 = 0 := by decide +kernel
    have g : err tile 0 2 = 0 := by decide +kernel
    omega

end Words.Mirror
