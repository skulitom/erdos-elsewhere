import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-284 · How far apart are two routines?. -/

noncomputable section
namespace Juggling.Exchange

def land (w : List ℕ) (i : ℕ) := (i + w[i]?.getD 0) % w.length
def valid (w : List ℕ) : Bool := ((List.range w.length).map (land w)).eraseDups.length == w.length

def legal (w : List ℕ) : Bool :=
  valid w && w.sum == 2*w.length && w.all (· ≤ 4)

def step (w : List ℕ) (i : ℕ) : Option (List ℕ) :=
  let j := (i+1) % w.length
  let a := w[i]?.getD 0
  let b := w[j]?.getD 0
  let v := (w.set i (b+1)).set j (a-1)
  if i < w.length && 0 < a && legal v then some v else none

def run : List ℕ → List ℕ → Option (List ℕ)
  | [], w => some w
  | i::is, w => (step w i).bind (run is)

def within (d : ℕ) (u v : List ℕ) : Prop :=
  ∃ is : List ℕ, is.length ≤ d ∧ run is u = some v

def exchangeDiameter : Prop :=
  ∀ n : ℕ, 14 ≤ n →
    let vertex := fun w : List ℕ => w.length = n ∧ legal w = true
    (∀ u v, vertex u → vertex v → within (2*n) u v) ∧
    ∃ u v, vertex u ∧ vertex v ∧ ¬ within (2*n-1) u v

-- Supporting lemmas
theorem across : step [0,4,0,4] 3 = some [3,4,0,1] := by decide +kernel
theorem eight : within 8 [0,4,0,4] [4,4,0,0] := by
  exact ⟨[3,1,0,1,2,1,0,1], by decide, by decide +kernel⟩
theorem destinations (i a b : ℕ) (h : 0 < a) :
    i+(b+1) = i+1+b ∧ i+1+(a-1) = i+a := by omega
theorem undo (a b : ℕ) (h : 0 < a) : (a-1+1,b+1-1) = (a,b) := by
  simp [Nat.sub_add_cancel h]

end Juggling.Exchange
end
