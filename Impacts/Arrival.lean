import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-358 · How late can the front arrive?. -/

noncomputable section
namespace Impacts.Arrival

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
def sameTime (a b : ℤ) (e : Hit) : Bool := e.a*b == a*e.b

def arrival : Prop :=
  ∀ (w : List Bool) es, 2 ≤ w.length → complete w es →
    ∃ e, (terminal w.length es).head? = some e ∧ e.a^2 ≤ (w.length : ℤ)^3 * e.b^2

-- Supporting lemmas
def arrived (w : List Bool) (k : ℕ) (a b : ℤ) :=
  ((play k (launch 0 w)).bind fun es => (terminal w.length es).head?).map (sameTime a b)
theorem fast : arrived [true,false,false] 3 5 3 = some true := by decide +kernel
theorem slow : arrived [false,true,true] 2 3 1 = some true := by decide +kernel
theorem front : arrived [false,true,false,true,true,true] 10 29 3 = some true := by decide +kernel
theorem deadline (n t m : ℝ) (hm : 1 ≤ m) (ht : 0 ≤ t)
    (h : 2*m*t ≤ 3*n*(n-1)) : 2*t ≤ 3*n*(n-1) := by nlinarith

end Impacts.Arrival
end
