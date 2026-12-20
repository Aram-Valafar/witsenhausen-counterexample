import Discharge.CoreStepsCert.Bounds

/-!
# From the numerical mesh to the compact estimates

For each test site, choose one output column independently of the observation.
Reflection gives the same error bounds on negative cells. On the inner cells we
use the actual multiplier and account for its Taylor error. On the outer cells we
use zero and account for the full change. The integrated column and the static
bound together suffice for both the absolute steps and the scaled secant.
-/

open MeasureTheory Set
namespace Witsenhausen.Anchor.Discharge.CoreStepsCert
open Parameters Reference CentralNorm Panel CoreShrinkWitness

noncomputable section
set_option maxHeartbeats 1200000

set_option exponentiation.threshold 512
set_option maxRecDepth 2200

namespace Envelope
namespace Numeric

open CoreStart

theorem Bound.commute (a b : Bound) : a+b = b+a :=
    congrArg Bound.mk (Nat.add_comm a.n b.n)

theorem Bin.commute (a b : Bin) : a.join b = b.join a := by
    simp only [Bin.join,Report.add,Bool.and_comm,Bound.commute]

namespace Sample

theorem double (q : Sample) : (q.reflect true).reflect true = q := by
    simp [reflect,Span.reflect,Span.swap]

theorem flip (q : Sample) : q.reflect false = q := rfl

theorem both_reflect (q : Sample) (l : Bool) (f : Sample → Bound) :
        both (fun r => f ((q.reflect l).reflect r)) = both (fun r => f (q.reflect r)) := by
    cases l
    · rfl
    simp only [both,double,flip,Bound.commute]

theorem gather_reflect (q : Sample) (l two : Bool) (p v : Radii) :
        (q.reflect l).gather two p v = q.gather two p v := by
    cases l
    · rfl
    simp only [gather,Bin.pair,double,flip,Bin.commute]

theorem base_reflect (q : Sample) (l : Bool) (p : Radii) :
        ((q.reflect l).rays p).base = (q.rays p).base :=
    both_reflect q l (fun a => (a.ray p).base)

theorem strip_reflect (q : Sample) (l : Bool) (p : Radii) :
        ((q.reflect l).rays p).strip = (q.rays p).strip :=
    both_reflect q l (fun a => (a.ray p).strip)

theorem rate_reflect (q : Sample) (l : Bool) (p v : Radii) (g : Bound) :
        ((q.reflect l).rays p).rate v g = (q.rays p).rate v g :=
    both_reflect q l (fun a => (a.ray p).rate v g)

theorem label_reflect (q : Sample) (l : Bool) (p : Radii) :
        ((q.reflect l).rays p).label = (q.rays p).label :=
    both_reflect q l (fun a => (a.ray p).label)

theorem crosses_reflect (q : Sample) (l : Bool) (v : Radii) :
        (q.reflect l).crosses v = q.crosses v :=
    both_reflect q l (fun a => five fun j =>
        a.seam j*((SourceMesh.before j).mass*v.cut j.castSucc))

theorem final_reflect (q : Sample) (l : Bool) (v : Radii) :
        (q.reflect l).finalEdge v = q.finalEdge v :=
    both_reflect q l (fun a => a.zero SourceMesh.last.view*(SourceMesh.last.mass*v.cut 5))

theorem floor_reflect (q : Sample) (l : Bool) : (q.reflect l).floor = q.floor := rfl

theorem guard_reflect (q : Sample) (l two : Bool) (p v : Radii) :
        (q.reflect l).guard two p v = q.guard two p v := by
    simp only [guard,gather_reflect,floor_reflect,Rays.denominator,strip_reflect]

theorem costs_reflect (q : Sample) (l c d two : Bool) (p v : Radii) :
        (q.reflect l).costs c d two p v = q.costs c d two p v := by
    simp only [costs,Rays.charge,Rays.distance,Rays.speed,Rays.denominator,base_reflect,
        strip_reflect,label_reflect,rate_reflect,crosses_reflect,final_reflect,
        gather_reflect,floor_reflect]

theorem cap_le {o : ℝ} {strip : Bool}
        (h : strip = true → 41.25 ≤ |o| ∧ |o| ≤ 44.5) :
        (if 41.25 ≤ |o| ∧ |o| ≤ 44.5 then (13.5:ℝ) else 200) ≤ (cap strip).val := by
    cases strip
    · have k : (cap false).val = 200 := by
          change ((↑(200*Bound.scale : ℕ) : ℝ)/Bound.scale) = 200
          simp [Bound.scale_real.ne']
      rw [k]
      split <;> norm_num
    rw [if_pos (h rfl)]
    exact le_trans (by norm_num) (Bound.ratio_high 27 (by decide : 0 < 2))

structure Covered (q : Sample) (o : ℝ) (strip two : Bool) (p v : Radii) : Prop where
    holds : q.Holds o
    data : Collected two p v o (q.gather two p v).report
    denom : 0 < ((q.rays p).denominator (q.gather two p v).report q.floor).n
    floor : 0 < q.floor.n
    window : |o| ≤ 56
    band : strip = true → 41.25 ≤ |o| ∧ |o| ≤ 44.5

theorem bounds {i : ℕ} (hi : i < 2456) {y : ℝ} (hy : y ∈ Icc (knot i) (knot (i+1))) :
        |y| ≤ 56 ∧ (Mesh.strip i = true → 41.25 ≤ |y| ∧ |y| ≤ 44.5) := by
    have e : tick (i+1) ≤ 7168 := by unfold tick; split_ifs <;> omega
    have a : 0 ≤ y := (show 0 ≤ knot i by unfold knot; positivity).trans hy.1
    rw [abs_of_nonneg a]
    refine ⟨hy.2.trans ?_,?_⟩
    · rw [knot,div_le_iff₀ (by norm_num)]
      exact_mod_cast (show tick (i+1) ≤ 56*128 from e)
    intro h
    rw [Mesh.strip,decide_eq_true_eq] at h
    have l : 5280 ≤ tick i := by unfold tick; split_ifs <;> omega
    have u : tick (i+1) ≤ 5696 := by unfold tick; split_ifs <;> omega
    refine ⟨le_trans ?_ hy.1,hy.2.trans ?_⟩
    · rw [knot,le_div_iff₀ (by norm_num)]
      exact le_trans (by norm_num) (Nat.cast_le.mpr l)
    rw [knot,div_le_iff₀ (by norm_num)]
    exact (Nat.cast_le.mpr u).trans (by norm_num)

theorem covered {i : ℕ} (hi : i < 2456) {y : ℝ} (hy : y ∈ Icc (knot i) (knot (i+1)))
        (l : Bool) {two : Bool} {p v : Radii} (h : (atCell i).guard two p v = true) :
        ((atCell i).reflect l).Covered (orient l y) (Mesh.strip i) two p v := by
    have k := (valid i hi hy).reflect l
    rw [← guard_reflect _ l,guard,Bool.and_eq_true,Bool.and_eq_true,
        bne_iff_ne,bne_iff_ne] at h
    refine ⟨k,k.collected h.1.1,Nat.pos_of_ne_zero h.2,Nat.pos_of_ne_zero h.1.2,?_,?_⟩
    · rw [orient_abs]; exact (bounds hi hy).1
    rw [orient_abs]
    exact (bounds hi hy).2

end Sample

structure ResponseAt (b : Request) (t u : Edges) (o g G : ℝ) (C : Costs) (h : ℝ) : Prop where
    left : Fits (offset t o g) C.distance
    right : Fits (offset u o G) C.distance
    step : Fits (diff b.two (offset t o g) (offset u o G)) C.speed h
    single : ¬b.two = true → C.speed = C.distance

section Receiver

variable {b : Request} {t u : Edges} {h o g G : ℝ} {q : Sample} {p v : Radii}
    {central strip : Bool} {C : Costs}

theorem Sample.Covered.response (hq : q.Covered o strip b.two p v)
        (c : Configuration b t u p v h)
        (hg : Receivers s.model b t u (o+mid t) (o+mid u) g G) :
        ResponseAt b t u o g G (q.costs central strip b.two p v) h := by
    have hc := strip_cap c.ends hg c.raw hq.window
    have hu := Sample.cap_le hq.band
    have e := Rays.distances (hq.holds.rays p) c hq.data hq.holds.den hq.denom hg
        ⟨hc.1.trans hu,hc.2.trans hu⟩
    refine ⟨e.1,e.2,?_,fun hs => ?_⟩
    · dsimp only [Sample.costs,diff]
      by_cases hs : b.two = true
      · rw [if_pos hs,if_pos hs]
        exact Rays.speed_bound (hq.holds.rays p) c hq.data hq.holds.den hq.denom hg hs e.2
      rw [if_neg hs,if_neg hs,c.fixed hs]
      exact e.1
    dsimp only [Sample.costs]
    rw [if_neg hs]

theorem Rays.Valid.exterior {a : Rays} (ha : a.Valid p o)
        (c : Configuration b t u p v h) (d : ResponseAt b t u o g G C h) (α : ℝ) :
        ∃ Q, Exterior b t u (o+mid t) (o+mid u) g G α (Bayes.other b.two α) Q ∧
            ∑ l, Q l ≤ |α| * h*(a.charge b.two v C.distance C.speed).val := by
    by_cases hb : b.two = true
    · have step := d.step
      have hp := c.step.angle (Radii.delta c.ends)
      rw [mid_shifts,hb,diff,if_pos rfl] at hp
      rw [hb,diff,if_pos rfl] at step
      have eh : Fits (G-g) (v.phase+C.speed) h :=
          (hp.add step).of_le (by
              rw [abs_sub_comm G g]
              exact le_of_eq (congrArg abs (by unfold offset; ring)))
      have he : α*(G-g) ≤ |α| * ((v.phase+C.speed).val*h)-0 := by
          rw [sub_zero]
          exact (le_abs_self _).trans
              (by rw [abs_mul]; exact mul_le_mul_of_nonneg_left eh (abs_nonneg α))
      obtain ⟨Q,ext,cost⟩ := ha.coupled c hb d.right he
          (mul_nonneg (abs_nonneg α) (mul_nonneg (Bound.nonneg _) c.positive.le)) le_rfl
      rw [Bayes.other,if_pos hb]
      refine ⟨Q,ext,cost.trans ?_⟩
      rw [Rays.charge,if_pos hb,Bound.val_add,Bound.val_add]
      have z := mul_le_mul_of_nonneg_left (Bound.mul_val C.speed a.label)
          (mul_nonneg (abs_nonneg α) c.positive.le)
      linarith only [z]
    have hp := c.here.angle (Radii.left c.ends)
    rw [relative_mid] at hp
    let Q := fun l => |α| *((a l).base.val+(a l).label.val*C.distance.val)
    refine ⟨Q,?_,?_⟩
    · intro l
      refine Or.inl ⟨Q l,(ha l).upper c.ends.left hp d.left α,?_⟩
      rw [sub_self,Bayes.other,if_neg hb]
      exact (idle u _ _).2 l
    simp only [Q,← Finset.mul_sum,Finset.sum_add_distrib,← Finset.sum_mul]
    rw [c.fixed hb,mul_one,Rays.charge,if_neg hb,d.single hb,Bound.val_add]
    refine mul_le_mul_of_nonneg_left (add_le_add ?_ ?_) (abs_nonneg _)
    · rw [base,both_eq]
    rw [mul_comm]
    refine le_trans ?_ (Bound.mul_val ..)
    rw [label,both_eq]

theorem Report.loss_le (R : Report) (two : Bool) (g f : Bound) :
        (Price.loss two g f).eval R ≤ (R.loss two g f).val := by
    cases two
    · change R.nonlinear.val+g.val*R.drop.val ≤ (R.nonlinear+g*R.drop).val
      rw [Bound.val_add]
      exact add_le_add le_rfl (Bound.mul_val ..)
    change R.nonlinear.val+g.val*R.variation.val+f.val*R.drop.val ≤
        (R.nonlinear+g*R.variation+f*R.drop).val
    rw [Bound.val_add,Bound.val_add]
    exact add_le_add (add_le_add le_rfl (Bound.mul_val ..)) (Bound.mul_val ..)

end Receiver

/-- The nominal multiplier and its degree-eight approximation at the chosen
observation. We can set the balance multiplier to zero in the outer cells. -/
def coeff (l : Bool) (a : Site) (σ y : ℝ) :=
    σ * Gram.approx (orient l y) l a / fixedTotal false (orient l y)

structure Multiplier (l : Bool) (a : Site) (σ y α x d z : ℝ) : Prop where
    weight : |α| ≤ x
    change : |α-coeff l a σ y| ≤ d
    approx : |coeff l a σ y| ≤ z

namespace Multiplier

variable {a : Site} {l : Bool} {σ y α x d z : ℝ} {A T : Bound} {q : Sample}

theorem weight_nonneg (h : Multiplier l a σ y α x d z) : 0 ≤ x := (abs_nonneg _).trans h.weight
theorem change_nonneg (h : Multiplier l a σ y α x d z) : 0 ≤ d := (abs_nonneg _).trans h.change
theorem approx_nonneg (h : Multiplier l a σ y α x d z) : 0 ≤ z := (abs_nonneg _).trans h.approx

theorem scaled {u m : ℝ} {P : Bound} (hu : Fits u A) (hσ : |σ| = 1)
        (hp : 0 < P.n) (hm : P.val ≤ m) :
        |σ*u/m| ≤ A.val/P.val := by
    have h := Bound.pos hp
    rw [abs_div,abs_mul,hσ,one_mul,abs_of_pos (h.trans_le hm)]
    exact (div_le_div_of_nonneg_right hu.plain (h.trans_le hm).le).trans
        (div_le_div_of_nonneg_left A.nonneg h hm)

theorem main (hq : q.Holds (orient l y)) (hp : 0 < q.floor.n)
        (hσ : |σ| = 1) (ha : Fits (Bayes.output l y a) A)
        (ht : Fits (Bayes.output l y a-Gram.approx (orient l y) l a) T) :
        let u := A.val/q.floor.val
        let v := T.val/q.floor.val
        Multiplier l a σ y (Bayes.multiplier l a σ y) u v (u+v) := by
    intro u v
    have e : |Bayes.multiplier l a σ y| ≤ u := scaled ha hσ hp hq.den
    have w : |Bayes.multiplier l a σ y-coeff l a σ y| ≤ v := by
        rw [Bayes.multiplier,coeff,← sub_div,← mul_sub]
        exact scaled ht hσ hp hq.den
    refine ⟨e,w,?_⟩
    have z := abs_sub (Bayes.multiplier l a σ y) (Bayes.multiplier l a σ y-coeff l a σ y)
    rw [sub_sub_cancel] at z
    exact z.trans (add_le_add e w)

theorem off (h : Multiplier l a σ y α x d z) : Multiplier l a σ y 0 0 z z :=
    ⟨by simp,by simpa only [zero_sub,abs_neg] using h.approx,h.approx⟩

theorem adjusted (l : Bool) (a : Site) (σ y α : ℝ) (L : Bool)
        (i : Index) (r : Bool) (t : ℝ) :
        let o := orient l y
        let u := Site.face i r t
        Bayes.adjusted α o L i r t (Gram.field Gram.family l a σ y L i r) =
            (α-coeff l a σ y)*Gram.exactValue o L u +
            coeff l a σ y*(Gram.exactValue o L u-Gram.approx o L u) := by
    intro o u
    have e := Gram.adjusted_eq l a σ y L i r t
    simp only [Bayes.adjusted,Gram.mismatch,Gram.exact_output,Bayes.multiplier] at e
    simp only [Bayes.adjusted,o,u,Gram.exactValue,coeff]
    simp only [Gram.exactValue] at e
    linear_combination e

theorem one_item (h : Multiplier l a σ y α x d z) {L : Bool}
        {i : Index} {r : Bool} {t u H : ℝ} {p : Radii} {Q : Band} {speed : Bound}
        (hq : Q.Valid p (orient l y) L i r t) (hh : 0 ≤ H) (hs : Fits u speed H) :
        |Bayes.adjusted α (orient l y) L i r t (Gram.field Gram.family l a σ y L i r)*u| ≤
            (d*(Q.exact*speed).val+z*(Q.tail*speed).val)*H := by
    rw [adjusted,add_mul,add_mul,mul_assoc,mul_assoc (coeff ..)]
    refine (abs_add_le _ _).trans (add_le_add ?_ ?_)
    · rw [abs_mul,mul_assoc]
      exact mul_le_mul h.change (hq.exact.mul hs hh) (abs_nonneg _) h.change_nonneg
    rw [abs_mul,mul_assoc]
    exact mul_le_mul h.approx (hq.error.mul hs hh) (abs_nonneg _) h.approx_nonneg

theorem panels (hα : Multiplier l a σ y α x d z) {b : Request} {t u : Edges}
        {p v : Radii} {g G h : ℝ} {C : Costs} {R : Report}
        (c : Configuration b t u p v h) (w : ResponseAt b t u (orient l y) g G C h)
        (hr : Collected b.two p v (orient l y) R) :
        ∃ B, Bayes.Remainder s.model b t u (orient l y) g G α
                (Gram.field Gram.family l a σ y) B ∧
            sum B ≤ (x*(R.loss b.two C.distance C.speed).val+d*R.signal.val+z*R.trunc.val)*h := by
    let S : Test := fun L i r t' value => ∃ V W : ℝ,
        allowed s.model b t u L (.face i r t') (V,0) (W,0) ∧
        value = Bayes.cost b.two t u (orient l y) g G α L i r t'
            (Gram.field Gram.family l a σ y L i r) V W
    let loss := Price.loss b.two C.distance C.speed
    let price := (((loss.times x hα.weight_nonneg).plus
        (Price.signal.times d hα.change_nonneg)).plus
        (Price.trunc.times z hα.approx_nonneg)).times h c.positive.le
    obtain ⟨B,hB,e⟩ := hr price S (by
        rintro L i r t' ht Q hq _ ⟨V,W,ok,rfl⟩
        let D := Q.bill b.two p v i r
        have hc := residual_cost c ht hq ok w.left w.right w.step
        have hv := Radii.speed_bound c.step c.axis c.ends ht ok
        have hm := hα.one_item hq c.positive.le hv
        have hn := ref_nonneg i r t'
        have k := mul_le_mul hα.weight hc (abs_nonneg _) hα.weight_nonneg
        rw [← abs_mul] at k
        change _ ≤ refWeight i r t'*
            (h*(x*loss.eval D+d*D.signal.val+z*D.trunc.val))
        rw [Bayes.cost]
        refine (add_le_add ((le_abs_self _).trans k) (mul_le_mul_of_nonneg_left
            ((le_abs_self _).trans hm) hn)).trans ?_
        dsimp only [loss,D,Band.bill,Band.charge]
        exact le_of_eq (by ring))
    refine ⟨B,hB,e.trans ?_⟩
    change h*(x*loss.eval R+d*R.signal.val+z*R.trunc.val) ≤ _
    rw [mul_comm h]
    have hb := mul_le_mul_of_nonneg_left (R.loss_le b.two C.distance C.speed) hα.weight_nonneg
    exact mul_le_mul_of_nonneg_right (add_le_add (add_le_add hb le_rfl) le_rfl) c.positive.le

end Multiplier

open private orient_row from Discharge.CoreStepsCert

theorem five_eq (f : Fin 5 → Bound) : (five f).val = ∑ j, (f j).val := by
    simp only [five,Bound.val_add,Fin.sum_univ_succ,Finset.univ_eq_empty,Finset.sum_empty]
    simp only [add_assoc,add_zero]
    rfl

theorem Fits.sum_bound {ι : Type} [Fintype ι] {h : ℝ} {X : ι → ℝ} {f : ι → Bound}
        {A : Bound} (hx : ∀ i, Fits (X i) (f i) h)
        (he : A.val = ∑ i, (f i).val) : Fits (∑ i, X i) A h := by
    rw [Fits,he,Finset.sum_mul]
    exact (Finset.abs_sum_le_sum_abs ..).trans (Finset.sum_le_sum fun i _ => hx i)

namespace Sample

variable {q : Sample} {o u : ℝ} {v : Radii} {w : Span}

theorem Holds.row (hq : q.Holds o) (l : Bool) (hu : w.Holds u) :
        Fits (Panel.row o (receiver o) l u) ((q.reflect l).zero w) := by
    rw [orient_row,Fits,orient_abs]
    have h := (hq.reflect l).zero hu
    have r : orient l (receiver o) = receiver (orient l o) := by
        simpa only [show orient l (orient l o) = o by cases l <;> simp [orient]] using
            Bayes.reflect l (orient l o)
    rw [r]
    have e : Panel.term (orient l o) (receiver (orient l o)) u =
            Bayes.factor false (orient l o) u := by
        simp only [Panel.term,Bayes.factor,Bool.false_eq_true,if_false]
        ring
    rw [e]
    exact h

theorem Holds.seam (hq : q.Holds o) (l : Bool) (j : Fin 5) :
        Fits (Bayes.seam o l j) ((q.reflect l).seam j) :=
    (hq.row l (SourceMesh.before_ok j).1.view).sub (hq.row l (SourceMesh.after_ok j).1.view)

variable {b : Request} {t T : Edges} {p : Radii} {h : ℝ}

theorem Holds.outgoing (hq : q.Holds o) (c : Configuration b t T p v h) :
        Fits (∑ L, Bayes.outgoing (shifts b.two t T) o L 5) (q.finalEdge v) h := by
    apply Fits.sum_bound _ (both_eq _)
    intro L
    have hm := Fits.of_pos (sourcePDF_pos _).le SourceMesh.last_ok.2
    have hd := c.step.bound (Radii.delta c.ends) L 5
    have r := hq.row L SourceMesh.last_ok.1.view
    rw [Bayes.outgoing,mul_comm _ (Panel.row ..),mul_comm (shifts ..)]
    exact r.mul (hm.mul hd c.positive.le) c.positive.le

theorem Holds.cuts (hq : q.Holds o) (c : Configuration b t T p v h) :
        Fits (∑ L, ∑ j, Bayes.seam o L j * Gram.column (shifts b.two t T) L j)
            (q.crosses v) h := by
    apply Fits.sum_bound _ (both_eq _)
    intro L
    apply Fits.sum_bound _ (five_eq _)
    intro j
    have hm := Fits.of_pos (sourcePDF_pos _).le (SourceMesh.before_ok j).2
    have hd := c.step.bound (Radii.delta c.ends) L j.castSucc
    exact (hq.seam L j).mul (hm.mul hd c.positive.le) c.positive.le

end Sample

theorem boundary_coeff (l : Bool) (a : Site) (σ y : ℝ) (D : Edges) :
        σ*Gram.boundary Gram.family l a D y =
            coeff l a σ y*(∑ L, ∑ j, Bayes.seam (orient l y) L j * Gram.column D L j) := by
    simp only [Gram.boundary,Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro L _
    apply Finset.sum_congr rfl
    intro j _
    rw [Gram.entry_eq,coeff]
    change σ*(_*Bayes.seam _ _ _/_*_) = _
    ring

theorem Multiplier.boundary {a : Site} {l : Bool} {σ y α x d z : ℝ} {q : Sample}
        {b : Request} {t u : Edges} {p v : Radii} {h : ℝ}
        (r : Multiplier l a σ y α x d z) (hq : q.Holds (orient l y))
        (c : Configuration b t u p v h) :
        let D := shifts b.two t u
        α * (∑ L, Bayes.edgeSum D (orient l y) L) - σ*Gram.boundary Gram.family l a D y ≤
            (d*(q.crosses v).val + x*(q.finalEdge v).val)*h := by
    intro D
    have m := mul_le_mul r.change (hq.cuts c) (abs_nonneg _) r.change_nonneg
    have e := mul_le_mul r.weight (hq.outgoing c) (abs_nonneg _) r.weight_nonneg
    rw [← abs_mul] at m e
    have he (L : Bool) (j : Fin 5) :
            D L j.castSucc * sourcePDF (base j.castSucc) * Bayes.seam (orient l y) L j =
                Bayes.seam (orient l y) L j * Gram.column D L j := by
        unfold Gram.column
        ring
    simp only [Bayes.edgeSum,he,Finset.sum_add_distrib,boundary_coeff]
    have b₁ := (le_abs_self _).trans m
    have b₂ := (le_abs_self _).trans e
    unfold D
    linarith only [b₁,b₂]

section Support

variable {a : Site} {l : Bool} {σ y α x d z : ℝ} {q : Sample} {C : Costs}
    {b : Request} {t u : Edges} {p v : Radii} {h g G : ℝ} {strip : Bool}

def Sample.inner (q : Sample) (two : Bool) (p v : Radii) (C : Costs) :=
    let R := (q.gather two p v).report
    R.loss two C.distance C.speed+
        (q.rays p).charge two v C.distance C.speed+q.finalEdge v+R.trunc

def Sample.extra (q : Sample) (two : Bool) (p v : Radii) :=
    let R := (q.gather two p v).report
    R.signal+q.crosses v+R.trunc

theorem Multiplier.combined (r : Multiplier l a σ y α x d z) (hadd : z = x+d)
        (hq : q.Covered (orient l y) strip b.two p v)
        (c : Configuration b t u p v h) (w : ResponseAt b t u (orient l y) g G C h) :
        let o := orient l y
        let D := shifts b.two t u
        ∃ B Q, Bayes.Remainder s.model b t u o g G α (Gram.field Gram.family l a σ y) B ∧
            Exterior b t u (obs t l y) (obs u l y) g G α (Bayes.other b.two α) Q ∧
            total B Q + α * (∑ L, Bayes.edgeSum D o L) -
                σ*Gram.boundary Gram.family l a D y ≤
                (x*(q.inner b.two p v C).val+d*(q.extra b.two p v).val)*h := by
    intro o D
    obtain ⟨B,hB,hb⟩ := r.panels c w hq.data
    obtain ⟨Q,hQ,hf⟩ := (hq.holds.rays p).exterior c w α
    have m := r.boundary hq.holds c
    have e := hf.trans (mul_le_mul_of_nonneg_right
        (mul_le_mul_of_nonneg_right r.weight c.positive.le) (Bound.nonneg _))
    refine ⟨B,Q,hB,hQ,?_⟩
    change sum B+(∑ L, Q L)+_ - _ ≤ _
    simp only [Sample.inner,Sample.extra,Bound.val_add,D,o]
    rw [hadd] at hb
    linarith only [hb,m,e]

theorem ratio_mul {P : Bound} (hp : 0 < P.n) (E F : Bound) :
        E.val/P.val*F.val ≤ E.val*(F.div P).val := by
    rw [div_mul_eq_mul_div,mul_div_assoc]
    exact mul_le_mul_of_nonneg_left (Bound.div_val _ _ hp) E.nonneg

theorem Sample.pay_main {A T : Bound} (hp : 0 < q.floor.n) (d : Bool)
        (p v : Radii) (two : Bool) :
        let C := q.costs true d two p v
        A.val/q.floor.val*(q.inner two p v C).val +
            T.val/q.floor.val*(q.extra two p v).val ≤ A.val*C.linear.val+T.val*C.taylor.val :=
    add_le_add (ratio_mul hp _ _) (ratio_mul hp _ _)

theorem Sample.pay_off {A T : Bound} (hp : 0 < q.floor.n) (d : Bool)
        (p v : Radii) (two : Bool) :
        let C := q.costs false d two p v
        (A.val/q.floor.val+T.val/q.floor.val)*(q.extra two p v).val+
            A.val*(C.speed.val+1401*v.phase.val) ≤ A.val*C.linear.val+T.val*C.taylor.val := by
    intro C
    have e : C.linear = C.speed+Bound.times 1401 v.phase+C.taylor := rfl
    rw [e,Bound.val_add,Bound.val_add,Bound.val_times]
    norm_num only [Nat.cast_ofNat]
    have ha : A.val/q.floor.val*(q.extra two p v).val ≤ A.val*C.taylor.val :=
        ratio_mul hp _ _
    have ht : T.val/q.floor.val*(q.extra two p v).val ≤ T.val*C.taylor.val :=
        ratio_mul hp _ _
    linarith only [ha,ht]

/-- Bounds common to a face error and the difference across a seam. -/
structure Output (b : Request) (t u : Edges) (a : Site) (l : Bool)
        (V W : Pair) (y h : ℝ) (C : Costs) (A T M : Bound) : Prop where
    nominal : Fits (Bayes.output l y a) A
    tail : Fits (Bayes.output l y a-Gram.approx (orient l y) l a) T
    error : ∀ g G, ResponseAt b t u (orient l y) g G C h →
        Fits (diff b.two (Bayes.errorTerm t l a V y g) (Bayes.errorTerm u l a W y G)) M h

namespace Output

variable {V W : Pair} {A T M : Bound}

theorem abs_cost (out : Output b t u a l V W y h C A T M)
        (w : ResponseAt b t u (orient l y) g G C h) (hσ : |σ| = 1) :
        -(M.val*h) ≤ σ * diff b.two (Bayes.errorTerm t l a V y g)
            (Bayes.errorTerm u l a W y G) :=
    (abs_le.mp (by rw [abs_mul,hσ,one_mul]; exact out.error g G w)).1

theorem central (hq : q.Covered (orient l y) strip b.two p v)
        (c : Configuration b t u p v h) (hσ : |σ| = 1)
        (out : Output b t u a l V W y h (q.costs true strip b.two p v) A T M) :
        let C := q.costs true strip b.two p v
        Gram.Point Gram.family b t u l a V W σ y
            ((M.val+A.val*C.linear.val+T.val*C.taylor.val)*h) := by
    intro C
    have r := Multiplier.main hq.holds hq.floor hσ out.nominal out.tail
    apply Bayes.Test.target
    intro g G hg
    have w := hq.response (central := true) c hg
    obtain ⟨B,Q,hB,hQ,m⟩ := r.combined rfl hq c w
    have e := m.trans (mul_le_mul_of_nonneg_right
        (Sample.pay_main hq.floor strip p v b.two) c.positive.le)
    refine ⟨B,Q,hB,hQ,?_⟩
    unfold C
    linarith only [e,out.abs_cost w hσ]

theorem outside (hq : q.Covered (orient l y) strip b.two p v)
        (c : Configuration b t u p v h) (hσ : |σ| = 1)
        (out : Output b t u a l V W y h (q.costs false strip b.two p v) A T M) :
        let C := q.costs false strip b.two p v
        Gram.Point Gram.family b t u l a V W σ y
            ((M.val+A.val*C.linear.val+T.val*C.taylor.val)*h) := by
    intro C g G hg
    have r := Multiplier.main hq.holds hq.floor hσ out.nominal out.tail
    have w := hq.response (central := false) c hg
    obtain ⟨B,Q,hB,hQ,m⟩ := r.off.combined (zero_add _).symm hq c w
    simp only [zero_mul,zero_add,add_zero] at m
    have hn := exterior_cost c l a V W y σ g G hσ w.step out.nominal
    have he := mul_le_mul_of_nonneg_right
        (Sample.pay_off (A := A) (T := T) hq.floor strip p v b.two) c.positive.le
    refine ⟨0,_,_,Q,hB.local_bound.panels,hQ,?_⟩
    rw [Bayes.reprice,Bayes.boundary_sum]
    have h₀ : Bayes.other b.two 0 = 0 := by simp [Bayes.other]
    simp only [h₀,zero_mul,add_zero,sub_zero]
    unfold C
    linarith only [he,m,hn,out.abs_cost w hσ]

end Output

end Support

namespace Sample

theorem restore (q : Sample) (l : Bool) : (q.reflect l).reflect l = q := by
    cases l
    · rfl
    exact double q

variable {a : Site} {l : Bool} {σ y h g G : ℝ} {q : Sample} {C : Costs}
    {b : Request} {t u : Edges} {p v : Radii} {V W : Pair} {strip central : Bool}

theorem curve_cost {x e f : ℝ} {w : Span} {a : Inner}
        (c : Configuration b t u p v h) (hq : q.Holds y) (d : ResponseAt b t u (orient l y) g G C h)
        (hw : w.Holds x) (first : Bool)
        (he : Fits (e-phaseAt t l-x) (p.action a)) (hf : Fits (f-phaseAt u l-x) (p.action a))
        (hm : Fits (diff b.two (e-phaseAt t l-x) (f-phaseAt u l-x)) (v.action a) h) :
        Fits (diff b.two (Bayes.nonlinear first y x (phaseAt t l) e (orient l g))
                (Bayes.nonlinear first y x (phaseAt u l) f (orient l G)))
            ((q.profile w (p.action a) first).fee b.two (p.action a) (v.action a)
                C.distance C.speed) h := by
    have left (g : ℝ) (t : Edges) :
            orient l g-phaseAt t l-receiver y = orient l (offset t (orient l y) g) := by
        rw [offset,← orient_sub,← orient_sub,Bayes.reflect,phaseAt]
        ring
    have fit {x : ℝ} {E : Bound} {z : ℝ} (hx : Fits x E z) : Fits (orient l x) E z := by
        rw [Fits,orient_abs]
        exact hx
    have w := fit d.step
    rw [show orient l (diff b.two (offset t (orient l y) g) (offset u (orient l y) G)) =
        diff b.two (orient l (offset t (orient l y) g)) (orient l (offset u (orient l y) G)) by
            unfold diff; split <;> simp only [orient_sub]] at w
    rw [Score.nonlinear,Score.nonlinear,left,left]
    exact (hq.profile hw _ _).bound he hf (fit d.left) (fit d.right) hm
        c.positive.le w c.fixed

/-- The output price is uniform on a single source subinterval. Its
address stays fixed while we integrate over all observation cells. -/
def Payment (b : Request) (t u : Edges) (a : Site) (l : Bool) (V W : Pair)
        (y h : ℝ) (C : Costs) (F : Bound) : Prop :=
    ∃ A T M, Output b t u a l V W y h C A T M ∧
        M.val+A.val*C.linear.val+T.val*C.taylor.val ≤ F.val

theorem face_pay (c : Configuration b t u p v h) (hq : q.Holds y)
        (i : Index) (r : Bool) {z : ℝ} (hz : z ∈ Icc (0:ℝ) 1)
        (hv : sitePair s.model b t u l (.face i r z) V W)
        (R : Bool) (j : ℕ) (hr : (Site.face i r z).row = Panel.segment i R)
        (hw : (SourceMesh.pane i R j).Holds (signal i 0 (coord i r z))) :
        Payment b t u (.face i r z) l V W y h C (q.faceFee C b.two p v i R j) := by
    let w := (SourceMesh.pane i R j).view
    let E := p.action (Panel.segment i R)
    let F := v.action (Panel.segment i R)
    let M := (q.profile w E true).fee b.two E F C.distance C.speed
    let T := q.truncation w (SourceMesh.origin i).view
    refine ⟨q.first w,T,M,⟨?_,?_,?_⟩,?_⟩
    · rw [Bayes.output,Fits,orient_abs]
      exact hq.first hw.view
    · have ht := (hq.reflect l).truncation l i r z hw.view
      rw [restore,Gram.exact_output] at ht
      exact ht
    · intro g G d
      obtain ⟨a,e,f,_⟩ := output_faces c hz hv
      rw [hr] at a e f
      exact curve_cost (a := Panel.segment i R) c hq d hw.view true a e f
    change _ ≤ (M+q.first w*C.linear+T*C.taylor).val
    rw [Bound.val_add,Bound.val_add]
    exact add_le_add (add_le_add le_rfl (Bound.mul_val ..)) (Bound.mul_val ..)

theorem seam_pay (c : Configuration b t u p v h) (hq : q.Holds y)
        (j : Fin 5) (hv : sitePair s.model b t u l (.seam j) V W) :
        Payment b t u (.seam j) l V W y h C (q.seamFee C b.two p v j) := by
    let w := (SourceMesh.before j).view
    let z := (SourceMesh.after j).view
    let L := Panel.segment j.castSucc true
    let R := Panel.segment j.succ false
    let m := (q.profile w (p.action L) false).fee b.two
        (p.action L) (v.action L) C.distance C.speed
    let n := (q.profile z (p.action R) false).fee b.two
        (p.action R) (v.action R) C.distance C.speed
    have left := (SourceMesh.before_ok j).1.view
    have right := (SourceMesh.after_ok j).1.view
    refine ⟨q.zero w+q.zero z,0,m+n,⟨?_,?_,?_⟩,?_⟩
    · rw [Bayes.output,Fits,orient_abs]
      exact (hq.zero left).sub (hq.zero right)
    · have eq : Gram.approx (orient l y) l (.seam j) = Bayes.output l y (.seam j) :=
          Gram.exact_output l (.seam j) y
      simp only [eq,sub_self,Fits,abs_zero,Bound.val_zero,zero_mul,le_rfl]
    · intro g G d
      obtain ⟨a,e,f,a',e',f'⟩ := output_seam c hv
      have u₁ := curve_cost (a := L) c hq d left false a e f
      have u₂ := curve_cost (a := R) c hq d right false a' e' f'
      rw [Bayes.errorTerm,Bayes.errorTerm]
      refine (u₁.sub u₂).of_le ?_
      cases b.two <;> simp only [diff,Bool.false_eq_true,if_false,if_true,le_refl]
      exact le_of_eq (congrArg abs (by ring))
    change _ ≤ (m+q.zero w*C.linear+(n+q.zero z*C.linear)).val
    simp only [Bound.val_add,Bound.val_zero,zero_mul,add_zero]
    linarith only [Bound.mul_val (q.zero w) C.linear,Bound.mul_val (q.zero z) C.linear]

variable {F : Bound}

theorem point_of_le {x z : ℝ} (h : Gram.Point Gram.family b t u l a V W σ y x)
        (he : x ≤ z) : Gram.Point Gram.family b t u l a V W σ y z := by
    intro g G hg
    obtain ⟨α,β,B,Q,hB,hQ,m⟩ := h g G hg
    exact ⟨α,β,B,Q,hB,hQ,m.trans
        (sub_le_sub (sub_le_sub (add_le_add he le_rfl) le_rfl) le_rfl)⟩

theorem Payment.point
        (out : Payment b t u a l V W y h (q.costs central strip b.two p v) F)
        (hq : (q.reflect l).Covered (orient l y) strip b.two p v)
        (c : Configuration b t u p v h) (hσ : |σ| = 1) :
        Gram.Point Gram.family b t u l a V W σ y (F.val*h) := by
    obtain ⟨A,T,M,e,hle⟩ := out
    rw [← costs_reflect q l] at e hle
    apply point_of_le _ (mul_le_mul_of_nonneg_right hle c.positive.le)
    cases central
    · exact Output.outside hq c hσ e
    exact Output.central hq c hσ e

end Sample

namespace Mesh

private theorem decode :
        ∀ (i : Index) (r : Bool) (j : Fin 12), let k := address i r j.val
        k < 144 ∧ Fin.ofNat 6 (k/24) = i ∧ decide (12 ≤ k%24) = r ∧ k%12 = j.val :=
    by decide +kernel

theorem address_ok {i : Index} {r : Bool} {j : ℕ} (hj : j < SourceMesh.count i) :
        address i r j < 144 ∧ ∀ {α : Type} (f : Index → Bool → ℕ → α) (g : Fin 5 → α),
            select f g (address i r j) = f i r j := by
    obtain ⟨h,h₁,h₂,h₃⟩ := decode i r ⟨j,hj.trans_le (by unfold SourceMesh.count; split <;> decide)⟩
    refine ⟨h,?_⟩
    intro α f g
    simp only [select,if_pos h,h₁,h₂,h₃]

theorem cut_ok (j : Fin 5) :
        cut j < 149 ∧ ∀ {α : Type} (f : Index → Bool → ℕ → α) (g : Fin 5 → α),
            select f g (cut j) = g j := by
    have h : ¬cut j < 144 := by unfold cut; omega
    have k : Fin.ofNat 5 (cut j-144) = j := by fin_cases j <;> rfl
    refine ⟨by unfold cut; omega,?_⟩
    intro α f g
    simp only [select,if_neg h,k]

/-- Select a single output column before choosing the observation cell.
At a split point the left subpanel owns the equality. -/
theorem column (a : Site) (ha : a.Valid) :
        ∃ k : ℕ, k < 149 ∧ a.row = row k ∧
            ∀ {b : Request} {t u : Edges} {p v : Radii} {h : ℝ},
            Configuration b t u p v h → ∀ {l : Bool} {V W : Pair},
            sitePair s.model b t u l a V W →
            ∀ {q : Sample} {y : ℝ}, q.Holds y → ∀ C : Costs,
            Sample.Payment b t u a l V W y h C (fee q C b.two p v k) := by
    cases a with
    | face i r z =>
        obtain ⟨R,j,hj,hr,hw⟩ := output_pane i r ha
        obtain ⟨hn,eq⟩ := address_ok (r := R) hj
        refine ⟨address i R j,hn.trans (by decide),?_,?_⟩
        · rw [row,eq]
          exact hr
        intro b t u p v h c l V W hv q y hq C
        rw [fee,eq,if_pos hj]
        exact Sample.face_pay c hq _ _ ha hv R j hr hw
    | seam j =>
        obtain ⟨hn,eq⟩ := cut_ok j
        refine ⟨cut j,hn,?_,?_⟩
        · rw [row,eq]
          rfl
        intro b t u p v h c l V W hv q y hq C
        rw [fee,eq]
        exact Sample.seam_pay c hq _ hv

private theorem settle {A I C S T P F L : ℝ} (stat : A + C + S + T + P ≤ F)
        (total : I + F ≤ L) : A + I + C + S + T + P ≤ L := by
    linarith only [stat,total]

theorem estimate {pass : Fin 7} {z : ℕ} (scan : Scan pass 0 2456 z)
        (fees : Sufficient pass z)
        {b : Request} {P : Prices} {h cost : ℝ} {E : Gram.Slot → Gram.Slot → ℝ}
        (he : Gram.Fixed.Paid E b h) (hc : cost ≤ 2e-26*h)
        (hb : (pass == 6) = b.two)
        (config : ∀ {t u}, Endpoints s.model b t u →
            Configuration b t u (Cases.p pass) (Cases.v pass) h)
        (price : ∀ i, (Cases.price pass i).val*h ≤
            min (P.ordinary i - Baseline.single b.two 1e-14) (P.phase i)) :
        Gram.Estimate Gram.family E b P cost := by
    intro a ha
    obtain ⟨k,hk,hr,frame⟩ := column a ha
    refine ⟨0,?_⟩
    intro t u hu l V W hw σ hs D
    have c := config hu
    have hσ : |σ| = 1 := by rcases hs with rfl|rfl <;> simp
    obtain ⟨f,hi,hp,m⟩ := pay pass scan fees k hk
        (T := Gram.Point Gram.family b t u l a V W σ) c.positive.le (by as_aux_lemma =>
            intro i hi hguard y hy r
            rw [guard,hb] at hguard
            rw [hb]
            have q := Sample.covered hi hy (l ^^ r) hguard
            have hy' := (Sample.valid i hi hy).reflect r
            generalize Sample.atCell i = w at q hy' ⊢
            as_aux_lemma =>
                have oe : orient (l ^^ r) y = orient l (orient r y) := by
                    cases l <;> cases r <;> simp [orient]
                have eq : w.reflect (l ^^ r) =
                        (w.reflect r).reflect l := by
                    cases l <;> cases r <;>
                        simp only [Bool.false_xor,Bool.xor_false,Bool.xor_self,Sample.double,
                            Sample.flip]
                rw [oe,eq] at q
                rw [← Sample.costs_reflect w r]
                exact (frame c hw hy' _).point q c hσ)
    refine ⟨f,hi,hp,?_⟩
    as_aux_lemma =>
      rw [hb,← hr] at m
      have hm := staticFee_ok c a ha l V W hw σ hs E he cost hc
      have low := m.trans (price a.row)
      have ev : evenPart b.two 0 0 (phaseAt t l) (phaseAt u l) = 0 := by
          simp [evenPart,diff]
      rw [ev,mul_zero,add_zero]
      unfold D
      exact settle hm low

theorem rows {E : Gram.Slot → Gram.Slot → ℝ} (h : Gram.Verified Gram.family E)
        (paid : ∀ j : Fin 13, Gram.Fixed.Paid E (absolute (s.boxes j)) 1)
        {totals : Fin 7 → ℕ} (scan : ∀ a, Scan a 0 2456 (totals a))
        (fees : ∀ a, Sufficient a (totals a)) :
        ∀ j : Fin 12, RowTests s.model (absolute (s.boxes j.castSucc)) (s.rates j) := by
    apply steps_of_bounds
    intro j hj
    let m : Fin 6 := ⟨j.val,hj⟩
    have neq : m.castSucc ≠ (6:Fin 7) := Fin.castSucc_ne_last m
    apply h.compact
    refine estimate (scan m.castSucc) (fees _) (paid j.castSucc) (by norm_num)
        (by simp [absolute,neq]) (Cases.covered m) ?_
    intro i
    rw [mul_one]
    exact Cases.price_ok m i

theorem tests {E : Gram.Slot → Gram.Slot → ℝ} (h : Gram.Verified Gram.family E)
        (paid : ∀ t : ℝ, 0 < t → Gram.Fixed.Paid E (sec s t) t)
        {totals : Fin 7 → ℕ} (scan : ∀ a, Scan a 0 2456 (totals a))
        (fees : ∀ a, Sufficient a (totals a)) :
        ∀ t, 0 < t → RowTests s.model (sec s t) (R.times t) := by
    apply secant_of_bounds
    intro t ht
    apply h.compact
    refine estimate (scan 6) (fees _) (paid t ht) le_rfl rfl (Cases.sec_covered t ht) ?_
    intro i
    have e := mul_le_mul_of_nonneg_left (Cases.sec_price i) ht.le
    rw [mul_min_of_nonneg _ _ ht.le] at e
    change _ ≤ min (t*R.ordinary i - 0) (t*R.phase i)
    rw [sub_zero,mul_comm _ t]
    exact e

end Mesh

end Numeric
end Envelope
end
end Witsenhausen.Anchor.Discharge.CoreStepsCert
