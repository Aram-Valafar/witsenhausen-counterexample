import AnchorPastPayment
import AnchorRemoteTotal

/-! Distance and sign of a remote addition at a fixed path parameter.
The outward age controls all normalized velocities, including for
the opposite side. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Lateral.Distant

open Ribbon

namespace Charge

variable {j k : View} {D E t x y u v z d a b c : ℝ} {f g : Flux} {r : Bool}

open Occupied Panel

variable {i : Part} {s : Strip} {A V : Node} {w L H J M : ℝ}

namespace Far

variable {R : Remote} {U : Triple} {l : Bool} {B : Node}

structure Route (j : View) (l : Bool) (a D L H : ℝ) : Prop where
    unit : 0 ≤ a
    near : 16.8 ≤ D
    far : start l+8.4*a ≤ D
    old : j.D ≤ D
    next : 1.63*j.E ≤ D
    ahead : l = false → j.W ≤ L
    opposite : l = true → j.T+40.312 ≤ D
    left : 40.312 ≤ L
    right : H ≤ 24*D
    wide : 7.24 ≤ H-L

theorem end_route (h : Exact j) (e : 0 ≤ a) (m : Away l a j U) :
        Route j l a (separation l j U) U.T U.V := by
    have z := m.zone
    have r : 16.8 ≤ separation l j U := by
        have i := m.distant
        cases l <;> simp only [Bool.false_eq_true,if_false,if_true] at i ⊢ <;>
            linarith only [i,e]
    have p : j.T ≤ j.b ∧ j.b ≤ 15.55*j.D := by
        have u := h.zone.here.offset
        unfold Triple.h at u
        exact ⟨by linarith only [u.1,h.zone.here.distance.1],
            by linarith only [u.2,h.zone.here.scale.2]⟩
    have q : U.T ≤ U.b := by
        have u := z.here.offset.1
        unfold Triple.h at u
        linarith only [u,z.here.distance.1]
    have o : U.b ≤ 16.55*separation l j U := by
        have f := m.gap
        cases l <;> simp only [separation,Bool.false_eq_true,if_false,if_true] at r f ⊢
        · linarith only [p.2,f]
        linarith only [r,p.1,h.zone.level]
    refine ⟨e,r,m.distant,m.gap,m.future,m.advance,?_,z.level,?_,z.length⟩
    · rintro rfl
      change _ ≤ U.b+j.b
      linarith only [q,p.1,z.level]
    linarith only [r,o,q,z.next.step.2,z.next.distance.2]

def L₀ (R : Remote) (t z : ℝ) := cast t R.left.T R.right.T z
def H₀ (R : Remote) (t z : ℝ) := cast t R.left.V R.right.V z

theorem route (q : Request j k u t z r) (e : Eligible j k R) :
        Route (frame j k t z) R.opp R.age (R.distance j k t z) (L₀ R t z) (H₀ R t z) := by
    have i := end_route q.zones.lhs e.level e.first
    have m := end_route q.zones.rhs e.level e.second
    have K {x y X Y : ℝ} (p : x ≤ y) (g : X ≤ Y) :=
        chord_mono q.zones.pos q.inside p g
    have W {x y X Y : ℝ} (p : x ≤ y) (g : X ≤ Y) :
            z/t*x+(1-z/t)*X ≤ z/t*y+(1-z/t)*Y := by
        simpa only [Ribbon.cast_eq] using K p g
    refine ⟨e.level,?_,?_,?_,?_,fun a => K (i.ahead a) (m.ahead a),?_,?_,?_,?_⟩
    · exact (chord_const t _ z).symm.le.trans (K i.near m.near)
    · exact (chord_const t _ z).symm.le.trans (K i.far m.far)
    · rw [frame_D]
      exact K i.old m.old
    · rw [frame_E,Remote.distance,Ribbon.cast_eq,Ribbon.cast_eq]
      linarith only [W i.next m.next]
    · intro a
      simp only [frame,Remote.distance,Ribbon.cast_eq]
      linarith only [W (i.opposite a) (m.opposite a)]
    · exact (chord_const t _ z).symm.le.trans (K i.left m.left)
    · simp only [H₀,Remote.distance,Ribbon.cast_eq]
      linarith only [W i.right m.right]
    simp only [H₀,L₀,Ribbon.cast_eq]
    linarith only [W i.wide m.wide]

theorem scaled (h : Route j l a D L H) :
        576 ≤ (24:ℝ)^(a+2) ∧ (24:ℝ)^(a+2) ≤ weight D := by
    have m : Real.log 24 ≤ 0.379*8.4 := by
        have b := disc 3 (v := 0.1836) (x := -(0.379*8.4)) (by norm_num) (by norm_num)
        rw [Real.exp_neg,inv_le_inv₀ (Real.exp_pos _) (by unfold denom; positivity)] at b
        rw [← Real.exp_le_exp,Real.exp_log (by norm_num : (0:ℝ) < 24)]
        exact le_trans (by norm_num [denom]) b
    have k : 16.8+8.4*a ≤ D := by
        have i := h.far
        cases l <;> norm_num [start] at i <;> linarith only [i]
    rw [Real.rpow_def_of_pos (by norm_num : (0:ℝ) < 24),weight]
    constructor
    · have u := Real.log_nonneg (by norm_num : (1:ℝ) ≤ 24)
      have v := Real.exp_le_exp.mpr (show 2*Real.log 24 ≤ Real.log 24*(a+2) by
          linarith only [mul_nonneg u h.unit])
      rw [two_mul,Real.exp_add,Real.exp_log (by norm_num : (0:ℝ) < 24)] at v
      norm_num at v
      exact v
    rw [Real.exp_le_exp]
    linarith only [k,m,mul_le_mul_of_nonneg_right m h.unit]

/-! Outward-coordinate description of each eligible remote particle.
Its signal and density are compared in the same orientation. -/

theorem remote_end (p : 0 ≤ a) (e : Exact j) (h : Away l a j U)
        (m : w ∈ Icc (0:ℝ) 1) (v₀ : inRemote l j U w v) :
        separation l j U ≤ orient l v ∧ orient l v ≤ 20*separation l j U := by
    have r := end_route e p h
    have s : 0 ≤ U.length := by
        unfold Triple.length
        linarith only [r.wide]
    have d : U.length*w ≤ 24*separation l j U := by
        refine (mul_le_of_le_one_right s m.2).trans ?_
        unfold Triple.length
        linarith only [r.right,r.left]
    have f : orient l v-separation l j U ∈ Icc 0 (U.length*w/23) := by
        cases l <;> simp only [orient,separation,inRemote,Bool.false_eq_true,
            if_true,if_false,mem_Icc] at v₀ ⊢ <;>
            exact ⟨by linarith only [v₀.1],by linarith only [v₀.2]⟩
    exact ⟨by linarith only [f.1],by linarith only [r.near,d,f.2]⟩

structure Site (l : Bool) (D L H w : ℝ) (A : Node) : Prop where
    unit : w ∈ Icc 0 1
    source : A.x = orient l (mix L H w)
    width : A.w = H-L
    signal : orient l A.v ∈ Icc D (20*D)

theorem site (q : Request j k u t z r) (e : Eligible j k R)
        (m : w ∈ Icc (0:ℝ) 1) (p : inRemote R.opp j R.left w x)
        (g : inRemote R.opp k R.right w v) :
        Site R.opp (R.distance j k t z) (L₀ R t z) (H₀ R t z) w
            (mixNode (remoteNode R.opp R.left w x) (remoteNode R.opp R.right w v) t z) := by
    have i := remote_end e.level q.zones.lhs e.first m p
    have u := remote_end e.level q.zones.rhs e.second m g
    have a : orient R.opp (cast t x v z) = cast t (orient R.opp x) (orient R.opp v) z := by
        unfold orient
        split
        · simp only [Ribbon.cast_eq]
          ring
        rfl
    refine ⟨m,?_,?_,?_⟩
    · simp only [mixNode,remoteNode,L₀,H₀,Ribbon.cast_eq,mix,orient]
      split <;> ring
    · simp only [mixNode,remoteNode,L₀,H₀,Ribbon.cast_eq,Triple.length]
      ring
    change orient R.opp (cast t x v z) ∈ _
    rw [a]
    exact ⟨chord_mono q.zones.pos q.inside i.1 u.1,
        (chord_mono q.zones.pos q.inside i.2 u.2).trans_eq (by
            simp only [Remote.distance,Ribbon.cast_eq]
            ring)⟩

structure Pace (R : Remote) (V : Node) : Prop where
    x : |V.x| ≤ 24*R.scale
    v : |V.v| ≤ 2.41*R.scale+1
    w : |V.w| ≤ 25*R.scale

theorem linear (q : Request j k u t z r) (e : Eligible j k R)
        (s : Scored j k t z y R f) (m : Flux)
        {F : ℝ → ℝ} (c : Continuous F)
        (h : ∀ w A V, Site R.opp (R.distance j k t z) (L₀ R t z) (H₀ R t z) w A →
            Pace R V → m.dot (particle A V y) ≤ F w) :
        m.dot f ≤ ∫ w, F w ∂Shape.uniform := by
    refine (s m).bound (Panel.integ c.continuousOn) ?_
    filter_upwards [Shape.uniform_ae] with w i
    rintro _ ⟨x,v,p,g,a,b,d,rfl⟩
    refine h w _ _ (site q e (Ioo_subset_Icc_self i) p g) ⟨?_,?_,?_⟩
    · exact rate_le q.zones.pos (a.trans_eq (by ring))
    · exact rate_le q.zones.pos (b.trans_eq (by ring))
    exact rate_le q.zones.pos (d.trans_eq (by ring))

theorem particle_range (p : Route j R.opp R.age D L H) (s : Site R.opp D L H w A)
        (m : Pace R V) : range D y (particle A V y) := by
    have l : 7.24 ≤ A.w := s.width.symm ▸ p.wide
    have k : 576 ≤ R.scale ∧ R.scale ≤ weight D := scaled p
    have h := k.1.trans k.2
    have d : 0 ≤ weight D := by linarith only [h]
    refine common_score (by linarith only [p.near]) d (by linarith only [l]) ?_ ?_ ?_ ?_ ?_
    · rw [s.source,orient_abs]
      obtain ⟨a,b⟩ := mix_mem (show L ≤ H by linarith only [p.wide]) s.unit
      rw [abs_of_nonneg (by linarith only [p.left,a] : 0 ≤ mix L H w)]
      exact b.trans p.right
    · rw [← orient_abs R.opp,abs_of_nonneg (by linarith only [s.signal.1,p.near] :
          0 ≤ orient R.opp A.v)]
      exact s.signal.2
    · linarith only [m.x,k.2]
    · linarith only [m.v,k.2,h]
    linarith only [m.w,k.2,mul_le_mul_of_nonneg_left l d,d]

theorem score (q : Request j k u t z r) (e : Eligible j k R) (s : Scored j k t z y R f) :
        range (R.distance j k t z) y f := by
    refine cone_of_support fun m h => ?_
    simpa only [integral_zero] using linear q e s m (continuous_const (y := (0:ℝ)))
        (fun _ _ _ i a => h _ (particle_range (route q e) i a))

/-! Likelihood at the leading action bounds a remote observation on
its inner side. Compare two successive tail probabilities for a
forward addition and retain one unit of input on the opposite side. -/

theorem orient_phi (l : Bool) (x : ℝ) : phi (orient l x) = phi x :=
    le_antisymm (phi_mono (orient_abs l x).symm.le) (phi_mono (orient_abs l x).le)

theorem orient_source (l : Bool) (x : ℝ) : sourcePDF (orient l x) = sourcePDF x := by
    rw [sourcePDF_exp (orient l x),sourcePDF_exp x]
    cases l <;> simp [orient]

theorem cap (q : Request j k u t z r) (e : Eligible j k R)
        (s : Scored j k t z y R f) (a : orient R.opp y ≤ R.distance j k t z) :
        f.mass ≤ survival (L₀ R t z)*phi (orient R.opp y-R.distance j k t z) := by
    let L := L₀ R t z
    let H := H₀ R t z
    let D := R.distance j k t z
    have p := route q e
    have b : L < H := by
        have u : 7.24 ≤ H-L := p.wide
        linarith only [u]
    have l := linear q e s (1,0,0,0)
        (F := fun x => (H-L)*sourcePDF (mix L H x)*phi (orient R.opp y-D))
        (by exact (continuous_const.mul (sourcePDF_cont.comp
            (show Continuous (mix L H) by unfold mix; fun_prop))).mul continuous_const)
        (by
            intro w A V m _
            have g := a.trans m.signal.1
            have i : phi (y-A.v) ≤ phi (orient R.opp y-D) := by
                rw [← orient_phi R.opp (y-A.v),← orient_sub]
                apply phi_mono
                rw [abs_of_nonpos (sub_nonpos.mpr a),abs_of_nonpos (sub_nonpos.mpr g)]
                exact neg_le_neg (sub_le_sub_left m.signal.1 _)
            have k₀ := mul_le_mul_of_nonneg_left i
                (mul_nonneg (sub_nonneg.mpr b.le) (sourcePDF_pos (mix L H w)).le)
            simpa [Flux.dot,Flux.mass,Flux.first,Flux.dm,Flux.dn,particle,intensity,m.source,
                m.width,orient_source,L,H] using k₀)
    rw [← affine (fun _ => phi (orient R.opp y-D)) b,setIntegral_const,smul_eq_mul] at l
    have j : f.mass ≤ Shape.mass L H * phi (orient R.opp y-D) := by
        simpa [Flux.dot,Flux.mass,Flux.first,Flux.dm,Flux.dn,Shape.mass] using l
    rw [Cal.mass_tail b.le] at j
    exact j.trans (mul_le_mul_of_nonneg_right (sub_le_self _ (survival_pos H).le)
        (phi_pos _).le)

theorem reverse (h : Span j) (e : j.T+40.312 ≤ D) :
        1 ≤ Real.exp (D^2/50)*survival j.T := by
    have s := Budget.survival_unit (show 0 ≤ j.T by linarith only [h.level])
    refine le_trans ?_ (mul_le_mul_of_nonneg_left s (Real.exp_pos _).le)
    rw [← Real.exp_add]
    apply Real.one_le_exp
    linarith only [pow_le_pow_left₀ (show 0 ≤ j.T+40.312 by linarith only [h.level])
        e 2,h.level]

theorem forward (h : Span j) (e : j.W ≤ L) :
        survival L ≤ Real.exp (-27.8)*survival j.T := by
    have a := (div_le_iff₀ (survival_pos _)).mp
        ((survival_fall (show j.T ≤ j.V by linarith only [h.now])).trans
            (Real.exp_le_exp.mpr (neg_le_neg h.decay)))
    have b := (div_le_iff₀ (survival_pos _)).mp
        ((survival_fall (show j.V ≤ j.W by linarith only [h.last])).trans
            (Real.exp_le_exp.mpr (neg_le_neg h.later)))
    refine ((survival_mono e).trans b).trans
        ((mul_le_mul_of_nonneg_left a (Real.exp_pos _).le).trans_eq ?_)
    rw [← mul_assoc,← Real.exp_add]
    norm_num

def offset (l : Bool) (D : ℝ) := if l then D^2/50 else -27.8

theorem prior (h : Span j) (p : Route j l a D L H) :
        survival L ≤ Real.exp (offset l D)*survival j.T := by
    cases l
    · exact forward h (p.ahead rfl)
    exact le_trans (show survival L ≤ 1 from measureReal_le_one)
        (reverse h (p.opposite rfl))

/-! From observation density to a share bound. Squaring the required
odds preserves the sign of the observation tilt on each side. -/

theorem saturated (h : 16.8 ≤ D) (e : D ≤ orient l y) : 1 ≤ odds l D y := by
    have p : 0 ≤ D := by linarith only [h]
    have a : 1 ≤ 1.01*factor l := by cases l <;> norm_num [factor]
    refine one_le_mul_of_one_le_of_one_le a (Real.one_le_exp ?_)
    have u := mul_le_mul_of_nonneg_left e p
    cases l <;> simp only [rebate,rate,slope,orient,Bool.false_eq_true,if_true,if_false] at u ⊢
    all_goals linarith only [u,abs_nonneg y,pow_le_pow_left₀ (by norm_num) h 2]

theorem square_bound (l : Bool) (D y : ℝ) :
        Real.exp (offset l D)*Real.exp (-D^2/2+D*orient l y)*(1.01*Real.exp (0.028*|y|))
            ≤ odds l D y^2 := by
    have x : offset l D+(-D^2/2+D*orient l y)+0.028*|y| =
            2*(rebate l-(rate l+0.142)*D^2+slope l D*y+0.014*|y|) := by
        cases l <;> simp [rebate,rate,slope,orient,offset] <;> ring
    rw [odds,mul_pow,← Real.exp_nat_mul,Nat.cast_ofNat,← Real.exp_add,
        mul_left_comm,← Real.exp_add,x]
    exact mul_le_mul_of_nonneg_right (by cases l <;> norm_num [factor]) (Real.exp_pos _).le

theorem small_share (h : Mix f g) (e : 0 ≤ x) (u : g.mass ≤ x^2*f.mass) :
        share f g ≤ x := by
    apply le_of_sq_le_sq _ e
    apply le_trans (b := share f g)
    · rw [sq]
      exact mul_le_of_le_one_right h.portion.1.le h.portion.2.le
    exact portion_bound h u

theorem paid (q : Request j k u t z r) (e : Eligible j k R)
        (k₀ : Scored j k t z y R g) (p : 0 < f.mass)
        (h : survival (frame j k t z).T*phi y ≤ 1.01*Real.exp (0.028*|y|)*f.mass) :
        share f g ≤ odds R.opp (R.distance j k t z) y := by
    let D := R.distance j k t z
    have s := route q e
    have n := (score q e k₀).pos
    have a : 0 ≤ odds R.opp D y := by
        have u := factor_pos R.opp
        unfold odds
        positivity
    rcases n.eq_or_lt with v|v
    · rw [share,← v,zero_div]
      exact a
    have l : Mix f g := ⟨p,v⟩
    rcases le_total D (orient R.opp y) with d|d
    · exact l.portion.2.le.trans (saturated s.near d)
    apply small_share l a
    have u := (cap q e k₀ d).trans
        (mul_le_mul_of_nonneg_right (prior (span q) s) (phi_pos _).le)
    rw [phi_tilt,orient_phi,mul_mul_mul_comm] at u
    refine u.trans ((mul_le_mul_of_nonneg_left h (by positivity)).trans ?_)
    rw [← mul_assoc]
    exact mul_le_mul_of_nonneg_right (square_bound _ _ _) p.le

end Far

end Charge

end Lateral.Distant

/-! Price all remaining additions. The background condition admits
all distances at most the current one, so a tie can be processed
in either order at each fixed interpolation parameter. -/

namespace Lateral.Distant

open Ribbon

namespace Charge

variable {j k : View} {D E t x y u v z d a b c : ℝ} {f g : Flux} {r : Bool}

open Occupied Panel

variable {i : Part} {s : Strip} {A V : Node} {w L H J M : ℝ}

namespace Far

variable {R : Remote} {U : Triple} {l : Bool} {B : Node}

theorem kept (q : Request j k u t z r) (i : Background j k t z y D f) :
        survival (frame j k t z).T*phi y ≤ 1.01*Real.exp (0.028*|y|)*f.mass := by
    let U := 1.01*Real.exp (0.028*|y|)
    have p : 0 ≤ U := by unfold U; positivity
    have a := i (-U,0,0,0) (-(survival (frame j k t z).T*phi y)) (by
        intro h v j₀ k₀
        have e := mul_nonneg p (past_range q j₀).pos
        have b : survival (frame j k t z).T*phi y ≤ U*v.mass := (base q k₀).now
        simp only [Flux.dot,Flux.first,Flux.dm,Flux.dn,Flux.mass_add,
            show Flux.mass (-U,0,0,0) = -U from rfl]
        linarith only [e,b]) (by
        intro R u _ g s
        have b := mul_nonneg p (score q u s).pos
        simp only [Flux.dot,Flux.mass,Flux.first,Flux.dm,Flux.dn] at b ⊢
        linarith only [b])
    simp only [Flux.dot,Flux.mass,Flux.first,Flux.dm,Flux.dn,U] at a ⊢
    linarith only [a]

theorem updated (h : Route j R.opp R.age D L H)
        (p : Span j) (s : History.range j.D y f) : range D y f := by
    have l := (scaled h).1.trans (scaled h).2
    have a := abs_nonneg y
    have b : 0 ≤ D+|y| := by linarith only [a,h.near]
    exact s.mono (by linarith only [p.dist]) (by linarith only [a,p.dist])
        (by linarith only [h.old]) (by linarith only [l])
        (by linarith only [mul_le_mul_of_nonneg_right l b,h.old,b])

theorem ordered (s : range a y f) (h : 16.8 ≤ a) (e : a ≤ D) : range D y f := by
    have p : 0 < weight a := Real.exp_pos _
    have k : weight a ≤ weight D := Real.exp_le_exp.mpr (by linarith only [e])
    have b : 0 ≤ a+|y| := by linarith only [h,abs_nonneg y]
    exact s.mono (by linarith only [h]) (by positivity)
        (by linarith only [e]) (by linarith only [k])
        (mul_le_mul (by linarith only [k]) (add_le_add e le_rfl) b
            (by have := p.trans_le k; positivity))

theorem held (q : Request j k u t z r) (e : Eligible j k R)
        (i : Background j k t z y (R.distance j k t z) f) :
        range (R.distance j k t z) y f := by
    refine cone_of_support fun m k => i m 0 ?_ ?_
    · intro h v a b
      exact k _ (updated (route q e) (span q)
          ((past_range q a).add (base q b).score))
    intro U h d g s
    exact k _ (ordered (score q h s) (route q h).near d)

theorem far : FarCells := by
    intro j k u t z r q R h o
    have p := route q h
    refine full h.level p.far ⟨q.small.1,?_⟩ ?_ r o
    · linarith only [(passed q).2,p.next,p.near]
    intro y f g s
    have d := kept q s.1
    have e : 0 < f.mass := pos_of_mul_pos_right
        ((mul_pos (survival_pos _) (phi_pos _)).trans_le d) (by positivity)
    exact ⟨e,held q h s.1,score q h s.2,paid q h s.2 e d⟩

end Far

end Charge

theorem remoteCells : RemoteCells := ⟨Charge.near,Charge.Far.far⟩

end Lateral.Distant

end

end Witsenhausen.Anchor
