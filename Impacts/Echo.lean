import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-360 · How often can the final mass be hit?. -/

noncomputable section
namespace Impacts.Echo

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
def terminal (n : ℕ) (es : List Hit) := es.filter fun e => e.i + 2 == n

def manyHits : Prop :=
  ∀ k : ℕ, 0 < k → ∃ w es, complete w es ∧ k ≤ (terminal w.length es).length

-- Supporting lemmas
def hits (w : List Bool) (k : ℕ) :=
  (play k (launch 0 w)).map fun es => (terminal w.length es).length
theorem two : hits [true,false,true] 4 = some 2 := by decide +kernel
theorem simultaneous : hits [true,false,false,false,true] 20 = none := by decide +kernel
set_option maxRecDepth 10000 in
set_option maxHeartbeats 4000000 in
theorem three : hits [true,false,false,true,false,false,true,false,true] 29 = some 3 := by decide +kernel
theorem speedsUp (h k : Bool) (x y : ℤ) (p : x > y) :
    2*y < mix k h y x := by
  cases h <;> cases k <;> simp [mix] <;> omega

end Impacts.Echo
end
