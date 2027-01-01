import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-375 · One shortest word on odd dials. -/

noncomputable section
namespace Resetting.Parity

-- false is A, true is B. The map b describes the special letter.
abbrev Word := List Bool
def run (n : ℕ) (b : ℕ → ℕ) : Word → ℕ → ℕ
  | [], i => i
  | x::xs, i => run n b xs (if x then b i else (i+1)%n)
def resets (n : ℕ) (b : ℕ → ℕ) (w : Word) : Bool :=
  (List.range n).all fun i => run n b w i == run n b w 0
def shortest (n : ℕ) (b : ℕ → ℕ) (k : ℕ) : Prop :=
  (∃ w : Word, w.length = k ∧ resets n b w = true) ∧
    ∀ w, resets n b w = true → k ≤ w.length
def block (i : ℕ) := List.replicate i false ++ [true]
def advance (n d i : ℕ) := if i = 0 ∨ i = d then (i+1)%n else i
def many (n : ℕ) (b : ℕ → ℕ) (ws : List Word) : Prop :=
  ws.Nodup ∧ ∀ w ∈ ws, resets n b w = true ∧
    ∀ u, resets n b u = true → w.length ≤ u.length

def number (n d : ℕ) := if n%2 = 1 then 1 else n+1-2*d
def parity : Prop :=
  ∀ n d : ℕ, 1 ≤ d → 2*d < n →
    ∃ ws : List Word, ws.length = number n d ∧ many n (advance n d) ws ∧
      ∀ v, resets n (advance n d) v = true →
        (∀ u, resets n (advance n d) u = true → v.length ≤ u.length) → v ∈ ws

-- Supporting lemmas
def sample : List Word := [
  [true,false,false,false,true,false,false,false,false,false,true,false,true,false,false,false,true],
  [true,false,false,false,true,false,true,false,false,false,true,false,true,false,false,false,true],
  [true,false,false,false,true,false,true,false,false,false,false,false,true,false,false,false,true]]
theorem distinct : sample.Nodup := by decide +kernel
theorem cardinality : sample.length = number 6 2 := by decide +kernel
theorem lengthCheck : sample.all (fun w => w.length == 17) = true := by decide +kernel
theorem resetCheck : sample.all (resets 6 (advance 6 2)) = true := by decide +kernel

end Resetting.Parity
end
