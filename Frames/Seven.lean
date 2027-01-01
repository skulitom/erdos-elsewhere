import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-292 · Seven directions, thirty-five volumes. -/

noncomputable section
namespace Frames.Seven

abbrev Vec (R : Type) := R × R × R

def sq {R : Type} [CommRing R] (v : Vec R) := v.1^2 + v.2.1^2 + v.2.2^2

def det {R : Type} [CommRing R] (a b c : Vec R) :=
  a.1*(b.2.1*c.2.2-b.2.2*c.2.1) - a.2.1*(b.1*c.2.2-b.2.2*c.1) +
    a.2.2*(b.1*c.2.1-b.2.1*c.1)

def sevenDirections : Prop :=
  ∀ v : Fin 7 → Vec ℝ, (∀ i, 0 < sq (v i)) →
    ∃ i j k : Fin 7, i < j ∧ j < k ∧
      100000^2 * det (v i) (v j) (v k) ^ 2 ≤ 30202^2 * sq (v i) * sq (v j) * sq (v k)

-- Supporting lemmas
def rows : List (Vec ℤ) := [
  (61211,-77322,16566),
  (3077,-1665,99939),
  (84738,10580,52034),
  (-86266,-48526,14263),
  (-6575,-85233,51885),
  (-26141,84030,47494),
  (-63273,26114,72901)]

def pairs (a : Vec ℤ) : List (Vec ℤ) → List (Vec ℤ × Vec ℤ × Vec ℤ)
  | [] => []
  | b::bs => bs.map (fun c => (a,b,c)) ++ pairs a bs

def triples : List (Vec ℤ) → List (Vec ℤ × Vec ℤ × Vec ℤ)
  | [] => []
  | a::xs => pairs a xs ++ triples xs

def passes (t : Vec ℤ × Vec ℤ × Vec ℤ) : Bool :=
  let (a,b,c) := t
  decide (30201^2 * sq a * sq b * sq c < 100000^2 * det a b c ^ 2)

theorem size : rows.length = 7 ∧ (triples rows).length = 35 := by decide +kernel
theorem positive : rows.all (fun a => 0 < sq a) = true := by decide +kernel
set_option maxHeartbeats 5000000 in
theorem certificate : (triples rows).all passes = true := by decide +kernel
theorem everyTriple (t) (ht : t ∈ triples rows) : passes t = true :=
  List.all_eq_true.mp certificate t ht
theorem castBound (a b c : Vec ℤ) (h : passes (a,b,c) = true) :
    30201^2 * ((sq a : ℤ) : ℝ) * ((sq b : ℤ) : ℝ) * ((sq c : ℤ) : ℝ) <
    100000^2 * ((det a b c : ℤ) : ℝ)^2 := by
  have hi : 30201^2 * sq a * sq b * sq c < 100000^2 * det a b c ^ 2 := of_decide_eq_true h
  exact_mod_cast hi

end Frames.Seven
end
