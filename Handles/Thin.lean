import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.List.Permutation
import Mathlib.Tactic.NormNum

/-! EE-267 · A rare short band on a fixed surface. -/

noncomputable section
namespace Handles.Thin

abbrev Pairing := List ℕ
def mate (p : Pairing) (i : ℕ) := p[i]?.getD 0
def valid (n : ℕ) (p : Pairing) : Prop :=
  p.length = 2*n ∧ ∀ i < 2*n, mate p i < 2*n ∧ mate p i ≠ i ∧ mate p (mate p i) = i

-- One representative for each cycle of "go to the mate, then advance".
def leader (p : Pairing) (s : ℕ) : ℕ → ℕ → Bool
  | 0, _ => false
  | k+1, i =>
    let j := (mate p i + 1)%p.length
    if j = s then true else if j < s then false else leader p s k j

def genus (p : Pairing) :=
  let v := ((List.range p.length).filter fun i => leader p i p.length i).length
  (p.length/2+1-v)/2

def spanAt (p : Pairing) (i : ℕ) :=
  let j := mate p i
  let d := (j-i)+(i-j)
  min d (p.length-d)

def choices (n d : ℕ) : List Pairing :=
  (List.range (2*n)).permutations'.filter fun p => (List.range (2*n)).all fun i =>
    mate p (mate p i) == i && d ≤ spanAt p i

def tally (n d g : ℕ) :=
  ((choices n d).filter fun p => genus p == g).length

def short (p : Pairing) :=
  ((List.range p.length).filter fun i => spanAt p i == 2).length / 2

def marked (n g : ℕ) :=
  (((choices n 2).filter fun p => genus p == g).map short).sum

def mean (n g : ℕ) : ℝ := (marked n g : ℝ) / (tally n 2 g : ℝ)
def shortBandLaw : Prop :=
  ∀ g : ℕ, 1 ≤ g → ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n ≥ N,
    let c := 12*(g : ℝ)*(3*(g : ℝ)-2)
    |(n : ℝ)*((n : ℝ)^2*mean n g/c-1)+6*((g : ℝ)-1)| < ε

-- Supporting lemmas
theorem single : tally 2 2 1 = 1 := by decide +kernel
theorem marks : marked 2 1 = 2 := by decide +kernel
theorem first : mean 2 1 = 2 := by unfold mean; rw [single, marks]; norm_num
theorem rescale (m x y : ℝ) : m*(m^2*x-y) = m^3*x-m*y := by ring

end Handles.Thin
end
