import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-498 · A missing neighbor. -/

noncomputable section
namespace Intersections.Hats

abbrev Rule := List Bool → Bool
def bit (w : List Bool) (i : ℕ) := w[i % w.length]?.getD false
-- Index by the start of a window, so its hidden bit sits at i+r.
def view (r : ℕ) (w : List Bool) (i : ℕ) :=
  ((List.range r).map fun j => bit w (i+j)) ++
  ((List.range r).map fun j => bit w (i+r+1+j))
-- Try exactly d deletions. Several orders can give the same surviving word.
def survivors : ℕ → List Bool → List (List Bool)
  | 0,w => [w]
  | d+1,w => (List.range w.length).flatMap fun j => survivors d (w.eraseIdx j)
def safe (r d : ℕ) (f : Rule) (w : List Bool) (i : ℕ) :=
  (survivors d (view r w i)).all fun u => f u == bit w (i+r)
def wins (r d : ℕ) (f : Rule) : Prop :=
  ∀ w : List Bool, w ≠ [] → ∃ i < w.length, safe r d f w i = true
def missingNeighbors : Prop :=
  ∀ d : ℕ, 1 ≤ d → ∃ r ≥ d, ∃ f, wins r d f

-- Supporting lemmas
def index (v : List Bool) := v.foldl (fun n x => 2*n + if x then 1 else 0) (0:ℕ)
def table (m : ℕ) : Rule := fun v => m.testBit (index v)

def ruleBits : ℕ := 0xfffefeeefceaeaee00cac8ea00ca008a00caecef00cae8ef008a00cf008800ce08eeccef88eee8ee008a00ef000000ee00cae8ef008fe0ef00ce00cf0000000c
def guess := table ruleBits

theorem homogeneous :
    safe 5 1 guess [false] 0 = true ∧ safe 5 1 guess [true] 0 = true := by
  decide +kernel
theorem six :
    ((List.range 6).map (safe 5 1 guess [false,false,false,true,true,true])) =
      [true,false,false,false,false,false] := by decide +kernel

-- A ten-bit state has a five-bit rank in the following packed table.
def packed : ℕ := 0x5294a5294a5294a5294b5294a0294b0000b02d8c5ad6b5ad6b5296b5ad8c0854a5298c0858c6b5aa318c63198c000ec3b18c0014b0318c0000c035ad108428416b84210841a110842841a1842108421039ce739ce7010e76b5ad084422a1ad021ad035ad084215ad8c10a0d6b5a00842108600085c1739c2294a5294a58c6315b18c8c6318c6310463103842294a5294a08c620738a08c6318c6208c6318c62042108421084210842108210a542108039ce039ce1084270c63739c9739c0085e97bde0085e07bdef10842108420b18c6b5ad9ce738c5ce039ce038232884280800842008c0a510842840427bde37bca539ce7318c6318c6318c694a5294a52131ad135ad00000000009480090a400865294a40085e018ce7318c6318c6318c63182194a529482123def01884000000000094a209210094a519464094a4a949404a5294a5294a5294a5294a5294a5290252902529294a5498c64a5294a520085ef7bde0085e07bdef18c6318c630048421084000140bd4a0000f00001210848414084210840212108484084842108421018c6318c6318c6318c63109ad6b5ad039ce039ce000000000094800789e2211ef7bde4085e1108843186318c638c46308421a52948c421a529401846294a5294a08c62018c6384210840e7842104a52942108421084210842108421084210801d080210800000000009cc009a26018da8739c018dc3739ce08421084210842108421a52940842118c630002100000000009cc009cc212108484021318c64210839ce739ce739ce739ce739ce739ce711ce71084200000000009cc0010840296008000018ce0294a508421084210842108421a529494821a52941242100000000009cc009cc209ce73a51609ce735ac20
def rank (i : ℕ) := (packed >>> (5*i)) % 32
def dropBit (v j : ℕ) := ((v >>> (j+1)) <<< j) + v % (2^j)
def protectedEdge (w : ℕ) :=
  let u := (w / 64)*32 + w % 32
  (List.range 10).all fun j => ruleBits.testBit (dropBit u j) == w.testBit 5
def valid (w : ℕ) :=
  decide (rank (w%1024) ≤ 20) &&
    (decide (rank (w/2) < rank (w%1024)) || protectedEdge w)

set_option maxHeartbeats 9000000 in
theorem certificate :
    ((List.range 64).all fun i => (List.range 32).all fun j => valid (32*i+j)) = true := by
  decide +kernel

theorem increase (w : ℕ) (hw : w < 2048) (bad : protectedEdge w = false) :
    rank (w/2) < rank (w%1024) ∧ rank (w%1024) ≤ 20 := by
  have hi : w/32 ∈ List.range 64 := List.mem_range.mpr (by omega)
  have hj : w%32 ∈ List.range 32 := List.mem_range.mpr (by omega)
  have h := List.all_eq_true.mp (List.all_eq_true.mp certificate (w/32) hi) (w%32) hj
  rw [show 32*(w/32)+w%32 = w by omega] at h
  simpa [valid,bad,and_comm] using h

-- A run of unprotected edges joining consecutive states.
def dark : ℕ → List ℕ → Prop
  | _,[] => True
  | i,w::ws => w < 2048 ∧ w/2 = i ∧ protectedEdge w = false ∧ dark (w%1024) ws

theorem twenty (ws : List ℕ) (i : ℕ) (h : dark i ws) : ws.length ≤ 20 := by
  suffices hs : ws ≠ [] → rank i + ws.length ≤ 20 by
    by_cases he : ws = []
    · simp [he]
    · have := hs he
      omega
  induction ws generalizing i with
  | nil => simp
  | cons w ws ih =>
    intro _
    obtain ⟨hw,rfl,hb,ht⟩ := h
    have hr := increase w hw hb
    rw [List.length_cons]
    by_cases he : ws = []
    · rw [he,List.length_nil]
      omega
    · have := ih _ ht he
      omega

end Intersections.Hats
end
