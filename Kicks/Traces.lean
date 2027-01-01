import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-387 · How many words share a trace?. -/

noncomputable section
namespace Kicks.Traces

abbrev Word := List Bool
def balanced (m : ℕ) (v : Word) : Prop :=
  v.count true = m ∧ v.count false = m
-- Alternating subsequences of length j with specified first letter.
def ways (start : Bool) : Word → ℕ → ℕ
  | _, 0 => 1
  | [], _+1 => 0
  | x::xs, j+1 => ways start xs (j+1) + if x == start then ways (!start) xs j else 0
def coeff (v : Word) (j : ℕ) := ways true v j + ways false v j
def cancels (v : Word) (r : ℕ) : Prop :=
  ∀ j < r, ways true v j = ways false v j

def signature (m : ℕ) (w : Word) := (List.range (m+1)).map fun j => coeff w (2*j)
def traceBound : Prop :=
  ∀ m : ℕ, 1 ≤ m → ∀ ws : List Word, ws.Nodup →
    (∀ w ∈ ws, balanced m w) → (∀ v ∈ ws, ∀ w ∈ ws, signature m v = signature m w) →
    ws.length ≤ 2*m^2

-- Supporting lemmas
def first := [true,true,true,true,false,true,false,false,true,false,false,true,true,false,false,false]
def second := [true,true,true,true,false,false,true,false,true,true,false,false,false,true,false,false]
theorem distinct : first ≠ second := by decide +kernel
set_option maxHeartbeats 5000000 in
theorem firstTrace : signature 8 first = [2,64,276,312,96,0,0,0,0] := by decide +kernel
set_option maxHeartbeats 5000000 in
theorem secondTrace : signature 8 second = [2,64,276,312,96,0,0,0,0] := by decide +kernel
theorem same : signature 8 first = signature 8 second := firstTrace.trans secondTrace.symm

end Kicks.Traces
end
