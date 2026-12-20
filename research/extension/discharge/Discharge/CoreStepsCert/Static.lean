import Discharge.CoreStepsCert.Cases
import Discharge.CoreStepsCert.GramBudget
import Discharge.CoreStepsCert.SourceMesh

/-! Observation-independent costs of the compact estimate. The fee is
indexed by the public price row, so the entire calculation uses integers
and is independent of the location within a face. -/

namespace Witsenhausen.Anchor.Discharge.CoreStepsCert.Envelope.Numeric

open Set Parameters Reference CentralNorm Panel CoreShrinkWitness

noncomputable section
set_option maxHeartbeats 1200000

variable {b : Request} {t u : Edges} {p v : Radii} {h : ℝ} {l : Bool} {V W : Pair}

private theorem phase_step (c : Configuration b t u p v h) (l : Bool) :
        Fits (phaseAt (shifts b.two t u) l) v.phase h := by
    rw [Fits,phaseAt,orient_abs]
    exact c.step.angle (Radii.delta c.ends)

private theorem raw_step (c : Configuration b t u p v h) {x y a : ℝ} {j : Inner}
        (hd : Fits (diff b.two (x-phaseAt t l-a) (y-phaseAt u l-a)) (v.action j) h) :
        Fits (diff b.two (x-a) (y-a)) (v.action j+v.phase) h := by
    have hp := phase_step c l
    rw [phase_shifts] at hp
    convert hd.add hp using 1
    cases b.two <;> simp [diff] <;> ring

theorem output_faces (c : Configuration b t u p v h) {i : Index} {r : Bool} {z : ℝ}
        (hz : z ∈ Icc (0:ℝ) 1) (hv : sitePair s.model b t u l (.face i r z) V W) :
        let a := signal i 0 (coord i r z)
        let j := (Site.face i r z).row
        Fits (V.1-phaseAt t l-a) (p.action j) ∧
        Fits (W.1-phaseAt u l-a) (p.action j) ∧
        Fits (diff b.two (V.1-phaseAt t l-a) (W.1-phaseAt u l-a)) (v.action j) h ∧
        Fits (diff b.two (V.1-a) (W.1-a)) (v.action j+v.phase) h := by
    have hd := c.step.signal c.axis (Radii.delta c.ends) hz hv.1.2.2
    exact ⟨c.here.signal c.axis (Radii.left c.ends) hz hv.1.1,
        c.here.signal c.axis (Radii.right c.ends) hz hv.1.2.1, hd, raw_step c hd⟩

theorem output_seam (c : Configuration b t u p v h) {j : Fin 5}
        (hv : sitePair s.model b t u l (.seam j) V W) :
        let a := Baseline.before j
        let d := Baseline.after j
        let L := Panel.segment j.castSucc true
        let R := Panel.segment j.succ false
        Fits (V.1-phaseAt t l-a) (p.action L) ∧
        Fits (W.1-phaseAt u l-a) (p.action L) ∧
        Fits (diff b.two (V.1-phaseAt t l-a) (W.1-phaseAt u l-a)) (v.action L) h ∧
        Fits (V.2-phaseAt t l-d) (p.action R) ∧
        Fits (W.2-phaseAt u l-d) (p.action R) ∧
        Fits (diff b.two (V.2-phaseAt t l-d) (W.2-phaseAt u l-d)) (v.action R) h := by
    have left := output_faces c (i := j.castSucc) (r := true) (z := 1)
        (V := (V.1,0)) (W := (W.1,0)) (l := l) ⟨zero_le_one,le_rfl⟩ ⟨hv.2.1,trivial⟩
    have right := output_faces c (i := j.succ) (r := false) (z := 0)
        (V := (V.2,0)) (W := (W.2,0)) (l := l) ⟨le_rfl,zero_le_one⟩ ⟨hv.2.2,trivial⟩
    have hw : prev j.succ 0 ≤ base j.succ - 1 := by linarith only [nominal_width j.succ]
    have hl : coord j.castSucc true 1 = base j.castSucc := by
        simp [coord,pos,mix,stop]
    have hr : coord j.succ false 0 = prev j.succ 0 := by
        simp [coord,pos,mix,start]
    have rowL : (Site.face j.castSucc true 1).row = Panel.segment j.castSucc true := by
        norm_num [Site.row,shapeRow,Panel.segment,hl]
    have rowR : (Site.face j.succ false 0).row = Panel.segment j.succ false := by
        simp [Site.row,shapeRow,Panel.segment,hr,hw]
    simp only [rowL,hl] at left
    simp only [rowR,hr] at right
    exact ⟨left.1,left.2.1,left.2.2.1,right.1,right.2.1,right.2.2.1⟩

open SourceMesh (knotZ)

private theorem pane_cover (i : Index) {x : ℝ} (hx : x ∈ Icc (0:ℝ) 1) :
        ∃ j < SourceMesh.count i, x ∈ Icc (knotZ i j) (knotZ i (j+1)) := by
    have cover (n : ℕ) (hn : 0 < n) (h : x ≤ knotZ i n) :
            ∃ j < n, x ∈ Icc (knotZ i j) (knotZ i (j+1)) := by
        induction n with
        | zero => omega
        | succ n ih =>
            by_cases k : knotZ i n ≤ x
            · exact ⟨n,Nat.lt_succ_self n,k,h⟩
            have hp : 0 < n := Nat.pos_of_ne_zero fun eq =>
                k (by simpa [eq,knotZ] using hx.1)
            obtain ⟨j,hj,hx⟩ := ih hp (lt_of_not_ge k).le
            exact ⟨j,hj.trans (Nat.lt_succ_self n),hx⟩
    have hn : 0 < SourceMesh.count i := by unfold SourceMesh.count; split <;> decide
    have top : knotZ i (SourceMesh.count i) = 1 := div_self (by positivity)
    exact cover _ hn (hx.2.trans_eq top.symm)

/-- On the common boundary of the two parts of a noncentral band,
`shapeRow` assigns the signal to the part on the left. In that case use the
identical endpoint of the left pane even if the test came from the right. -/
theorem output_pane (i : Index) (r : Bool) {z : ℝ} (hz : z ∈ Icc (0:ℝ) 1) :
        ∃ R : Bool, ∃ j : ℕ, j < SourceMesh.count i ∧
            (Site.face i r z).row = Panel.segment i R ∧
            (SourceMesh.pane i R j).Holds (signal i 0 (coord i r z)) := by
    suffices ∃ R : Bool, ∃ x ∈ Icc (0:ℝ) 1, coord i r z = coord i R x ∧
            (Site.face i r z).row = Panel.segment i R by
        obtain ⟨R,x,hx,he,hr⟩ := this
        obtain ⟨j,hj,h⟩ := pane_cover i hx
        rw [he]
        exact ⟨R,j,hj,hr,((SourceMesh.pane_ok i R j hj).1 x h).1⟩
    by_cases hi : i = 0
    · exact ⟨r,z,hz,rfl,by simp [Site.row,shapeRow,Panel.segment,hi]⟩
    have left : coord i false 1 = base i - 1 := by
        simp [coord,pos,mix,start,stop,splitAt,hi]
        ring
    cases r
    · have h := (SourceMesh.Formula.coord_mono i false hz.2).trans_eq left
      exact ⟨false,z,hz,rfl,by simp [Site.row,shapeRow,Panel.segment,hi,h]⟩
    have right : coord i true z = base i - 1 + z := by
        simp [coord,pos,mix,start,stop,splitAt,hi]
        ring
    rcases hz.1.eq_or_lt with h|h
    · have he : coord i true z = base i - 1 := by rw [right,← h,add_zero]
      exact ⟨false,1,⟨zero_le_one,le_rfl⟩,he.trans left.symm,
          by simp [Site.row,shapeRow,Panel.segment,hi,he]⟩
    have h' : ¬coord i true z ≤ base i - 1 := by rw [right]; linarith only [h]
    exact ⟨true,z,hz,rfl,by simp [Site.row,shapeRow,Panel.segment,hi,h']⟩

/-- In a secant, the other factor in the difference of squares is
the average of the two offsets. In a single pass it is half the offset. -/
private def squareCost (two : Bool) (a d : Bound) : Bound :=
    if two then a*d else (a*d).per 2

private theorem square_fit {two : Bool} {a d : Bound} {x y : ℝ}
        (hh : 0 ≤ h) (hx : Fits x a) (hy : Fits y a) (hd : Fits (diff two x y) d h) :
        Fits (diff two (x^2/2) (y^2/2)) (squareCost two a d) h := by
    cases two
    · have k := (hx.mul hd hh).per (by decide : 0 < 2) hh
      simpa [squareCost,diff,pow_two] using k
    have hm : Fits ((x+y)/2) a := by
        apply Fits.of_abs
        rw [abs_div,abs_of_pos (by norm_num : (0:ℝ) < 2)]
        linarith only [abs_add_le x y,hx.plain,hy.plain]
    convert hm.mul hd hh using 1
    simp only [diff,if_true]
    ring

private def crossCost (two : Bool) (x dx a da : Bound) : Bound :=
    if two then x*da + a*dx else x*da

private theorem cross_fit {two : Bool} {X D A H : Bound} {x y a d : ℝ}
        (hh : 0 ≤ h) (hx : Fits x X) (hd : Fits d A)
        (hxy : Fits (diff two x y) D h) (had : Fits (diff two a d) H h) :
        Fits (diff two (x*a) (y*d)) (crossCost two X D A H) h := by
    cases two
    · exact hx.mul had hh
    convert (hx.mul had hh).add (hd.mul hxy hh) using 1
    simp only [diff,if_true]
    ring

private def seamCost (two : Bool) (p v : Radii) (j : Fin 5) : Bound :=
    let L := Panel.segment j.castSucc true
    let R := Panel.segment j.succ false
    let cut := crossCost two (p.cut j.castSucc+p.phase) (v.cut j.castSucc+v.phase)
        (p.action L+p.action R) (v.action L+v.action R)
    (cut + (squareCost two (p.action R) (v.action R) +
        squareCost two (p.action L) (v.action L))).per 25

/-- Subtracting the same phase from the cut and both actions preserves
the wedge. Expand only after applying the bounds in these coordinates. -/
private theorem seam_fit (c : Configuration b t u p v h) {j : Fin 5}
        (hv : sitePair s.model b t u l (.seam j) V W) :
        Fits (diff b.two (Bayes.wedge t l (.seam j) V) (Bayes.wedge u l (.seam j) W))
            (seamCost b.two p v j) h := by
    obtain ⟨ha,ha',hda,hb,hb',hdb⟩ := output_seam c hv
    have hp : Fits (phaseAt t l) p.phase := by
        rw [← relative_phase, Fits,phaseAt,orient_abs]
        exact c.here.angle (Radii.left c.ends)
    have cut := (c.here.bound (Radii.left c.ends) l j.castSucc).sub hp
    have step := (c.step.bound (Radii.delta c.ends) l j.castSucc).sub (phase_step c l)
    rw [phase_shifts,shifts] at step
    have sub (x y a d : ℝ) :
            diff b.two x y - diff b.two a d = diff b.two (x-a) (y-d) := by
        cases b.two <;> simp [diff]
        ring
    rw [sub] at step
    have speed := hda.sub hdb
    rw [sub] at speed
    have cross := cross_fit c.positive.le cut (ha'.sub hb') step speed
    have sq := (square_fit c.positive.le hb hb' hdb).sub (square_fit c.positive.le ha ha' hda)
    convert (cross.add sq).per (by decide : 0 < 25) c.positive.le using 1
    cases b.two <;> simp [Bayes.wedge,diff,relative] <;> ring

/-- The uniform Gram allowance in units of 10⁻²¹. Each noncentral band
occupies two consecutive profile rows. The five cuts follow the profiles. -/
private def gramUnits : Inner → ℕ :=
    ![25400,23400,23400,36200,36200,79200,79200,398000,398000,15120000,15120000,
        1748,3640,10640,48600,1356000]

private theorem gram_le (a : Site) :
        Gram.Fixed.fee a ≤ (Bound.ofRatio (gramUnits a.row) (10^21)).val := by
    refine le_trans ?_ (Bound.ratio_high _ (by decide : 0 < 10^21))
    cases a with
    | face i r z =>
        by_cases hx : coord i r z ≤ base i - 1 <;>
            simp only [Site.row,shapeRow,hx,if_true,if_false] <;>
            fin_cases i <;> norm_num [Gram.Fixed.fee,gramUnits,Matrix.cons_val]
    | seam j =>
        fin_cases j <;> norm_num [Site.row,cutRow,Gram.Fixed.fee,gramUnits,Matrix.cons_val]

-- Include the factor 1 + 10⁻⁴⁰ before rounding the remainder coefficient.
private def faceRest (v : Radii) (i : Inner) :=
    Bound.ofRatio (3*(10^40+1)) (10^52) * (v.action i+v.phase)

private def seamRest (v : Radii) (j : Fin 5) :=
    let L := Panel.segment j.castSucc true
    let R := Panel.segment j.succ false
    Bound.ofRatio (10^40+1) (10^54) * ((v.action L+v.phase)+(v.action R+v.phase))

private def motion (two : Bool) (p v : Radii) (i : Inner) : Bound :=
    if hi : 11 ≤ i.val then
        let j : Fin 5 := ⟨i.val-11,by omega⟩
        seamCost two p v j + seamRest v j
    else faceRest v i

/-- The fixed reserve covers the truncation cost and the single-pass
term. The endpoint derivative cost scales separately with the phase. -/
def staticFee (two : Bool) (p v : Radii) (i : Inner) : Bound :=
    motion two p v i + Bound.ofRatio 4 (10^60)*v.phase +
        Bound.ofRatio 5 (10^25) + Bound.ofRatio (gramUnits i) (10^21)

private theorem motion_ok (c : Configuration b t u p v h) (a : Site) (ha : a.Valid)
        (hv : sitePair s.model b t u l a V W) :
        |diff b.two (Bayes.wedge t l a V) (Bayes.wedge u l a W)| +
            (1+1e-40)*Baseline.remainder b.two V W a ≤ (motion b.two p v a.row).val*h := by
    cases a with
    | face i r z =>
        have hr : ¬11 ≤ (Site.face i r z).row.val := by
            rw [Site.row,shapeRow]
            split
            · decide
            exact Nat.not_le.mpr ((Nat.sub_le _ _).trans_lt (by omega : 2*i.val < 11))
        have hs := (output_faces c ha hv).2.2.2
        have hk : Fits ((1+1e-40)*3e-12) (Bound.ofRatio (3*(10^40+1)) (10^52)) := by
            apply Fits.of_pos (by norm_num)
            refine le_trans ?_ (Bound.ratio_high _ (by decide : 0 < 10^52))
            norm_num
        have hm := hk.mul hs c.positive.le
        rw [Fits,abs_mul,abs_of_pos (by norm_num : (0:ℝ) < (1+1e-40)*3e-12)] at hm
        rw [motion,dif_neg hr]
        simp only [Bayes.wedge, Baseline.remainder, ← mul_assoc]
        have hz : diff b.two 0 0 = 0 := by simp [diff]
        rw [hz,abs_zero,zero_add]
        exact hm
    | seam j =>
        have row : motion b.two p v (Site.seam j).row =
                seamCost b.two p v j + seamRest v j := by
            simp [motion,Site.row,cutRow]
        obtain ⟨_,_,hda,_,_,hdb⟩ := output_seam c hv
        have ha := raw_step c hda
        have hb := raw_step c hdb
        have hk : Fits ((1+1e-40)*1e-14) (Bound.ofRatio (10^40+1) (10^54)) := by
            apply Fits.of_pos (by norm_num)
            exact le_trans (by norm_num) (Bound.ratio_high (10^40+1) (by decide : 0 < 10^54))
        have hm : Fits (|diff b.two (V.1-Baseline.before j) (W.1-Baseline.before j)| +
                |diff b.two (V.2-Baseline.after j) (W.2-Baseline.after j)|)
                ((v.action (Panel.segment j.castSucc true)+v.phase) +
                (v.action (Panel.segment j.succ false)+v.phase)) h := by
            rw [Fits,abs_of_nonneg (by positivity),Bound.val_add,add_mul]
            exact add_le_add ha hb
        rw [row,Bound.val_add,add_mul _ _ h]
        refine add_le_add (seam_fit c hv) ?_
        rw [Baseline.remainder,← mul_assoc]
        exact (hk.mul hm c.positive.le).pos

/-- All terms of the Gram estimate except for the integral. -/
theorem staticFee_ok (c : Configuration b t u p v h) (a : Site) (ha : a.Valid) (l : Bool)
        (V W : Pair) (hv : sitePair s.model b t u l a V W)
        (σ : ℝ) (hσ : σ = 1 ∨ σ = -1) (E : Gram.Slot → Gram.Slot → ℝ)
        (he : Gram.Fixed.Paid E b h) (cost : ℝ) (hc : cost ≤ 2e-26*h) :
        let D := shifts b.two t u
        σ * diff b.two (Bayes.wedge t l a V) (Bayes.wedge u l a W) +
            (1+1e-40) * Baseline.remainder b.two V W a + 4e-60 * |phaseAt D l| +
            2*cost + Baseline.single b.two 2e-60 +
            Gram.toll E l a D + Gram.price E b D l a ≤ (staticFee b.two p v a.row).val*h := by
    have sign (x : ℝ) : σ*x ≤ |x| := by
        rcases hσ with rfl|rfl
        · simpa only [one_mul] using le_abs_self x
        simpa only [neg_one_mul] using neg_le_abs x
    have mov := (add_le_add_right (sign _) _).trans (motion_ok c a ha hv)
    have k : Fits 4e-60 (Bound.ofRatio 4 (10^60)) := by
        apply Fits.of_pos (by norm_num)
        exact le_trans (by norm_num) (Bound.ratio_high 4 (by decide : 0 < 10^60))
    have ph := k.mul (phase_step c l) c.positive.le
    rw [Fits,abs_mul,abs_of_pos (by norm_num : (0:ℝ) < 4e-60)] at ph
    have tiny : 2*cost + Baseline.single b.two 2e-60 ≤ (Bound.ofRatio 5 (10^25)).val*h := by
        refine le_trans ?_ (mul_le_mul_of_nonneg_right
            (Bound.ratio_high 5 (by decide : 0 < 10^25)) c.positive.le)
        by_cases two : b.two = true
        · simp only [Baseline.single,if_pos two]
          linarith only [hc,c.positive]
        simp only [Baseline.single,if_neg two]
        linarith only [hc,c.fixed two]
    have gram := (he t u c.ends l a).trans (mul_le_mul_of_nonneg_left (gram_le a) c.positive.le)
    dsimp only [staticFee]
    rw [Bound.val_add,Bound.val_add,Bound.val_add]
    rw [mul_comm h] at gram
    rw [add_mul _ _ h,add_mul _ _ h,add_mul _ _ h,add_assoc _ (Gram.toll ..),
        add_assoc _ (2*cost)]
    exact add_le_add (add_le_add (add_le_add mov ph) tiny) gram

end
end Witsenhausen.Anchor.Discharge.CoreStepsCert.Envelope.Numeric
