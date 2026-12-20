import AnchorRuns

/-! The signed Bellman argument outside the central jumps. Each side
selects its own third-band termination rule independently. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Shape

open Layer

structure Wing (p : Policy) (g : Pass) (d : Cuts) (r : Bool → ℝ) (l e : Bool) : Prop where
    one : Run p g Layer.first l false (d.t l) (d.v l)
    two : Run p g second l false (d.v l) (d.u l)
    three : Run p g third l e (d.u l) (d.w l)
    atV : matched (enc p l) (d.t l) (d.v l) (d.u l)
    atU : matched (enc p l) (d.v l) (d.u l) (d.w l)
    short : e = true → ¬ g.uses fourth
    long : e = false → ∃ x, Run p g fourth l true (d.w l) x ∧
        matched (enc p l) (d.u l) (d.w l) x ∧ (g.uses fourth → r l = x)

structure Hits (S : Scores) (g : Pass) (p : Policy) (d : Cuts) (r : Bool → ℝ)
        (l : Bool) : Prop where
    one : Hit S g p Layer.first (d.t l) (d.v l)
    two : Hit S g p second (d.v l) (d.u l)
    three : Hit S g p third (d.u l) (d.w l)
    four : g.uses fourth → Hit S g p fourth (d.w l) (r l)

structure Tariffs (S : Scores) (L : Ledger) : Prop where
    check : LedgerChecks S L
    convex : Convexity
    gaussian : GaussianCells

variable {p : Policy} {g : Pass} {S : Scores} {L : Ledger} {d : Cuts} {r : Bool → ℝ} {e : Bool}

theorem Wing.right (w : Wing p g d r false e) (m : Regular p) (z : Tariffs S L) :
        ∃ h : Slot p g (firstTag false) (d.t false) (d.v false),
            h.outbound L ∧ (h.inbound L → Hits S g p d r false) := by
    have h := w.one.positive m z.gaussian
    have k := w.two.positive m z.gaussian
    have j := w.three.positive m z.gaussian
    have a := Neighbors.firstR.bridge h k m z.check z.convex w.atV
    have b := (Neighbors.secondR e).bridge k j m z.check z.convex w.atU
    have tail : j.outbound L ∧
            (j.inbound L → g.uses fourth → Hit S g p fourth (d.w false) (r false)) := by
        cases e
        · obtain ⟨x,q,u,f⟩ := w.long rfl
          have v := q.positive m z.gaussian
          have t := Neighbors.thirdR.bridge j v m z.check z.convex u
          have end₁ := v.finish m z.check z.convex.individual rfl
          refine ⟨t.backward end₁,fun i y => ?_⟩
          rw [f y]
          exact v.hit m z.check (t.forward i) end₁ false (.inl rfl) y
        exact ⟨j.finish m z.check z.convex.individual rfl,fun _ y => (w.short rfl y).elim⟩
    have k₁ := b.backward tail.1
    have h₁ := a.backward k₁
    refine ⟨h,h₁,fun h₂ => ?_⟩
    have k₂ := a.forward h₂
    have j₂ := b.forward k₂
    exact ⟨h.hit m z.check h₂ h₁ false (.inl rfl) trivial,
        k.hit m z.check k₂ k₁ false (.inl rfl) trivial,
        j.hit m z.check j₂ tail.1 false (.inl rfl) trivial,tail.2 j₂⟩

theorem Slot.left_hit {k : Layer} {x y : ℝ}
        (h : Slot p g ⟨k,true,e⟩ (-y) (-x)) (m : Regular p) (c : LedgerChecks S L)
        (i : h.inbound L) (j : h.outbound L) (u : g.uses k) : Hit S g p k x y := by
    simpa only [if_true,neg_neg] using h.hit m c i j true (.inl rfl) u

theorem Wing.left (w : Wing p g d r true e) (m : Regular p) (z : Tariffs S L) :
        ∃ h : Slot p g (firstTag true) (-d.v true) (-d.t true),
            h.inbound L ∧ (h.outbound L → Hits S g p d r true) := by
    have h := w.one.negative m z.gaussian
    have k := w.two.negative m z.gaussian
    have j := w.three.negative m z.gaussian
    have a := Neighbors.firstL.bridge k h m z.check z.convex (w.atV.flip m)
    have b := (Neighbors.secondL e).bridge j k m z.check z.convex (w.atU.flip m)
    have tail : j.inbound L ∧
            (j.outbound L → g.uses fourth → Hit S g p fourth (d.w true) (r true)) := by
        cases e
        · obtain ⟨x,q,u,f⟩ := w.long rfl
          have v := q.negative m z.gaussian
          have t := Neighbors.thirdL.bridge v j m z.check z.convex (u.flip m)
          have end₁ := v.start m z.check z.convex.individual rfl
          refine ⟨t.forward end₁,fun i y => ?_⟩
          rw [f y]
          exact v.left_hit m z.check end₁ (t.backward i) y
        exact ⟨j.start m z.check z.convex.individual rfl,fun _ y => (w.short rfl y).elim⟩
    have k₁ := b.forward tail.1
    have h₁ := a.forward k₁
    refine ⟨h,h₁,fun h₂ => ?_⟩
    have k₂ := a.backward h₂
    have j₂ := b.backward k₂
    exact ⟨h.left_hit m z.check h₁ h₂ trivial,
        k.left_hit m z.check k₁ k₂ trivial,
        j.left_hit m z.check tail.1 j₂ trivial,tail.2 j₂⟩

def Wings (p : Policy) (g : Pass) (d : Cuts) (r : Bool → ℝ) :=
    ∀ l, ∃ e, Wing p g d r l e

theorem collect (w : ∀ l, Hits S g p d r l)
        (y : ∀ l : Bool, g.uses central → Hit S g p central (-d.t (!l)) (d.t l)) :
        Priced S g p d r := by
    intro l k u
    cases k
    · exact y l u
    · exact (w l).one
    · exact (w l).two
    · exact (w l).three
    exact (w l).four u

theorem Wings.split (w : Wings p g d r) (m : Regular p) (z : Tariffs S L)
        (i : single g = true) (j : Split d.toFirst)
        (h : matched p.signal (-d.v true) (d.t false) (d.v false)) :
        Priced S g p d r := by
    obtain ⟨_,a⟩ := w true
    obtain ⟨_,b⟩ := w false
    have x := a.left m z
    rw [show -d.t true = d.t false by rw [j.same,neg_neg]] at x
    obtain ⟨u,u₁,u₂⟩ := x
    obtain ⟨v,v₁,v₂⟩ := b.right m z
    have q := (Neighbors.split i).bridge u v m z.check z.convex h
    apply collect
    · intro l
      cases l
      · exact v₂ (q.forward u₁)
      exact u₂ (q.backward v₁)
    intro _ y
    have f : g = Pass.split₁ ∨ g = Pass.split₂ := by cases g <;> simp_all [single]
    exact (f.elim y.1 y.2).elim

theorem Wings.double (w : Wings p g d r) (m : Regular p) (z : Tariffs S L)
        (i : single g = false) (j : Run p g central false false (-d.t true) (d.t false))
        (left : matched p.signal (-d.v true) (-d.t true) (d.t false))
        (right : matched p.signal (-d.t true) (d.t false) (d.v false)) :
        Priced S g p d r := by
    obtain ⟨_,a⟩ := w true
    obtain ⟨_,b⟩ := w false
    obtain ⟨u,u₁,u₂⟩ := a.left m z
    obtain ⟨v,v₁,v₂⟩ := b.right m z
    have k := j.positive m z.gaussian
    have q := (Neighbors.left i).bridge u k m z.check z.convex left
    have t := (Neighbors.right i).bridge k v m z.check z.convex right
    have x := q.forward u₁
    have y := t.backward v₁
    apply collect
    · intro l
      cases l
      · exact v₂ (t.forward x)
      exact u₂ (q.backward y)
    intro l e
    cases l
    · exact k.hit m z.check x y false (.inr rfl) e
    simpa only [if_true,neg_neg] using k.hit m z.check x y true (.inr rfl) e

end Shape

end

end Witsenhausen.Anchor
