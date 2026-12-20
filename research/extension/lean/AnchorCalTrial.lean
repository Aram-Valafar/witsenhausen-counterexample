import AnchorCalMoments

/-! Explicit scalar integrands for a trial pair. Scaling and translation
of the fitted observation rule are proved here so that the numerical data
need only contain normalized trial quadratures. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cal

variable {a b u : ℝ → ℝ} {m n l r L R : ℝ}

def den (a : ℝ → ℝ) (y : ℝ) := avg (fun t => phi (y-a t))
def num (a : ℝ → ℝ) (y : ℝ) := avg (fun t => a t * phi (y-a t))

def solo (a : ℝ → ℝ) (y : ℝ) := num a y / den a y
def fit (m n : ℝ) (a b : ℝ → ℝ) (y : ℝ) :=
    (m*num a y + n*num b y) / (m*den a y + n*den b y)

def Rbar (a d : ℝ → ℝ) := avg (fun t => risk d (a t))
def G (a d : ℝ → ℝ) (t : ℝ) := moment true d (a t) / 2

def joint (m n : ℝ) (a b : ℝ → ℝ) :=
    m * Rbar a (fit m n a b) + n * Rbar b (fit m n a b)

def shift (a : ℝ → ℝ) (c : ℝ) (t : ℝ) := a t+c

theorem Arc.den (h : Arc a l r) (p : 0 < m) (y : ℝ) :
        (h.law p).den y = m * Cal.den a y := h.eval p (by fun_prop)

theorem Arc.num (h : Arc a l r) (p : 0 < m) (y : ℝ) :
        (h.law p).num y = m * Cal.num a y := h.eval p (by fun_prop)

theorem Arc.solo_eq (h : Arc a l r) (p : 0 < m) : (h.law p).predict = Cal.solo a := by
    ext y
    rw [Cloud.predict,h.num,h.den,mul_div_mul_left _ _ p.ne']
    rfl

theorem Arc.fit_eq (h : Arc a l r) (k : Arc b L R) (p : 0 < m) (q : 0 < n) :
        ((h.law p).merge (k.law q)).predict = Cal.fit m n a b := by
    ext y
    rw [Cloud.predict,Cloud.merge_num,Cloud.merge_den,h.num,k.num,h.den,k.den]
    rfl

theorem Arc.solo_mod (h : Arc a l r) : Moderate (solo a) :=
    h.solo_eq zero_lt_one ▸ (h.within zero_lt_one).bounded_predict

theorem Arc.fit_mod (h : Arc a l r) (k : Arc b L R) (p : 0 < m) (q : 0 < n) :
        Moderate (fit m n a b) := by
    rw [← h.fit_eq k p q]
    exact ((h.within p).merge (k.within q)).bounded_predict

theorem Arc.area (h : Arc a l r) (p : 0 < m) {d : ℝ → ℝ} (e : Moderate d) :
        (h.law p).area d = m * Rbar a d :=
    h.eval p (risk_differentiable e).continuous.measurable

theorem Arc.single_D (h : Arc a l r) (p : 0 < m) :
        (h.law p).D = m * Rbar a (solo a) := by
    rw [Cloud.D,h.solo_eq,h.area p h.solo_mod]

theorem Arc.joint_D (h : Arc a l r) (k : Arc b L R) (p : 0 < m) (q : 0 < n) :
        ((h.law p).merge (k.law q)).D = Cal.joint m n a b := by
    have z := h.fit_mod k p q
    rw [Cloud.D,h.fit_eq,(h.within p).area_merge (k.within q) z,h.area p z,k.area q z]
    rfl

theorem Arc.shifted (h : Arc a l r) (c : ℝ) : Arc (Cal.shift a c) (l+c) (r+c) :=
    ⟨h.meas.add measurable_const,fun t ht =>
        ⟨add_le_add_right (h.band t ht).1 _,add_le_add_right (h.band t ht).2 _⟩,
        fun t ht => (h.cont t ht).add continuousAt_const⟩

theorem Arc.translate (h : Arc a l r) (c : ℝ) : solo (shift a c) = err (solo a) (-c) := by
    have j : ((h.shifted c).law zero_lt_one) = (h.law zero_lt_one).rebase (-c) := by
        apply Cloud.ext_measure
        simp only [law,Cloud.rebase,ENNReal.ofReal_one,one_smul]
        rw [Measure.map_map (by fun_prop) h.meas]
        simp [Function.comp_def]
        rfl
    rw [← (h.shifted c).solo_eq zero_lt_one,j,Cloud.predict_rebase,h.solo_eq]

theorem Arc.same_risk (h : Arc a l r) (c : ℝ) :
        Rbar (shift a c) (solo (shift a c)) = Rbar a (solo a) := by
    rw [Rbar,h.translate,risk_err]
    simp [shift,add_comm,Rbar]

theorem Arc.same_slope (h : Arc a l r) (c : ℝ) :
        G (shift a c) (solo (shift a c)) = G a (solo a) := by
    ext t
    rw [G,G,first_eq (h.shifted c).solo_mod,first_eq h.solo_mod,h.translate,
        velocity_err h.solo_mod]
    simp [shift,add_comm]

theorem fit_scale (a b : ℝ → ℝ) (m n : ℝ) {c : ℝ} (p : 0 < c) :
        fit (c*m) (c*n) a b = fit m n a b := by
    ext y
    rw [fit,fit,mul_assoc,mul_assoc,mul_assoc,mul_assoc,← mul_add,← mul_add,
        mul_div_mul_left _ _ p.ne']

theorem joint_scale (a b : ℝ → ℝ) (m n : ℝ) {c : ℝ} (p : 0 < c) :
        joint (c*m) (c*n) a b = c*joint m n a b := by
    rw [joint,joint,fit_scale a b m n p]
    ring

theorem small_G {d : ℝ → ℝ} (j : Small a) (k : Moderate d) : Small (G a d) := by
    unfold G
    rw [first_eq k]
    exact (j.comp (v := velocity d) (continuous_iff_continuousAt.mpr fun x =>
        (velocity_deriv k x).continuousAt)).div _

theorem work_eq {d : ℝ → ℝ} (a u : ℝ → ℝ) (k : Moderate d) :
        work a u d = 2*cross u (G a d) := by
    rw [work,cross,← avg_scale]
    apply avg_congr
    intro t
    rw [G,first_eq k]
    ring

theorem Arc.no_drift (h : Arc a l r) : avg (G a (solo a)) = 0 := by
    let p := (show (0:ℝ) < 1 from zero_lt_one)
    have k := (h.models p).work h p (Limit.constant
        (show Tendsto (fun _ : ℕ => (1:ℝ)) atTop (𝓝 1) from tendsto_const_nhds))
    simp only [mul_one,series,Weights.translate,h.solo_eq,one_mul] at k
    rw [work_eq _ _ h.solo_mod,cross] at k
    simp only [one_mul] at k
    exact by linarith only [tendsto_nhds_unique k tendsto_const_nhds]

end Cal

end

end Witsenhausen.Anchor
