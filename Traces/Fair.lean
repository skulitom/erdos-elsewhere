import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.NormNum

/-! EE-460 · Six equally likely triples. -/

noncomputable section
namespace Traces.Fair

abbrev Word := List Bool
def outputs : ℕ → Word → List Word
  | 0, w => [w]
  | _+1, [] => []
  | d+1, a::w => outputs d w ++ (outputs (d+1) w).map (a :: ·)
def pairs (l : List Word) := (l.map fun w => l.count w).sum
def score (d : ℕ) (v : Word) := pairs (outputs d v)
def best (n d : ℕ) (v : Word) :=
  v.length = n ∧ ∀ w : Word, w.length = n → score d v ≤ score d w

def mixed : List Word :=
  [[false,false,true],[false,true,false],[true,false,false],
   [true,true,false],[true,false,true],[false,true,true]]
def fair (m : ℕ) (v : Word) :=
  v.length = 2*m ∧ v.count true = m ∧ ∃ c : ℕ, ∀ w ∈ mixed,
    (outputs (2*m-3) v).count w = c
def eventualTriples : Prop :=
  ∃ M : ℕ, ∀ m : ℕ, M ≤ m → m%2 = 0 → m%3 ≠ 2 → ∃ v, fair m v

-- Supporting lemmas
theorem six : mixed.Nodup ∧ mixed.length = 6 := by decide +kernel
theorem common : 3*918 = 18*Nat.choose 18 2 := by decide +kernel
theorem all : 2*816+6*918 = Nat.choose 36 3 := by decide +kernel
theorem constant : Nat.choose 18 3 = 816 := by decide +kernel
theorem comparison (j m : ℤ) :
    j*(j-1)-(m-j)*(m-j-1) = (m-1)*(2*j-m) := by ring

end Traces.Fair
end
