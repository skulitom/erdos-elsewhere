import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-357 · One push and a triangular count. -/

noncomputable section
namespace Impacts.Count

structure Line where
  heavy : Bool
  x : ℤ
  v : ℤ
structure Hit where
  i : ℕ
  a : ℤ
  b : ℤ
  deriving DecidableEq

-- At absolute time t, position is (x + t*v) divided by a common scale.
def launch : ℕ → List Bool → List Line
  | _, [] => []
  | j, m::ms => ⟨m,j,if j = 0 then 1 else 0⟩ :: launch (j+1) ms
def earlier (e : Hit) : Option Hit → Option Hit
  | none => some e
  | some f => if e.a*f.b ≤ f.a*e.b then some e else some f
def nextHit : ℕ → List Line → Option Hit
  | j, p::q::ls =>
    let rest := nextHit (j+1) (q::ls)
    if p.v > q.v then earlier ⟨j,q.x-p.x,p.v-q.v⟩ rest else rest
  | _, _ => none
def triple (a b : ℤ) : List Line → Bool
  | p::q::r::ls => (b*p.x+a*p.v == b*r.x+a*r.v) || triple a b (q::r::ls)
  | _ => false

-- Double the scale, and apply the collision matrix to both coefficients.
def twice (p : Line) : Line := ⟨p.heavy,2*p.x,2*p.v⟩
def mix (h k : Bool) (x y : ℤ) :=
  if h == k then 2*y else 2*x - (if k then 3 else 1)*(x-y)
def rebound (p q : Line) : Line :=
  ⟨p.heavy,mix p.heavy q.heavy p.x q.x,mix p.heavy q.heavy p.v q.v⟩
def bounce : ℕ → List Line → List Line
  | 0, p::q::ls => rebound p q :: rebound q p :: ls.map twice
  | j+1, p::ls => twice p :: bounce j ls
  | _, _ => []

def play : ℕ → List Line → Option (List Hit)
  | 0, ls => if (nextHit 0 ls).isNone then some [] else none
  | k+1, ls =>
    match nextHit 0 ls with
    | none => some []
    | some e => if triple e.a e.b ls then none
                else (play k (bounce e.i ls)).map (e :: ·)
def complete (w : List Bool) (es : List Hit) : Prop :=
  ∃ k, play k (launch 0 w) = some es

def triangular : Prop :=
  ∀ n : ℕ, 8 ≤ n →
    (∀ (w : List Bool) (es : List Hit), w.length = n → complete w es → 2*es.length ≤ n*(n-1)) ∧
    ∃ (w : List Bool) (es : List Hit), w.length = n ∧ complete w es ∧ 2*es.length = n*(n-1)

-- Supporting lemmas
def count (w : List Bool) (limit : ℕ) := (play limit (launch 0 w)).map List.length
theorem momentum (u v : ℤ) : 3*mix true false u v + mix false true v u = 2*(3*u+v) := by
  simp [mix]; ring
theorem energy (u v : ℤ) :
    3*(mix true false u v)^2 + (mix false true v u)^2 = 4*(3*u^2+v^2) := by
  simp [mix]; ring
theorem three : count [true,false,true] 4 = some 4 := by decide +kernel
theorem five : count [true,false,false,true,true] 11 = some 11 := by decide +kernel
set_option maxRecDepth 10000 in
set_option maxHeartbeats 3000000 in
theorem seven : count [true,false,true,false,false,true,true] 23 = some 23 := by decide +kernel

end Impacts.Count
end
