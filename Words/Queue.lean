import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! EE-025 · Two readers. -/

namespace Words.Queue

abbrev Word := List Bool

/-- Run d q w r m starts with q waiting, reads w, leaves r waiting and
completes m pairs. A letter goes to neither reader, to the leading reader
or to the reader catching up. At a tie either reader may lead. -/
inductive Run (d : ℕ) : Word → Word → Word → ℕ → Prop
  | done (q : Word) : Run d q [] q 0
  | skip {q w r m} (c : Bool) : Run d q w r m → Run d q (c::w) r m
  | push {q w r m} (c : Bool) : q.length < d → Run d (q ++ [c]) w r m → Run d q (c::w) r m
  | pop {q w r m} (c : Bool) : Run d q w r m → Run d (c::q) (c::w) r (m+1)

def matched (d : ℕ) (w : Word) (m : ℕ) := Run d [] w [] m

/-- The limiting worst fraction skipped at lead d is at most e. -/
def waste (d : ℕ) (e : ℝ) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ w : Word, N ≤ w.length →
    ∃ m, matched d w m ∧ (w.length : ℝ) - 2*m ≤ (e+ε)*w.length

def reciprocal : Prop :=
  ∃ C : ℝ, 0 < C ∧ ∀ d : ℕ, 1 ≤ d → waste d (C/d)

def leading : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ D : ℕ, 1 ≤ D ∧ ∀ d ≥ D,
    waste d ((1+ε)/d) ∧ ¬waste d ((1-ε)/d)

-- Supporting lemmas

variable {d e m n : ℕ} {q r s w v : Word}

theorem balance (h : Run d q w r m) : 2*m + r.length ≤ w.length + q.length := by
  induction h <;> simp_all only [List.length_nil, List.length_cons, List.length_append] <;> omega

theorem length_bound (h : matched d w m) : 2*m ≤ w.length := by
  simpa using balance h

theorem loosen (h : Run d q w r m) (hd : d ≤ e) : Run e q w r m := by
  induction h with
  | done => exact .done _
  | skip c _ ih => exact .skip c ih
  | push c h _ ih => exact .push c (h.trans_le hd) ih
  | pop c _ ih => exact .pop c ih

theorem concat (h : Run d q w r m) (g : Run d r v s n) : Run d q (w++v) s (m+n) := by
  induction h with
  | done => simpa using g
  | skip c _ ih => exact .skip c (ih g)
  | push c h _ ih => exact .push c h (ih g)
  | pop c _ ih =>
    rw [Nat.succ_add]
    exact .pop c (ih g)

theorem join (h : matched d w m) (g : matched d v n) : matched d (w++v) (m+n) :=
  concat h g

theorem empty (w : Word) (d : ℕ) : matched d w 0 := by
  induction w with
  | nil => exact .done _
  | cons c _ ih => exact .skip c ih

/-- Any three successive letters give a pair with a lead of just one. -/
theorem three (a b c : Bool) : matched 1 [a,b,c] 1 := by
  by_cases h : a = b
  · subst b
    exact .push a (by decide) (.pop a (.skip c (.done _)))
  by_cases g : a = c
  · subst c
    exact .push a (by decide) (.skip b (.pop a (.done _)))
  have eq : b = c := by cases a <;> cases b <;> cases c <;> simp_all
  subst c
  exact .skip a (.push b (by decide) (.pop b (.done _)))

theorem thirds : ∀ w : Word, matched 1 w (w.length/3)
  | [] => empty [] 1
  | [a] => by simpa using empty [a] 1
  | [a,b] => by simpa using empty [a,b] 1
  | a::b::c::v => by
    rw [show (a::b::c::v).length/3 = 1 + v.length/3 by
      simp only [List.length_cons]; omega]
    exact join (three a b c) (thirds v)

theorem guarantee {d : ℕ} (hd : 1 ≤ d) (w : Word) :
    ∃ m, matched d w m ∧ 2*w.length ≤ 6*m+4 :=
  ⟨_, loosen (thirds w) hd, by omega⟩

/-- In a block of L open runs, each retained letter uses an adjacent
internal boundary. The runs have at least L*(d+1)-1 letters together. -/
theorem open_block {d L size kept : ℕ} (hd : 3 ≤ d) (hl : 0 < L)
    (hs : L*(d+1) ≤ size+1) (hk : kept ≤ (L-1)*d) :
    kept + L + 2 ≤ size := by
  have he : (L-1)*d + d = L*d := by rw [← Nat.succ_mul, show (L-1).succ = L by omega]
  rw [Nat.mul_add] at hs
  omega

/-- Direct description by two disjoint subsequences. Track remaining
lengths from right to left. When the two total lengths agree, bounding
the difference on every suffix also bounds it on every prefix. -/
inductive Read (d : ℕ) : Word → Word → Word → Prop
  | done : Read d [] [] []
  | skip {w x y} (a : Bool) : Read d w x y → Read d (a::w) x y
  | left {w x y} (a : Bool) : x.length+1 ≤ y.length+d →
      Read d w x y → Read d (a::w) (a::x) y
  | right {w x y} (a : Bool) : y.length+1 ≤ x.length+d →
      Read d w x y → Read d (a::w) x (a::y)

theorem symmetric {x y : Word} (h : Read d w x y) : Read d w y x := by
  induction h with
  | done => exact .done
  | skip a _ ih => exact .skip a ih
  | left a l _ ih => exact .right a l ih
  | right a l _ ih => exact .left a l ih

theorem lead_limit {x y : Word} (h : Read d w x y) :
    x.length ≤ y.length+d ∧ y.length ≤ x.length+d := by
  induction h with
  | done => simp
  | skip _ _ ih => exact ih
  | left _ l _ ih => rw [List.length_cons]; exact ⟨l, by omega⟩
  | right _ l _ ih => rw [List.length_cons]; exact ⟨by omega,l⟩

theorem to_read (h : Run d q w r m) (he : r = []) (hq : q.length ≤ d) :
    ∃ x, Read d w x (q++x) ∧ (q++x).length = m := by
  induction h with
  | done q => subst q; exact ⟨[], .done, rfl⟩
  | skip a _ ih =>
    obtain ⟨x,hx,hl⟩ := ih he hq
    exact ⟨x,.skip a hx,hl⟩
  | @push q w r m a l _ ih =>
    obtain ⟨x,hx,hl⟩ := ih he (by simp; omega)
    rw [List.append_assoc, List.singleton_append] at hx hl
    exact ⟨a::x,.left a (by simp; omega) hx,hl⟩
  | @pop q w r m a _ ih =>
    rw [List.length_cons] at hq
    obtain ⟨x,hx,hl⟩ := ih he (by omega)
    exact ⟨x,.right a (by simp; omega) hx,by simp [hl]⟩

theorem to_run {x y : Word} (h : Read d w x y) (e : y = q++x) :
    Run d q w [] y.length := by
  induction w generalizing q x y with
  | nil =>
    cases h
    simp at e
    subst q
    exact .done _
  | cons a w ih =>
    cases h with
    | skip _ h => exact .skip a (ih h e)
    | @left _ x _ _ _ h =>
      have he : y = (q++[a])++x := by simp [e]
      have l := (lead_limit h).2
      rw [e, List.length_append, List.length_cons] at l
      exact .push a (by omega) (ih h he)
    | @right _ x y _ _ h =>
      cases q with
      | nil =>
        simp only [List.nil_append] at e
        subst x
        have l := (lead_limit h).1
        rw [List.length_cons] at l
        exact .push a (by simp; omega) (ih (q:=[a]) (symmetric h) rfl)
      | cons b q =>
        simp only [List.cons_append, List.cons.injEq] at e
        obtain ⟨rfl,he⟩ := e
        exact .pop _ (ih h he)

/-- The queue accepts exactly the equal, bounded-lead copies. -/
theorem two_readers : matched d w m ↔ ∃ x, Read d w x x ∧ x.length = m := by
  constructor
  · intro h
    exact to_read h rfl (Nat.zero_le _)
  · rintro ⟨x,h,rfl⟩
    exact to_run (q:=[]) h rfl

end Words.Queue
