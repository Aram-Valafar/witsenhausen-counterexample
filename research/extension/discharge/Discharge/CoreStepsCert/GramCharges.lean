import Discharge.CoreStepsCert.GramScan

/-! A common bound on both linear error charges. Every coefficient in
the final test is nonnegative. The panel weights distinguish the narrow
outer segments from the inner segments with larger source mass. -/

namespace Witsenhausen.Anchor.Discharge.CoreStepsCert.Gram.Fixed

open Parameters Reference CentralNorm Panel CoreShrinkWitness
open Envelope (speedCap)
open Envelope.Probability (upper)
noncomputable section
set_option maxHeartbeats 3500000

def rawMax (i : Inner) := max (opening i) (net i)

structure Caps (b : Request) (z : ℝ) : Prop where
    nonneg : 0 ≤ z
    raw : ∀ i, b.delta.raw i ≤ z * rawMax i
    angle : b.delta.angle ≤ z * 2.4e-6
    edge : b.delta.edge ≤ z * 0.75

theorem absolute_caps {B : Panel.Box} (h : (∀ i, B.raw i ≤ opening i) ∧
        B.angle ≤ 0.000002326 ∧ B.edge = 0.0627) : Caps (absolute B) 1 := by
    refine ⟨zero_le_one,fun i => ?_,?_,?_⟩
    · rw [one_mul]
      exact (h.1 i).trans (le_max_left _ _)
    · exact h.2.1.trans (by norm_num)
    change B.edge ≤ _
    rw [h.2.2]
    norm_num

theorem sec_caps {z : ℝ} (hz : 0 < z) : Caps (sec s z) z := by
    refine ⟨hz.le,fun i => ?_,?_,?_⟩
    · change z * CentralNorm.weight i.castSucc + z * CentralNorm.weight 16 * s.model.tangent i ≤ _
      rw [mul_assoc z (CentralNorm.weight 16),← mul_add]
      exact mul_le_mul_of_nonneg_left ((axes_total i).trans (le_max_right _ _)) hz.le
    · change z * (1.2e-6:ℝ) ≤ _
      exact mul_le_mul_of_nonneg_left (by norm_num) hz.le
    change 0.743*z ≤ _
    linarith only [hz]

def movementMax : Index → ℝ := ![2.4e-6,2.5e-6,2.8e-6,6.8e-6,8.1e-4,0.75]

def motionMax (i : Index) (r : Bool) :=
    let a := if i = 0 then movementMax 0 else movementMax (i-1)
    if i = 0 ∨ r = true then max a (movementMax i) else a

def pace (i : Index) (r : Bool) :=
    max (rawMax (Panel.segment i r) + (2.4e-6 + 0.04*motionMax i r)) 0

def panelMass : Index → ℕ := ![900000000,850000000,100000000,2600000,37000,300]
def seamMass : Fin 5 → ℕ := ![160000000,31000000,800000,5000,90]

theorem cuts_bounded (j : Fin 5) : rawMax (cutRow j) ≤ movementMax j.castSucc := by
    fin_cases j <;> norm_num [rawMax,cutRow,movementMax,net,opening,Matrix.cons_val,max_def]

variable {b : Request} {z : ℝ} {t u : Edges}

theorem Caps.edges (h : Caps b z) (e : Endpoints s.model b t u) (l : Bool) (i : Index) :
        |shifts b.two t u l i| ≤ z * movementMax i := by
    refine Fin.lastCases ?_ (fun j => ?_) i
    · exact (e.step.2 l).trans h.edge
    exact ((e.cuts l j).2.2.1.trans (h.raw (cutRow j))).trans
        (mul_le_mul_of_nonneg_left (cuts_bounded j) h.nonneg)

theorem Caps.speed (h : Caps b z) (e : Endpoints s.model b t u)
        (l : Bool) (i : Index) (r : Bool) :
        max (speedCap b (shifts b.two t u) l i r) 0 ≤ z * pace i r := by
    let D := shifts b.two t u
    have a : |low D l i| ≤ z * (if i = 0 then movementMax 0 else movementMax (i-1)) := by
        unfold low
        split
        · rw [abs_neg]
          exact h.edges e (!l) 0
        exact h.edges e l _
    have k : Envelope.travel D l i r ≤ z * motionMax i r := by
        simp only [Envelope.travel,motionMax]
        split
        · rw [mul_max_of_nonneg _ _ h.nonneg]
          exact max_le_max a (h.edges e l i)
        exact a
    have ek : Envelope.region i r = Panel.segment i r := by
        have h0 : (0.5:ℝ) ∈ Set.Ioo 0 1 := by constructor <;> norm_num
        exact (Envelope.row_eq i r h0).symm.trans (segment_row i r h0)
    rw [speedCap,ek,pace,mul_max_of_nonneg _ _ h.nonneg,mul_zero]
    apply max_le_max _ le_rfl
    exact (add_le_add (h.raw _) (add_le_add h.angle
        (mul_le_mul_of_nonneg_left k (by norm_num : (0:ℝ) ≤ 0.04)))).trans_eq (by ring)

open private Envelope.Probability.leftMass Envelope.Probability.rightMass
    from Discharge.CoreStepsCert in
theorem mass_bounds (i : Index) :
        (∀ r, 0 ≤ upper i r) ∧ ∑ r, upper i r * pace i r ≤ (panelMass i:ℝ)/10^15 := by
    fin_cases i <;>
        norm_num [Fintype.sum_bool,Bool.forall_bool,upper,Envelope.Probability.leftMass,
            Envelope.Probability.rightMass,pace,rawMax,opening,net,Panel.segment,motionMax,
            movementMax,panelMass,max_def,Matrix.cons_val,Fin.sub_def]

open private fHiQ fLoQ_le from Discharge.CoreShrinkWitness in
theorem cut_bounds (j : Fin 5) :
        sourcePDF (base j.castSucc) * movementMax j.castSucc ≤ (seamMass j:ℝ)/10^15 := by
    have h : 0 ≤ movementMax j.castSucc := by
        fin_cases j <;> norm_num [movementMax,Matrix.cons_val]
    apply (mul_le_mul_of_nonneg_right (fLoQ_le j).2 h).trans
    let m : Fin 5 → ℚ := ![24/10^7,25/10^7,28/10^7,68/10^7,81/10^5]
    have u : ∀ k, fHiQ k * m k ≤ (seamMass k:ℚ)/10^15 := by decide +kernel
    have v : movementMax j.castSucc = (m j:ℝ) := by
        fin_cases j <;> norm_num [movementMax,m,Matrix.cons_val]
    rw [v]
    have q : (↑(fHiQ j * m j) : ℝ) ≤ ↑((seamMass j / 10^15) : ℚ) :=
        Rat.cast_le.mpr (u j)
    push_cast at q
    exact q

theorem Caps.panel_bound (h : Caps b z) (e : Endpoints s.model b t u)
        (l : Bool) (i : Index) :
        (∑ r, upper i r * max (speedCap b (shifts b.two t u) l i r) 0) ≤
            z * ((panelMass i:ℝ)/10^15) := by
    refine le_trans ?_ (mul_le_mul_of_nonneg_left (mass_bounds i).2 h.nonneg)
    rw [Finset.mul_sum]
    apply Finset.sum_le_sum
    intro r _
    rw [mul_left_comm z]
    exact mul_le_mul_of_nonneg_left (h.speed e l i r) ((mass_bounds i).1 r)

theorem Caps.column_bound (h : Caps b z) (e : Endpoints s.model b t u)
        (l : Bool) (j : Fin 5) :
        |column (shifts b.two t u) l j| ≤ z * ((seamMass j:ℝ)/10^15) := by
    rw [column,abs_mul,abs_of_pos (sourcePDF_pos _)]
    refine le_trans ?_ (mul_le_mul_of_nonneg_left (cut_bounds j) h.nonneg)
    rw [mul_left_comm z]
    exact mul_le_mul_of_nonneg_left (h.edges e l j.castSucc) (sourcePDF_pos _).le

/-- A common integer unit of 10²¹ allows all powers through seven to
be carried exactly. -/
def width : Index → ℕ := ![118,118,119,122,126,132]
def powerCap (i : Index) (n : Fin 8) : ℕ := width i ^ n.val * 1000 ^ (7-n.val)

theorem amplitude_nn (i : Index) : 0 ≤ amplitude i :=
    Finset.sum_nonneg (fun _ _ => abs_nonneg _)

theorem powerCap_bound (i : Index) (n : Fin 8) :
        amplitude i ^ n.val ≤ (powerCap i n:ℝ)/10^21 := by
    have h : ∀ j : Index, Panel.size j ≤ (width j:ℤ)*10^12 := by decide +kernel
    have e : amplitude i ≤ (width i:ℝ)/1000 := by
        rw [amp_scaled]
        have v : (Panel.size i:ℝ) ≤ width i * (10:ℝ)^12 := by exact_mod_cast h i
        linarith only [v]
    refine (pow_le_pow_left₀ (amplitude_nn i) e n.val).trans_eq ?_
    rw [powerCap,Nat.cast_mul,Nat.cast_pow,Nat.cast_pow,Nat.cast_ofNat,div_pow]
    have v : (1000:ℝ)^(7-n.val)*1000^n.val = 10^21 := by
        rw [← pow_add,Nat.sub_add_cancel (by omega : n.val ≤ 7)]
        norm_num
    field_simp
    rw [mul_assoc,mul_comm ((1000:ℝ)^n.val),v]

def radiusNat (v : Packet) (l : Bool) (a : Site) (j : Slot) : ℕ :=
    let f := fun k => cost v (if l then !j.1 else j.1) k (index j)
    match a with
    | .face i _ _ => ∑ n : Fin 8, powerCap i n * f (index (face l i n))
    | .seam m => 10^21 * f (index (cut l m))

def weightNat (v : Packet) (l : Bool) (a : Site) (L : Bool) (i : Index) : ℕ :=
    ∑ n : Fin 8, radiusNat v l a (face L i n) * powerCap i n

def feeNat (v : Packet) (l : Bool) (a : Site) : ℕ :=
    (∑ L, ∑ j, 10^21 * radiusNat v l a (cut L j) * seamMass j) +
        (∑ L, ∑ i, weightNat v l a L i * panelMass i)

theorem radius_bounds (v : Packet) (l : Bool) (a : Site) (j : Slot) :
        0 ≤ radius (error v) l a j ∧ radius (error v) l a j ≤ (radiusNat v l a j:ℝ)/10^39 := by
    cases a with
    | seam m =>
        simp only [radius,error,radiusNat,cut,Nat.cast_mul,Nat.cast_pow,Nat.cast_ofNat]
        exact ⟨by positivity,by apply le_of_eq; ring⟩
    | face i r x =>
        simp only [radius,error,radiusNat,face,Nat.cast_sum,Nat.cast_mul,Finset.sum_div]
        have h := amplitude_nn i
        refine ⟨Finset.sum_nonneg fun n _ => by positivity,Finset.sum_le_sum fun n _ => ?_⟩
        exact (mul_le_mul_of_nonneg_right (powerCap_bound i n)
            (by positivity : (0:ℝ) ≤
                (cost v (if l then !j.1 else j.1) (index (face l i n)) (index j):ℝ)/10^18)
            ).trans_eq (by unfold face; ring)

theorem weight_bounds (v : Packet) (l : Bool) (a : Site) (L : Bool) (i : Index) :
        0 ≤ weight (error v) l a L i ∧
        weight (error v) l a L i ≤ (weightNat v l a L i:ℝ)/10^60 := by
    have h := amplitude_nn i
    simp only [weight,weightNat,Nat.cast_sum,Nat.cast_mul,Finset.sum_div]
    refine ⟨Finset.sum_nonneg (fun n _ => mul_nonneg (radius_bounds _ _ _ _).1
        (pow_nonneg h _)),Finset.sum_le_sum fun n _ => ?_⟩
    exact (mul_le_mul (radius_bounds v l a (face L i n)).2
        (powerCap_bound i n) (pow_nonneg h _) (by positivity)).trans_eq (by ring)

theorem Caps.bound (h : Caps b z) (e : Endpoints s.model b t u)
        (v : Packet) (l : Bool) (a : Site) :
        let D := shifts b.two t u
        toll (error v) l a D + price (error v) b D l a ≤ z * ((feeNat v l a:ℝ)/10^75) := by
    intro D
    rw [feeNat,Nat.cast_add,add_div,mul_add]
    apply add_le_add
    · simp only [toll,Nat.cast_sum,Finset.sum_div,Finset.mul_sum]
      refine Finset.sum_le_sum fun L _ => Finset.sum_le_sum fun j _ => ?_
      refine (mul_le_mul (radius_bounds v l a (cut L j)).2 (h.column_bound e L j)
          (abs_nonneg _) (by positivity)).trans_eq ?_
      push_cast
      ring
    simp only [price,Nat.cast_sum,Finset.sum_div,Finset.mul_sum]
    refine Finset.sum_le_sum fun L _ => Finset.sum_le_sum fun i _ => ?_
    have w := weight_bounds v l a L i
    have g := h.panel_bound e L i
    have nonneg :
            0 ≤ ∑ r, upper i r * max (speedCap b D L i r) 0 :=
        Finset.sum_nonneg fun r _ => mul_nonneg ((mass_bounds i).1 r) (le_max_right _ _)
    refine le_trans ?_ ((mul_le_mul w.2 g nonneg (by positivity)).trans_eq ?_)
    · rw [Finset.mul_sum]
      exact Finset.sum_le_sum fun _ _ => (mul_left_comm _ _ _).le
    push_cast
    ring

def faceLimit : Index → ℕ := ![25400,23400,36200,79200,398000,15120000]
def seamLimit : Fin 5 → ℕ := ![1748,3640,10640,48600,1356000]

def limit : Site → ℕ
    | .face i _ _ => faceLimit i
    | .seam j => seamLimit j

theorem fee_eq (a : Site) : fee a = (limit a:ℝ)/10^21 := by
    cases a with
    | face i => fin_cases i <;> norm_num [fee,limit,faceLimit,Matrix.cons_val]
    | seam j => fin_cases j <;> norm_num [fee,limit,seamLimit,Matrix.cons_val]

def Within (v : Packet) : Prop :=
    ∀ l, (∀ i : Index, feeNat v l (.face i false 0) ≤ faceLimit i * 10^54) ∧
        ∀ j : Fin 5, feeNat v l (.seam j) ≤ seamLimit j * 10^54

theorem Within.paid {v : Packet} (w : Within v) (h : Caps b z) : Paid (error v) b z := by
    intro t u e l a
    have k : feeNat v l a ≤ limit a * 10^54 := by
        cases a with
        | face i => exact (w l).1 i
        | seam j => exact (w l).2 j
    refine (h.bound e v l a).trans (mul_le_mul_of_nonneg_left ?_ h.nonneg)
    rw [fee_eq]
    have r : (feeNat v l a:ℝ) ≤ limit a * (10:ℝ)^54 := by exact_mod_cast k
    linarith only [r]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 500000000 in
theorem within : Within total := by
    unfold Within
    decide +kernel

theorem absolute_paid (j : Fin 13) : Paid (error total) (absolute (s.boxes j)) 1 :=
    within.paid (absolute_caps (opening_caps j))

theorem secant_paid (t : ℝ) (ht : 0 < t) : Paid (error total) (sec s t) t :=
    within.paid (sec_caps ht)

end
end Witsenhausen.Anchor.Discharge.CoreStepsCert.Gram.Fixed
