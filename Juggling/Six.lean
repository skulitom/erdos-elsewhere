import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-281 · One orbit with small changes of height. -/

noncomputable section
namespace Juggling.Six

def land (w : List ℕ) (i : ℕ) := (i + w[i]?.getD 0) % w.length
def valid (w : List ℕ) : Bool := ((List.range w.length).map (land w)).eraseDups.length == w.length

def walk (w : List ℕ) : ℕ → ℕ → List ℕ
  | 0, _ => []
  | k+1, i => i :: walk w k (land w i)

def fits (w : List ℕ) (d : ℕ) : Bool :=
  ((w.zip (w.drop 1 ++ w.take 1)).all fun (x,y) => x ≤ y+d && y ≤ x+d)

def circuit (w : List ℕ) : Bool :=
  let n := w.length
  (w.head? == some 0) && w.eraseDups.length == n && (w.all (· < n)) && valid w &&
    (walk w (n-1) 1).eraseDups.length == n-1

def sixBeats : Prop :=
  ∀ n : ℕ, 3 ≤ n → n % 2 = 1 →
    ∃ w : List ℕ, w.length = n ∧ circuit w = true ∧ fits w 6 = true

-- Supporting lemmas
def nine : List ℕ := [0,1,5,7,2,3,8,6,4]
def longer : List ℕ := [0,1,2,3,4,8,12,9,7,5,10,13,15,16,14,11,6]
theorem landings : (List.range 9).map (land nine) = [0,2,7,1,6,8,5,4,3] := by decide +kernel
theorem orbit : walk nine 9 1 = [1,2,7,4,6,5,8,3,1] := by decide +kernel
theorem short : circuit nine = true ∧ fits nine 5 = true ∧ fits nine 4 = false := by decide +kernel
set_option maxHeartbeats 1200000 in
theorem seventeen : circuit longer = true ∧ fits longer 6 = true ∧ fits longer 5 = false := by
  decide +kernel

end Juggling.Six
end
