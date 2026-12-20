import LinkA.MomentPanels
import LinkA.Words
import LinkA.ODE

/-! # From scalar cell enclosures to the Gaussian policy bound
The public endpoint is `released_gaussian_lower_bound`. The physical label is
constructed in `released_draw`; every numerical assumption is exposed at the end. -/

open MeasureTheory ProbabilityTheory Finset Real
namespace Witsenhausen

/-! ## Gaussian face statistics -/

/-- Numerical Gaussian lower enclosure on a pointwise scalar integrand.
The witness function is a panel envelope; its argument is only the noise. -/
def GaussianFloor (lower : ℝ) (kernel : ℝ → ℝ → ℝ) (range : ℝ → ℝ → Prop) : Prop :=
  ∃ env : ℝ → ℝ, Integrable env (gaussianReal 0 1) ∧
    lower ≤ ∫ z, env z ∂gaussianReal 0 1 ∧ ∀ z a, range z a → env z ≤ kernel z a

def faceLimit (z : ℝ) : ℝ := min 1030 (2*|z|+6)

def faceRange (z a : ℝ) := 0 ≤ a ∧ a ≤ faceLimit z

/-- Energy, signed moment and the joint inner/outer curvature flag for one face. -/
structure FaceStats where
  energy : ℝ
  moment : ℝ
  good : Bool

noncomputable def faceStats (e : ℝ → ℝ) : FaceStats := by
  classical
  exact ⟨∫ z, (e z)^2 ∂gaussianReal 0 1, psi e, decide (PassesSide e)⟩

theorem physical_energies {g : ℝ → ℝ} (hg : Measurable g) (c : ℝ) :
    (faceStats (leftError g c)).energy = faceEnergy (faceL g c) c ∧
    (faceStats (rightError g c)).energy = faceEnergy (faceR g c) c := by
  change (∫ z, (leftError g c z)^2 ∂gaussianReal 0 1) = _ ∧ _
  have h := normal_reflection (f := fun z ↦ (faceL g c (c+z))^2) (by dsimp [faceL]; fun_prop)
  exact ⟨by simpa [faceEnergy,leftError,faceL,sub_eq_add_neg] using h,rfl⟩

theorem physical_face_ranges {g : ℝ → ℝ} {c : ℝ}
    (bound : ∀ z, |g (c+z)-c| ≤ faceLimit z) (z : ℝ) :
    faceRange z (leftError g c z) ∧ faceRange z (rightError g c z) := by
  have pos : 0 ≤ faceLimit z := (abs_nonneg _).trans (bound z)
  refine ⟨⟨le_max_right _ _,max_le ?_ pos⟩,⟨le_max_right _ _,max_le ?_ pos⟩⟩
  · simpa [faceLimit,sub_eq_add_neg] using (neg_le_abs (g (c+-z)-c)).trans (bound (-z))
  · exact (le_abs_self _).trans (bound z)

/-- The scalar support tests for a moment cap include the actual inventory's
linear Gaussian tail and its cubic, entropy-envelope variant. -/
def MomentFits (f : FaceStats) : Prop :=
  ∀ k upper : ℝ, GaussianFloor (-upper) (fun z a ↦ -(z*a^2-2*a-k*a^2)) faceRange →
    f.moment ≤ k*f.energy+upper

theorem physical_moment_fits {e : ℝ → ℝ} (me : Measurable e)
    (E : ∀ z, faceRange z (e z)) : MomentFits (faceStats e) := by
  intro k upper quote
  obtain ⟨env,ie,num,point⟩ := quote
  have hb z : |e z| ≤ 1030 := by
    rw [abs_of_nonneg (E z).1]
    exact (E z).2.trans (min_le_left _ _)
  have b2 z : |(e z)^2| ≤ 1030^2 := by
    rw [abs_of_nonneg (sq_nonneg _)]
    exact sq_le_sq' (abs_le.mp (hb z)).1 (abs_le.mp (hb z)).2
  have iq : Integrable (fun z ↦ (e z)^2) (gaussianReal 0 1) := by
    simpa using moment_int (me.pow_const 2) b2 0 0
  have iz : Integrable (fun z ↦ z*(e z)^2) (gaussianReal 0 1) := by
    simpa [mul_comm] using moment_int (me.pow_const 2) b2 1 0
  have ii : Integrable e (gaussianReal 0 1) := by simpa using moment_int me hb 0 0
  have im : Integrable (fun z ↦ z*(e z)^2-2*e z) (gaussianReal 0 1) := iz.sub (ii.const_mul 2)
  have h := num.trans (integral_mono ie (im.sub (iq.const_mul k)).neg (fun z ↦ point z _ (E z)))
  simp only [Pi.neg_apply,Pi.sub_apply,integral_neg] at h
  change -upper ≤ -(∫ z, (z*(e z)^2-2*e z)-k*(e z)^2 ∂gaussianReal 0 1) at h
  rw [integral_sub im (iq.const_mul k),integral_const_mul] at h
  change (∫ z, z*(e z)^2-2*e z ∂gaussianReal 0 1) ≤ k*(∫ z, (e z)^2 ∂gaussianReal 0 1)+upper
  linarith

/-- A primitive numerical curvature/moment price. Its pointwise test uses
the entropy envelope also on the interior panels, as in local_bounds.py. -/
def CurvatureFits (f : FaceStats) (t curvature : ℝ) : Prop :=
  (f.good = true → (|t| ≤ 1/2 → -(1/32:ℝ) ≤ curvature) ∧
    (|t| ≤ 5/4 → -(1/8:ℝ) ≤ curvature)) ∧
  ∀ β ν lower : ℝ, GaussianFloor lower
    (fun z a ↦ (H t z+β+ν*z)*a^2-2*(K t z+ν)*a) faceRange →
    lower ≤ curvature+β*f.energy+ν*f.moment

theorem physical_curvature_fits {e : ℝ → ℝ} (me : Measurable e)
    (E : ∀ z, faceRange z (e z)) (t : ℝ) :
    CurvatureFits (faceStats e) t (faceCurvature e t) := by
  classical
  constructor
  · intro h
    have good : PassesSide e := of_decide_eq_true h
    exact ⟨good.1 t,good.2 t⟩
  · intro β ν lower quote
    obtain ⟨env,ie,num,point⟩ := quote
    have bound z : |e z| ≤ 1030 := by
      rw [abs_of_nonneg (E z).1]
      exact (E z).2.trans (min_le_left _ _)
    have b2 z : |(e z)^2| ≤ 1030^2 := by
      rw [abs_of_nonneg (sq_nonneg _)]
      exact sq_le_sq' (abs_le.mp (bound z)).1 (abs_le.mp (bound z)).2
    have iq : Integrable (fun z ↦ (e z)^2) (gaussianReal 0 1) := by
      simpa using moment_int (me.pow_const 2) b2 0 0
    have iz : Integrable (fun z ↦ z*(e z)^2) (gaussianReal 0 1) := by
      simpa [mul_comm] using moment_int (me.pow_const 2) b2 1 0
    have ii : Integrable e (gaussianReal 0 1) := by simpa using moment_int me bound 0 0
    have im : Integrable (fun z ↦ z*(e z)^2-2*e z) (gaussianReal 0 1) := iz.sub (ii.const_mul 2)
    have ic := curvature_integrable me bound t
    have hs := num.trans (integral_mono ie ((ic.add (iq.const_mul β)).add (im.const_mul ν))
      (fun z ↦ (point z _ (E z)).trans_eq (by dsimp; ring)))
    change lower ≤ ∫ z, (H t z*(e z)^2-2*K t z*e z+β*(e z)^2)+ν*(z*(e z)^2-2*e z) ∂gaussianReal 0 1 at hs
    have fi : Integrable (fun z ↦ H t z*(e z)^2-2*K t z*e z+β*(e z)^2) (gaussianReal 0 1) :=
      ic.add (iq.const_mul β)
    rw [integral_add fi (im.const_mul ν),integral_add ic (iq.const_mul β),
      integral_const_mul,integral_const_mul] at hs
    exact hs

/-! ## Sampling the energy mesh -/

noncomputable def EnergyMesh.previous (E : EnergyMesh) (n : ℝ) : ℝ :=
  let s := E.nodes.filter (· < n)
  if h : s.Nonempty then s.max' h else n

noncomputable def EnergyMesh.next (E : EnergyMesh) (n : ℝ) : ℝ :=
  let s := E.nodes.filter (n < ·)
  if h : s.Nonempty then s.min' h else n

theorem mesh_next_ge (E : EnergyMesh) (n : ℝ) : n ≤ E.next n := by
  simp only [EnergyMesh.next]
  split_ifs with h
  · exact (mem_filter.mp (min'_mem _ h)).2.le
  · rfl

/-- The widths used here belong to the sampled node. This includes a draw
at the last node, whose upward width is zero. -/
theorem sampled_face_cell (E : EnergyMesh) {x : ℝ} (hx : 0 ≤ x) (top : x ≤ 9/10)
    {u : ℝ} (hu : u ∈ Set.Icc (0:ℝ) 1) :
    let b := E.bin x
    let n := b.sample u
    n ∈ E.nodes ∧ E.previous n ≤ x ∧
      x ≤ n+u*(E.next n-n) := by
  let b := E.bin x
  obtain ⟨value,lo,hi,apart⟩ := E.bin_contains hx top
  have V : b.value=x := value
  have lower : b.lo ≤ x := by rw [←V]; unfold FaceBin.value; nlinarith [mul_nonneg b.inside.1 (sub_nonneg.mpr b.ordered)]
  have upper : x ≤ b.hi := by rw [←V]; unfold FaceBin.value; nlinarith [mul_nonneg (sub_nonneg.mpr b.inside.2) (sub_nonneg.mpr b.ordered)]
  have previous (n : ℝ) : E.previous n ≤ n := by
    simp only [EnergyMesh.previous]
    split_ifs with h
    · exact (mem_filter.mp (max'_mem _ h)).2.le
    · rfl
  have prevHi : E.previous b.hi ≤ b.lo := by
    by_cases same : b.lo=b.hi
    · rw [same]; exact previous _
    have hlt := lt_of_le_of_ne b.ordered same
    let s := E.nodes.filter (· < b.hi)
    have h : s.Nonempty := ⟨b.lo,mem_filter.mpr ⟨lo,hlt⟩⟩
    have hmax := mem_filter.mp (max'_mem s h)
    have sep := apart _ hmax.1
    change (if h : s.Nonempty then s.max' h else b.hi) ≤ b.lo
    rw [dif_pos h]
    exact le_of_not_gt (fun H ↦ sep ⟨H,hmax.2⟩)
  have nextLo : b.hi ≤ E.next b.lo := by
    by_cases same : b.lo=b.hi
    · rw [←same]; exact mesh_next_ge _ _
    have hlt := lt_of_le_of_ne b.ordered same
    let s := E.nodes.filter (b.lo < ·)
    have h : s.Nonempty := ⟨b.hi,mem_filter.mpr ⟨hi,hlt⟩⟩
    have hmin := mem_filter.mp (min'_mem s h)
    have sep := apart _ hmin.1
    change b.hi ≤ (if h : s.Nonempty then s.min' h else b.lo)
    rw [dif_pos h]
    exact le_of_not_gt (fun H ↦ sep ⟨hmin.2,H⟩)
  change b.sample u ∈ _ ∧ _ ∧ _
  by_cases h : u ≤ b.frac
  · rw [show b.sample u=b.hi by simp [FaceBin.sample,draw,h]]
    exact ⟨hi,prevHi.trans lower,upper.trans (le_add_of_nonneg_right
      (mul_nonneg hu.1 (sub_nonneg.mpr (mesh_next_ge _ _))))⟩
  · rw [show b.sample u=b.lo by simp [FaceBin.sample,draw,h]]
    refine ⟨lo,(previous _).trans lower,?_⟩
    rw [←V]
    unfold FaceBin.value
    exact add_le_add_left (mul_le_mul (le_of_lt (lt_of_not_ge h))
      (sub_le_sub_right nextLo _) (sub_nonneg.mpr b.ordered) hu.1) _

/-! ## Directed pair prices -/

/-- A zero price is always available. A positive one-face price needs a
scalar Gaussian lower bound and a multiplier valid on this moment band. -/
def MomentWord (m : ℕ) (d lam price : ℝ) : Prop :=
  price ≤ 0 ∨ ∃ ν fee : ℝ,
    (∀ z, InMomentBand z m → ν*z ≤ fee) ∧ m ≠ 0 ∧
    GaussianFloor (price+fee)
      (fun z a ↦ (a-binaryMean d lam z)^2+ν*(z*a^2-2*a))
      (fun _ a ↦ 0 ≤ a ∧ a ≤ 1030)

def TagWord (good : Bool) (d lam price : ℝ) : Prop :=
  price ≤ 0 ∨ good = false ∧
    ∀ t ε : ℝ, ((|t| ≤ 1/2 ∧ ε=1/32) ∨ (|t| ≤ 5/4 ∧ ε=1/8)) →
      ∃ β I : ℝ, 0 < β ∧ price ≤ (I+ε)/β ∧
        GaussianFloor I (fun z a ↦ penalized t z d (lam*likelihood d z) β a)
          (fun _ a ↦ |a| ≤ 1030)

theorem moment_word_sound {e : ℝ → ℝ} (me : Measurable e)
    (bound : ∀ z, faceRange z (e z)) {m : ℕ} (band : m≠0 → InMomentBand (psi e) m)
    {d lam price : ℝ} (hd : 0 < d) (hl : 0 < lam) (word : MomentWord m d lam price) :
    price ≤ ∫ z, (e z-binaryMean d lam z)^2 ∂gaussianReal 0 1 := by
  rcases word with zero | ⟨ν,fee,pay,hm,env,ie,num,point⟩
  · exact zero.trans (integral_nonneg fun _ ↦ sq_nonneg _)
  · exact integrated_moment_premium me 1030
      (fun z ↦ ⟨(bound z).1,(bound z).2.trans (min_le_left _ _)⟩) hd.le hl
      ν fee price (pay _ (band hm)) ie num (fun z a h k ↦ point z a ⟨h,k⟩)

theorem tag_word_sound {g : ℝ → ℝ} (hg : Measurable g) {B c d lam price : ℝ}
    (gb : ∀ y, |g y| ≤ B) (bound : ∀ z, |g (c+z)-c| ≤ 1030)
    (hd : 0 < d) (hl : 0 < lam) (word : TagWord (faceStats (rightError g c)).good d lam price) :
    price ≤ pairExcess g c d lam := by
  classical
  rcases word with zero | ⟨bad,get⟩
  · have h := binary_pair_price hg gb c hd hl
    have sq : 0 ≤ pairSideSquares g c d lam := integral_nonneg (fun z ↦ add_nonneg (sq_nonneg _)
      (mul_nonneg (mul_nonneg hl.le (exp_pos _).le) (sq_nonneg _)))
    change pairFloor d lam+pairSideSquares g c d lam ≤ _ at h
    unfold pairExcess
    linarith
  · have hb : ¬ PassesSide (rightError g c) := of_decide_eq_false bad
    have take (t ε : ℝ) (inRange : (|t| ≤ 1/2 ∧ ε=1/32) ∨ (|t| ≤ 5/4 ∧ ε=1/8))
        (fails : faceCurvature (rightError g c) t < -ε) : price ≤ pairExcess g c d lam := by
      obtain ⟨β,I,hβ,p,env,ie,num,point⟩ := get t ε inRange
      exact p.trans (failed_curvature_price hβ fails
        (integrated_curvature_panel hg c d t β lam 1030 hl hd bound env I ie num point))
    rcases failed_side_witness hb with ⟨t,r,h⟩ | ⟨t,r,h⟩
    · exact take t (1/32) (Or.inl ⟨r,rfl⟩) h
    · exact take t (1/8) (Or.inr ⟨r,rfl⟩) h

/-- The three numerical tables consumed by separations.py, with the
reciprocal prior on the far-side signed moment. -/
structure DirectedGapPrice (d : ℝ) (good : Bool) (nearMode farMode : ℕ) where
  prior : ℝ
  baseline : ℝ
  near : ℝ
  far : ℝ
  tag : ℝ
  positive : 0 < prior
  binary : baseline ≤ pairFloor d prior
  nearWord : MomentWord nearMode d prior near
  farWord : MomentWord farMode d (1/prior) far
  tagWord : TagWord good d prior tag

def DirectedGapPrice.bound {d good m n} (P : DirectedGapPrice d good m n) :=
  P.baseline+max P.tag (P.near+P.prior*P.far)

theorem directed_gap_price {g : ℝ → ℝ} (hg : Measurable g) {B c d : ℝ}
    (gb : ∀ y, |g y| ≤ B) (hd : 0 < d)
    (cb : ∀ z, |g (c+z)-c| ≤ faceLimit z)
    (db : ∀ z, |g (c+d+z)-(c+d)| ≤ faceLimit z)
    {m n : ℕ} (cm : m≠0 → InMomentBand (psi (rightError g c)) m)
    (dm : n≠0 → InMomentBand (psi (leftError g (c+d))) n)
    {good : Bool} (flag : good=(faceStats (rightError g c)).good)
    (P : DirectedGapPrice d good m n) :
    P.bound ≤ faceEnergy (faceR g c) c+P.prior*faceEnergy (faceL g (c+d)) (c+d) := by
  subst good
  have right := moment_word_sound (e := rightError g c) ((hg.comp
    (measurable_const.add measurable_id)).sub_const c |>.max measurable_const)
    (fun z ↦ (physical_face_ranges cb z).2) cm hd P.positive P.nearWord
  have left := moment_word_sound (e := leftError g (c+d)) ((measurable_const.sub
    (hg.comp (measurable_const.sub measurable_id))).max measurable_const)
    (fun z ↦ (physical_face_ranges db z).1) dm hd (one_div_pos.mpr P.positive) P.farWord
  have sides := (paired_moment_charges hg gb c hd P.positive right left).trans
    (show pairSideSquares g c d P.prior ≤ pairExcess g c d P.prior by
      have h := binary_pair_price hg gb c hd P.positive
      change pairFloor d P.prior+pairSideSquares g c d P.prior ≤ _ at h
      unfold pairExcess
      linarith)
  have tag := tag_word_sound hg gb (fun z ↦ (cb z).trans (min_le_left _ _)) hd P.positive P.tagWord
  have h := add_le_add P.binary (max_le tag sides)
  unfold DirectedGapPrice.bound
  unfold pairExcess at h
  linarith only [h]

/-! ## Single-atom prices -/

noncomputable abbrev riskWeight : ℝ := 1-1/2000
noncomputable abbrev scoreWeight : ℝ := 1/2000

/-- Lower curvature bounds on one face from its flag or a scalar Gaussian enclosure. -/
inductive FacePrice (f : FaceStats) (t : ℝ) : ℝ → Prop
  | inner (h : f.good=true) (r : |t| ≤ 1/2) : FacePrice f t (-(1/32))
  | outer (h : f.good=true) (r : |t| ≤ 5/4) : FacePrice f t (-(1/8))
  | dual (β ν I : ℝ) (h : GaussianFloor I
      (fun z a ↦ (H t z+β+ν*z)*a^2-2*(K t z+ν)*a) faceRange) :
      FacePrice f t (I-β*f.energy-ν*f.moment)

theorem FacePrice.sound {f t v F} (p : FacePrice f t v) (ok : CurvatureFits f t F) : v ≤ F := by
  induction p with
  | inner h r => exact (ok.1 h).1 r
  | outer h r => exact (ok.1 h).2 r
  | dual β ν I h => linarith only [ok.2 β ν I h]

/-- Sufficient scalar bounds for the unweighted rise. A physical receiver
never occurs in a price or in its numerical Gaussian comparisons. -/
inductive Rise (l r : FaceStats) (t : ℝ) : ℝ → Prop
  | zero : Rise l r t 0
  | binary (lam B : ℝ) (hl : 0 < lam) (h : B ≤ pairFloor |t| lam) :
      Rise l r t (B-lam*(if 0 ≤ t then r.energy else l.energy)-(r.energy+l.energy))
  | sides {a b} (pr : FacePrice r t a) (pl : FacePrice l (-t) b) :
      Rise l r t (t*(r.moment-l.moment)+t^2*(1+a+b))
  | straight (st : r.moment=l.moment) :
      Rise l r t ((1-(r.energy+l.energy)/2)*t^2-
        √(r.energy+l.energy)*√(exp (t^2)*(1+t^2)*(0-2*t^2/(1+t^2))^2+
          4*t^2*(exp (t^2)/(1+t^2)-1)))
  | weaken {a b} (h : a ≤ b) (p : Rise l r t b) : Rise l r t a

/-- Prices for the reweighted rise, exclusive of both movement and rounded
center energy. The last constructor is the Young inequality in ordinary.py. -/
inductive BlendRise (l r : FaceStats) (t : ℝ) : ℝ → Prop
  | basic {a} (p : Rise l r t a) : BlendRise l r t (riskWeight*a)
  | forward (γ : ℝ) (hγ : riskWeight*γ ≤ scoreWeight) (st : r.moment=l.moment) :
      BlendRise l r t (riskWeight*((1-(r.energy+l.energy)/2)*t^2-
        √(r.energy+l.energy)*√(exp (t^2)*(1+t^2)*(γ-2*t^2/(1+t^2))^2+
        4*t^2*(exp (t^2)/(1+t^2)-1))))
  | reverse {a} (p : Rise l r t a) (st : r.moment=l.moment) (k β mu : ℝ)
      (hk : 0 < k) (hb : 0 ≤ β) (hl : 0 ≤ mu)
      (rb : β+mu*(1+k) ≤ riskWeight) (sb : 2*t^2*mu ≤ scoreWeight) :
      BlendRise l r t (β*a+mu*((1-(r.energy+l.energy)/2)*t^2-
        t^2*(exp (t^2)-1-t^2)/k)-(riskWeight-β-mu)*(r.energy+l.energy))
  | weaken {a b} (h : a ≤ b) (p : BlendRise l r t b) : BlendRise l r t a

structure AtomMeasurement (l r : FaceStats) (t R b : ℝ) : Prop where
  center_le : r.energy+l.energy ≤ R
  positive : 0 ≤ R
  score : 0 ≤ b
  binary : ∀ lam, 0 < lam → pairFloor |t| lam ≤ R+lam*(if 0 ≤ t then r.energy else l.energy)
  expansion : ∃ fr fl, CurvatureFits r t fr ∧ CurvatureFits l (-t) fl ∧
    R = r.energy+l.energy+t*(r.moment-l.moment)+t^2*(1+fr+fl)
  forward : r.moment=l.moment → ∀ γ : ℝ,
    r.energy+l.energy+(1-(r.energy+l.energy)/2)*t^2-
      √(r.energy+l.energy)*√(exp (t^2)*(1+t^2)*(γ-2*t^2/(1+t^2))^2+
        4*t^2*(exp (t^2)/(1+t^2)-1)) ≤ R+γ*b
  reverse : r.moment=l.moment →
    r.energy+l.energy+(1-(r.energy+l.energy)/2)*t^2 ≤
      R+2*t^2*b+2*|t| *√(R*(exp (t^2)-1-t^2))

theorem Rise.sound {l r t R b x} (p : Rise l r t x) (H : AtomMeasurement l r t R b) :
    x ≤ R-(r.energy+l.energy) := by
  induction p with
  | zero => linarith only [H.center_le]
  | binary lam B hl h => linarith only [h,H.binary lam hl]
  | sides pr pl =>
    obtain ⟨fr,fl,hr,hl,e⟩ := H.expansion
    nlinarith only [e,mul_le_mul_of_nonneg_left (add_le_add (pr.sound hr) (pl.sound hl)) (sq_nonneg t)]
  | straight st => linarith only [H.forward st 0]
  | weaken h _ ih => exact h.trans ih

theorem BlendRise.sound {l r t R b x} (p : BlendRise l r t x) (H : AtomMeasurement l r t R b) :
    x ≤ riskWeight*R+scoreWeight*b-riskWeight*(r.energy+l.energy) := by
  induction p with
  | basic p =>
    have h := p.sound H
    dsimp [riskWeight,scoreWeight]
    linarith only [h,H.score]
  | forward γ hγ st =>
    have m := mul_le_mul_of_nonneg_right hγ H.score
    dsimp [riskWeight,scoreWeight] at m ⊢
    linarith only [H.forward st γ,m]
  | reverse p st k β mu hk hb hl rb sb =>
    have A := H.reverse st
    rw [←Real.sqrt_sq_eq_abs t] at A
    exact ordinary_reverse_rise H.positive H.score (sq_nonneg t) hk hl hb rb sb
      (p.sound H) le_rfl le_rfl A rfl
  | weaken h _ ih => exact h.trans ih

theorem physical_atom_measurement {p s : SourceIndex → ℝ} (hp : ∀ i, 0 < p i)
    (C : Allocation p s) (i : SourceIndex) (active : C.active i=true)
    (bound : ∀ z, |post p s (C.center i+z)-C.center i| ≤ faceLimit z) :
    let g := post p s
    let c := C.center i
    let t := s i-c
    AtomMeasurement (faceStats (leftError g c)) (faceStats (rightError g c)) t
      (risk g (s i)) (∫ z, deriv g (s i+z) ∂gaussianReal 0 1) := by
  let g := post p s
  let c := C.center i
  let t := s i-c
  have S : c+t=s i := by dsimp [t]; ring
  have hg : Measurable g := ((post_cont hp).comp
    (continuous_const.prodMk continuous_id : Continuous (fun y : ℝ ↦ (s,y)))).measurable
  let B := ∑ j, |s j|
  have hb := post_hull hp B (fun i ↦ single_le_sum (fun j _ ↦ abs_nonneg (s j)) (mem_univ i))
  have lr := physical_energies hg c
  have E := (physical_face_moments hg c (B+|c|)
    (fun z ↦ (abs_sub _ _).trans (add_le_add_right (hb _) _)) )
  have A := (congrArg₂ (·+·) lr.2 lr.1).trans E.1
  have st (h : (faceStats (rightError g c)).moment=(faceStats (leftError g c)).moment) :
      deriv (risk g) c=0 := by rw [←E.2]; exact sub_eq_zero.mpr h
  have b := stein_posterior (s := s) hp (s i)
  change AtomMeasurement (faceStats (leftError g c)) (faceStats (rightError g c)) t
    (risk g (s i)) (∫ z, deriv g (s i+z) ∂gaussianReal 0 1)
  refine ⟨A.trans_le (C.selected i (of_decide_eq_true active : _ ∧ _).1).2,
    integral_nonneg (fun _ ↦ sq_nonneg _),integral_nonneg (fun _ ↦ posterior_slope_nonnegative hp _),
    ?_,?_,?_,?_⟩
  · intro lam hl
    have H := ordinary_binary_floor (g := g) (c := c) (t := t) hg hb hl
    rw [lr.1,lr.2]; simpa only [S] using H
  · refine ⟨_,_,physical_curvature_fits (((hg.comp (measurable_const.add measurable_id)).sub_const c).max
      measurable_const) (fun z ↦ (physical_face_ranges bound z).2) t,
      physical_curvature_fits ((measurable_const.sub (hg.comp (measurable_const.sub measurable_id))).max
      measurable_const) (fun z ↦ (physical_face_ranges bound z).1) (-t),?_⟩
    rw [A]; simpa only [S] using risk_face_expansion hg hb c t
  · intro h γ
    have H := forward_price (g := g) hg hb c t γ (st h)
    dsimp only at H
    rw [A,b]; simpa only [S] using H
  · intro h
    have H := reverse_price (g := g) hg hb c t (st h)
    dsimp only at H
    rw [A,b]; simpa only [S] using H

/-! ## First-order displacement tests -/

noncomputable def GateImpulse (ν β t : ℝ) :=
  Real.exp (-ν*t)*Real.sin (Real.sqrt (2*β-ν^2)*t)/Real.sqrt (2*β-ν^2)

def ODEQuote (ν β C t : ℝ) : Prop :=
  0 < 2*β-1-ν^2 ∧
  C ≤ -1+2*(2*β-1-ν^2)*(∫ z, 1/((z+ν)^2+(2*β-1-ν^2)) ∂gaussianReal 0 1) ∧
  ∀ z ∈ Set.Icc 0 t, 0 ≤ Real.cos (Real.sqrt (2*β-ν^2)*z)-
    ν*Real.sin (Real.sqrt (2*β-ν^2)*z)/Real.sqrt (2*β-ν^2)

/-- x is the true source minus center. The same scalar gate check handles
both displacement signs. The rounded offset is used only to price movement. -/
def AdmissibleOffset (l r : FaceStats) (x t : ℝ) : Prop :=
  |t| < 5/2 ∧ (∀ a, Rise l r t a → t^2+25*a ≤ 2*x*t) ∧
  (r.moment=l.moment → ∀ ν β C, ODEQuote ν β C |t| →
    2*(C-β*(r.energy+l.energy))*GateImpulse ν β |t| ≤
      if 0 ≤ t then 2*(x-t)/25 else -2*(x-t)/25)

theorem physical_offset {p s : SourceIndex → ℝ} (hp : ∀ i, 0 < p i) (opt : IsFiniteOptimum p s)
    (C : Allocation p s) (i : SourceIndex) (active : C.active i=true)
    (bound : ∀ z, |post p s (C.center i+z)-C.center i| ≤ faceLimit z) :
    let g := post p s
    let c := C.center i
    AdmissibleOffset (faceStats (leftError g c)) (faceStats (rightError g c))
      (gridPoint i-c) (s i-c) := by
  let c := C.center i
  let g := post p s
  let t := s i-c
  have S : c+t = s i := by dsimp [t]; ring
  have hg : Measurable g := ((post_cont hp).comp
    (continuous_const.prodMk continuous_id : Continuous (fun y : ℝ ↦ (s,y)))).measurable
  let B := ∑ j, |s j|
  have hb := post_hull hp B (fun i ↦ single_le_sum (fun j _ ↦ abs_nonneg (s j)) (mem_univ i))
  have D := risk_has_derivatives hg (s i) (B+|s i|)
    (fun z ↦ (abs_sub _ _).trans (add_le_add_right (hb _) _))
  have slope := best_response_slope D.1 (atom_best_response hp opt i)
  have slope' : deriv (risk g) (s i)=2*(gridPoint i-s i)/25 := D.1.deriv.trans slope
  have ⟨ea,mo⟩ := physical_face_moments hg c (B+|c|)
    (fun z ↦ (abs_sub _ _).trans (add_le_add_right (hb _) _))
  have lr := physical_energies hg c
  have A := (congrArg₂ (·+·) lr.2 lr.1).trans ea
  change AdmissibleOffset _ _ (gridPoint i-c) t
  refine ⟨(C.selected i (of_decide_eq_true active : _ ∧ _).1).1.close,?_,?_⟩
  · intro a P
    have low := P.sound (physical_atom_measurement hp C i active bound)
    rw [A] at low
    have b := atom_best_response hp opt i c
    change (s i-gridPoint i)^2/25+risk g (s i) ≤ (c-gridPoint i)^2/25+risk g c at b
    dsimp [t]
    nlinarith only [b,low]
  · intro eq ν β cst Q
    have st : deriv (risk g) c = 0 := mo.symm.trans (sub_eq_zero.mpr eq)
    by_cases pos : 0 ≤ t
    · rw [if_pos pos,abs_of_nonneg pos,A]
      rw [abs_of_nonneg pos] at Q
      have H := physical_sine_gate hg hb c t ν β cst pos st Q.1 Q.2.1 Q.2.2
      rw [S,slope'] at H
      convert H using 1
      dsimp [t]
      ring
    · have neg := le_of_not_ge pos
      rw [if_neg pos,abs_of_nonpos neg,A]
      rw [abs_of_nonpos neg] at Q
      have eqr : risk (reflectedReceiver g) = fun y ↦ risk g (-y) := funext
        (fun y ↦ by simpa using reflected_risk hg (-y))
      have da (y) : deriv (risk (reflectedReceiver g)) y = -deriv (risk g) (-y) := by
        rw [eqr,deriv_comp_neg]
      have ds : deriv (risk (reflectedReceiver g)) (-c)=0 := by simp [da,st]
      have H := physical_sine_gate (g := reflectedReceiver g) (hg.comp measurable_neg).neg
        (fun y ↦ by simpa [reflectedReceiver] using hb (-y)) (-c) (-t) ν β cst (neg_nonneg.mpr neg)
        ds Q.1 Q.2.1 Q.2.2
      rw [reflected_risk hg,da,show -(-c+-t)=s i by linarith only [S],slope'] at H
      convert H using 1
      dsimp [t]
      ring

/-! ## Cell domains and row inventories -/

/-- Both face indices and the common mode belong to one raw state. -/
structure RowKey where
  left : ℝ
  right : ℝ
  leftGood : Bool
  rightGood : Bool
  mode : ℕ

def RowKey.matches (k : RowKey) (l r : FaceStats) (nl nr : ℝ) : Prop :=
  k.left=nl ∧ k.right=nr ∧ k.leftGood=l.good ∧ k.rightGood=r.good

def RowKey.modeOK (k : RowKey) (l r : FaceStats) : Prop :=
  k.mode≠0 → r.moment=l.moment ∧ InMomentBand r.moment k.mode

def NodeFits (E : EnergyMesh) (a n u : ℝ) : Prop :=
  n ∈ E.nodes ∧ E.previous n ≤ a ∧ a ≤ n+u*(E.next n-n)

noncomputable def faceTop (E : EnergyMesh) (a b u lam : ℝ) : ℝ :=
  a+lam*b+u*(E.next a-a)+(1-u)*lam*(E.next b-b)

noncomputable def reverseTop (E : EnergyMesh) (a b u lam : ℝ) : ℝ :=
  b+lam*a+(1-u)*(E.next b-b)+u*lam*(E.next a-a)

/-- All terminal comparisons in a single source cell are on scalars: the
ordinary word, the sampled nominal energy, and the slope/cap word, before
the integer minimum. Each price witness is built with the allowed rules. -/
structure SourceWords (saving : ℕ) (l r : FaceStats) (t roundedOffset sampled : ℝ) where
  ordinary : ℕ
  nominal : ℕ
  capped : ℕ
  ordinaryRange : ordinary ≤ 56221
  cappedRange : capped ≤ 8995500
  assembly : saving=savingWord ordinary nominal capped
  ordinaryRise : ℝ
  slopeRise : ℝ
  ordinaryPrice : BlendRise l r t ordinaryRise
  slopePrice : BlendRise l r t slopeRise
  ordinaryFloor : (160:ℝ)/10^7*(56221-(ordinary:ℝ)) ≤ (t-roundedOffset)^2/25+ordinaryRise
  energyFloor : (160:ℝ)/10^7*nominal ≤ riskWeight*sampled
  slopeFloor : (capped:ℝ)/10^7 ≤ (t-roundedOffset)^2/25+riskWeight*sampled+slopeRise

theorem SourceWords.sound {saving l r t off sampled R b}
    (S : SourceWords saving l r t off sampled) (measure : AtomMeasurement l r t R b) :
    (160:ℝ)/10^7*(56221-(saving:ℝ)) ≤
      (t-off)^2/25+(riskWeight*R+scoreWeight*b)+riskWeight*(sampled-(r.energy+l.energy)) := by
  rw [S.assembly]
  apply saving_word_price S.ordinaryRange S.cappedRange _ _ _
    S.ordinaryFloor S.energyFloor S.slopeFloor
  · have H := S.ordinaryPrice.sound measure
    dsimp [riskWeight,scoreWeight] at H ⊢
    linarith only [H]
  · have H := S.slopePrice.sound measure
    dsimp [riskWeight,scoreWeight] at H ⊢
    linarith only [H]

/-- Numerical data and checks for a quarter. Key lookup is finite; scalar
parameters range over the indicated cells. No field accepts a policy,
receiver, posterior, family of actions, path, or distribution of outputs. -/
def SourceTestWith (offsetOK : FaceStats → FaceStats → ℝ → ℝ → Prop)
    (E : EnergyMesh) (lo hi : ℝ) (rows : Finset ℕ) (key : ℕ → RowKey)
    (output : ℕ → SourceIndex → ℤ → ℝ → FaceStats → FaceStats → Prop) : Prop :=
  ∀ k ∈ rows, ∀ (i : SourceIndex) (y : ℤ) (x t u : ℝ) (l r : FaceStats),
    -7168 ≤ y → y < 7168 → -1920 ≤ y-32*i.val → y-32*i.val ≤ 1920 →
    u ∈ Set.Icc lo hi → u ∈ Set.Icc (0:ℝ) 1 →
    NodeFits E l.energy (key k).left (1-u) → NodeFits E r.energy (key k).right u →
    (key k).leftGood=l.good → (key k).rightGood=r.good →
    0 ≤ l.energy → 0 ≤ r.energy → r.energy+l.energy ≤ 9/10 →
    (r.energy+l.energy < 9/10 → r.energy+l.energy < binaryBase (5/2)/2 → r.moment=l.moment) →
    (key k).modeOK l r → |x| < 15/2 → |x-(gridPoint i-y/256)| ≤ 1/256 →
    offsetOK l r x t →
    output k i y t l r

abbrev SourceTest := SourceTestWith AdmissibleOffset

structure RowInventory (E : EnergyMesh) (T : QuarterTable) (lo hi : ℝ) where
  rows : Finset ℕ
  key : ℕ → RowKey
  stationary : ℝ → ℝ → Bool
  cap : ℝ → ℝ
  inventory : ∀ nl ∈ E.nodes, ∀ nr ∈ E.nodes, E.previous nl+E.previous nr ≤ 9/10 →
    ∀ gl gr : Bool, ModeCoverage
      (fun m ↦ ∃ k ∈ rows, key k=⟨nl,nr,gl,gr,m⟩) (stationary nl nr) (min (cap nl) (cap nr))
  stationarity : ∀ nl ∈ E.nodes, ∀ nr ∈ E.nodes, stationary nl nr=true →
    let upper := min (9/10:ℝ) (nl+nr+max (E.next nl-nl) (E.next nr-nr))
    upper < 9/10 ∧ upper < binaryBase (5/2)/2
  capQuote : ∀ n ∈ E.nodes, ∃ k extra : ℝ, 0 ≤ k ∧ k*(E.next n)+extra ≤ cap n ∧
    GaussianFloor (-extra) (fun z a ↦ -(z*a^2-2*a-k*a^2)) faceRange
  gap : ∀ k ∈ rows, ∀ j ∈ rows, ∀ q : ℤ, 640 ≤ q → q < T.separation k j →
    ∀ d : ℝ, (q:ℝ) ≤ 256*d → 256*d < q+1 →
    (∃ P : DirectedGapPrice d (key k).rightGood (key k).mode (key j).mode,
      max (faceTop E (key k).right (key j).left lo P.prior)
        (faceTop E (key k).right (key j).left hi P.prior) < P.bound) ∨
    (∃ P : DirectedGapPrice d (key j).leftGood (key j).mode (key k).mode,
      max (reverseTop E (key k).right (key j).left lo P.prior)
        (reverseTop E (key k).right (key j).left hi P.prior) < P.bound)

structure ReleasedCells (E : EnergyMesh) (T : QuarterTable) (lo hi : ℝ)
    extends RowInventory E T lo hi where
  source : SourceTest E lo hi rows key (fun k i y t l r ↦
    Nonempty (SourceWords (T.saving (y+7168).toNat k (atomNumber i)) l r t
      (gridPoint i-y/256) ((key k).right+(key k).left)))

private theorem endpoint_max {a b u lo hi : ℝ} (h : u ∈ Set.Icc lo hi) :
    a+b*u ≤ max (a+b*lo) (a+b*hi) := by
  rcases le_total 0 b with pos | neg
  · exact (add_le_add_left (mul_le_mul_of_nonneg_left h.2 pos) _).trans (le_max_right _ _)
  · exact (add_le_add_left (mul_le_mul_of_nonpos_left h.1 neg) _).trans (le_max_left _ _)

theorem facing_guard {E l r nr nl u lo hi lam}
    (R : NodeFits E r nr u) (L : NodeFits E l nl (1-u))
    (hu : u ∈ Set.Icc lo hi) (h : 0 ≤ lam) :
    r+lam*l ≤ max (faceTop E nr nl lo lam) (faceTop E nr nl hi lam) ∧
    l+lam*r ≤ max (reverseTop E nr nl lo lam) (reverseTop E nr nl hi lam) := by
  have a := add_le_add R.2.2 (mul_le_mul_of_nonneg_left L.2.2 h)
  have b := add_le_add L.2.2 (mul_le_mul_of_nonneg_left R.2.2 h)
  constructor
  · apply a.trans
    convert endpoint_max (a := nr+lam*nl+lam*(E.next nl-nl))
      (b := (E.next nr-nr)-lam*(E.next nl-nl)) hu using 1 <;> try unfold faceTop
    all_goals  ring_nf
  · apply b.trans
    convert endpoint_max (a := nl+lam*nr+(E.next nl-nl))
      (b := lam*(E.next nr-nr)-(E.next nl-nl)) hu using 1 <;> try unfold reverseTop
    all_goals  ring_nf

/-! ## One physical center, one row -/

private theorem physical_stationary {p s} (C : Allocation p s) (hp : ∀ i, 0 < p i)
    {i : SourceIndex} (active : C.active i=true) :
    let g := post p s
    let c := C.center i
    risk g c < 9/10 → risk g c < binaryBase (5/2)/2 →
    psi (rightError g c)=psi (leftError g c) := by
  let g := post p s
  let c := C.center i
  change risk g c < 9/10 → risk g c < binaryBase (5/2)/2 → _
  intro low test
  have hg : Measurable g := ((post_cont hp).comp
    (continuous_const.prodMk continuous_id : Continuous (fun y : ℝ ↦ (s,y)))).measurable
  let B := ∑ j, |s j|
  have hb := post_hull hp B (fun j ↦ single_le_sum (fun k _ ↦ abs_nonneg (s k)) (mem_univ j))
  have mem := (C.selected i (of_decide_eq_true active : _ ∧ _).1).1.center_mem
  have st := greedy_low_stationary (continuous_posterior_risk hp)
    (fun a b dist ↦ two_center_risk hg hb (by norm_num : (0:ℝ)<5/2) dist) C.greedy c mem low test
  exact sub_eq_zero.mp ((physical_face_moments hg c (B+|c|)
    (fun z ↦ (abs_sub _ _).trans (add_le_add_right (hb _) _)) ).2.trans st)

/-- A retained center supplies both energies, both labels and their certified
node guards before any atom price or pair price is chosen. -/
private theorem center_data {p s} (C : Allocation p s) (hp : ∀ i, 0 < p i)
    (E : EnergyMesh) {i : SourceIndex} (active : C.active i=true) {u : ℝ}
    (hu : u ∈ Set.Icc (0:ℝ) 1) :
    let c := C.center i
    let g := post p s
    let l := faceStats (leftError g c)
    let r := faceStats (rightError g c)
    let bl := E.left g c
    let br := E.right g c
    0 ≤ l.energy ∧ 0 ≤ r.energy ∧ r.energy+l.energy=risk g c ∧ risk g c ≤ 9/10 ∧
    NodeFits E l.energy (bl.sample (1-u)) (1-u) ∧ NodeFits E r.energy (br.sample u) u ∧
    bl.value=l.energy ∧ br.value=r.energy := by
  let c := C.center i
  let g := post p s
  let B := ∑ j, |s j|
  have hb := post_hull hp B (fun j ↦ single_le_sum (fun k _ ↦ abs_nonneg (s k)) (mem_univ j))
  have hg : Measurable g := ((post_cont hp).comp
    (continuous_const.prodMk continuous_id : Continuous (fun y : ℝ ↦ (s,y)))).measurable
  have lr := physical_energies hg c
  have total := (physical_face_moments hg c (B+|c|)
    (fun z ↦ (abs_sub _ _).trans (add_le_add_right (hb _) _)) ).1
  have L : 0 ≤ faceEnergy (faceL g c) c := integral_nonneg fun _ ↦ sq_nonneg _
  have R : 0 ≤ faceEnergy (faceR g c) c := integral_nonneg fun _ ↦ sq_nonneg _
  have cut := (of_decide_eq_true active : risk g (s i) ≤ 9/10 ∧ _).1
  have high := (C.selected i cut).2.trans cut
  have lex := sampled_face_cell E L (by linarith only [total,high,R])
    (show 1-u ∈ Set.Icc (0:ℝ) 1 from ⟨by linarith [hu.2],by linarith [hu.1]⟩)
  have rex := sampled_face_cell E R (by linarith only [total,high,L]) hu
  have ⟨lv,rv⟩ := physical_canonical_bins E hp C active
  exact ⟨lr.1.symm ▸ L,lr.2.symm ▸ R,(congrArg₂ (·+·) lr.2 lr.1).trans total,high,
    lr.1.symm ▸ lex,lr.2.symm ▸ rex,lv.trans lr.1.symm,rv.trans lr.2.symm⟩

theorem released_draw {p s} (hp : ∀ i, 0 < p i) (opt : IsFiniteOptimum p s)
    (minMass : ∀ i, 99/20000000 ≤ p i/(∑ j, p j))
    (cost : posteriorCost p gridPoint s < 17/100*(∑ j, p j))
    (C : Allocation p s) (E : EnergyMesh) {T lo hi} (book : ReleasedCells E T lo hi)
    {u v : ℝ} (hu : u ∈ Set.Icc (0:ℝ) 1) (hq : u ∈ Set.Icc lo hi)
    (hv : v ∈ Set.Icc (0:ℝ) 1) :
    Nonempty (LabelPrices C (E.left (post p s)) (E.right (post p s)) T u v) := by
  let g := post p s
  let ls := fun c ↦ faceStats (leftError g c)
  let rs := fun c ↦ faceStats (rightError g c)
  let nl := fun c ↦ (E.left g c).sample (1-u)
  let nr := fun c ↦ (E.right g c).sample u
  let row := fun c k ↦ k ∈ book.rows ∧ (book.key k).matches (ls c) (rs c) (nl c) (nr c) ∧
    (book.key k).modeOK (ls c) (rs c)
  have hg : Measurable g := ((post_cont hp).comp
    (continuous_const.prodMk continuous_id : Continuous (fun y : ℝ ↦ (s,y)))).measurable
  let B := ∑ j, |s j|
  have hb := post_hull hp B (fun j ↦ single_le_sum (fun k _ ↦ abs_nonneg (s k)) (mem_univ j))
  have env (i : SourceIndex) (a : C.active i=true) :=
    retained_envelopes C hp minMass cost.le i a
  apply labels_from_center_rows C _ _ T u v hv row
  · intro i active
    let c := C.center i
    obtain ⟨l0,r0,sum,high,L,R,_,_⟩ := center_data C hp E active hu
    have cover := book.inventory _ L.1 _ R.1
      (by linarith only [L.2.1,R.2.1,sum,high]) (ls c).good (rs c).good
    let fit := fun m ↦ ∃ k ∈ book.rows, book.key k=⟨nl c,nr c,(ls c).good,(rs c).good,m⟩
    have stat (H : book.stationary (nl c) (nr c)=true) :
        risk g c < 9/10 ∧ risk g c < binaryBase (5/2)/2 := by
      have U := book.stationarity _ L.1 _ R.1 H
      have W := le_max_left (E.next (nl c)-nl c) (E.next (nr c)-nr c)
      have V := le_max_right (E.next (nl c)-nl c) (E.next (nr c)-nr c)
      have A := mul_le_mul_of_nonneg_left W (sub_nonneg.mpr hu.2)
      have D := mul_le_mul_of_nonneg_left V hu.1
      have top : risk g c ≤ min (9/10:ℝ) (nl c+nr c+max (E.next (nl c)-nl c) (E.next (nr c)-nr c)) :=
        le_min high (by linarith only [sum,L.2.2,R.2.2,A,D])
      exact ⟨top.trans_lt U.1,top.trans_lt U.2⟩
    have capBound {f : FaceStats} {n w : ℝ} (N : NodeFits E f.energy n w)
        (h : w ≤ 1) (F : MomentFits f) : f.moment ≤ book.cap n := by
      obtain ⟨k,extra,pos,test,P⟩ := book.capQuote n N.1
      have up := mul_le_mul_of_nonneg_right h (sub_nonneg.mpr (mesh_next_ge E n))
      have ex : f.energy ≤ E.next n := by linarith [N.2.2]
      exact (F k extra P).trans ((add_le_add_right (mul_le_mul_of_nonneg_left ex pos) _).trans test)
    have bound (H : book.stationary (nl c) (nr c)=true) :
        psi (rightError g c) ≤ min (book.cap (nl c)) (book.cap (nr c)) := by
      have eq := physical_stationary C hp active (stat H).1 (stat H).2
      have ML : Measurable (leftError g c) :=
        (measurable_const.sub (hg.comp (measurable_const.sub measurable_id))).max measurable_const
      have MR : Measurable (rightError g c) :=
        ((hg.comp (measurable_const.add measurable_id)).sub_const c).max measurable_const
      exact le_min (eq.trans_le (capBound L (by linarith [hu.1])
        (physical_moment_fits ML (fun z ↦ (physical_face_ranges (env i active) z).1))))
        (capBound R hu.2 (physical_moment_fits MR (fun z ↦ (physical_face_ranges (env i active) z).2)))
    obtain ⟨m,⟨k,mem,key⟩,mode⟩ := physical_mode hp C active fit _ _ cover stat bound
    refine ⟨k,mem,?_,?_⟩
    · exact ⟨congrArg RowKey.left key,congrArg RowKey.right key,congrArg RowKey.leftGood key,
        congrArg RowKey.rightGood key⟩
    · unfold RowKey.modeOK
      rw [key]
      intro nonzero
      rcases mode with zero | ⟨_,same,band⟩
      · exact (nonzero zero).elim
      · exact ⟨same,band⟩
  · intro i active k hk
    let c := C.center i
    let t := s i-c
    let y := ⌊256*c+v⌋
    obtain ⟨l0,r0,sum,high,L,R,lv,rv⟩ := center_data C hp E active hu
    obtain ⟨mem,⟨kl,kr,kgl,kgr⟩,km⟩ := hk
    have Y := retained_offset C i active v hv
    have X := (of_decide_eq_true active : _ ∧ |gridPoint i-c| < 15/2).2
    have near : |(gridPoint i-c)-(gridPoint i-(y:ℝ)/256)| ≤ 1/256 := by
      have low := Int.floor_le (256*c+v)
      have up := Int.lt_floor_add_one (256*c+v)
      apply abs_le.mpr
      exact ⟨by dsimp [y]; linarith [hv.1],by dsimp [y]; linarith [hv.2]⟩
    have cert := book.source k mem i y (gridPoint i-c) t u (ls c) (rs c)
      Y.1 Y.2.1 Y.2.2.1 Y.2.2.2 hq hu (kl ▸ L) (kr ▸ R) kgl kgr l0 r0 (sum.trans_le high)
      (fun a b ↦ physical_stationary C hp active (sum.symm.trans_lt a) (sum.symm.trans_lt b))
      km X near (physical_offset hp opt C i active (env i active))
    have h := cert.some.sound (physical_atom_measurement hp C i active (env i active))
    rw [kl,kr] at h
    simp only [Allocation.atom,indexOf_number,PhaseAtom.move,PhaseAtom.adjust,active,if_true,blended,tick]
    rw [lv,rv]
    convert h using 1
    dsimp [nr,nl,t,c,y,ls,rs,g,riskWeight,scoreWeight]
    ring_nf
  · intro i j ai aj order k m hi' hj' q less interval
    let a := C.center i
    let b := C.center j
    let d := b-a
    have ord : a < b := by
      by_contra! neg
      have le := Int.floor_mono (show 256*b+v ≤ 256*a+v by linarith)
      simp only [tick,Allocation.atom,indexOf_number] at order
      have := Int.toNat_le_toNat (Int.add_le_add_right le 7168)
      change (⌊256*a+v⌋+7168).toNat < (⌊256*b+v⌋+7168).toNat at order
      exact (not_lt_of_ge this) order
    have geom : 5/2 ≤ d := by
      have mem {i : SourceIndex} (h : C.active i=true) :=
        (C.selected i (of_decide_eq_true h : _ ∧ _).1).1.center_mem
      have sep := List.Pairwise.forall (R := fun x y : ℝ ↦ (5/2:ℝ) ≤ dist x y)
        (fun {x y} h ↦ by simpa only [dist_comm y x] using h) (greedy_separated C.greedy)
        (mem ai) (mem aj) ord.ne
      change 5/2 ≤ |a-b| at sep
      simpa only [abs_of_neg (sub_neg.mpr ord),neg_sub] using sep
    have hq' : 640 ≤ q := by
      have h : (639:ℝ) < (q:ℝ) := by linarith only [geom,interval.2]
      exact_mod_cast (show (639:ℤ)<q by exact_mod_cast h)
    obtain ⟨ki,⟨_,kr,_,gr⟩,km⟩ := hi'
    obtain ⟨mj,⟨ml,_,gl,_⟩,mm⟩ := hj'
    have I := center_data C hp E ai hu
    have J := center_data C hp E aj hu
    have R := I.2.2.2.2.2.1
    have L := J.2.2.2.2.1
    have hd : 0 < d := by dsimp [d]; linarith
    have sum : a+d=b := by dsimp [d]; ring
    have nearMode : (book.key k).mode≠0 → InMomentBand (psi (rightError g a)) (book.key k).mode :=
      fun h ↦ (km h).2
    have farMode : (book.key m).mode≠0 → InMomentBand (psi (leftError g b)) (book.key m).mode :=
      fun h ↦ by
        change InMomentBand (ls (C.center j)).moment _
        rw [←(mm h).1]; exact (mm h).2
    rcases book.gap k ki m mj q hq' less d interval.1 interval.2 with ⟨P,outranks⟩|⟨P,outranks⟩
    · rw [kr,ml] at outranks
      have S := directed_gap_price hg hb hd (c := a) (env i ai) (sum ▸ env j aj) nearMode
        (sum ▸ farMode) gr P
      rw [sum,←(physical_energies hg a).2,←(physical_energies hg b).1] at S
      have upper := (facing_guard R L hq P.positive.le).1
      exact (not_lt_of_ge (S.trans upper)) outranks
    · have Rg : Measurable (reflectedReceiver g) := (hg.comp measurable_neg).neg
      have mir (x : ℝ) : rightError (reflectedReceiver g) (-x)=leftError g x ∧
          leftError (reflectedReceiver g) (-x)=rightError g x := by
        constructor <;> funext z <;> simp [rightError,leftError,reflectedReceiver,sub_eq_add_neg,add_comm]
      have bd (i : SourceIndex) (h : C.active i=true) (z : ℝ) :
          |reflectedReceiver g (-C.center i+z)-(-C.center i)| ≤ faceLimit z := by
        have neg : reflectedReceiver g (-C.center i+z)- -C.center i =
            -(g (C.center i+ -z)-C.center i) := by
          unfold reflectedReceiver
          rw [show -(-C.center i+z)=C.center i+ -z by ring]; ring
        rw [neg,abs_neg]
        simpa only [faceLimit,abs_neg] using env i h (-z)
      have B' (y : ℝ) : |reflectedReceiver g y| ≤ B := by simpa [reflectedReceiver] using hb (-y)
      have rev : -b+d= -a := by dsimp [d]; ring
      rw [kr,ml] at outranks
      have good : (book.key m).leftGood=(faceStats (rightError (reflectedReceiver g) (-b))).good := by
        rw [(mir b).1]; exact gl
      have S := directed_gap_price Rg B' hd (c := -b) (bd j aj) (rev ▸ bd i ai)
        (by rw [(mir b).1]; exact farMode) (by rw [rev,(mir a).2]; exact nearMode) good P
      rw [rev,(face_mirror hg (-b)).2,(face_mirror hg (-a)).1,neg_neg,neg_neg,
        ←(physical_energies hg b).1,←(physical_energies hg a).2] at S
      have upper := (facing_guard R L hq P.positive.le).2
      exact (not_lt_of_ge (S.trans upper)) outranks

/-- The original physical applicability premise, now a conclusion. Neither
quarter's numerical data contain an assertion about an optimizer. -/
theorem lower_quarter_eligibility_of_cells {p : SourceIndex → ℝ}
    (hp : ∀ i, 0 < p i) (minMass : ∀ i, 99/20000000 ≤ p i/(∑ j, p j))
    (E : EnergyMesh) {T₀ T₁ : QuarterTable}
    (q₀ : ReleasedCells E T₀ 0 (1/4)) (q₁ : ReleasedCells E T₁ (1/4) (1/2)) :
    LowerQuarterEligibility p E T₀ T₁ := by
  intro s opt cost C u hu split
  filter_upwards [ae_restrict_mem (μ := volume) (measurableSet_Icc (a := (0:ℝ)) (b := 1))]
    with v hv
  have phase : u ∈ Set.Icc (0:ℝ) 1 := ⟨hu.1.le,by linarith [hu.2]⟩
  by_cases h : u < 1/4
  · rw [LowerQuarter,if_pos h]
    exact released_draw hp opt minMass cost C E q₀ phase ⟨hu.1.le,h.le⟩ hv
  · rw [LowerQuarter,if_neg h]
    exact released_draw hp opt minMass cost C E q₁ phase ⟨le_of_not_gt h,hu.2.le⟩ hv

/-! ## Released integer words -/

/-- Integer fields read by the released magnitude kernel. Relative offsets
are physical center tick minus source tick. -/
structure MagnitudeRow where
  ordinary : ℕ
  nominal : ℕ
  base : ℤ
  slope : ℕ

def MagnitudeRow.capped (R : MagnitudeRow) (d : ℤ) : ℕ :=
  (min 8995500 (8995500+R.base+((R.slope:ℤ)*d^2)/65536)).toNat

def MagnitudeRow.saving (R : MagnitudeRow) (d : ℤ) : ℕ :=
  savingWord R.ordinary R.nominal (R.capped d)

/-- Signed array lookup, outgoing / incoming face indexing, gain words
and the two level-specific labels. Tables have total functions as views
of the arrays; only valid cells are requested by the eligibility proof. -/
structure RawQuarter where
  rows : ℕ
  leftId : ℕ → ℕ
  rightId : ℕ → ℕ
  faceNode : ℕ → ℝ
  faceGood : ℕ → Bool
  faceMode : ℕ → ℕ
  separation : ℕ → ℕ → ℕ
  lookup : ℕ → ℕ
  ordinary : ℕ → ℕ → ℕ
  nominal : ℕ → ℕ
  base : ℕ → ℤ
  slope : ℕ → ℕ → ℕ
  band : ℕ → ℕ
  rule : ℕ → ℕ → ℕ

def RawQuarter.key (Q : RawQuarter) (k : ℕ) : RowKey :=
  ⟨Q.faceNode (Q.leftId k),Q.faceNode (Q.rightId k),Q.faceGood (Q.leftId k),
    Q.faceGood (Q.rightId k),Q.faceMode (Q.leftId k)⟩

def RawQuarter.magnitude (Q : RawQuarter) (k : ℕ) (d : ℤ) : MagnitudeRow :=
  let j := (d+2049).toNat
  ⟨Q.ordinary (Q.lookup k) j,Q.nominal k,Q.base k,Q.slope k (Q.rule (Q.band k) j)⟩

/-- Minimum distance in fine-grid units from an integer offset to the
closed displacement cell [j,j+1] in distance.rs. -/
def fineDistance (d : ℤ) (j : ℕ) : ℤ :=
  max 0 (max (4*|d|-(j:ℤ)-1) ((j:ℤ)-4*|d|))

theorem cell_movement (d : ℤ) (j : ℕ) {t : ℝ}
    (cell : (j:ℝ) ≤ 1024*|t| ∧ 1024*|t| ≤ j+1) :
    ((fineDistance d j:ℝ)/1024)^2/25 ≤ (t+(d:ℝ)/256)^2/25 := by
  have tri := abs_sub (t+(d:ℝ)/256) ((d:ℝ)/256)
  rw [add_sub_cancel_right] at tri
  have tr : |t|-|(d:ℝ)/256| ≤ |t+(d:ℝ)/256| := by linarith
  have tri' := abs_sub (t+(d:ℝ)/256) t
  rw [add_sub_cancel_left] at tri'
  have tl : |(d:ℝ)/256|-|t| ≤ |t+(d:ℝ)/256| := by linarith
  have ab : |(d:ℝ)/256| = (|d|:ℤ)/256 := by rw [abs_div,abs_of_pos (by norm_num : (0:ℝ)<256),Int.cast_abs]
  rw [ab] at tr tl
  have lo : 0 ≤ (fineDistance d j:ℝ) := by
    exact_mod_cast (le_max_left 0 _ : (0:ℤ) ≤ fineDistance d j)
  have h : (fineDistance d j:ℝ) ≤ 1024*|t+(d:ℝ)/256| := by
    simp only [fineDistance,Int.cast_max,Int.cast_sub,Int.cast_mul,Int.cast_ofNat,Int.cast_one,
      Int.cast_natCast,Int.cast_zero]
    apply max_le (by positivity)
    apply max_le <;> linarith [cell.1,cell.2]
  have d1 : (fineDistance d j:ℝ)/1024 ≤ |t+(d:ℝ)/256| := by linarith
  have S := sq_le_sq' (by linarith [abs_nonneg (t+(d:ℝ)/256)] :
    -|t+(d:ℝ)/256| ≤ (fineDistance d j:ℝ)/1024) d1
  rwa [sq_abs,←div_le_div_iff_of_pos_right (by norm_num : (0:ℝ)<25)] at S

/-- The two cell bounds that the external comparison supplies: a signed
ordinary rise for one 1/1024 cell, and a gate-restricted curvature slope.
All other comparisons below are numerical word arithmetic. -/
structure FineCell (M : MagnitudeRow) (d : ℤ) (l r : FaceStats) (t sampled : ℝ) where
  index : ℕ
  cell : (index:ℝ) ≤ 1024*|t| ∧ 1024*|t| ≤ index+1
  value : ℤ
  ordinary : BlendRise l r t ((value:ℝ)/10^7)
  distance : (160:ℝ)/10^7*(56221-(M.ordinary:ℝ)) ≤
    (fineDistance d index:ℝ)^2/(25*1024^2)+(value:ℝ)/10^7
  curvature : ℝ
  nonneg : 0 ≤ curvature
  rise : Rise l r t (curvature*t^2)
  slope : (M.slope:ℝ)/10^7 ≤ riskWeight*curvature/(1+25*(riskWeight*curvature))
  nominal : (160:ℝ)/10^7*M.nominal ≤ riskWeight*sampled
  base : ((8995500:ℝ)+(M.base:ℝ))/10^7 ≤ riskWeight*sampled
  baseNonneg : -8995500 ≤ M.base
  range : M.ordinary ≤ 56221

theorem FineCell.to_source_words {M d l r t sampled} (F : FineCell M d l r t sampled) :
    Nonempty (SourceWords (M.saving d) l r t (-(d:ℝ)/256) sampled) := by
  let b := riskWeight*F.curvature
  let x := -(d:ℝ)/256
  have b0 : 0 ≤ b := mul_nonneg (by norm_num : 0 ≤ riskWeight) F.nonneg
  have costNonneg : 0 ≤ 8995500+M.base+((M.slope:ℤ)*d^2)/65536 := by
    have div0 : 0 ≤ ((M.slope:ℤ)*d^2)/65536 := Int.ediv_nonneg (mul_nonneg (by positivity) (sq_nonneg _)) (by norm_num)
    linarith [F.baseNonneg]
  have cp : (M.capped d:ℤ)=min 8995500 (8995500+M.base+((M.slope:ℤ)*d^2)/65536) :=
    Int.toNat_of_nonneg (le_min (by norm_num) costNonneg)
  have small : M.capped d ≤ 8995500 := by
    have h := cp.trans_le (min_le_left _ _)
    exact_mod_cast h
  have move := cell_movement d F.index F.cell
  have d0 : (160:ℝ)/10^7*(56221-(M.ordinary:ℝ)) ≤ (t-x)^2/25+(F.value:ℝ)/10^7 := by
    dsimp [x]
    linarith only [F.distance,move]
  have floorI := Int.ediv_mul_le ((M.slope:ℤ)*d^2) (by norm_num : (65536:ℤ) ≠ 0)
  have floorR : (((((M.slope:ℤ)*d^2)/65536:ℤ):ℝ))*65536 ≤ (M.slope:ℝ)*(d:ℝ)^2 := by exact_mod_cast floorI
  have cr : (M.capped d:ℝ) ≤ 8995500+(M.base:ℝ)+(((((M.slope:ℤ)*d^2)/65536):ℤ):ℝ) := by
    exact_mod_cast cp.trans_le (min_le_right _ _)
  have scaled := mul_le_mul_of_nonneg_right F.slope (sq_nonneg x)
  have geom := displacement_price x t b b0
  have bound : (M.capped d:ℝ)/10^7 ≤ (t-x)^2/25+riskWeight*sampled+
      riskWeight*(F.curvature*t^2) := by
    change M.slope/10^7*x^2 ≤ b/(1+25*b)*x^2 at scaled
    have joined := scaled.trans (show b/(1+25*b)*x^2 ≤ (x-t)^2/25+b*t^2 by
      rw [div_mul_eq_mul_div]; exact geom)
    have f : (((((M.slope:ℤ)*d^2)/65536:ℤ):ℝ))/10^7 ≤ (M.slope:ℝ)/10^7*x^2 := by
      dsimp [x]
      linarith only [floorR]
    have combine := add_le_add F.base (f.trans joined)
    have c := div_le_div_of_nonneg_right cr (by norm_num : (0:ℝ) ≤ 10^7)
    calc
      _ ≤ ((8995500+(M.base:ℝ)) / 10^7)+
          (((((M.slope:ℤ)*d^2)/65536:ℤ):ℝ))/10^7 := by simpa only [add_div] using c
      _ ≤ riskWeight*sampled+((x-t)^2/25+b*t^2) := combine
      _ = _ := by dsimp [b]; ring
  exact ⟨⟨M.ordinary,M.nominal,M.capped d,F.range,small,rfl,_,_,F.ordinary,
    .basic F.rise,d0,F.nominal,bound⟩⟩

/-! ## Source windows -/

def sourceOffset (center index : ℕ) : ℤ := (center:ℤ)-7168-32*((index:ℤ)-156)

def sourceWindow (center : ℕ) : Finset ℕ :=
  (range 313).filter (fun i ↦ -2049 ≤ sourceOffset center i ∧ sourceOffset center i ≤ 2048)

theorem source_offset_exact (i : SourceIndex) {y : ℤ} (left : -7168 ≤ y) :
    sourceOffset (y+7168).toNat (atomNumber i) = y-32*i.val := by
  have low := (mem_Icc.mp i.property).1
  unfold sourceOffset atomNumber
  rw [Int.toNat_of_nonneg (by omega),Int.toNat_of_nonneg (by omega)]
  ring

/-- Extend unrestricted Lean labels to the finite raw array. Label zero
handles out-of-range labels in the Bellman hypothesis. The proof chooses
only genuine rows. Empty source windows use lo > hi. -/
def RawQuarter.table (Q : RawQuarter) (W : ℕ → ℕ) (gain : ℕ) : QuarterTable :=
  let idx := fun k ↦ if k<Q.rows then k else 0
  let mag := fun y k i ↦
    let d := sourceOffset y i
    (Q.magnitude (idx k) d).saving d
  { lo := fun y _ ↦ if h : (sourceWindow y).Nonempty then (sourceWindow y).min' h else 1
    hi := fun y _ ↦ if h : (sourceWindow y).Nonempty then (sourceWindow y).max' h else 0
    saving := mag
    word := fun y k i ↦ (W i*mag y k i+65535)/65536
    separation := fun k j ↦ Q.separation (Q.rightId (idx k)) (Q.leftId (idx j))
    ceiling := gain }

theorem raw_windows (Q : RawQuarter) (W : ℕ → ℕ) (G : ℕ) : CoversOffsets (Q.table W G) := by
  intro y i k hy _ a b
  have n : atomNumber i < 313 := by
    have h := mem_Icc.mp i.property
    unfold atomNumber
    omega
  have mem : atomNumber i ∈ sourceWindow (y+7168).toNat := by
    apply mem_filter.mpr
    rw [source_offset_exact i hy]
    exact ⟨mem_range.mpr n,by omega,by omega⟩
  have ne : (sourceWindow (y+7168).toNat).Nonempty := ⟨_,mem⟩
  apply mem_Icc.mpr
  simpa only [RawQuarter.table,dif_pos ne] using
    And.intro (min'_le _ _ mem) (le_max' _ _ mem)

/-! ## Numerical hypotheses and endpoint -/

/-- These are scalar inputs. No recipe has a field of type Rise, BlendRise,
or a statement about an encoder or receiver. A different maximizing table
entry can be used in each displacement cell. -/
inductive SideRecipe
  | inner
  | outer
  | dual (β ν lower : ℝ)
  | weak (positiveYoung : ℝ)

noncomputable def kernelVar (t : ℝ) := if t=0 then 1 else (exp (t^2)-1)/t^2

noncomputable def SideRecipe.value (s : SideRecipe) (f : FaceStats) (t : ℝ) : ℝ :=
  match s with
  | .inner => -(1/32)
  | .outer => -(1/8)
  | .dual β ν I => I-β*f.energy-ν*f.moment
  | .weak k => -kernelVar t/k-(1/2+k)*f.energy

def SideRecipe.valid (s : SideRecipe) (f : FaceStats) (t : ℝ) : Prop :=
  match s with
  | .inner => f.good=true ∧ |t| ≤ 1/2
  | .outer => f.good=true ∧ |t| ≤ 5/4
  | .dual β ν I => GaussianFloor I (fun z a ↦ (H t z+β+ν*z)*a^2-2*(K t z+ν)*a) faceRange
  | .weak k => 0 < k

theorem SideRecipe.checked (s : SideRecipe) (f : FaceStats) (t : ℝ) (ok : s.valid f t) :
    FacePrice f t (s.value f t) := by
  cases s with
  | inner => exact .inner ok.1 ok.2
  | outer => exact .outer ok.1 ok.2
  | dual β ν I => exact .dual β ν I ok
  | weak k =>
    have hk : 0 < k := ok
    have h : GaussianFloor (-kernelVar t/k)
        (fun z a ↦ (H t z+(1/2+k)+0*z)*a^2-2*(K t z+0)*a) faceRange := by
      obtain ⟨i,v⟩ := kernel_square t
      refine ⟨fun z ↦ -((K t z)^2/k),(i.div_const k).neg,?_,?_⟩
      · rw [integral_neg,integral_div,v]; exact le_of_eq (by simp only [kernelVar,neg_div])
      · intro z a _
        dsimp only
        have q := sq_nonneg (k*a-K t z)
        have h1 := mul_nonneg (by linarith only [H_floor t z] : 0 ≤ H t z+1/2) (sq_nonneg a)
        apply (le_of_mul_le_mul_left _ hk)
        rw [show k*(-((K t z)^2/k))= -(K t z)^2 by field_simp]
        nlinarith only [q,mul_nonneg hk.le h1]
    simpa [SideRecipe.value] using (FacePrice.dual (f := f) (t := t) (1/2+k) 0 _ h)

inductive RiseRecipe
  | zero
  | binary (prior floor : ℝ)
  | sides (right left : SideRecipe)
  | straight

noncomputable def RiseRecipe.value (p : RiseRecipe) (l r : FaceStats) (t : ℝ) : ℝ :=
  match p with
  | .zero => 0
  | .binary lam B => B-lam*(if 0 ≤ t then r.energy else l.energy)-(r.energy+l.energy)
  | .sides fr fl => t*(r.moment-l.moment)+t^2*(1+fr.value r t+fl.value l (-t))
  | .straight => (1-(r.energy+l.energy)/2)*t^2-√(r.energy+l.energy)*
      √(exp (t^2)*(1+t^2)*(0-2*t^2/(1+t^2))^2+4*t^2*(exp (t^2)/(1+t^2)-1))

def RiseRecipe.valid (p : RiseRecipe) (l r : FaceStats) (t : ℝ) : Prop :=
  match p with
  | .zero => True
  | .binary lam B => 0 < lam ∧ B ≤ pairFloor |t| lam
  | .sides pr pl => pr.valid r t ∧ pl.valid l (-t)
  | .straight => r.moment=l.moment

theorem RiseRecipe.checked (p : RiseRecipe) (l r : FaceStats) (t : ℝ) (ok : p.valid l r t) :
    Rise l r t (p.value l r t) := by
  cases p with
  | zero => exact .zero
  | binary _ _ => exact .binary _ _ ok.1 ok.2
  | sides pr pl => exact .sides (pr.checked _ _ ok.1) (pl.checked _ _ ok.2)
  | straight => exact .straight ok

inductive OrdinaryRecipe
  | basic (rise : RiseRecipe)
  | forward (γ : ℝ)
  | reverse (rise : RiseRecipe) (k β mu : ℝ)

noncomputable def OrdinaryRecipe.value (p : OrdinaryRecipe) (l r : FaceStats) (t : ℝ) : ℝ :=
  let a := r.energy+l.energy
  match p with
  | .basic P => riskWeight*P.value l r t
  | .forward γ => riskWeight*((1-a/2)*t^2-√a*
      √(exp (t^2)*(1+t^2)*(γ-2*t^2/(1+t^2))^2+4*t^2*(exp (t^2)/(1+t^2)-1)))
  | .reverse P k β mu => β*P.value l r t+mu*((1-a/2)*t^2-t^2*(exp (t^2)-1-t^2)/k)-
      (riskWeight-β-mu)*a

def OrdinaryRecipe.valid (p : OrdinaryRecipe) (l r : FaceStats) (t : ℝ) : Prop :=
  match p with
  | .basic P => P.valid l r t
  | .forward γ => riskWeight*γ ≤ scoreWeight ∧ r.moment=l.moment
  | .reverse P k β mu => P.valid l r t ∧ r.moment=l.moment ∧ 0<k ∧ 0≤β ∧ 0≤mu ∧
      β+mu*(1+k) ≤ riskWeight ∧ 2*t^2*mu ≤ scoreWeight

theorem OrdinaryRecipe.checked (p : OrdinaryRecipe) (l r : FaceStats) (t : ℝ) (ok : p.valid l r t) :
    BlendRise l r t (p.value l r t) := by
  cases p with
  | basic P => exact .basic (P.checked _ _ _ ok)
  | forward γ => exact .forward γ ok.1 ok.2
  | reverse P k β mu =>
    obtain ⟨x,st,hk,hb,hl,rb,sb⟩ := ok
    exact .reverse (P.checked _ _ _ x) st k β mu hk hb hl rb sb

/-- The discrete choices and the two integer/real values that accompany
one ordinary and one slope lookup. Checked contains only scalar comparisons
and one-dimensional Gaussian input enclosures. -/
structure CellRecipe where
  index : ℕ
  value : ℤ
  ordinary : OrdinaryRecipe
  curvature : ℝ
  slope : RiseRecipe

def CellRecipe.Checked (C : CellRecipe) (M : MagnitudeRow) (d : ℤ)
    (l r : FaceStats) (t sampled : ℝ) : Prop :=
  ((C.index:ℝ) ≤ 1024*|t| ∧ 1024*|t| ≤ C.index+1) ∧
  C.ordinary.valid l r t ∧ (C.value:ℝ)/10^7 ≤ C.ordinary.value l r t ∧
  (160:ℝ)/10^7*(56221-(M.ordinary:ℝ)) ≤
      (fineDistance d C.index:ℝ)^2/(25*1024^2)+(C.value:ℝ)/10^7 ∧
  0 ≤ C.curvature ∧ C.slope.valid l r t ∧ C.curvature*t^2 ≤ C.slope.value l r t ∧
  (M.slope:ℝ)/10^7 ≤ riskWeight*C.curvature/(1+25*(riskWeight*C.curvature)) ∧
  (160:ℝ)/10^7*M.nominal ≤ riskWeight*sampled ∧
  ((8995500:ℝ)+(M.base:ℝ))/10^7 ≤ riskWeight*sampled ∧
  -8995500 ≤ M.base ∧ M.ordinary ≤ 56221

theorem CellRecipe.to_fine {C : CellRecipe} {M d l r t sampled} (h : C.Checked M d l r t sampled) :
    Nonempty (FineCell M d l r t sampled) := by
  obtain ⟨cell,ov,ob,dist,kn,sv,sb,slope,nom,base,bn,ran⟩ := h
  exact ⟨⟨C.index,cell,C.value,.weaken ob (C.ordinary.checked _ _ _ ov),dist,C.curvature,kn,
    .weaken sb (C.slope.checked _ _ _ sv),slope,nom,base,bn,ran⟩⟩

/-- All offset exclusions in the numerical input use scalar functions.
The physical first-order and best-response inequalities imply these tests. -/
def ScalarOffset (l r : FaceStats) (x t : ℝ) : Prop :=
  |t| < 5/2 ∧ (∀ P : RiseRecipe, P.valid l r t → t^2+25*P.value l r t ≤ 2*x*t) ∧
  (r.moment=l.moment → ∀ ν β C, ODEQuote ν β C |t| →
    2*(C-β*(r.energy+l.energy))*GateImpulse ν β |t| ≤
      if 0 ≤ t then 2*(x-t)/25 else -2*(x-t)/25)

theorem AdmissibleOffset.scalar {l r x t} (H : AdmissibleOffset l r x t) : ScalarOffset l r x t :=
  ⟨H.1,fun P ok ↦ H.2.1 _ (P.checked l r t ok),H.2.2⟩

/-- External obligations for one quarter: the row inventory and gap prices,
plus ordinary and slope values proved uniform on each specified cell. -/
structure ScalarCellChecks (E : EnergyMesh) (Q : RawQuarter) (W : ℕ → ℕ) (G : ℕ) (lo hi : ℝ) where
  inventory : RowInventory E (Q.table W G) lo hi
  rowIds : inventory.rows=Finset.range Q.rows
  rowKey : ∀ k ∈ inventory.rows, inventory.key k=Q.key k
  quotes : SourceTestWith ScalarOffset E lo hi inventory.rows inventory.key (fun k i y t l r ↦
    let d := y-32*i.val
    ∃ C : CellRecipe, C.Checked (Q.magnitude k d) d l r t ((Q.key k).right+(Q.key k).left))

theorem ScalarCellChecks.release {E Q W G lo hi} (C : ScalarCellChecks E Q W G lo hi) :
    Nonempty (ReleasedCells E (Q.table W G) lo hi) := by
  refine ⟨⟨C.inventory,?_⟩⟩
  intro k mem i y x t u l r yl yh dl dh phase unit lf rf gl gr l0 r0 cap st mode near round gate
  obtain ⟨P,hP⟩ := C.quotes k mem i y x t u l r yl yh dl dh phase unit lf rf gl gr l0 r0 cap
    st mode near round gate.scalar
  obtain ⟨F⟩ := P.to_fine hP
  have ks := mem_range.mp (C.rowIds ▸ mem)
  have off : gridPoint i-(y:ℝ)/256 = -((y-32*i.val:ℤ):ℝ)/256 := by
    unfold gridPoint
    push_cast
    ring
  simpa only [RawQuarter.table,if_pos ks,source_offset_exact i yl,C.rowKey k mem,off] using
    F.to_source_words

/-- External integer obligation: the Bellman upper bound for each choice of
raw state at the occupied ticks. The gain rounding itself is proved below. -/
abbrev IntegerReplay (T : QuarterTable) :=
  ∀ ξ : ℕ → ℕ, ReplayBound (fun c ↦ Finset.Icc (T.lo c (ξ c)) (T.hi c (ξ c)))
    (fun c d ↦ T.separation (ξ c) (ξ d)) (fun c ↦ T.word c (ξ c)) T.ceiling

def RawQuarter.numericRows (Q : RawQuarter) (W : ℕ → ℕ) (G : ℕ)
    (replay : IntegerReplay (Q.table W G)) : NumericRows (Q.table W G) W := by
  refine ⟨?_,?_,replay⟩
  · intro c k i
    exact (min_le_right _ _).trans (Nat.sub_le 56221 _)
  · intro c k i
    let n := W i*(Q.table W G).saving c k i
    change n ≤ 65536*((n+65535)/65536)
    omega

/-- For every measurable encoder and receiver, given the numerical source,
cell and Bellman certificates at the two published integer ceilings. -/
theorem released_gaussian_lower_bound {w : ℤ → ℝ} {D : ℝ} {W : ℕ → ℕ}
    (E : EnergyMesh) (Q₀ Q₁ : RawQuarter)
    (cells₀ : ScalarCellChecks E Q₀ W 700127173 0 (1/4))
    (cells₁ : ScalarCellChecks E Q₁ W 700124347 (1/4) (1/2))
    (replay₀ : IntegerReplay (Q₀.table W 700127173))
    (replay₁ : IntegerReplay (Q₁.table W 700124347))
    (sym : ∀ i : SourceIndex, w (flipIndex i).val=w i.val)
    (pos : ∀ i ∈ sourceIndices, 0 < w i) (hD : 0 ≤ D)
    (mass : ∀ j ∈ sourceIndices, w j ≤ D*(1/8)*gaussianPDFReal 0 (2499/100) (j/8))
    (cap : let q := Real.exp (-Real.pi*(2*Real.pi*(2499/250000)/(1/8)^2))
           D*(1+2*q/(1-q^3)) ≤ 1)
    (minWord : ∀ i ∈ atoms, 4950 ≤ W i)
    (massSum : ∑ i : SourceIndex, w i.val=999902431529/10^12)
    (wordMass : ∑ i ∈ atoms, W i=999902276)
    (floorMass : ∀ i ∈ atoms, (W i:ℝ) ≤ 10^9*w (indexOf i).val)
    (s g : ℝ → ℝ) (hs : Measurable s) (hg : Measurable g) :
    ENNReal.ofReal (165312872238285375/10^18) ≤ gaussianCost s g := by
  have minMass (i : SourceIndex) : 99/20000000 ≤ w i.val/(∑ j : SourceIndex, w j.val) := by
    have hmem : atomNumber i ∈ atoms := mem_image_of_mem _ (mem_univ i)
    have small : (4950:ℝ) ≤ W (atomNumber i) := by exact_mod_cast minWord _ hmem
    have floor := floorMass _ hmem
    rw [indexOf_number] at floor
    rw [massSum]
    apply (le_div_iff₀ (by norm_num)).mpr
    linarith only [small,floor]
  have high' : (((transferred 700127173+transferred 700124347)/2:ℚ):ℝ) ≤
      17/100*(∑ i : SourceIndex, w i.val) := by rw [massSum,quarter_endpoints.2.2.1]; norm_num
  let T₀ := Q₀.table W 700127173
  let T₁ := Q₁.table W 700124347
  have elig : LowerQuarterEligibility (fun i : SourceIndex ↦ w i.val) E T₀ T₁ :=
    lower_quarter_eligibility_of_cells (fun i ↦ pos _ i.property) minMass E
      cells₀.release.some cells₁.release.some
  have conn := two_quarter_connector (w := w) (D := D) (W := W) E T₀ T₁
    (Q₀.numericRows W _ replay₀) (Q₁.numericRows W _ replay₁)
    (raw_windows Q₀ W 700127173) (raw_windows Q₁ W 700124347) sym pos hD mass cap
    (by rw [massSum]; norm_num) high' wordMass floorMass elig s g hs hg
  change ENNReal.ofReal (((transferred 700127173+transferred 700124347)/2:ℚ):ℝ) ≤ _ at conn
  rw [quarter_endpoints.2.2.1] at conn
  norm_num at conn ⊢
  exact conn

end Witsenhausen
