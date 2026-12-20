import AnchorEndGap
import AnchorTailMass
import AnchorSeparation

/-! Dual bounds on scalar quadratures. The suprema are pointwise in the
integration variable. There are no measurable choice requirements on
the finite-dimensional optimization problems defining the envelopes. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Quad

def Below (μ : Measure ℝ) (S : ℝ → ℝ → Prop) (r : ℝ) : Prop :=
    ENNReal.ofReal r + (∫⁻ x, ⨅ u : {u // S x u}, ENNReal.ofReal (-u.val) ∂μ) ≤
    ENNReal.ofReal (-r) + (∫⁻ x, ⨆ u : {u // S x u}, ENNReal.ofReal u.val ∂μ)

def Hull (μ : Measure ℝ) (S : ℝ → ℝ → Prop) (r : ℝ) : Prop :=
    ∀ c : ℝ, Below μ (fun x u => ∃ v, S x v ∧ u = c*v) (c*r)

variable {μ : Measure ℝ} {S : ℝ → ℝ → Prop} {f : ℝ → ℝ} {r : ℝ}

theorem signed_finite (h : Integrable f μ) :
        (∫⁻ x, ENNReal.ofReal (f x) ∂μ) ≠ ⊤ := by
    refine ne_of_lt ((lintegral_mono (g := fun x => ‖f x‖ₑ) fun x => ?_).trans_lt
        h.hasFiniteIntegral)
    dsimp only
    rw [Real.enorm_eq_ofReal_abs]
    exact ENNReal.ofReal_le_ofReal (le_abs_self _)

theorem below (h : Integrable f μ) (s : ∀ᵐ x ∂μ, S x (f x))
        (e : r ≤ ∫ x, f x ∂μ) : Below μ S r := by
    refine le_trans (b := ENNReal.ofReal r + ∫⁻ x, ENNReal.ofReal (-f x) ∂μ)
        (add_le_add le_rfl (lintegral_mono_ae ?_)) ?_
    · filter_upwards [s] with x hx
      exact iInf_le _ (⟨f x,hx⟩ : {u // S x u})
    refine le_trans (b := ENNReal.ofReal (-r) + ∫⁻ x, ENNReal.ofReal (f x) ∂μ)
        ?_ (add_le_add le_rfl (lintegral_mono_ae ?_))
    · have n := signed_finite (f := fun x => -f x) h.neg
      have p := signed_finite h
      rw [integral_eq_lintegral_pos_part_sub_lintegral_neg_part h] at e
      rw [← ENNReal.toReal_le_toReal (ENNReal.add_ne_top.mpr ⟨ENNReal.ofReal_ne_top,n⟩)
          (ENNReal.add_ne_top.mpr ⟨ENNReal.ofReal_ne_top,p⟩),
          ENNReal.toReal_add ENNReal.ofReal_ne_top n, ENNReal.toReal_add ENNReal.ofReal_ne_top p,
          ENNReal.toReal_ofReal', ENNReal.toReal_ofReal']
      rcases le_total 0 r with hr|hr
      · rw [max_eq_left hr, max_eq_right (neg_nonpos.mpr hr)]
        linarith
      rw [max_eq_right hr, max_eq_left (neg_nonneg.mpr hr)]
      linarith
    filter_upwards [s] with x hx
    exact le_iSup (fun u : {u // S x u} => ENNReal.ofReal u.val) ⟨f x,hx⟩

theorem hull (h : Integrable f μ) (s : ∀ᵐ x ∂μ, S x (f x))
        (e : r = ∫ x, f x ∂μ) : Hull μ S r := by
    intro c
    refine below (h.const_mul c) ?_ ?_
    · filter_upwards [s] with x hx
      exact ⟨f x,hx,rfl⟩
    rw [integral_const_mul,e]

end Quad

namespace Panel

open Reference

/-! The same two affine pieces in both directions. The central split is
only for uniform indexing. Its two halves have the same Jacobian. -/

abbrev Edges := Bool → Index → ℝ

def low (t : Edges) (l : Bool) (i : Index) :=
    if i = 0 then -t (!l) 0 else t l (i-1)

def mid (t : Edges) := (t false 0 - t true 0)/2

def orient (l : Bool) (x : ℝ) := if l then -x else x

theorem orient_abs (l : Bool) (x : ℝ) : |orient l x| = |x| := by
    cases l <;> simp [orient]

theorem orient_sub (l : Bool) (x y : ℝ) :
        orient l x - orient l y = orient l (x-y) := by
    cases l <;> simp [orient,sub_eq_add_neg,add_comm]

def splitAt (i : Index) (u v : ℝ) :=
    if i = 0 then (u+v)/2 else u + (base i - prev i 0 - 1)

def start (i : Index) (r : Bool) (u v : ℝ) :=
    if r then splitAt i u v else u

def stop (i : Index) (r : Bool) (u v : ℝ) :=
    if r then v else splitAt i u v

def mix (a b z : ℝ) := a + (b-a)*z

def pos (i : Index) (r : Bool) (u v : ℝ) := mix (start i r u v) (stop i r u v)

def coord (i : Index) (r : Bool) := pos i r (prev i 0) (base i)

def jac (i : Index) (r : Bool) (u v z : ℝ) :=
    (stop i r u v - start i r u v)*sourcePDF (pos i r u v z)

def point (t : Edges) (l : Bool) (i : Index) (r : Bool) :=
    pos i r (low t l i) (t l i)

def wt (t : Edges) (l : Bool) (i : Index) (r : Bool) :=
    jac i r (low t l i) (t l i)

def Basic (t : Edges) : Prop := ∀ l i, |t l i - base i| ≤ initial i

def Valid (i : Index) (u v : ℝ) : Prop :=
    u < splitAt i u v ∧ splitAt i u v < v

theorem nominal_width (i : Index) : 6.5 < base i - prev i 0 := by
    have k : prev i 0 = (![-base 0,base 0,base 1,base ⟨2,by decide⟩,
            base ⟨3,by decide⟩,base ⟨4,by decide⟩]) i := by
        fin_cases i <;> simp only [prev,neg_zero,cut_zero] <;> rfl
    rw [k]
    fin_cases i <;> norm_num [base,Matrix.cons_val]

theorem valid_of_length {i : Index} {u v : ℝ} (h : base i - prev i 0 - 1 < v-u) :
        Valid i u v := by
    have j := nominal_width i
    unfold Valid splitAt
    split <;> constructor <;> linarith

theorem default_valid (i : Index) : Valid i (prev i 0) (base i) :=
    valid_of_length (by linarith)

variable {t : Edges} {i : Index} {r : Bool} {u v z x : ℝ}

theorem Basic.limit (h : Basic t) (l : Bool) (i : Index) : |t l i - base i| ≤ 0.0627 := by
    apply (h l i).trans
    fin_cases i <;> norm_num [initial,Matrix.cons_val]

theorem Basic.limits (h : Basic t) (l : Bool) (i : Index) :
        |low t l i - prev i 0| ≤ 0.0627 := by
    by_cases e : i = 0
    · subst i
      simp only [low,prev,if_true,neg_zero,cut_zero,neg_sub_neg,abs_sub_comm (base 0)]
      exact h.limit (!l) 0
    simpa [low,prev,e,cut_zero] using h.limit l (i-1)

theorem Basic.length (h : Basic t) (l : Bool) (i : Index) :
        6 ≤ t l i - low t l i ∧ base i - prev i 0 - 1 < t l i - low t l i := by
    obtain ⟨a,_⟩ := abs_le.mp (h.limit l i)
    obtain ⟨_,b⟩ := abs_le.mp (h.limits l i)
    constructor <;> linarith [nominal_width i]

theorem Basic.valid (h : Basic t) (l : Bool) (i : Index) : Valid i (low t l i) (t l i) :=
    valid_of_length (h.length l i).2

theorem Valid.range (h : Valid i u v) (r : Bool) :
        u ≤ start i r u v ∧ start i r u v < stop i r u v ∧ stop i r u v ≤ v := by
    cases r
    · exact ⟨le_rfl,h.1,h.2.le⟩
    exact ⟨h.1.le,h.2,le_rfl⟩

theorem mix_mem (h : u ≤ v) (m : z ∈ Icc (0:ℝ) 1) : mix u v z ∈ Icc u v := by
    unfold mix
    have k := sub_nonneg.mpr h
    exact ⟨le_add_of_nonneg_right (mul_nonneg k m.1),by linarith [mul_le_of_le_one_right k m.2]⟩

theorem cast_mem (h : Valid i u v) (r : Bool) (m : z ∈ Icc (0:ℝ) 1) :
        pos i r u v z ∈ Icc u v := by
    obtain ⟨a,b,c⟩ := h.range r
    exact Icc_subset_Icc a c (mix_mem b.le m)

theorem coord_mem (i : Index) (r : Bool) (m : z ∈ Icc (0:ℝ) 1) :
        coord i r z ∈ Icc (prev i 0) (base i) := cast_mem (default_valid i) r m

theorem mix_cover (h : u < v) (k : x ∈ Icc u v) :
        ∃ z ∈ Icc (0:ℝ) 1, mix u v z = x := by
    have p := sub_pos.mpr h
    refine ⟨(x-u)/(v-u),⟨div_nonneg (sub_nonneg.mpr k.1) p.le,?_⟩,?_⟩
    · rw [div_le_iff₀ p]
      linarith [k.2]
    rw [mix,mul_div_cancel₀ _ p.ne']
    ring

theorem Valid.cover (h : Valid i u v) (k : x ∈ Icc u v) :
        ∃ r z, z ∈ Icc (0:ℝ) 1 ∧ pos i r u v z = x := by
    rcases le_total x (splitAt i u v) with a|a
    · exact ⟨false,mix_cover h.1 ⟨k.1,a⟩⟩
    exact ⟨true,mix_cover h.2 ⟨a,k.2⟩⟩

theorem Valid.nom (h : Valid i u v) (r : Bool) (m : z ∈ Icc (0:ℝ) 1) :
        nominal i u v (pos i r u v z) = coord i r z := by
    have w := sub_pos.mpr (h.1.trans h.2)
    by_cases e : i = 0
    · cases r <;> simp [nominal,e,coord,pos,start,stop,mix,splitAt] <;>
          field_simp <;> ring
    have j : u + (base i - prev i 0 - 1) < v := by simpa [splitAt,e] using h.2
    have k : u < u + (base i - prev i 0 - 1) := by simpa [splitAt,e] using h.1
    cases r
    · have a := (mix_mem k.le m).2
      simp only [nominal,e,if_false,coord,pos,start,stop,Bool.false_eq_true,splitAt,if_pos a]
      unfold mix
      ring
    have a := (mix_mem j.le m).1
    have b := sub_pos.mpr j
    simp only [nominal,e,if_false,coord,pos,start,stop,if_true,splitAt]
    split
    · rename_i f
      rw [le_antisymm f a]
      have hz : z = 0 := by
          rw [mix,add_le_iff_nonpos_right] at f
          exact le_antisymm (nonpos_of_mul_nonpos_right f b) m.1
      rw [hz,mix]
      ring
    unfold mix
    field_simp
    ring

end Panel

namespace Panel

open Reference

variable {i : Index} {u v x y : ℝ} {p : Policy} {a : Chart} {f : ℝ → ℝ}

/-! Injectivity on each closed band, affine substitution, and integration
of both one-sided traces without double charging the endpoints. -/

theorem Valid.strict (h : Valid i u v) : StrictMono (nominal i u v) := by
    have d := sub_pos.mpr (h.1.trans h.2)
    intro x y k
    by_cases e : i = 0
    · simp only [nominal,e,if_true]
      apply add_lt_add_left
      apply div_lt_div_of_pos_right _ d
      exact mul_lt_mul_of_pos_right (by linarith) (by linarith [nominal_width (0:Index)])
    let s := u + (base i - prev i 0 - 1)
    have j : s < v := by simpa [splitAt,e] using h.2
    have w := sub_pos.mpr j
    simp only [nominal,e,if_false]
    by_cases b : y ≤ s
    · rw [if_pos (k.le.trans b),if_pos b]
      linarith
    rw [if_neg b]
    by_cases c : x ≤ s
    · rw [if_pos c]
      have q : (v-y)/(v-s) < 1 := by rw [div_lt_one w]; linarith
      dsimp [s] at q c
      linarith
    rw [if_neg c]
    exact sub_lt_sub_left (div_lt_div_of_pos_right (by linarith) w) _

theorem Valid.matching (h : Valid i u v) (g : Valid i x y) {b c : ℝ}
        (m : b ∈ Icc u v) (e : nominal i u v b = nominal i x y c) :
        ∃ r z, z ∈ Icc (0:ℝ) 1 ∧ pos i r u v z = b ∧ pos i r x y z = c := by
    obtain ⟨r,z,k,rfl⟩ := h.cover m
    exact ⟨r,z,k,rfl,g.strict.injective ((g.nom r k).trans ((h.nom r k).symm.trans e))⟩

theorem affine (f : ℝ → ℝ) (h : u < v) :
        (∫ x in Ioo u v, f x ∂source) =
        ∫ z, (v-u)*sourcePDF (mix u v z)*f (mix u v z) ∂Shape.uniform := by
    have c := (sub_pos.mpr h).ne'
    have a := intervalIntegral.integral_comp_add_mul (a := 0) (b := 1)
        (fun x => sourcePDF x*f x) c u
    rw [mul_zero,add_zero,mul_one,add_sub_cancel,smul_eq_mul,
        intervalIntegral.integral_of_le zero_le_one,intervalIntegral.integral_of_le h.le,
        integral_Ioc_eq_integral_Ioo (x := u)] at a
    simp only [source_integral measurableSet_Ioo f,Shape.uniform,mix,mul_assoc,
        integral_const_mul,a,mul_inv_cancel_left₀ c]

theorem interval_add (f : ℝ → ℝ) (h : u < x) (k : x < v)
        (m : IntegrableOn f (Ioo u v) source) :
        (∫ t in Ioo u v, f t ∂source) = (∫ t in Ioo u x, f t ∂source) +
            ∫ t in Ioo x v, f t ∂source := by
    have b : source.restrict (Ioo u x) + source.restrict (Ioo x v) =
            source.restrict (Ioo u v) := by
        rw [source_inside,source_inside,source_inside,
            ← Measure.restrict_union (by
                exact disjoint_left.mpr fun t ht hz => hz.1.not_ge ht.2) measurableSet_Ioc,
            Ioc_union_Ioc_eq_Ioc h.le k.le]
    rw [← b,integral_add_measure (m.mono_set (Ioo_subset_Ioo_right k.le))
        (m.mono_set (Ioo_subset_Ioo_left h.le))]

theorem Valid.parts (h : Valid i u v) (m : IntegrableOn f (Ioo u v) source) :
        (∫ t in Ioo u v, f t ∂source) =
        ∑ r : Bool, ∫ z, jac i r u v z * f (pos i r u v z) ∂Shape.uniform := by
    rw [interval_add f h.1 h.2 m,affine f h.1,affine f h.2,Fintype.sum_bool,add_comm]
    rfl

theorem trace_inside (p : Policy) (l : Bool) (k : x ∈ Ioo u v) :
        trace p l u v x = enc p l x := by rw [trace,if_neg k.1.ne',if_neg k.2.ne]

theorem trace_int (p : Policy) (l : Bool) (f : ℝ → ℝ) (u v : ℝ) :
        (∫ x in Ioo u v, f (enc p l x) ∂source) =
            ∫ x in Ioo u v, f (trace p l u v x) ∂source := by
    apply setIntegral_congr_fun measurableSet_Ioo
    intro x k
    dsimp only
    rw [trace_inside p l k]

theorem trace_finite {l : Bool} (m : Integrable (fun x => f (enc p l x)) source) (u v : ℝ) :
        IntegrableOn (fun x => f (trace p l u v x)) (Ioo u v) source := by
    apply m.restrict.congr
    filter_upwards [ae_restrict_mem measurableSet_Ioo] with x k
    rw [trace_inside p l k]

def sample (p : Policy) (a : Chart) (l : Bool) (i : Index) (r : Bool) (z : ℝ) :=
    trace p l (a.atPrev l i) (a.atCut l i) (point a.atCut l i r z)

theorem pieces (h : Basic a.atCut) (l : Bool) (i : Index)
        (m : Integrable (fun x => f (enc p l x)) source) :
        (∫ x in Ioo (a.atPrev l i) (a.atCut l i), f (enc p l x) ∂source) =
        ∑ r : Bool, ∫ z, wt a.atCut l i r z * f (sample p a l i r z) ∂Shape.uniform := by
    rw [trace_int]
    exact (h.valid l i).parts (trace_finite m _ _)

end Panel

end

end Witsenhausen.Anchor
