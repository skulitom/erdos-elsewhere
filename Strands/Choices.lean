import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-361 · How much choice remains after cutting?. -/

noncomputable section
namespace Strands.Choices

abbrev Strand := List ℕ
abbrev Owners := List Bool

def strand (k : ℕ) (w : Strand) : Bool :=
  w.length == 4*k && (List.range k).all fun i => w.count i == 4
def runs (x : Bool) (m : ℕ) : Owners → List ℕ
  | [] => [m]
  | y::ys => if x == y then runs y (m+1) ys else m :: runs y 1 ys
def pieces : Owners → List ℕ
  | [] => []
  | x::xs => runs x 1 xs
def fair (k : ℕ) (w : Strand) (v : Owners) : Bool :=
  w.length == v.length && (pieces v).length ≤ k+1 &&
    (List.range k).all fun i => ((w.zip v).count (i,true)) == 2
def tails : ℕ → ℕ → Bool → List Owners
  | 0, _, _ => [[]]
  | n+1, k, b =>
    ((tails n k b).map (b :: ·)) ++
    (if k = 0 then [] else (tails n (k-1) (!b)).map ((!b) :: ·))
def choices (k : ℕ) (w : Strand) :=
  (((tails (w.length-1) k false).map (false :: ·))).filter (fair k w)

def countCap : Prop :=
  ∀ k : ℕ, 4 ≤ k → ∀ w, strand k w = true → (choices k w).length ≤ 4^(k-1)

-- Supporting lemmas
theorem grouped : (choices 2 [0,0,0,0,1,1,1,1]).length = 1 := by decide +kernel
theorem four : (choices 2 [0,0,1,1,0,0,1,1]).length = 4 := by decide +kernel
def witness := [0,1,2,0,1,0,2,1,2,0,1,2]
theorem valid : strand 3 witness = true := by decide +kernel
set_option maxHeartbeats 1800000 in
theorem exception : (choices 3 witness).length = 17 := by decide +kernel

end Strands.Choices
end
