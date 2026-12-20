import AnchorResponseInverse
import AnchorResponseMatrix

/-! Twelve intersections of enclosures. The same pass applies to an
optimizer entering from the rank calculation and to either member of a
pair of stationary roots entering from the closed core. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Panel

open Reference CentralNorm

def liftBox (K : Model) (raw : Inner → ℝ) (angle edge : ℝ) : Box :=
    ⟨raw,fun i => raw i + angle*K.tangent i,angle,edge⟩

def firstBox (K : Model) := liftBox K opening 0.000002326 0.0627

def absolute (B : Box) : Request := ⟨false,B,B,0⟩

structure Pass (K : Model) (W : Inverse.Weights) (B F : Box) (R : Prices) (L : Return) : Prop where
    rows : RowTests K (absolute B) R
    prices : Inverse.PricesTest W R B.edge L
    phase : min B.angle L.angle ≤ F.angle
    edge : B.edge ≤ F.edge
    offset : ∀ i, min (B.off i) (L.rad i) ≤ F.off i
    raw : ∀ i, min (B.raw i) (L.rad i + F.angle*K.tangent i) ≤ F.raw i

structure Sweep where
    model : Model
    inverse : Inverse.Weights
    boxes : Fin 13 → Box
    rates : Fin 12 → Prices
    results : Fin 12 → Return

def Sweep.finish (s : Sweep) := s.boxes 12

structure Sweep.Checked (s : Sweep) : Prop where
    axes : s.model.Checked
    identities : Inverse.Identities s.model s.inverse
    initial : s.boxes 0 = firstBox s.model
    steps : ∀ j : Fin 12, Pass s.model s.inverse (s.boxes j.castSucc) (s.boxes j.succ)
        (s.rates j) (s.results j)
    phase : s.finish.angle < 4.57e-8
    shapes : ∀ i x, x ∈ Icc (prev i 0) (base i) →
        s.finish.raw (shapeRow i x) ≤ profileRadius i x
    cuts : ∀ i, s.finish.raw (cutRow i) ≤ cutRadius i.castSucc
    fifth : s.finish.raw (cutRow 4) < 0.000036
    entry : s.finish.raw (shapeRow 5 (prev 5 0)) ≤ 0.000099

variable {p : Policy} {a : Chart} {K : Model} {B F : Box} {R : Prices} {L : Return}
    {s : Sweep} {W : Inverse.Weights}

theorem off_le (k : K.Checked) (D : Edges) {s : Site} (l : Bool) (j : s.Valid)
        {h : ℝ} (e : |mid D| ≤ h) :
        |phaseAt D l*K.axis s| ≤ h*K.tangent s.row := by
    rw [abs_mul,phaseAt,orient_abs]
    exact mul_le_mul e (k.bounded _ j) (abs_nonneg _) ((abs_nonneg _).trans e)

theorem enter (k : K.Checked) (m : Ready p a) (d : |mid a.atCut| ≤ 0.000002326)
        (v : ∀ l i r z, z ∈ Icc (0:ℝ) 1 →
            |error a.atCut l i r z (sample p a l i r z)| ≤ opening (shapeRow i (coord i r z))) :
        Encloses K (firstBox K) p a := by
    have e : |mid (relative a.atCut)| ≤ 0.000002326 := by rw [relative_mid]; exact d
    refine ⟨⟨e,fun l => m.basic.limit l 5⟩,?_⟩
    intro l s j
    have w : |coordValue p a l s| ≤ opening s.row := by
        cases s with
        | face i r z => exact v l i r z j
        | seam i => exact (m.basic l i.castSucc).trans_eq (cut_open i)
    exact ⟨w,(abs_sub _ _).trans (add_le_add w (off_le k _ l j e))⟩

theorem enter_root (k : K.Checked) (m : Root p a) : Encloses K (firstBox K) p a := by
    have w := of_root m
    apply enter k w (m.core.phase.trans (by norm_num))
    intro l i r z j
    have a₀ := w.basic.valid l i
    have u := (m.core.sides l).profiles i _ (cast_mem a₀ r j)
    have e : mapped a.toSix l i (pos i r (low a.atCut l i) (a.atCut l i) z) =
            coord i r z := a₀.nom r j
    rw [e] at u
    exact u.trans (rate _ _).2

theorem Encloses.step (x : Encloses K B p a) (k : K.Checked) (m : Ready p a)
        (d : |mid a.atCut| ≤ 0.000002326) (g : Inverse.Identities K W)
        (v : Pass K W B F R L) :
        Encloses K F p a := by
    have h : Actual K (absolute B) p a p a :=
        Actual.make m m x x x.ends x.sites d d (by simp [absolute])
    have r := h.solve k v.rows (Inverse.matrix k g v.prices)
    have e : |mid (relative a.atCut)| ≤ F.angle :=
        (le_min x.ends.1 r.phase).trans v.phase
    refine ⟨⟨e,fun l => (x.ends.2 l).trans v.edge⟩,?_⟩
    intro l t j
    have w := x.sites l t j
    have z : |coordValue p a l t - phaseAt (relative a.atCut) l * K.axis t| ≤ L.rad t.row :=
        r.off l t j
    have u := (abs_sub_abs_le_abs_sub (coordValue p a l t)
        (phaseAt (relative a.atCut) l * K.axis t)).trans z
    refine ⟨(le_min w.1 ?_).trans (v.raw _),(le_min w.2 z).trans (v.offset _)⟩
    exact (sub_le_iff_le_add.mp u).trans (add_le_add_left (off_le k _ l j e) _)

theorem Sweep.Checked.run (w : s.Checked) (m : Ready p a) (d : |mid a.atCut| ≤ 0.000002326)
        (v : Encloses s.model (firstBox s.model) p a) :
        Encloses s.model s.finish p a := by
    have u (i : Fin 13) : Encloses s.model (s.boxes i) p a := by
        induction i using Fin.induction with
        | zero => rw [w.initial]; exact v
        | succ j t => exact t.step w.axes m d w.identities (w.steps j)
    exact u 12

theorem Sweep.Checked.root (w : s.Checked) (m : Root p a) :
        Encloses s.model s.finish p a :=
    w.run (of_root m) (m.core.phase.trans (by norm_num)) (enter_root w.axes m)

end Panel

namespace Panel

open Reference CentralNorm

variable {p : Policy} {a : Chart} {side : Bool → ℝ} {s : Sweep} {i : Index} {x : ℝ}

/-! Returning from nominal panels to physical source coordinates,
including the one-sided action at the fifth positive or negative cut. -/

theorem close_profile (w : s.Checked) (m : Ready p a)
        (h : Encloses s.model s.finish p a) (l : Bool) (i : Index) (x : ℝ)
        (k : x ∈ Icc (a.atPrev l i) (a.atCut l i)) :
        |centered p a.toSix l i x - signal i 0 (mapped a.toSix l i x)| ≤
            profileRadius i (mapped a.toSix l i x) ∧
        mapped a.toSix l i x ∈ Icc (prev i 0) (base i) := by
    have v := m.basic.valid l i
    obtain ⟨r,z,hz,rfl⟩ := v.cover k
    have e : mapped a.toSix l i (pos i r (low a.atCut l i) (a.atCut l i) z) =
            coord i r z := v.nom r hz
    rw [e]
    exact ⟨(h.sites l (.face i r z) hz).1.trans (w.shapes _ _ (coord_mem i r hz)),coord_mem i r hz⟩

theorem close_cut (w : s.Checked) (m : Ready p a)
        (h : Encloses s.model s.finish p a) (l : Bool) (i : Index) :
        |a.atCut l i-base i| ≤ cutRadius i := by
    refine Fin.lastCases (m.basic.limit l 5) (fun j => ?_) i
    exact (h.sites l (.seam j) trivial).1.trans (w.cuts j)

theorem shape_max (i : Index) (x : ℝ) : profileRadius i x ≤ 0.0034 := by
    unfold profileRadius
    split_ifs <;> norm_num

theorem close_range (w : s.Checked) (m : Ready p a)
        (h : Encloses s.model s.finish p a) {l : Bool}
        (k : x ∈ Icc (a.atPrev l i) (a.atCut l i))
        {c : ℝ} (e : |center i-c|+amplitude i < 0.132) :
        |trace p l (a.atPrev l i) (a.atCut l i) x-c| < 0.1355 := by
    obtain ⟨u,v⟩ := close_profile w m h l i x k
    have z : |phase a.toSix l| < 4.57e-8 := by
        change |phaseAt a.atCut l| < _
        rw [← relative_phase,phaseAt,orient_abs]
        exact h.ends.1.trans_lt w.phase
    have n := (range_signal i v)
    unfold centered at u
    have g := u.trans (shape_max _ _)
    rw [abs_lt]
    constructor <;> linarith only [e,(abs_lt.mp z).1,(abs_lt.mp z).2,
        (abs_le.mp g).1,(abs_le.mp g).2,(abs_le.mp n).1,(abs_le.mp n).2,
        le_abs_self (center i-c),neg_le_abs (center i-c)]

theorem finish_signal (w : s.Checked) (h : Encloses s.model s.finish p a) (l : Bool) :
        |after p l (a.y l) - phase a.toSix l - 35.877725291343689| < 0.0001 := by
    have e := (h.sites l (.face 5 false 0) (left_mem_Icc.mpr zero_le_one)).1
    simp only [coordValue,atSite,displacement,error,Site.row,firstValue,coord,to_start,
        left_signal_exact] at e
    exact e.trans_lt (w.entry.trans_lt (by norm_num))

theorem finish_side (w : s.Checked) (m : Ready p a)
        (h : Encloses s.model s.finish p a) (r : Located p a.toSix) (l : Bool) :
        CoreSide p a.toSix l := by
    refine ⟨close_cut w m h l,m.outer l,m.out l,fun i x k => (close_profile w m h l i x k).1,
        m.lip l,fun i => (m.basic.length l i).1,?_,?_,?_,?_,?_,?_,?_⟩
    · have e : |a.t l-3.294624623518283| ≤ 1e-7 := close_cut w m h l 0
      constructor <;> linarith [(abs_le.mp e).1,(abs_le.mp e).2]
    · have e : |a.w l-24.168841239096252| ≤ 1e-7 := close_cut w m h l 3
      constructor <;> linarith [(abs_le.mp e).1,(abs_le.mp e).2]
    · have e : |a.y l-31.972097192235628| ≤ 0.00004 := close_cut w m h l 4
      constructor <;> linarith [(abs_le.mp e).1,(abs_le.mp e).2]
    · intro x k
      have e : |trace p l (a.w l) (a.y l) x-27.92| < 0.1355 :=
          close_range w m h (i := 4) (l := l) k (fourth_amp.trans (by norm_num))
      constructor <;> linarith [(abs_lt.mp e).1,(abs_lt.mp e).2]
    · intro x k
      have e : |trace p l (a.y l) (a.h l) x-36.006| < 0.1355 :=
          close_range w m h (i := 5) (l := l) k fifth_amp
      constructor <;> linarith [(abs_lt.mp e).1,(abs_lt.mp e).2]
    · exact (by norm_num : (7:ℝ) < 7.138).le.trans (r.step l).jump.le
    have z : |phase a.toSix l| < 4.57e-8 := by
        change |phaseAt a.atCut l| < _
        rw [← relative_phase,phaseAt,orient_abs]
        exact h.ends.1.trans_lt w.phase
    linarith only [(m.out l).2,(abs_lt.mp (finish_signal w h l)).1,(abs_lt.mp z).1]

theorem shrink (w : s.Checked) (start : StartCells) (r : Regular p)
        (h : Calibrated p a side) (j : Repriced p a)
        (o : ∀ l, after p l (a.h l) ∈ Ioo (44.441:ℝ) 44.709) : Shrunk p a := by
    have m := of_calibration r h o
    have e := (h.sharp.available h.cap).2.2.2.le
    have f := w.run m e (enter w.axes m e (startup start h m j))
    have v := f.ends.1.trans_lt w.phase
    rw [relative_mid] at v
    exact ⟨⟨m.growth,finish_side w m f h.located⟩,v,
        fun l => (f.sites l (.seam 4) trivial).1.trans_lt w.fifth,finish_signal w f⟩

end Panel

namespace Panel

open Reference CentralNorm

/-! The seventeen actual coordinates. In particular the eleven shape
entries are suprema on closed physical panels, not values of the
profiles at grid nodes. The endpoint is deliberately kept separate. -/

def offValue (K : Model) (p : Policy) (a : Chart) (l : Bool) (s : Site) :=
    coordValue p a l s - phaseAt (relative a.atCut) l*K.axis s

def entries (K : Model) (p : Policy) (a : Chart) (q : Policy) (c : Chart) (i : Inner) :
        Set ℝ :=
    insert 0 {x | ∃ l s, s.Valid ∧ s.row = i ∧ x = |offValue K p a l s - offValue K q c l s|}

def axes (K : Model) (p : Policy) (a : Chart) (q : Policy) (c : Chart) : Row → ℝ :=
    Fin.snoc (fun i => sSup (entries K p a q c i)) |mid a.atCut-mid c.atCut|

theorem last_axis (K : Model) (p : Policy) (a : Chart) (q : Policy) (c : Chart) :
        axes K p a q c 16 = |mid a.atCut-mid c.atCut| := Fin.snoc_last _ _

theorem inner_axis (K : Model) (p : Policy) (a : Chart) (q : Policy) (c : Chart) (i : Inner) :
        axes K p a q c i.castSucc = sSup (entries K p a q c i) :=
    Fin.snoc_castSucc _ _ _

variable {p q : Policy} {a c : Chart} {K : Model} {B : Box}

theorem bounded_axes (f : Encloses K B p a) (g : Encloses K B q c) (i : Inner) :
        IsLUB (entries K p a q c i) (axes K p a q c i.castSucc) := by
    rw [inner_axis]
    refine isLUB_csSup ⟨0,mem_insert _ _⟩ ⟨max 0 (B.off i + B.off i),?_⟩
    rintro x (rfl|⟨l,s,d,rfl,rfl⟩)
    · exact le_max_left _ _
    exact le_max_of_le_right ((abs_sub _ _).trans (add_le_add (f.sites l s d).2 (g.sites l s d).2))

theorem difference (K : Model) (p : Policy) (a : Chart) (q : Policy) (c : Chart)
        (l : Bool) (s : Site) :
        vDiff true p a q c l s - phaseAt (shifts true a.atCut c.atCut) l*K.axis s =
        offValue K p a l s - offValue K q c l s := by
    simp only [vDiff,offValue,phase_shifts,relative_phase,diff,if_true]
    ring

theorem axis_le (f : Encloses K B p a) (g : Encloses K B q c) (l : Bool) (s : Site)
        (k : s.Valid) :
        |vDiff true p a q c l s - phaseAt (shifts true a.atCut c.atCut) l*K.axis s| ≤
            axes K p a q c s.row.castSucc := by
    rw [difference]
    exact (bounded_axes f g _).1 (Or.inr ⟨l,s,k,rfl,rfl⟩)

theorem unproject (f : Encloses K B p a) (g : Encloses K B q c) (w : K.Checked)
        (l : Bool) (s : Site) (k : s.Valid) :
        |vDiff true p a q c l s| ≤ axes K p a q c s.row.castSucc +
            axes K p a q c 16 * K.tangent s.row := by
    have j : |mid (shifts true a.atCut c.atCut)| ≤ axes K p a q c 16 := by
        rw [last_axis,mid_shifts]
        exact le_rfl
    exact (sub_le_iff_le_add.mp ((abs_sub_abs_le_abs_sub _ _).trans
        (axis_le f g l s k))).trans (add_le_add_left (off_le w _ l k j) _)

theorem paired_physical (u : Ready p a) (v : Ready q c) (f : Encloses K B p a)
        (g : Encloses K B q c) (w : K.Checked) :
        MappedBounds p a q c (fun i => axes K p a q c i.castSucc +
            axes K p a q c 16*K.tangent i) := by
    constructor
    · intro l i
      have d := unproject f g w l (.seam i) trivial
      simpa only [vDiff,diff,if_true,coordValue,displacement,sub_sub_sub_cancel_right,
          Site.row] using d
    intro l i x y k _ e
    have t := u.basic.valid l i
    obtain ⟨r,z,j,rfl,rfl⟩ := t.matching (v.basic.valid l i) k e
    have m : mapped a.toSix l i (pos i r (low a.atCut l i) (a.atCut l i) z) =
        coord i r z := t.nom r j
    rw [m]
    have d := unproject f g w l (.face i r z) j
    simp only [vDiff,diff,if_true,coordValue,displacement,atSite,error,
        sub_sub_sub_cancel_right] at d
    exact d

end Panel

namespace Panel

open CentralNorm

/-! The least nonnegative multiple of the test ray covering all
seventeen rows, the moving endpoint, and the exterior measurement. -/

def factor : ℝ := 0.88836069 + 1.77e-9

def raySize (y : Row → ℝ) (r d : ℝ) :=
    max (max 0 d) (max (r/0.743) (Finset.univ.sup' Finset.univ_nonempty
        (fun i : Row => y i / weight i)))

def operator (y : Row → ℝ) (r d : ℝ) (i : Row) := (factor * raySize y r d) * weight i

theorem covers (y : Row → ℝ) (r d : ℝ) :
        let t := raySize y r d
        0 ≤ t ∧ d ≤ t ∧ r ≤ 0.743*t ∧ ∀ i, y i ≤ t * weight i := by
    refine ⟨(le_max_left _ _).trans (le_max_left _ _),
        (le_max_right _ _).trans (le_max_left _ _),?_,?_⟩
    · rw [mul_comm]
      exact (div_le_iff₀ (by norm_num : (0:ℝ) < 0.743)).mp
          ((le_max_left _ _).trans (le_max_right _ _))
    intro i
    apply (div_le_iff₀ (positive i)).mp
    exact (Finset.le_sup' (fun j => y j / weight j) (Finset.mem_univ i)).trans
        ((le_max_right _ _).trans (le_max_right _ _))

theorem least {y : Row → ℝ} {r d t : ℝ} (h : 0 ≤ t) (k : d ≤ t) (w : r ≤ 0.743*t)
        (f : ∀ i, y i ≤ t*weight i) : raySize y r d ≤ t := by
    refine max_le (max_le h k) (max_le ?_ ?_)
    · exact (div_le_iff₀ (by norm_num)).mpr (w.trans_eq (mul_comm _ _))
    apply (Finset.sup'_le_iff _ _).mpr
    exact fun i _ => (div_le_iff₀ (positive i)).mpr (f i)

theorem op_mono (y z : Row → ℝ) (a b r s : ℝ) (h : y ≤ z) (e : a ≤ b) (u : r ≤ s) :
        operator y a r ≤ operator z b s := by
    obtain ⟨v,j,p,t⟩ := covers z b s
    have n := least v (u.trans j) (e.trans p) (fun i => (h i).trans (t i))
    intro i
    exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left n
        (by norm_num [factor] : 0 ≤ factor)) (positive i).le

theorem ray (c : ℝ) (k : 0 < c) : raySize (c • weight) (0.743*c) c = c :=
    le_antisymm (least k.le le_rfl le_rfl (fun _ => le_rfl))
        (covers _ _ _).2.1

theorem unit : raySize weight 0.743 1 = 1 := by simpa using ray 1 one_pos

theorem op_scale (c : ℝ) (k : 0 < c) :
        operator (c • weight) (0.743*c) c = c • operator weight 0.743 1 := by
    funext i
    simp only [Pi.smul_apply,smul_eq_mul,operator,ray c k,unit]
    ring

theorem op_test (i : Row) :
        operator weight 0.743 1 i ≤ (0.88836069+1.77e-9)*weight i := by
    rw [operator,unit,mul_one]
    exact le_rfl

def sec (s : Sweep) (t : ℝ) : Request :=
    let w (i : Inner) := t * weight i.castSucc
    let h := t * weight 16
    ⟨true,s.finish,⟨fun i => w i + h*s.model.tangent i,w,h,0.743*t⟩,t⟩

def output (t : ℝ) : Return :=
    ⟨fun i => (factor*t)*weight i.castSucc,(factor*t)*weight 16⟩

structure Differential (s : Sweep) (R : Prices) : Prop where
    tests : ∀ t, 0 < t → RowTests s.model (sec s t) (R.times t)
    prices : Inverse.PricesTest s.inverse R 0.743 (output 1)

theorem Differential.norms {s : Sweep} {R : Prices} (h : Differential s R)
        (w : s.Checked) (t : ℝ) (p : 0 < t) :
        MatrixTest s.model (R.times t) (0.743*t) (output t) := by
    have e := (Inverse.matrix w.axes w.identities h.prices).times p
    have u : (output 1).times t = output t := by
        simp only [output,Return.times,mul_one]
        congr 1
        · funext i
          ring
        ring
    rw [u,mul_comm t] at e
    exact e

end Panel

end

end Witsenhausen.Anchor
