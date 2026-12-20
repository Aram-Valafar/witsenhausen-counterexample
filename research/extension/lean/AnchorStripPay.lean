import AnchorStripSample

/-! Unions preserve the centered inequalities. The quotient derivative
uses the combined mean, including when a component has zero mass. -/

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

variable {C R B : ℝ}

namespace Box

variable (p : Box L H C J f)
include p

theorem mean (e : 0 < f.mass) : f.mean ∈ Icc L H :=
    ⟨(le_div_iff₀ e).mpr p.low,(div_le_iff₀ e).mpr p.high⟩

theorem log (e : 0 < f.mass) : |logSpeed f| ≤ J := by
    rw [logSpeed,abs_div,abs_of_pos e,div_le_iff₀ e]
    exact p.mass

theorem cone (a : -R ≤ L) (b : H ≤ R) (c : 0 ≤ R) : Cone R C J f := by
    have u := p.center 0 R (by simpa) (by simpa) c
    rw [zero_mul,sub_zero] at u
    exact ⟨p.pos,abs_le.mpr ⟨by linarith only [p.low,mul_le_mul_of_nonneg_right a p.pos],
        p.high.trans (mul_le_mul_of_nonneg_right b p.pos)⟩,p.mass,u⟩

theorem relax (i : x ≤ L) (j : H ≤ y) (k : C ≤ B) : Box x y B J f := by
    refine ⟨p.pos,(mul_le_mul_of_nonneg_right i p.pos).trans p.low,
        p.high.trans (mul_le_mul_of_nonneg_right j p.pos),p.mass,?_⟩
    intro m R a b c
    exact (p.center m R (a.trans i) (j.trans b) c).trans
        (mul_le_mul_of_nonneg_right (add_le_add k le_rfl) p.pos)

theorem add (q : Box L H C J g) : Box L H C J (f+g) := by
    refine ⟨add_nonneg p.pos q.pos,?_,?_,?_,?_⟩
    · rw [Flux.mass_add,Flux.first_add,mul_add]
      exact add_le_add p.low q.low
    · rw [Flux.mass_add,Flux.first_add,mul_add]
      exact add_le_add p.high q.high
    · rw [Flux.mass_add,Flux.dm_add,mul_add]
      exact (abs_add_le _ _).trans (add_le_add p.mass q.mass)
    intro h R a b c
    rw [Flux.mass_add,Flux.dn_add,Flux.dm_add,mul_add,add_sub_add_comm,mul_add]
    exact (abs_add_le _ _).trans (add_le_add (p.center h R a b c) (q.center h R a b c))

omit p in
theorem centered (e : 0 < f.mass) :
        |f.rate| * f.mass = |f.dn-f.mean*f.dm| := by
    have u : f.rate*f.mass = f.dn-f.mean*f.dm := by
        rw [Flux.rate,Flux.mean]
        field_simp
    rw [← u,abs_mul,abs_of_pos e]

theorem rate (e : 0 < f.mass) (d : H-L ≤ R) : |f.rate| ≤ C+R*J := by
    obtain ⟨a,b⟩ := p.mean e
    apply le_of_mul_le_mul_right _ e
    rw [centered e]
    exact p.center _ _ (by linarith) (by linarith) (by linarith)

end Box

theorem exterior {m : Flux} (h : Span j) (l : Mix (f+g) m)
        (a : Pack .previous (j.strip .previous) y f)
        (b : Pack .current (j.strip .current) y g) (c : Pack .next (j.strip .next) y m)
        (w : v ∈ Icc 0 (0.054*j.E)) : Region outer (j.E+|y|) 1 v (f+g) m := by
    have d : 0 ≤ j.E := by linarith only [h.unit]
    have u := abs_nonneg y
    have k := h.unit.trans (le_add_of_nonneg_right u)
    have i : Box (-1.586*j.E) (1.107*j.E) 59 (123*(j.E+|y|)) (f+g) :=
        ((old_all h a).relax (by linarith only [h.first]) (by linarith only [d])
            (by norm_num)).add ((now_all h b).relax (by linarith only [d])
            (by linarith only [d]) (by norm_num))
    have o : Box (-1.586*j.E) (1.107*j.E) 59 (123*(j.E+|y|)) m :=
        (next_all h c).relax (by linarith only [d]) le_rfl le_rfl
    have s {z : ℝ} (e : z ∈ Icc (-1.586*j.E) (1.107*j.E)) :
            |z-v| ≤ 1.64*(j.E+|y|) := by
        obtain ⟨r,t⟩ := e
        rw [abs_le]
        constructor <;> linarith only [r,t,w.1,w.2,u,d]
    have t : 1.107*j.E - -1.586*j.E ≤ 2.70*(j.E+|y|) := by linarith only [u,d]
    have e : 59+2.70*(j.E+|y|)*(123*(j.E+|y|)) ≤ 334*1*(j.E+|y|)^2 := by
        linarith only [pow_le_pow_left₀ (by norm_num) k 2]
    refine ⟨l,cases_checked.1,k,le_rfl,?_,s (i.mean l.base),s ((i.add o).mean l.total),
        (i.rate l.base t).trans e,(o.rate l.extra t).trans e,?_⟩
    · obtain ⟨r,z⟩ := i.mean l.base
      obtain ⟨x,y₀⟩ := o.mean l.extra
      change _ ≤ 2.70*(j.E+|y|)
      rw [abs_le]
      constructor <;> linarith only [r,z,x,y₀,t]
    exact (abs_sub _ _).trans ((add_le_add (o.log l.extra) (i.log l.base)).trans_eq
        (by unfold outer; dsimp; ring))
end Charge

end Lateral.Distant

namespace Lateral.Distant

open Ribbon

namespace Charge

variable {j k : View} {D E t x y u v z d a b c : ℝ} {f g : Flux} {r : Bool}

open Occupied Panel

variable {i : Part} {s : Strip} {A V : Node} {w L H J M : ℝ}

/-! Sharpen the current derivative with a separate charge for the
preceding band, weighted by its posterior fraction. -/

theorem interior {m : Flux} (h : Span j) (l : Mix (f+g) m) (e : y ∈ Icc 0 j.E)
        (a : Pack .previous (j.strip .previous) y f)
        (b : Pack .current (j.strip .current) y g) (c : Pack .next (j.strip .next) y m)
        (u : f.mass ≤ 0.00001*g.mass) (w : v ∈ Icc 0 (0.054*j.E)) :
        Front.Inside j.E v (f+g) m := by
    have i := old_inner h e a
    have k := now_inner h e b
    have o := next_left h e.2 le_rfl (by linarith only [e.1]) c
    have d : 0 ≤ j.E := by linarith only [h.unit]
    have p : Box (-j.D) (0.054*j.E) 1.42 (3.7*j.E) (f+g) :=
        (i.relax le_rfl (by linarith only [d]) (by norm_num)).add
            (k.relax (by linarith only [h.dist]) le_rfl le_rfl)
    have X := (p.mean l.base).2
    have Y : -(0.00002*j.E) ≤ (f+g).mean := by
        rw [Flux.mean,le_div_iff₀ l.base,Flux.first_add,Flux.mass_add]
        linarith only [i.low,k.low,mul_le_mul_of_nonneg_right h.first i.pos,
            mul_le_mul_of_nonneg_left u d,mul_nonneg d i.pos,mul_nonneg d k.pos]
    refine ⟨l,h.unit,?_,?_,?_,?_,?_⟩
    · rw [abs_le]
      constructor <;> linarith only [X,Y,d,w.1,w.2]
    · rw [abs_le]
      obtain ⟨r,s⟩ := o.mean l.extra
      constructor <;> linarith only [X,Y,d,r,s]
    · apply le_of_mul_le_mul_right _ l.base
      rw [Box.centered l.base,Flux.dn_add,Flux.dm_add,mul_add,add_sub_add_comm]
      have A := i.center (f+g).mean (1.64*j.E) (by linarith only [X,h.first])
          (by linarith only [Y,d]) (by positivity)
      have B := k.center (f+g).mean (0.055*j.E) (by linarith only [X,d])
          (by linarith only [Y,d]) (by positivity)
      refine (abs_add_le _ _).trans ((add_le_add A B).trans ?_)
      rw [Flux.mass_add]
      have S := pow_le_pow_left₀ (by norm_num) h.unit 2
      linarith only [mul_le_mul_of_nonneg_left u (sq_nonneg j.E),
          mul_le_mul_of_nonneg_right S i.pos,mul_le_mul_of_nonneg_right S k.pos,k.pos]
    · exact (o.rate l.extra (show 1.107*j.E-j.E ≤ 0.107*j.E by linarith)).trans_eq
          (by ring)
    linarith only [abs_sub (logSpeed m) (logSpeed (f+g)),o.log l.extra,p.log l.base,d]

/-! A comparison principle for the observation mass. Each test at a
fixed source point is integrated on the physical open interval. -/

theorem Pack.linear (p : Pack i s y f) (e : s.L < s.R) (l : ℝ)
        {F : ℝ → ℝ} (c : Continuous F)
        (h : ∀ x ∈ Icc s.L s.R, ∀ v ∈ Icc s.offset (s.offset+(x-s.L)/23),
            l*phi (y-v) ≤ F x) :
        l*f.mass ≤ ∫ x in Ioo s.L s.R, F x ∂source := by
    obtain ⟨M,_,p⟩ := p
    have b : Continuous (mix s.L s.R) := by unfold mix; fun_prop
    rw [affine F e]
    have i := integ ((continuous_const.mul (sourcePDF_cont.comp b)).mul
        (c.comp b)).continuousOn (f := fun w => (s.R-s.L)*sourcePDF (mix s.L s.R w)*
            F (mix s.L s.R w))
    have k := p (l,0,0,0) 0 _ i (by
        intro w A V r
        have a : A.x ∈ Icc s.L s.R := r.source.symm ▸ mix_mem e.le r.unit
        have u := r.signal
        rw [show s.length*w = A.x-s.L by rw [r.source]; unfold mix Strip.length; ring] at u
        have v := mul_le_mul_of_nonneg_left (h _ a _ u)
            (mul_nonneg (sub_nonneg.mpr e.le) (sourcePDF_pos A.x).le)
        simp only [Flux.dot,Flux.mass,Flux.first,Flux.dm,Flux.dn,particle,intensity,
            ← r.source,r.width,Strip.length]
        linarith only [v])
    simpa [Flux.dot,Flux.mass,Flux.first,Flux.dm,Flux.dn] using k

theorem Pack.floor (p : Pack i s y f) (e : s.L < s.R)
        {F : ℝ → ℝ} (c : Continuous F)
        (h : ∀ x ∈ Icc s.L s.R, ∀ v ∈ Icc s.offset (s.offset+(x-s.L)/23),
            F x ≤ phi (y-v)) :
        (∫ x in Ioo s.L s.R, F x ∂source) ≤ f.mass := by
    have a := p.linear e (-1) c.neg (fun x m v w => by simpa using h x m v w)
    simpa only [neg_one_mul,Pi.neg_apply,integral_neg,neg_le_neg_iff] using a

theorem Pack.cap (p : Pack i s y f) (e : s.L < s.R)
        (h : ∀ x ∈ Icc s.L s.R, ∀ v ∈ Icc s.offset (s.offset+(x-s.L)/23),
            |a| ≤ |y-v|) : f.mass ≤ survival s.L*phi a := by
    have g := p.linear e 1 (continuous_const (y := phi a))
        (fun x m v w => by simpa using phi_mono (h x m v w))
    rw [one_mul,setIntegral_const,smul_eq_mul] at g
    change f.mass ≤ Shape.mass s.L s.R * phi a at g
    rw [Cal.mass_tail e.le] at g
    exact g.trans (mul_le_mul_of_nonneg_right (sub_le_self _ (survival_pos _).le)
        (phi_pos _).le)

theorem Pack.pos (p : Pack i s y f) (e : s.L < s.R) : 0 < f.mass := by
    let b := |y-s.offset|+(s.R-s.L)/23
    have k : 0 ≤ b := add_nonneg (abs_nonneg _) (div_nonneg
        (sub_nonneg.mpr e.le) (by norm_num))
    have m := p.floor e (continuous_const (y := phi b)) (by
        intro x d v w
        apply phi_mono
        rw [abs_of_nonneg k,abs_le]
        unfold b
        constructor <;> linarith only [w.1,w.2,d.1,d.2,neg_le_abs (y-s.offset),
            le_abs_self (y-s.offset)])
    rw [setIntegral_const,smul_eq_mul] at m
    change Shape.mass s.L s.R * phi b ≤ f.mass at m
    rw [Cal.mass_tail e.le] at m
    exact (mul_pos (sub_pos.mpr (survival_strict e)) (phi_pos b)).trans_le m

/-! Lower density from a tangent exponential and the first two
physical excess moments. The full ray bounds both debits, while
the positive constant term retains only the mass inside the strip. -/

def loss (L a x : ℝ) := a*(x-L)/23+(x-L)^2/(2*23^2)

theorem loss_int (a L : ℝ) : Integrable (loss L a) source := by
    have m : Moderate (fun x => x-L) := moderate_id.sub (moderate_const L)
    exact ((((m.integrable 0 25).const_mul a).div_const _).add
        ((m.sq.integrable 0 25).div_const _))

theorem loss_price (q : 31.97 ≤ L) (H : ℝ) (z : 0 ≤ a) (d : 25 ≤ 0.999*b*23*L) :
        (∫ x in Ioo L H, loss L a x ∂source) ≤ survival L*(0.999*b*a+0.002) := by
    have v : 0 < L := by linarith only [q]
    have t : 0 ≤ Excess.raw L := integral_nonneg fun x => sq_nonneg _
    have m := (le_div_iff₀ v).mp (Excess.mean_le v)
    have n : Excess.mean L-L ≤ 0.999*b*23 := by
        exact le_of_mul_le_mul_right (m.trans d) v
    have y : Excess.mean L-L ≤ 0.79 := by
        linarith only [mul_le_mul_of_nonneg_right q (sub_nonneg.mpr (Excess.mean_ge L)),m]
    have u : Excess.raw L ≤ 1.25 := by
        linarith only [mul_le_mul_of_nonneg_right q t,Excess.moment_bound L,y]
    refine (setIntegral_mono_set (s := Ioo L H) ((loss_int a L).integrableOn (s := Ioi L))
        ?_ (.of_forall (fun _ h => h.1))).trans ?_
    · filter_upwards [ae_restrict_mem measurableSet_Ioi] with x h
      have i := sub_nonneg.mpr (mem_Ioi.mp h).le
      unfold loss
      positivity
    rw [← Excess.physical]
    apply mul_le_mul_of_nonneg_left _ (survival_pos _).le
    have i : Moderate (fun x => x-L) := moderate_id.sub (moderate_const L)
    unfold loss
    rw [integral_add (((Excess.moderate L i).const_mul a).div_const _)
        ((Excess.moderate L i.sq).div_const _),integral_div,integral_div,integral_const_mul,
        Excess.average]
    unfold Excess.raw at u
    linarith only [u,mul_le_mul_of_nonneg_right n z]

theorem tangent (e : 0 ≤ a) (j : -(y-u) ≤ a) (k : v ∈ Icc u (u+(x-L)/23)) :
        phi (y-u)*Real.exp (-(b*a))*(1+b*a-loss L a x) ≤ phi (y-v) := by
    have w : (v-u)^2 ≤ ((x-L)/23)^2 :=
        pow_le_pow_left₀ (sub_nonneg.mpr k.1) (by linarith only [k.2]) _
    have r : 1+b*a-loss L a x ≤ Real.exp ((y-u)^2/2+b*a-(y-v)^2/2) := by
        apply le_trans _ (Real.add_one_le_exp _)
        unfold loss
        linarith only [w,mul_le_mul_of_nonneg_right j (sub_nonneg.mpr k.1),
            mul_le_mul_of_nonneg_left k.2 e]
    refine (mul_le_mul_of_nonneg_left r (mul_nonneg (phi_pos _).le (Real.exp_pos _).le)).trans_eq ?_
    rw [phi_exp (y-u),phi_exp (y-v),mul_assoc,mul_assoc,← Real.exp_add,← Real.exp_add]
    congr 2
    ring

theorem lower (p : Pack i s y f) (q : 31.97 ≤ s.L) (e : s.L < s.R)
        (o : 8.32 ≤ exponent s.L s.R)
        (z : 0 ≤ a) (j : -(y-s.offset) ≤ a) (n : 0 ≤ b) (d : 25 ≤ 0.999*b*23*s.L) :
        0.995*survival s.L*phi (y-s.offset)*Real.exp (-(b*a)) ≤ f.mass := by
    have m : survival s.R ≤ 0.001*survival s.L := by
        refine (div_le_iff₀ (survival_pos _)).mp ((survival_fall e.le).trans ?_)
        exact (disc 8 (v := 0) le_rfl (by norm_num; linarith only [o])).trans (by norm_num [denom])
    have a₀ := p.floor e (F := fun x =>
        phi (y-s.offset)*Real.exp (-(b*a))*(1+b*a-loss s.L a x))
        (by unfold loss; fun_prop) (fun _ _ _ k => tangent z j k)
    rw [integral_const_mul,integral_sub (integrable_const _)
        (loss_int a _).integrableOn,setIntegral_const,smul_eq_mul] at a₀
    have i := loss_price q s.R z d
    have k : 0.995*survival s.L ≤ Shape.mass s.L s.R*(1+b*a)-
            (∫ x in Ioo s.L s.R, loss s.L a x ∂source) := by
        rw [Cal.mass_tail e.le]
        linarith only [i,m,mul_le_mul_of_nonneg_right m (mul_nonneg n z),survival_pos s.L]
    refine le_trans ?_ a₀
    exact le_trans (by apply le_of_eq; ring)
        (mul_le_mul_of_nonneg_left k (mul_nonneg (phi_pos _).le (Real.exp_pos _).le))

/-! Convert the two excess estimates into likelihood bounds. Negative
observations are compared to the value at zero before integration. -/

theorem buffer (p : 0 < x) (h : 0.995*x*Real.exp (-a) ≤ y) :
        x ≤ 1.01*Real.exp a*y := by
    have m := mul_le_mul_of_nonneg_left h (show 0 ≤ 1.01*Real.exp a by positivity)
    rw [show 1.01*Real.exp a*(0.995*x*Real.exp (-a)) =
        (1.01*0.995)*x*(Real.exp a*Real.exp (-a)) by ring,← Real.exp_add,add_neg_cancel,
        Real.exp_zero] at m
    linarith only [m,p]

theorem Span.early (h : Span j) : 8.32 ≤ exponent j.S j.T := by
    unfold exponent
    linarith only [mul_le_mul h.past (show 72 ≤ j.T+j.S by linarith only [h.start,h.level])
        (by norm_num) (by linarith only [h.past])]

theorem previous_base (h : Span j) (k : Pack .previous (j.strip .previous) y f) :
        survival j.S*phi (y+j.D) ≤ 1.01*Real.exp (0.036*|y|)*f.mass := by
    have e : j.S < j.T := by linarith only [h.past]
    have b := lower k h.start e h.early (abs_nonneg y)
        (show -(y- -j.D) ≤ |y| by linarith only [h.dist,neg_le_abs y])
        (show (0:ℝ) ≤ 0.036 by norm_num) (by
            change 25 ≤ 0.999*0.036*23*j.S
            linarith only [h.start])
    simp only [View.strip,sub_neg_eq_add] at b
    exact buffer (mul_pos (survival_pos _) (phi_pos _)) (by rw [← mul_assoc]; exact b)

theorem current_base (h : Span j) (k : Pack .current (j.strip .current) y f)
        (z : 0 ≤ a) (g : -y ≤ a) :
        survival j.T*phi y ≤ 1.01*Real.exp (0.028*a)*f.mass := by
    have u : j.T < j.V := by linarith only [h.now]
    have b := lower k (show 31.97 ≤ j.T by linarith only [h.level]) u
        (le_trans (by norm_num) h.decay) z (by simpa [View.strip])
        (show (0:ℝ) ≤ 0.028 by norm_num) (by
            change 25 ≤ 0.999*0.028*23*j.T
            linarith only [h.level])
    simp only [View.strip,sub_zero] at b
    exact buffer (mul_pos (survival_pos _) (phi_pos _)) (by rw [← mul_assoc]; exact b)

theorem phi_tilt (y d : ℝ) : phi (y-d) = Real.exp (-d^2/2+d*y)*phi y := by
    rw [phi_exp (y-d),phi_exp y,mul_left_comm,← Real.exp_add]
    congr 2
    ring

theorem future_base (h : Span j) (p : Pack .current (j.strip .current) y f)
        (k : Pack .next (j.strip .next) y g) (e : y ≤ j.E) :
        g.mass ≤ Front.odds j.E (max y 0)*f.mass := by
    have x : j.T < j.V := by linarith only [h.now]
    have m : j.V < j.W := by linarith only [h.last]
    have n := k.cap m (a := y-j.E) (by
        intro z _ v w
        change v ∈ Icc j.E _ at w
        rw [abs_of_nonpos (sub_nonpos.mpr e),abs_of_nonpos (sub_nonpos.mpr (e.trans w.1))]
        linarith only [w.1])
    have s : survival j.V ≤ Real.exp (-13.9)*survival j.T :=
        (div_le_iff₀ (survival_pos _)).mp ((survival_fall x.le).trans
            (Real.exp_le_exp.mpr (neg_le_neg h.decay)))
    have a := current_base h p (le_max_right (-y) 0) (le_max_left _ _)
    have b := p.pos x
    refine n.trans ((mul_le_mul_of_nonneg_right s (phi_pos _).le).trans ?_)
    rw [phi_tilt,show Real.exp (-13.9)*survival j.T*(Real.exp (-j.E^2/2+j.E*y)*phi y) =
        Real.exp (-13.9)*Real.exp (-j.E^2/2+j.E*y)*(survival j.T*phi y) by ring]
    refine (mul_le_mul_of_nonneg_left a (by positivity)).trans ?_
    rw [← mul_assoc,← Real.exp_add,mul_left_comm,← Real.exp_add]
    apply mul_le_mul_of_nonneg_right _ b.le
    have d : (1.01:ℝ) ≤ Real.exp 0.01 := by linarith only [Real.add_one_le_exp 0.01]
    refine (mul_le_mul_of_nonneg_right d (Real.exp_pos _).le).trans ?_
    rw [← Real.exp_add,Front.odds,Real.exp_le_exp]
    rcases le_total y 0 with w|w
    · rw [max_eq_left (neg_nonneg.mpr w),max_eq_right w]
      linarith only [mul_le_mul_of_nonpos_right h.unit w,w]
    rw [max_eq_right (neg_nonpos.mpr w),max_eq_left w]
    linarith

/-! Control the earlier prior odds along the chord. Only the short
derivative path incurs a quadratic interpolation debit. The longer
secant uses the exact endpoint exponents. -/

theorem cross_price (h : Exact j) :
        exponent j.S j.T ≤ j.D^2/2-2.6*j.D+0.001 := by
    have i := endpoint h
    have u : 0 < j.D := by linarith only [i.dist]
    have a := lower_log_exp (show j.S < j.T by linarith only [i.past]) i.early
    rw [crossing_id u] at a
    linarith only [a,mul_le_mul_of_nonneg_left h.zone.here.cross.1 u.le]

theorem debit (q : Request j k u t z r) :
        z/t*(1-z/t)*((j.D-k.D)^2/2+(j.S-k.S)^2/50) ≤ 0.001 := by
    have e : t ≤ 0.01 ∨ z = 0 ∨ z = t := by
        have h := q.test
        split at h
        · exact .inl h
        exact .inr h
    rcases e with h|h|h
    · have a : |j.D-k.D| ≤ 0.011 := by
          unfold Triple.D
          rw [sub_sub_sub_comm]
          refine (abs_sub _ _).trans ?_
          linarith only [q.zones.current,q.zones.prior,h]
      have b : |j.S-k.S| ≤ 0.001 := by linarith only [q.zones.S,h]
      obtain ⟨c,d⟩ := cast_coeff q.zones.pos q.inside
      have m : z/t*(1-z/t) ≤ 1 :=
          mul_le_one₀ (by linarith only [d]) d (by linarith only [c])
      refine (mul_le_of_le_one_left (by positivity) m).trans ?_
      have A := pow_le_pow_left₀ (abs_nonneg _) a 2
      have B := pow_le_pow_left₀ (abs_nonneg _) b 2
      rw [sq_abs] at A B
      linarith only [A,B]
    · norm_num [h]
    norm_num [h,q.zones.pos.ne']

theorem crossing_frame (q : Request j k u t z r) :
        let w := frame j k t z
        exponent w.S w.T ≤ w.D^2/2-2.6*w.D+0.002 := by
    obtain ⟨c,d⟩ := cast_coeff q.zones.pos q.inside
    have m := mul_le_mul_of_nonneg_left (cross_price q.zones.lhs) c
    have n := mul_le_mul_of_nonneg_left (cross_price q.zones.rhs) d
    have h := mul_nonneg (mul_nonneg c d) (sq_nonneg (j.T-k.T))
    intro w
    unfold w
    rw [frame_D]
    simp only [frame,exponent,Ribbon.cast_eq] at m n ⊢
    linarith only [m,n,h,debit q]

theorem hazard (h : Span j) :
        survival j.S ≤ Real.exp (exponent j.S j.T+0.5)*survival j.T := by
    have s : 0 < j.S := by linarith only [h.start]
    have t : 0 < j.T := by linarith only [h.level]
    have l : j.T+25/j.T ≤ 1.5*j.S := by
        have v : 25/j.T ≤ 1 := (div_le_iff₀ t).mpr (by linarith only [h.level])
        linarith only [v,h.start,h.back,h.short]
    have k : sourcePDF j.S = Real.exp (exponent j.S j.T)*sourcePDF j.T := by
        rw [sourcePDF_exp j.S,sourcePDF_exp j.T,mul_left_comm,← Real.exp_add]
        congr 2
        unfold exponent
        ring
    have a := mills_upper s.le
    rw [k,mul_left_comm] at a
    apply le_of_mul_le_mul_right _ s
    refine a.trans ((mul_le_mul_of_nonneg_left (Excess.mills t) (Real.exp_pos _).le).trans ?_)
    have g : j.T+25/j.T ≤ Real.exp 0.5*j.S := l.trans (mul_le_mul_of_nonneg_right
        (by linarith only [Real.add_one_le_exp 0.5]) s.le)
    exact (mul_le_mul_of_nonneg_left
        (mul_le_mul_of_nonneg_left g (survival_pos j.T).le)
        (Real.exp_pos _).le).trans_eq (by rw [Real.exp_add]; ring)

theorem prior_ratio (q : Request j k u t z r) :
        let w := frame j k t z
        survival w.S ≤ Real.exp (w.D^2/2-2.5*w.D)*survival w.T := by
    intro w
    have m : Span w := span q
    have i : exponent w.S w.T ≤ w.D^2/2-2.6*w.D+0.002 := crossing_frame q
    exact (hazard m).trans (mul_le_mul_of_nonneg_right
        (Real.exp_le_exp.mpr (by linarith only [i,m.dist])) (survival_pos _).le)

/-! Upper price of the preceding likelihood. The exponential tilt
is paid by decreasing the Gaussian decay rate to S/40. -/

theorem shifted_density {L D x : ℝ} (p : L ≤ x) (k : D ≤ 0.30*L) (h : 0 ≤ L) :
        sourcePDF x*Real.exp (D*(x-L)/23) ≤
        sourcePDF L*Real.exp (-(-L/40*L))*Real.exp (-L/40*x) := by
    rw [sourcePDF_exp x,sourcePDF_exp L,mul_assoc,mul_assoc,mul_assoc,
        ← Real.exp_add,← Real.exp_add,← Real.exp_add]
    apply mul_le_mul_of_nonneg_left _ (sourcePDF_pos _).le
    apply Real.exp_le_exp.mpr
    linarith only [sq_nonneg (x-L),mul_le_mul_of_nonneg_right k (sub_nonneg.mpr p),
        mul_nonneg h (sub_nonneg.mpr p)]

theorem tilt_limit (k : D ≤ 0.30*L) (h : 31.97 ≤ L) (H : ℝ) :
        (∫ x in Ioo L H, Real.exp (D*(x-L)/23) ∂source) ≤ 2*survival L := by
    have u : 0 < L := by linarith only [h]
    have e : -L/40 < 0 := by linarith only [u]
    have K := mul_pos (sourcePDF_pos L) (Real.exp_pos (-(-L/40*L)))
    have i := (integrableOn_exp_mul_Ioi e L).const_mul
        (sourcePDF L*Real.exp (-(-L/40*L)))
    have s : Ioo L H ⊆ Ioi L := fun _ a => a.1
    rw [source_integral measurableSet_Ioo]
    have m : Continuous (fun x => sourcePDF x*Real.exp (D*(x-L)/23)) :=
        sourcePDF_cont.mul (by fun_prop)
    refine (setIntegral_mono_on (m.integrableOn_Icc.mono_set Ioo_subset_Icc_self)
        (IntegrableOn.mono_set i s) measurableSet_Ioo
        (fun _ b => shifted_density b.1.le k u.le)).trans
        ((setIntegral_mono_set i (.of_forall (fun _ => mul_nonneg K.le (Real.exp_pos _).le))
            (.of_forall s)).trans ?_)
    rw [integral_const_mul,integral_exp_mul_Ioi e]
    have t : 25/L ≤ 0.25*L := by
        rw [div_le_iff₀ u]
        linarith only [pow_le_pow_left₀ (by norm_num) h 2]
    rw [show sourcePDF L*Real.exp (-(-L/40*L))*(-Real.exp (-L/40*L)/(-L/40)) =
        40*sourcePDF L/L by rw [Real.exp_neg]; field_simp]
    rw [div_le_iff₀ u]
    linarith only [Excess.mills u,mul_le_mul_of_nonneg_left t (survival_pos L).le]

theorem previous_cap (h : Span j) (e : 0 ≤ y)
        (p : Pack .previous (j.strip .previous) y f) :
        f.mass ≤ 2*survival j.S*(Real.exp (-j.D^2/2)*phi y) := by
    have t : j.S < j.T := by linarith only [h.past]
    have k := p.linear t 1 (F := fun x =>
        Real.exp (-j.D^2/2)*phi y*Real.exp (j.D*(x-j.S)/23)) (by fun_prop) (by
        intro x u v w
        change x ∈ Icc j.S j.T at u
        change v ∈ Icc (-j.D) (-j.D+(x-j.S)/23) at w
        have a : v ≤ 0 := by linarith only [w.2,u.2,h.back,h.dist]
        dsimp only
        rw [one_mul,phi_tilt,mul_right_comm,← Real.exp_add]
        apply mul_le_mul_of_nonneg_right _ (phi_pos _).le
        apply Real.exp_le_exp.mpr
        linarith only [sq_nonneg (v+j.D),mul_nonpos_of_nonpos_of_nonneg a e,
            mul_le_mul_of_nonneg_left w.2 (show 0 ≤ j.D by linarith only [h.dist])])
    rw [one_mul,integral_const_mul] at k
    rw [mul_comm]
    exact k.trans (mul_le_mul_of_nonneg_left (tilt_limit h.short h.start j.T)
        (mul_nonneg (Real.exp_pos _).le (phi_pos _).le))

theorem fraction (q : Request j k u t z r) (e : 0 ≤ y)
        (p : Pack .previous ((frame j k t z).strip .previous) y f)
        (m : Pack .current ((frame j k t z).strip .current) y g) :
        f.mass ≤ 0.00001*g.mass := by
    let s := frame j k t z
    have h : Span s := span q
    have a := current_base h m le_rfl (neg_nonpos.mpr e)
    rw [mul_zero,Real.exp_zero,mul_one] at a
    have k : 0 < g.mass := m.pos (show s.T < s.V by linarith only [h.now])
    have w : Real.exp (-2.5*s.D) ≤ 0.000001 := by
        exact (disc 21 (v := 0) le_rfl (by norm_num; linarith only [h.dist])).trans
            (by norm_num [denom])
    refine (previous_cap h e p).trans ((mul_le_mul_of_nonneg_right
        (mul_le_mul_of_nonneg_left (prior_ratio q) (by norm_num : (0:ℝ) ≤ 2))
        (mul_nonneg (Real.exp_pos _).le (phi_pos _).le)).trans ?_)
    have b := mul_le_mul w a (mul_nonneg (survival_pos _).le (phi_pos _).le) (by norm_num)
    rw [show -2.5*s.D = (s.D^2/2-2.5*s.D)+ -s.D^2/2 by ring,Real.exp_add] at b
    dsimp only [s] at b
    linarith only [b,k]

/-! The next-band bill and the shared three-strip estimates. The
preceding band and the current one remain available as separate
positive references for the two subsequent additions. -/

theorem passed (q : Request j k u t z r) :
        let w := frame j k t z
        u ∈ Icc 0 (0.054*w.E) := by
    obtain ⟨a,b⟩ := cast_coeff q.zones.pos q.inside
    have i := span q
    intro w
    refine ⟨q.small.1,?_⟩
    have k : u ≤ (w.V-w.T)/23 := by
        simp only [w,frame,Ribbon.cast_eq]
        linarith only [mul_le_mul_of_nonneg_left q.small.2 a,
            mul_le_mul_of_nonneg_left q.other.2 b]
    unfold w at k ⊢
    linarith only [i.next,i.unit,k]

theorem reference_bounds (q : Request j k u t z r) :
        let w := frame j k t z
        w.b ≤ 15.55*w.D ∧ w.T ≤ w.b := by
    obtain ⟨a,b⟩ := cast_coeff q.zones.pos q.inside
    have at_end {j : View} (h : Exact j) :
            j.b ≤ 15.55*j.D ∧ j.T ≤ j.b := by
        have i := h.zone.here
        have d := i.offset
        unfold Triple.h at d
        exact ⟨by linarith only [d.2,i.scale.2],by linarith only [d.1,i.distance.1]⟩
    have l := at_end q.zones.lhs
    have m := at_end q.zones.rhs
    intro w
    unfold w
    rw [frame_D]
    simp only [frame,Ribbon.cast_eq]
    exact ⟨by linarith only [mul_le_mul_of_nonneg_left l.1 a,
        mul_le_mul_of_nonneg_left m.1 b],add_le_add (mul_le_mul_of_nonneg_left l.2 a)
            (mul_le_mul_of_nonneg_left m.2 b)⟩

theorem front (q : Request j k u t z r) (o : Item) :
        Toll (nextSupport j k t z) u r o (nextBill.price u r o) := by
    let w := frame j k t z
    have h : Span w := span q
    refine Front.full h.unit (passed q) ?_ r o
    rintro x _ m ⟨⟨f,g,i,a,rfl⟩,l⟩
    have b := pack q i
    have c := pack q a
    have d := pack q l
    have K : 0 < f.mass := b.pos (show w.S < w.T by linarith only [h.past])
    have J : Mix (f+g) m := ⟨add_pos K (c.pos (show w.T < w.V by linarith only [h.now])),
        d.pos (show w.V < w.W by linarith only [h.last])⟩
    have s (t : x ≤ w.E) : m.mass ≤ Front.odds w.E (max x 0)*(f+g).mass :=
        (future_base h c d t).trans (mul_le_mul_of_nonneg_left
            (le_add_of_nonneg_left K.le) (Real.exp_pos _).le)
    refine ⟨J,h.unit,fun _ v => exterior h J b c d v,?_,?_⟩
    · intro e
      simpa only [max_eq_right e.le] using s (by linarith only [e,h.unit])
    intro e
    exact ⟨by simpa only [max_eq_left e.1] using s e.2,
        fun _ v => interior h J e b c d (fraction q e.1 b c) v⟩

structure Base (j : View) (y : ℝ) (f : Flux) : Prop where
    pos : 0 < f.mass
    score : History.range j.D y f
    old : survival j.S*phi (y+j.D) ≤ 1.01*Real.exp (0.036*|y|)*f.mass
    now : survival j.T*phi y ≤ 1.01*Real.exp (0.028*|y|)*f.mass

theorem base (q : Request j k u t z r) (l : Three j k t z y f) :
        Base (frame j k t z) y f := by
    obtain ⟨f,g,m,i,c,d,rfl⟩ := l
    let w := frame j k t z
    have h : Span w := span q
    have j₀ := pack q i
    have k₀ := pack q c
    have u₀ := pack q d
    have K : 0 < f.mass := j₀.pos (show w.S < w.T by linarith only [h.past])
    have L : 0 < g.mass := k₀.pos (show w.T < w.V by linarith only [h.now])
    have M : 0 < m.mass := u₀.pos (show w.V < w.W by linarith only [h.last])
    have A : 0 ≤ 20*w.D := by linarith only [h.dist]
    have B : 0 ≤ 123*(w.E+|y|) := by linarith only [h.unit,abs_nonneg y]
    have C : 123*(w.E+|y|) ≤ 1800*(w.D+|y|) := by
        linarith only [h.second,h.dist,abs_nonneg y]
    have P := (old_all h j₀).cone (by linarith only [h.dist] : -(20*w.D) ≤ -w.D) A A
    have Q := (now_all h k₀).cone (by linarith only [A] : -(20*w.D) ≤ 0)
        (by linarith only [h.second,h.dist]) A
    have R := (next_all h u₀).cone (by linarith only [A,h.unit] : -(20*w.D) ≤ w.E)
        (by linarith only [h.second,h.dist]) A
    refine ⟨add_pos (add_pos K L) M,((P.mono A B le_rfl (by norm_num) C).add
        (Q.mono A B le_rfl (by norm_num) C)).add (R.mono A B le_rfl le_rfl C),?_,?_⟩
    · refine (previous_base h j₀).trans (mul_le_mul_of_nonneg_left ?_ (by positivity))
      simp only [Flux.mass_add]
      linarith only [L,M]
    refine (current_base h k₀ (abs_nonneg _) (neg_le_abs _)).trans
        (mul_le_mul_of_nonneg_left ?_ (by positivity))
    simp only [Flux.mass_add]
    linarith only [K,M]

end Charge

end Lateral.Distant

end

end Witsenhausen.Anchor
