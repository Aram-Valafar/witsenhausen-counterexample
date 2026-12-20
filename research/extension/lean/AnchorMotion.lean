import AnchorDraw

/-! The movement error from a rectangular cell equals a difference
of second moments and a linear functional of the signal. Monotone level
sets reduce that functional to scalar tests on subintervals of [0,1]. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Shape

variable {s : ℝ → ℝ} {a b l r : ℝ}

def moment (a b t : ℝ) := mass a b * Q a b t

def moment₂ (a b : ℝ) := mass a b * ∫ t, Q a b t ^ 2 ∂uniform

theorem moment_int (e : a < b) : Integrable (moment a b) uniform :=
    (Q_profile e).int.const_mul _

theorem cross_int (e : a < b) (h : Profile s l r) :
        Integrable (fun t => moment a b t * s t) uniform := by
    refine h.int.bdd_mul ((measurable_const.mul (Q_mono e).measurable).aestronglyMeasurable)
        ⟨‖mass a b‖ * max |a| |b|,?_⟩
    intro t
    rw [moment,norm_mul,Real.norm_eq_abs (Q a b t)]
    apply mul_le_mul_of_nonneg_left _ (norm_nonneg _)
    obtain ⟨p,q⟩ := Q_in e t
    exact abs_le.mpr ⟨le_trans (neg_le_neg (le_max_left _ _))
        ((neg_abs_le a).trans p),q.trans ((le_abs_self b).trans (le_max_right _ _))⟩

theorem travel_eq (e : a < b) (h : Profile s l r) :
        travel s a b = mass a b * (0.04 * ∫ t, s t^2 ∂uniform) + moment₂ a b * 0.04 -
            (∫ t, moment a b t*s t ∂uniform) * 0.08 := by
    have d (t : ℝ) : mass a b * (0.04 * (s t-Q a b t)^2) =
            s t^2 * (mass a b * 0.04) + Q a b t^2 * (mass a b * 0.04) -
                moment a b t*s t * 0.08 := by unfold moment; ring
    rw [travel,← integral_const_mul,← integral_const_mul]
    simp only [d]
    have j : Integrable (fun t => s t^2*(mass a b*0.04) +
            Q a b t^2*(mass a b*0.04)) uniform :=
        (h.square.mul_const _).add ((Q_profile e).square.mul_const _)
    rw [integral_sub j ((cross_int e h).mul_const _),
        integral_add (h.square.mul_const _) ((Q_profile e).square.mul_const _),
        integral_mul_const,integral_mul_const,integral_mul_const,moment₂]
    ring

namespace Draw

variable (x y : Draw)

def change₁ (a b t : ℝ) :=
    x.two y (fun i j => moment (coord i) (coord j) t) - moment a b t

def change₂ (a b : ℝ) :=
    x.two y (fun i j => moment₂ (coord i) (coord j)) - moment₂ a b

theorem change_int (u : a < b) (o : x.Ordered y) :
        Integrable (x.change₁ y a b) uniform :=
    (x.exchange₂ y (fun i j => moment (coord i) (coord j))
        (fun i j => moment_int (o i j))).1.sub (moment_int u)

theorem change_cross (u : a < b) (o : x.Ordered y) (h : Profile s l r) :
        (∫ t, s t*x.change₁ y a b t ∂uniform) =
            x.two y (fun i j => ∫ t, moment (coord i) (coord j) t*s t ∂uniform) -
                ∫ t, moment a b t*s t ∂uniform := by
    have k := x.exchange₂ y (fun i j t => moment (coord i) (coord j) t*s t)
        fun i j => cross_int (o i j) h
    rw [← k.2,← integral_sub k.1 (cross_int u h)]
    apply integral_congr_ae
    filter_upwards with t
    rw [change₁,mul₂,← sub_mul,mul_comm]

theorem movement (u : a < b) (o : x.Ordered y) (i : x.Centers a) (j : y.Centers b)
        (h : Profile s l r) :
        x.two y (fun p q => travel s (coord p) (coord q)) - travel s a b =
            0.04*x.change₂ y a b - 0.08*(∫ t, s t*x.change₁ y a b t ∂uniform) := by
    let f (p q : ℤ) := weight p q * (0.04 * ∫ t, s t^2 ∂uniform) +
        moment₂ (coord p) (coord q) * 0.04 -
        (∫ t, moment (coord p) (coord q) t*s t ∂uniform) * 0.08
    have e : x.two y (fun p q => travel s (coord p) (coord q)) = x.two y f :=
        le_antisymm (x.mono₂ y fun p q => (travel_eq (o p q) h).le)
            (x.mono₂ y fun p q => (travel_eq (o p q) h).ge)
    rw [e,travel_eq u h,change_cross x y u o h,change₂]
    unfold f
    rw [sub₂,add₂,mul₂,mul₂,mul₂,barycenter x y i j u o]
    ring

end Draw

theorem rank_upper (m : Monotone s) (v : ℝ) :
        ∃ q ∈ Icc (0:ℝ) 1, {t | v ≤ s t} =ᵐ[uniform] Ici q := by
    let A := insert 1 ({t | v ≤ s t} ∩ Ioo (0:ℝ) 1)
    have u : (1:ℝ) ∈ A := mem_insert _ _
    have k : (0:ℝ) ∈ lowerBounds A := by
        intro t e
        rcases e with rfl|e
        · exact zero_le_one
        exact e.2.1.le
    let q := sInf A
    refine ⟨q,⟨le_csInf ⟨1,u⟩ k,csInf_le ⟨0,k⟩ u⟩,?_⟩
    have t : Ioi q =ᵐ[uniform] Ici q := Ioi_ae_eq_Ici
    filter_upwards [uniform_ae,t] with x hx he
    apply propext
    constructor
    · intro f
      exact csInf_le ⟨0,k⟩ (show x ∈ A from .inr ⟨f,hx⟩)
    intro f
    have g : q < x := Eq.mpr he f
    obtain ⟨y,hy,w⟩ := exists_lt_of_csInf_lt (s := A) ⟨1,u⟩ g
    rcases hy with rfl|hy
    · exact (hx.2.not_gt w).elim
    exact le_trans hy.1 (m w.le)

def StepTest (x y : Draw) (a b l r debit : ℝ) : Prop :=
    ∀ q ∈ Icc (0:ℝ) 1,
        0.04*x.change₂ y a b - 0.08*((r-l)*(∫ t in Ici q, x.change₁ y a b t ∂uniform) +
            l*(∫ t, x.change₁ y a b t ∂uniform)) ≤ debit

theorem StepTest.sound {x y : Draw} {debit : ℝ} (d : StepTest x y a b l r debit)
        (u : a < b) (o : x.Ordered y) (i : x.Centers a) (j : y.Centers b)
        (h : Profile s l r) (m : Monotone s) (w : l ≤ r) :
        x.two y (fun p q => travel s (coord p) (coord q)) - travel s a b ≤ debit := by
    rw [x.movement y u o i j h]
    let f := x.change₁ y a b
    have v := x.change_int y u o
    rcases w.eq_or_lt with eq|p
    · subst r
      have e : (fun t => s t*f t) =ᵐ[uniform] fun t => l*f t := by
          filter_upwards [h.range] with t ht
          rw [le_antisymm ht.2 ht.1]
      have z := d 0 ⟨le_rfl,zero_le_one⟩
      rw [integral_congr_ae e,integral_const_mul]
      simpa only [sub_self,zero_mul,zero_add] using z
    let L := (12.5*(0.04*x.change₂ y a b-debit) - l*(∫ t, f t ∂uniform))/(r-l)
    have k (z : ℝ) (_ : z ∈ Ioc l r) : L ≤ ∫ t in {t | z ≤ s t}, f t ∂uniform := by
        obtain ⟨q,hq,e⟩ := rank_upper m z
        rw [setIntegral_congr_set e]
        apply (div_le_iff₀ (sub_pos.mpr p)).mpr
        unfold f
        linarith only [d q hq]
    have low := (layer_pay v h.measurable p.le h.range k).2
    unfold L at low
    rw [mul_div_cancel₀ _ (sub_pos.mpr p).ne'] at low
    unfold f at low
    linarith only [low]

end Shape

end

end Witsenhausen.Anchor
