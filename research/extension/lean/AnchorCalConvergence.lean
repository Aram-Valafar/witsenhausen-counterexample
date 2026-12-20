import AnchorCalLimits

/-! Simultaneous convergence of Bayes costs, first variations and
centered remainders. The two sampled bands may have unequal masses. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cal

open Shape Weights

def variance (u : ℝ → ℝ) := avg (fun t => u t^2) - avg u ^ 2

def work (f u g : ℝ → ℝ) := avg (fun t => u t * velocity g (f t))

variable {P : ℕ → Cloud} {A : Cloud} {l r L R m n : ℝ} {x : Tab} {f g u : ℝ → ℝ}

theorem Models.moderate (a : Models P A) :
        Moderate A.predict ∧ ∀ i, Moderate (P i).predict := by
    obtain ⟨_,_,p,q⟩ := a.box
    exact ⟨p.bounded_predict,fun i => (q i).bounded_predict⟩

theorem Models.area (a : Models P A) (h : Arc f l r) (p : 0 < m) :
        Tendsto (fun i => (series p f i).area (P i).predict) atTop
            (𝓝 ((h.law p).area A.predict)) := by
    have t := (a.moment h.limit false).sum p
    change Tendsto (fun i => ∑ j, (weights p i).w j *
        risk (P i).predict (sample f i j)) atTop
        (𝓝 (m * avg (fun t => risk A.predict (f t)))) at t
    simp_rw [series,Weights.area]
    rw [Cloud.area,h.eval p (risk_differentiable a.moderate.1).continuous.measurable]
    exact t

theorem Models.work (a : Models P A) (h : Arc f l r) (p : 0 < m) (b : Limit x u) :
        Tendsto (fun i => ∑ j, (weights p i).w j * x i j *
            velocity (P i).predict (sample f i j)) atTop (𝓝 (m * Cal.work f u A.predict)) := by
    have t := a.moment h.limit true
    simp_rw [first_eq a.moderate.1,fun i => first_eq (a.moderate.2 i)] at t
    simp only [mul_assoc]
    exact (b.mul t).sum p

theorem Arc.D (h : Arc f l r) (p : 0 < m) :
        Tendsto (fun i => (series p f i).D) atTop (𝓝 (h.law p).D) :=
    (h.models p).area h p

theorem Arc.gradient (h : Arc f l r) (p : 0 < m) (b : Limit x u) :
        Tendsto (fun i => (weights p i).gradient (sample f i) (x i)) atTop
            (𝓝 (m * work f u (h.law p).predict)) := (h.models p).work h p b

theorem Arc.joint (h : Arc f l r) (k : Arc g L R) (p : 0 < m) (q : 0 < n) :
        Tendsto (fun i => ((series p f i).merge (series q g i)).D) atTop
            (𝓝 ((h.law p).merge (k.law q)).D) := by
    have a := (h.models p).merge (k.models q)
    have d := (a.area h p).add (a.area k q)
    have w (i : ℕ) : (series p f i).Within l r := (weights p i).within (h.range i)
    have z (i : ℕ) : (series q g i).Within L R := (weights q i).within (k.range i)
    simp_rw [Cloud.D,fun i => (w i).area_merge (z i) (a.moderate.2 i),
        (h.within p).area_merge (k.within q) a.moderate.1]
    exact d

theorem Arc.charge (h : Arc f l r) (k : Arc g L R) (p : 0 < m) (q : 0 < n) :
        Tendsto (fun i => (weights p i).charge (weights q i) (sample f i) (sample g i))
            atTop (𝓝 ((h.law p).C (k.law q))) :=
    ((h.joint k p q).sub ((h.D p).div_const 2)).sub ((k.D q).div_const 2)

def pairWork (m n : ℝ) (f g u v : ℝ → ℝ) (A B : Cloud) :=
    m * work f u (A.merge B).predict + n * work g v (A.merge B).predict -
        m * work f u A.predict/2 - n * work g v B.predict/2

theorem Arc.pairGrad {y : Tab} {v : ℝ → ℝ} (h : Arc f l r) (k : Arc g L R)
        (p : 0 < m) (q : 0 < n) (b : Limit x u) (d : Limit y v) :
        Tendsto (fun i => (weights p i).pairGrad (weights q i)
            (sample f i) (x i) (sample g i) (y i)) atTop
            (𝓝 (pairWork m n f g u v (h.law p) (k.law q))) := by
    have a := (h.models p).merge (k.models q)
    have j := (a.work h p b).add (a.work k q d)
    have t := (j.sub ((h.gradient p b).div_const 2)).sub ((k.gradient q d).div_const 2)
    simp only [Weights.pairGrad,Weights.gradient,Weights.merge,Fintype.sum_sum_type,Sum.elim_inl,Sum.elim_inr]
    exact t

theorem Limit.scatter (a : Limit x u) (p : 0 < m) :
        Tendsto (fun i => (weights p i).scatter (x i)) atTop (𝓝 (m*variance u)) := by
    have d (i : ℕ) : (weights p i).mean (x i) = tabAvg x i := by
        rw [weights,mean_scale,mean,Mesh.unit,div_one]
        rfl
    simp_rw [scatter_eq,d,total,variance,mul_sub]
    exact ((a.comp (h := fun t => t^2) (by fun_prop)).sum p).sub ((a.avg.pow 2).const_mul m)

variable {b c : ℝ → ℝ} {l' r' L' R' : ℝ} {last : Bool}

theorem Arc.pair (cells : Cells)
        (h : Arc f l r) (k : Arc g L R) (i : Arc b l' r') (j : Arc c L' R')
        (p : 0 < m) (q : 0 < n) (e : Range last m n l r L R)
        (w : Range last m n l' r' L' R') :
        (h.law p).C (k.law q) + pairWork m n f g (b-f) (c-g) (h.law p) (k.law q) +
            0.25*(m*variance (b-f)+n*variance (c-g)) ≤ (i.law p).C (j.law q) := by
    have a := i.limit.sub h.limit
    have d := j.limit.sub k.limit
    apply le_of_tendsto_of_tendsto' (((h.charge k p q).add (h.pairGrad k p q a d)).add
        (((a.scatter p).add (d.scatter q)).const_mul 0.25)) (i.charge j p q)
    intro s
    exact atoms (m := weights p s) (n := weights q s) (last := last)
        (l := l) (r := r) (u := L) (v := R) (L := l') (R := r') (U := L') (V := R')
        cells (by rwa [total,total]) (by rwa [total,total])
        (h.range s) (k.range s) (i.range s) (j.range s)

theorem Arc.single (h : Arc f l r) (i : Arc b l' r') (p : 0 < m)
        (e : r-l ≤ 0.412) (w : r'-l' ≤ 0.412) :
        (h.law p).D/2 + m*work f (b-f) (h.law p).predict/2 +
            0.25*m*variance (b-f) ≤ (i.law p).D/2 := by
    have a := i.limit.sub h.limit
    rw [mul_assoc 0.25]
    exact le_of_tendsto_of_tendsto' ((((h.D p).div_const 2).add
        ((h.gradient p a).div_const 2)).add ((a.scatter p).const_mul 0.25))
        ((i.D p).div_const 2) fun s => isolated (weights p s) e w (h.range s) (i.range s)

end Cal

end

end Witsenhausen.Anchor
