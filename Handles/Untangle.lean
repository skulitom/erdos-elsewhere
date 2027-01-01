import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-266 · Can the last handle be removed?. -/

noncomputable section
namespace Handles.Untangle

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


def swap (p : Pairing) (i : ℕ) : Pairing :=
  let j := (i+1)%p.length
  let f := fun k => if k = i then j else if k = j then i else k
  (List.range p.length).map fun k => f (mate p (f k))

def common (p : Pairing) : Bool :=
  let ids := List.range p.length
  ids.any fun h => ids.all fun i => ids.all fun j =>
    i == h || j == h || !(i < j && j < mate p i && mate p i < mate p j)

inductive Slide (p : Pairing) : Pairing → Prop
  | start : Slide p p
  | next {q : Pairing} (i : ℕ) : Slide p q → i < q.length →
      genus (swap q i) ≤ genus q → Slide p (swap q i)

def localCertificate : Prop :=
  ∀ n p, valid n p → genus p = 1 →
    (∃ q, Slide p q ∧ genus q = 0) ↔
    common p = true ∨ ∃ i < p.length, genus (swap p i) = 1 ∧ common (swap p i) = true

-- Supporting lemmas
def tri : Pairing := [3,4,5,0,1,2]
theorem starts : genus tri = 1 := by decide +kernel
theorem noCenter : common tri = false := by decide +kernel
theorem sameGenus : genus (swap tri 0) = 1 := by decide +kernel
theorem getsCenter : common (swap tri 0) = true := by decide +kernel
theorem trap : genus [5,4,7,6,1,0,3,2] = 1 := by decide +kernel

end Handles.Untangle
end
