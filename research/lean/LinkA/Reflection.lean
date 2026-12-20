import LinkA.GaussianConnector
import LinkA.Faces
open MeasureTheory ProbabilityTheory intervalIntegral Finset
namespace Witsenhausen

def flipIndex : SourceIndex ≃ SourceIndex where
  toFun i := ⟨-i.val,mem_Icc.mpr (by have h := mem_Icc.mp i.property; constructor <;> omega)⟩
  invFun i := ⟨-i.val,mem_Icc.mpr (by have h := mem_Icc.mp i.property; constructor <;> omega)⟩
  left_inv i := Subtype.ext (neg_neg _)
  right_inv i := Subtype.ext (neg_neg _)

@[simp] theorem flip_flip (i : SourceIndex) : flipIndex (flipIndex i) = i := flipIndex.left_inv i

@[simp] theorem point_flip (i : SourceIndex) : gridPoint (flipIndex i) = -gridPoint i := by
  change ((-i.val:ℤ):ℝ)/8 = -((i.val:ℝ)/8)
  push_cast
  ring

def PhaseAtom.mirror (a : PhaseAtom) : PhaseAtom :=
  ⟨-a.x,-a.s,-a.c,a.r,a.keep,a.right,a.left⟩

theorem mirror_adjust (a : PhaseAtom) (u : ℝ) : a.mirror.adjust (1-u) = a.adjust u := by
  dsimp [PhaseAtom.adjust,PhaseAtom.mirror]
  rw [show 1-(1-u)=u by ring]
  split <;> ring

theorem floor_ties_null (b : ℝ) : ∀ᵐ v : ℝ ∂volume, b+v ≠ (⌊b+v⌋:ℝ) := by
  have h (n : ℤ) : ∀ᵐ v : ℝ ∂volume, b+v ≠ (n:ℝ) := by
    have off : ∀ᵐ v : ℝ ∂volume, v ≠ (n:ℝ)-b := by rw [ae_iff]; simp
    filter_upwards [off] with v h eq
    exact h (by linarith)
  filter_upwards [ae_all_iff.mpr h] with v hv
  exact hv ⌊b+v⌋

theorem mirror_move (a : PhaseAtom) :
    ∀ᵐ v : ℝ ∂volume, a.mirror.move (1-v) = a.move v := by
  filter_upwards [floor_ties_null (a.c/(1/256))] with v off
  have eq := reflect_floor (a.c/(1/256)) v off
  dsimp [PhaseAtom.move,PhaseAtom.mirror]
  split
  · rw [neg_div,eq,Int.cast_neg]
    ring
  · ring

theorem mirror_move_mean (a : PhaseAtom) :
    (∫ v in (0:ℝ)..1, a.mirror.move v) = ∫ v in (0:ℝ)..1, a.move v := by
  calc
    _ = ∫ v in (0:ℝ)..1, a.mirror.move (1-v) := by simp
    _ = _ := intervalIntegral.integral_congr_ae ((mirror_move a).mono fun _ h _ ↦ h)

/-- Source symmetry permutes the finite ensemble. An individual optimal
encoder is free to be asymmetric. -/
theorem reflected_cost_sum (w : SourceIndex → ℝ) (sym : ∀ i, w (flipIndex i) = w i)
    (a : SourceIndex → PhaseAtom) (u : ℝ) :
    (∑ i, w i*((∫ v in (0:ℝ)..1, (a (flipIndex i)).mirror.move v)+
      ((a (flipIndex i)).mirror.r+(a (flipIndex i)).mirror.adjust (1-u)))) =
    ∑ i, w i*((∫ v in (0:ℝ)..1, (a i).move v)+((a i).r+(a i).adjust u)) := by
  simp_rw [mirror_move_mean,mirror_adjust]
  let f := fun i ↦ w i*((∫ v in (0:ℝ)..1, (a i).move v)+((a i).r+(a i).adjust u))
  calc
    _ = ∑ i, f (flipIndex i) := by
      apply sum_congr rfl; intro i _
      simp [f,sym,PhaseAtom.mirror]
    _ = _ := Equiv.sum_comp flipIndex f

theorem posterior_reflection {p : SourceIndex → ℝ} (sym : ∀ i, p (flipIndex i) = p i)
    (s : SourceIndex → ℝ) (y : ℝ) :
    post p (fun i ↦ -s (flipIndex i)) y = -post p s (-y) := by
  have eq i : atom (p i) (-s (flipIndex i)) y = atom (p (flipIndex i)) (s (flipIndex i)) (-y) := by
    rw [sym]; dsimp [atom]; ring_nf
  unfold post den
  simp_rw [eq,neg_mul,Finset.sum_neg_distrib,neg_div]
  rw [Equiv.sum_comp flipIndex (fun i ↦ s i*atom (p i) (s i) (-y)),
    Equiv.sum_comp flipIndex (fun i ↦ atom (p i) (s i) (-y))]

theorem reflect_uniform_ae {P : ℝ → Prop}
    (h : ∀ᵐ v ∂volume.restrict (Set.Icc (0:ℝ) 1), P v) :
    ∀ᵐ v ∂volume.restrict (Set.Icc (0:ℝ) 1), P (1-v) := by
  rw [ae_restrict_iff' measurableSet_Icc] at h ⊢
  have t := (volume.measurePreserving_sub_left (1:ℝ)).quasiMeasurePreserving.tendsto_ae
  have h' := t.eventually h
  filter_upwards [h'] with v hv
  intro mem
  exact hv ⟨by linarith [mem.2],by linarith [mem.1]⟩

noncomputable def drawSum (w : SourceIndex → ℝ) (a : SourceIndex → PhaseAtom) (u v : ℝ) :=
  ∑ i, w i*((a i).move v+((a i).r+(a i).adjust u))

theorem reflected_drawSum (w : SourceIndex → ℝ) (sym : ∀ i, w (flipIndex i) = w i)
    (a : SourceIndex → PhaseAtom) (u : ℝ) :
    ∀ᵐ v ∂volume.restrict (Set.Icc (0:ℝ) 1),
      drawSum w (fun i ↦ (a (flipIndex i)).mirror) (1-u) (1-v) = drawSum w a u v := by
  have moves := ae_all_iff.mpr (fun i : SourceIndex ↦ mirror_move (a (flipIndex i)))
  filter_upwards [ae_restrict_of_ae (μ := volume) moves] with v mv
  unfold drawSum
  let f := fun i ↦ w i*((a i).move v+((a i).r+(a i).adjust u))
  calc
    _ = ∑ i, f (flipIndex i) := by
      apply sum_congr rfl
      intro i _
      rw [mv i,mirror_adjust]
      simp [f,sym,PhaseAtom.mirror]
    _ = _ := Equiv.sum_comp flipIndex f

/-- Only two solved quarters are needed. The lower-half estimates apply
to the given ensemble and its reflected copy, without assuming either
ensemble is reflection-symmetric. No upper-half numerical table occurs. -/
theorem two_quarter_average {w : SourceIndex → ℝ} {a : SourceIndex → PhaseAtom}
    (sym : ∀ i, w (flipIndex i) = w i) (pos : ∀ i, 0 ≤ w i) (mass : ∑ i, w i ≤ 1)
    (A B : ℝ) (lower : ∀ u ∈ Set.Ioo (0:ℝ) (1/2), u ≠ 1/4 →
      ∀ᵐ v ∂volume.restrict (Set.Icc (0:ℝ) 1),
        (if u < 1/4 then A else B) ≤ drawSum w a u v)
    (mirror : ∀ u ∈ Set.Ioo (0:ℝ) (1/2), u ≠ 1/4 →
      ∀ᵐ v ∂volume.restrict (Set.Icc (0:ℝ) 1),
        (if u < 1/4 then A else B) ≤ drawSum w (fun i ↦ (a (flipIndex i)).mirror) u v) :
    (A+B)/2-1/6553600 ≤ ∑ i, w i*(((a i).s-(a i).x)^2/25+(a i).r) := by
  have H := average_atoms atoms (fun k ↦ a (indexOf k)) (fun k ↦ w (indexOf k))
    (fun _ _ ↦ pos _) (by simpa only [atom_sum,indexOf_number] using mass) A B (by
      intro u hu q1 q2 q3
      simp only [atom_sum,indexOf_number]
      change ∀ᵐ v ∂volume.restrict (Set.Icc (0:ℝ) 1),
        (if u < 1/4 ∨ 3/4 < u then A else B) ≤ drawSum w a u v
      by_cases h : u < 1/2
      · have bound := lower u ⟨hu.1,h⟩ q1
        simpa [show ¬ (3/4:ℝ)<u by linarith] using bound
      · have good : 1-u ∈ Set.Ioo (0:ℝ) (1/2) := ⟨by linarith [hu.2],by grind⟩
        have bound := reflect_uniform_ae (mirror (1-u) good (by grind))
        filter_upwards [bound,reflected_drawSum w sym a u] with v bv eq
        rw [eq] at bv
        split_ifs at bv ⊢ <;> first | exact bv | grind)
  simpa only [atom_sum,indexOf_number] using H

noncomputable def reflectedSignals (s : SourceIndex → ℝ) (i : SourceIndex) := -s (flipIndex i)
def reflectedReceiver (g : ℝ → ℝ) (y : ℝ) := -g (-y)

theorem reflected_risk {g : ℝ → ℝ} (hg : Measurable g) (x : ℝ) :
    risk (reflectedReceiver g) (-x) = risk g x := by
  have R := normal_reflection (f := fun z ↦ (g (x+z)-x)^2) (by fun_prop)
  convert R using 1
  unfold risk reflectedReceiver
  congr 1
  funext z
  rw [show -(-x+z)=x+-z by ring]
  ring

theorem reflected_loss {g : ℝ → ℝ} (hg : Measurable g) (x : ℝ) :
    decoderLoss (-x) (reflectedReceiver g) = decoderLoss x g := by
  have hm : Measurable (reflectedReceiver g) := (hg.comp measurable_neg).neg
  rw [decoderLoss_shift hm,decoderLoss_shift hg]
  let f := fun z ↦ ENNReal.ofReal ((g (x+z)-x)^2)
  have neg : (gaussianReal 0 1).map (fun z : ℝ ↦ -z) = gaussianReal 0 1 := by
    rw [gaussianReal_map_neg,neg_zero]
  have id : (∫⁻ z, f (-z) ∂gaussianReal 0 1) = ∫⁻ z, f z ∂gaussianReal 0 1 := by
    rw [←lintegral_map (by dsimp [f]; fun_prop : Measurable f)
      (by fun_prop : Measurable (fun z : ℝ ↦ -z)),neg]
  convert id using 1
  apply lintegral_congr
  intro z
  dsimp [reflectedReceiver,f]
  rw [show -(-x+z)=x+-z by ring]
  ring_nf

theorem posteriorCost_reflection {p s : SourceIndex → ℝ} (hp : ∀ i, 0 < p i)
    (sym : ∀ i, p (flipIndex i)=p i) :
    posteriorCost p gridPoint (reflectedSignals s) = posteriorCost p gridPoint s := by
  let g := post p s
  have hg : Measurable g := ((post_cont hp).comp
    (continuous_const.prodMk continuous_id : Continuous (fun y : ℝ ↦ (s,y)))).measurable
  have gp : post p (reflectedSignals s) = reflectedReceiver g := by
    funext y; exact posterior_reflection sym s y
  let f := fun i ↦ p i*((s i-gridPoint i)^2/25+risk g (s i))
  calc
    _ = ∑ i, f (flipIndex i) := by
      unfold posteriorCost
      rw [gp]
      apply sum_congr rfl
      intro i _
      change p i*((-s (flipIndex i)-gridPoint i)^2/25+
        risk (reflectedReceiver g) (-s (flipIndex i))) = _
      rw [reflected_risk hg]
      simp only [f,sym,point_flip]
      ring
    _ = _ := Equiv.sum_comp flipIndex f

theorem reflected_optimum {p s : SourceIndex → ℝ} (hp : ∀ i, 0 < p i)
    (sym : ∀ i, p (flipIndex i)=p i) (opt : IsFiniteOptimum p s) :
    IsFiniteOptimum p (reflectedSignals s) := by
  have pc := posteriorCost_reflection (s := s) hp sym
  intro v d hd
  have h := opt (reflectedSignals v) (reflectedReceiver d) (hd.comp measurable_neg).neg
  rw [pc]
  apply h.trans_eq
  let f := fun i ↦ ENNReal.ofReal (p i)*
    (ENNReal.ofReal ((v i-gridPoint i)^2/25)+decoderLoss (v i) d)
  calc
    _ = ∑ i, f (flipIndex i) := by
      apply sum_congr rfl
      intro i _
      simp only [reflectedSignals,reflected_loss hd,f,sym,point_flip]
      rw [show -v (flipIndex i)-gridPoint i= -(v (flipIndex i)- -gridPoint i) by ring,neg_sq]
    _ = _ := Equiv.sum_comp flipIndex f

private theorem greedy_mirror {r : ℝ → ℝ} {R : ℝ} {S cs} (G : Greedy r R S cs) :
    Greedy (fun x ↦ r (-x)) R {x | -x ∈ S} (cs.map Neg.neg) := by
  induction G with
  | nil => simpa using (Greedy.nil : Greedy (fun x ↦ r (-x)) R ∅ [])
  | @take S c cs mem least rest ih =>
    simp only [List.map_cons]
    apply Greedy.take
    · simpa using mem
    · intro y hy
      simpa using least hy
    · have domain : {x : ℝ | -x ∈ S} \ Metric.ball (-c) R =
          {x : ℝ | -x ∈ S \ Metric.ball c R} := by
        ext y
        change (-y ∈ S ∧ ¬ dist y (-c) < R) ↔ (-y ∈ S ∧ ¬ dist (-y) c < R)
        rw [Real.dist_eq,Real.dist_eq,show -y-c= -(y- -c) by ring,abs_neg]
      rw [domain]
      exact ih

private theorem assigned_mirror {R x cs c} (a : Assigned R x cs c) :
    Assigned R (-x) (cs.map Neg.neg) (-c) := by
  induction a with
  | @here c tail h =>
    apply Assigned.here
    simpa only [neg_sub_neg,abs_sub_comm] using h
  | @skip c d tail miss next ih =>
    apply Assigned.skip _ ih
    simpa only [neg_sub_neg,abs_sub_comm] using miss

noncomputable def Allocation.mirrored {p s : SourceIndex → ℝ} (hp : ∀ i, 0 < p i)
    (sym : ∀ i, p (flipIndex i)=p i) (C : Allocation p s) : Allocation p (reflectedSignals s) := by
  let g := post p s
  have hg : Measurable g := ((post_cont hp).comp
    (continuous_const.prodMk continuous_id : Continuous (fun y : ℝ ↦ (s,y)))).measurable
  have rp : risk (post p (reflectedSignals s)) = fun x ↦ risk g (-x) := by
    rw [show post p (reflectedSignals s) = reflectedReceiver g from funext (posterior_reflection sym s)]
    funext x
    simpa only [neg_neg] using reflected_risk hg (-x)
  refine ⟨fun i ↦ -C.center (flipIndex i),C.centers.map Neg.neg,?_,?_⟩
  · rw [rp]
    exact greedy_mirror C.greedy
  · intro i low
    rw [rp] at low ⊢
    simp only [reflectedSignals,neg_neg] at low ⊢
    have h := C.selected (flipIndex i) low
    exact ⟨assigned_mirror h.1,h.2⟩

theorem blended_reflection {p s : SourceIndex → ℝ} (hp : ∀ i, 0 < p i)
    (sym : ∀ i, p (flipIndex i)=p i) (i : SourceIndex) :
    blended p (reflectedSignals s) i = blended p s (flipIndex i) := by
  let g := post p s
  let x := s (flipIndex i)
  have hg : Measurable g := ((post_cont hp).comp
    (continuous_const.prodMk continuous_id : Continuous (fun y : ℝ ↦ (s,y)))).measurable
  have gp : post p (reflectedSignals s) = reflectedReceiver g := funext (posterior_reflection sym s)
  unfold blended
  simp only [reflectedSignals]
  rw [stein_posterior hp,stein_posterior hp,gp,reflected_risk hg]
  congr 2
  have R := normal_reflection (f := fun z ↦ z*(g (x+z)-x)) (by fun_prop)
  convert R using 1
  congr 1
  funext z
  dsimp only [reflectedReceiver]
  change z*(-g (-(-x+z))- -x) = -z*(g (x+-z)-x)
  rw [show -(-x+z)=x+-z by ring]
  ring

theorem mirrored_atom {p s : SourceIndex → ℝ} (hp : ∀ i, 0 < p i)
    (sym : ∀ i, p (flipIndex i)=p i) (C : Allocation p s) (l r : ℝ → FaceBin) (i : SourceIndex) :
    (C.mirrored hp sym).atom (fun c ↦ r (-c)) (fun c ↦ l (-c)) (atomNumber i) =
      (C.atom l r (atomNumber (flipIndex i))).mirror := by
  let g := post p s
  have hg : Measurable g := ((post_cont hp).comp
    (continuous_const.prodMk continuous_id : Continuous (fun y : ℝ ↦ (s,y)))).measurable
  have gp : post p (reflectedSignals s) = reflectedReceiver g := funext (posterior_reflection sym s)
  simp only [Allocation.atom,indexOf_number,PhaseAtom.mirror,Allocation.active,reflectedSignals,
    Allocation.mirrored,gp,reflected_risk hg,neg_neg,point_flip,blended_reflection hp sym]
  rw [show -gridPoint i-C.center (flipIndex i) = -(gridPoint i- -C.center (flipIndex i)) by ring, abs_neg]

end Witsenhausen
