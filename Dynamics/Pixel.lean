import Mathlib.Data.Int.Basic

/-! EE-008 · The restless pixel. -/

namespace Dynamics.Pixel

abbrev Board := ℤ → ℤ → Bool

def majority (a b c d e : Bool) : Bool :=
  decide (3 ≤ a.toNat + b.toNat + c.toNat + d.toNat + e.toNat)

/-- All sites vote simultaneously, including a vote from the site itself. -/
def step (s : Board) : Board := fun x y =>
  majority (s x y) (s (x+1) y) (s (x-1) y) (s x (y+1)) (s x (y-1))

/-- Count changes of the origin over n comparisons at times 0, 2, ..., 2n. -/
def changes (s : Board) : ℕ → ℕ
  | 0 => 0
  | n+1 =>
    let u := step (step s)
    (s 0 0 != u 0 0).toNat + changes u n

/-- Can an initial coloring force a seventh change, allowing arbitrary pauses? -/
def seventhChange : Prop :=
  ∃ (s : Board) (n : ℕ), 7 ≤ changes s n

/-- What is the largest possible number of changes? -/
def maximumIs (m : ℕ) : Prop :=
  (∀ s n, changes s n ≤ m) ∧ ∃ s n, changes s n = m

-- Supporting lemmas

/-- Cost of disagreeing with five votes, the two heaviest listed first. -/
def cost (p q k : ℕ) (x a b c d e : Bool) : ℕ :=
  (if x = a then 0 else p) + (if x = b then 0 else q) +
  (if x = c then 0 else k) + (if x = d then 0 else k) + (if x = e then 0 else k)

/-- The majority costs at most the two heaviest votes. Switching away
from it costs at least the margin between three light and two heavy votes. -/
theorem vote_bound (p q k : ℕ) (hp : q ≤ p) (hq : k ≤ q) (hm : p + q ≤ 3*k)
    (x a b c d e : Bool) :
    let m := majority a b c d e
    cost p q k m a b c d e ≤ p + q ∧
      cost p q k m a b c d e + (if m = x then 0 else 3*k - (p+q)) ≤
        cost p q k x a b c d e := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases x <;>
    simp [cost, majority, Bool.toNat] <;> omega

/-- An 11 × 11 pattern encoded by one number per row, low bit at left. -/
def cell (rows : List ℕ) (x y : ℕ) : Bool :=
  (rows[y]?.getD 0).testBit x

private def wrap (z : ℤ) : ℕ := ((z + 5) % 11).toNat

/-- Center the pattern on the origin and repeat in both directions. -/
def tile (rows : List ℕ) : Board :=
  fun x y => cell rows (wrap x) (wrap y)

private def valid (a b : List ℕ) : Prop :=
  ∀ i j : Fin 11, let x := i.val
                  let y := j.val
                  majority (cell a x y)
                    (cell a ((x+1)%11) y) (cell a ((x+10)%11) y)
                    (cell a x ((y+1)%11)) (cell a x ((y+10)%11)) = cell b x y

private theorem valid_step {a b : List ℕ} (h : valid a b) : step (tile a) = tile b := by
  have lt (z : ℤ) : wrap z < 11 := by unfold wrap; omega
  have plus (z : ℤ) : wrap (z + 1) = (wrap z + 1) % 11 := by unfold wrap; omega
  have minus (z : ℤ) : wrap (z - 1) = (wrap z + 10) % 11 := by unfold wrap; omega
  funext x y
  unfold step tile
  rw [plus, minus, plus, minus]
  exact h ⟨wrap x, lt x⟩ ⟨wrap y, lt y⟩

def frame0 : List ℕ := [71, 1149, 1160, 1365, 1490, 1180, 1378, 1196, 1896, 659, 1494]
private def frame1 : List ℕ := [1095, 1151, 1109, 1162, 1493, 1370, 1188, 1384, 1712, 1346, 711]
private def frame2 : List ℕ := [1095, 1151, 1067, 1109, 1482, 1205, 1352, 1712, 1376, 641, 1351]
private def frame3 : List ℕ := [1095, 1151, 1111, 1067, 1237, 1354, 1712, 1376, 672, 1344, 1671]
private def frame4 : List ℕ := [1031, 1151, 1071, 1111, 1131, 1685, 1376, 672, 1344, 640, 1351]
private def frame5 : List ℕ := [1031, 1087, 1119, 1071, 1111, 1387, 672, 1344, 640, 1344, 1671]
private def frame6 : List ℕ := [1031, 1055, 1087, 1119, 1071, 1783, 1344, 640, 1344, 640, 1287]
private def frame7 : List ℕ := [1031, 1055, 1055, 1087, 1119, 1391, 640, 1344, 640, 1280, 1543]
private def frame8 : List ℕ := [1031, 1055, 1055, 1055, 1087, 1759, 1344, 640, 1280, 512, 1031]
private def frame9 : List ℕ := [1031, 1055, 1055, 1055, 1055, 1407, 640, 1280, 512, 1024, 1031]
private def frame10 : List ℕ := [1031, 1055, 1055, 1055, 1055, 1727, 1280, 512, 1024, 0, 1031]
private def frame11 : List ℕ := [1031, 1055, 1055, 1055, 1055, 1311, 512, 1024, 0, 0, 1031]
private def frame12 : List ℕ := [1031, 1055, 1055, 1055, 1055, 1567, 1024, 0, 0, 0, 1031]

private theorem tick0 : step (tile frame0) = tile frame1 := by
  apply valid_step
  unfold valid
  decide +kernel

private theorem tick1 : step (tile frame1) = tile frame2 := by
  apply valid_step
  unfold valid
  decide +kernel

private theorem tick2 : step (tile frame2) = tile frame3 := by
  apply valid_step
  unfold valid
  decide +kernel

private theorem tick3 : step (tile frame3) = tile frame4 := by
  apply valid_step
  unfold valid
  decide +kernel

private theorem tick4 : step (tile frame4) = tile frame5 := by
  apply valid_step
  unfold valid
  decide +kernel

private theorem tick5 : step (tile frame5) = tile frame6 := by
  apply valid_step
  unfold valid
  decide +kernel

private theorem tick6 : step (tile frame6) = tile frame7 := by
  apply valid_step
  unfold valid
  decide +kernel

private theorem tick7 : step (tile frame7) = tile frame8 := by
  apply valid_step
  unfold valid
  decide +kernel

private theorem tick8 : step (tile frame8) = tile frame9 := by
  apply valid_step
  unfold valid
  decide +kernel

private theorem tick9 : step (tile frame9) = tile frame10 := by
  apply valid_step
  unfold valid
  decide +kernel

private theorem tick10 : step (tile frame10) = tile frame11 := by
  apply valid_step
  unfold valid
  decide +kernel

private theorem tick11 : step (tile frame11) = tile frame12 := by
  apply valid_step
  unfold valid
  decide +kernel

/-- The six reversals in the note take place in the first twelve updates. -/
theorem six_changes : changes (tile frame0) 6 = 6 := by
  rw [changes, tick0, tick1]
  rw [changes, tick2, tick3]
  rw [changes, tick4, tick5]
  rw [changes, tick6, tick7]
  rw [changes, tick8, tick9]
  rw [changes, tick10, tick11]
  decide +kernel

theorem lower_bound {m : ℕ} (h : maximumIs m) : 6 ≤ m := by
  rw [← six_changes]
  exact h.1 _ _

end Dynamics.Pixel
