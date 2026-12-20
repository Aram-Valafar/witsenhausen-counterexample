import Discharge.CoreStepsCert.Response

/-! Radii and available prices for the six absolute requests and the
normalized secant request. The kernel checks the directed rounding
after the bounds are packed. -/

namespace Witsenhausen.Anchor.Discharge.CoreStepsCert.Envelope.Numeric.Cases

open Parameters Reference CentralNorm Panel CoreShrinkWitness

noncomputable section
set_option maxHeartbeats 8000000
set_option maxRecDepth 12000
set_option exponentiation.threshold 512

namespace Input

structure Data where
    raw : Inner → ℚ
    off : Inner → ℚ
    angle : ℚ
    edge : ℚ

structure Exact (d : Data) (B : Panel.Box) (h : ℝ) : Prop where
    raw : ∀ i, B.raw i = (d.raw i:ℝ)*h
    off : ∀ i, B.off i = (d.off i:ℝ)*h
    angle : B.angle = (d.angle:ℝ)*h
    edge : B.edge = (d.edge:ℝ)*h

open private tanVecQ tanVec_eq_Q weightQ from Discharge.CoreShrinkWitness

def tangent (i : Index) (j : Inner) : ℚ :=
    if i = 1 then 0.008 else if i = 2 then 0.049 else tanVecQ j

def change : Fin 4 → ℚ := ![0.03,0.055,0.08,0.1]

theorem tangent_eq (i : Index) (j : Inner) : (tangent i j:ℝ) = cap i j := by
    have h : s.model.tangent j = (tanVecQ j:ℝ) := tanVec_eq_Q j
    unfold tangent cap
    split_ifs <;> norm_num [h]

theorem change_eq (j : Fin 4) : (change j:ℝ) = gapCap j := by
    fin_cases j <;> norm_num [change,gapCap]

def Above (b : Bound) (x : ℚ) : Prop := x*Bound.scale ≤ b.n
instance (b : Bound) (x : ℚ) : Decidable (Above b x) := by unfold Above; infer_instance

theorem Above.sound {b : Bound} {x : ℚ} (h : Above b x) : (x:ℝ) ≤ b.val := by
    rw [Bound.val,le_div_iff₀ Bound.scale_real]
    unfold Above at h
    exact_mod_cast h

def Check (d : Data) (w : Radii) : Prop :=
    Above w.phase d.angle ∧ Above (w.cut 5) d.edge ∧
    (∀ j, Above (w.cut j.castSucc) (d.raw (cutRow j))) ∧
    (∀ i r, let j := Panel.segment i r
        Above (w.action j) (min (d.raw j) (d.off j+d.angle*tangent i j))) ∧
    min (d.raw (cutRow 0)) (d.off (cutRow 0)) * Bound.scale ≤
        (w.width 0).n * (3.294624623518283:ℚ) ∧
    (∀ j : Fin 4, let a := cutRow j.castSucc; let b := cutRow j.succ
        Above (w.width j.succ.castSucc)
            (min (d.raw a+d.raw b) (d.off a+d.off b+d.angle*change j))) ∧
    Above (w.width 5) (d.raw (cutRow 4)+d.edge)

instance (d : Data) (w : Radii) : Decidable (Check d w) := by unfold Check; infer_instance

theorem row (i : Index) (r : Bool) : region i r = Panel.segment i r := by
    have hz : (0.5:ℝ) ∈ Set.Ioo 0 1 := by constructor <;> norm_num
    exact (Envelope.row_eq i r hz).symm.trans (segment_row i r hz)

theorem Check.sound {d : Data} {w : Radii} {B : Panel.Box} {h : ℝ}
        (p : Check d w) (e : Exact d B h) (hh : 0 ≤ h) : w.Handles B h := by
    obtain ⟨p₁,p₂,p₃,p₄,p₅,p₆,p₇⟩ := p
    have lift {x : ℚ} {a : Bound} (c : Above a x) := mul_le_mul_of_nonneg_right c.sound hh
    refine ⟨hh,e.angle.trans_le (lift p₁),e.edge.trans_le (lift p₂),
        fun j => (e.raw _).trans_le (lift (p₃ j)),?_,?_,?_,?_⟩
    · intro i r
      dsimp only
      rw [row,e.raw,e.off,e.angle,mul_right_comm _ h,← add_mul,← min_mul_of_nonneg _ _ hh]
      have t := lift (p₄ i r)
      push_cast at t
      rwa [tangent_eq] at t
    · have t : min (d.raw (cutRow 0):ℝ) (d.off (cutRow 0):ℝ) * Bound.scale ≤
              (w.width 0).n * (3.294624623518283:ℝ) := by
              have a : (↑(min (d.raw (cutRow 0)) (d.off (cutRow 0))*Bound.scale:ℚ):ℝ) ≤
                      ↑((w.width 0).n * 3.294624623518283:ℚ) := Rat.cast_le.mpr p₅
              norm_num at a ⊢
              exact a
      rw [e.raw,e.off,← min_mul_of_nonneg _ _ hh,mul_right_comm _ h]
      apply mul_le_mul_of_nonneg_right _ hh
      rw [Bound.val,div_mul_eq_mul_div,le_div_iff₀ Bound.scale_real]
      exact t
    · intro j
      dsimp only
      rw [e.raw,e.raw,e.off,e.off,e.angle,mul_right_comm _ h,← add_mul,← add_mul,
          ← add_mul,← min_mul_of_nonneg _ _ hh]
      have t := lift (p₆ j)
      push_cast at t
      rwa [change_eq] at t
    rw [e.raw,e.edge,← add_mul]
    have t := lift p₇
    push_cast at t
    exact t

open private box1 box2 box3 box4 box5 box6 sweepBoxes tanVec
    resRadQ1 resRadQ2 resRadQ3 resRadQ4 resRadQ5
    from Discharge.CoreShrinkWitness

private def input0 : Data :=
    let r : Inner → ℚ := ![8.64354e-7, 9.60188e-7, 9.63097e-7, 1.51976e-6, 1.53031e-6,
        3.79380e-6, 3.93889e-6, 4.46106e-5, 6.03670e-5, 0.00341210, 0.00567610, 2.34e-6,
        2.42e-6, 2.71e-6, 6.70e-6, 0.00044]
    ⟨r,fun k => r k + 0.000002326 * tanVecQ k,0.000002326,0.0627⟩

private def input1 : Data :=
    let r : Inner → ℚ := ![3.548513e-8, 8.218133e-8, 8.453343e-8, 2.364856e-7,
        2.388686e-7, 4.476405e-7, 4.574539e-7, 0.000001247308, 0.00001768712, 0.001140331,
        0.003209064, 0.000002326400, 0.000002385392, 0.000002498942, 0.000002810437,
        0.00044]
    let f : Inner → ℚ := ![5.93350e-10, 7.67218e-10, 7.93199e-10, 1.54771e-9, 1.60459e-9,
        5.67808e-9, 1.08390e-8, 5.49445e-7, 0.0000169768, 0.00113925, 0.00320788,
        2.82797e-10, 1.12264e-9, 3.01865e-9, 1.55865e-7, 0.0004428562]
    ⟨r,f,0.000002326,0.0627⟩

private def input2 : Data :=
    let r : Inner → ℚ := ![2.74443e-8, 6.3999e-8, 6.5828e-8, 1.84648e-7, 1.86479e-7,
        3.47546e-7, 3.51587e-7, 6.14283e-7, 0.000003639, 0.000232297, 0.00230642,
        0.00000182702, 0.00000187276, 0.00000196059, 0.00000209663, 0.0000927785]
    ⟨r,resRadQ1,0.000001827,0.0627⟩

private def input3 : Data :=
    let r : Inner → ℚ := ![1.6658e-8, 3.88656e-8, 3.99762e-8, 1.12155e-7, 1.13266e-7,
        2.11044e-7, 2.13361e-7, 3.57441e-7, 0.0000014786, 0.000101337, 0.00216883,
        0.00000111031, 0.00000113807, 0.00000119139, 0.00000127069, 0.0000348619]
    ⟨r,resRadQ2,0.0000011103,0.0627⟩

private def input4 : Data :=
    let r : Inner → ℚ := ![6.69816e-9, 1.56277e-8, 1.60743e-8, 4.50969e-8, 4.55438e-8,
        8.48785e-8, 8.58845e-8, 1.56825e-7, 0.00000120755, 0.0000964234, 0.00216226,
        4.46441e-7, 4.57605e-7, 4.79049e-7, 5.12821e-7, 0.0000320333]
    ⟨r,resRadQ3,4.4644e-7,0.0627⟩

private def input5 : Data :=
    let r : Inner → ℚ := ![1.61937e-9, 3.77782e-9, 3.88577e-9, 1.09015e-8, 1.10097e-8,
        2.05573e-8, 2.08865e-8, 5.52349e-8, 0.00000110288, 0.0000961786, 0.002162017,
        1.07911e-7, 1.1061e-7, 1.158e-7, 1.26485e-7, 0.0000315763]
    ⟨r,resRadQ4,1.0791e-7,0.0627⟩

private def input6 : Data :=
    let r : Inner → ℚ := ![6.118996e-10, 1.427057e-9, 1.467842e-9, 4.117788e-9,
        4.158907e-9, 7.795985e-9, 7.990838e-9, 3.508608e-8, 0.000001082411, 0.00009615204,
        0.002162017, 4.074582e-8, 4.176558e-8, 4.373204e-8, 4.983661e-8, 0.00003149473]
    ⟨r,resRadQ5,4.07434e-8,0.0627⟩

def absoluteData : Fin 7 → Data := ![input0,input1,input2,input3,input4,input5,input6]

def secData : Data :=
    let w := fun j : Inner => weightQ j.castSucc
    ⟨fun j => w j+weightQ 16*tanVecQ j,w,weightQ 16,0.743⟩

private theorem tangent_cast (j : Inner) : (tanVecQ j:ℝ) = s.model.tangent j :=
    (tanVec_eq_Q j).symm

private theorem weight_cast (i : Row) : (weightQ i:ℝ) = CentralNorm.weight i := by
    fin_cases i <;> norm_num [weightQ,CentralNorm.weight,Matrix.cons_val]

theorem sec_exact (h : ℝ) : Exact secData (sec s h).delta h := by
    refine ⟨fun i => ?_,fun i => ?_,?_,?_⟩ <;>
        simp only [secData,sec,Rat.cast_add,Rat.cast_mul,tangent_cast,weight_cast] <;>
        norm_num <;> ring

theorem abs_exact (j : Fin 7) :
        Exact (absoluteData j) (s.boxes ⟨j.val,by omega⟩) 1 := by
    fin_cases j
    · change Exact input0 (firstBox s.model) 1
      have e (i : Inner) : opening i = (input0.raw i:ℝ) := by
          fin_cases i <;> norm_num [input0,opening,Matrix.cons_val]
      refine ⟨fun i => by rw [mul_one]; exact e i, fun i => ?_,?_,?_⟩
      · change opening i + 0.000002326 * s.model.tangent i =
            (↑(input0.raw i + 0.000002326 * tanVecQ i:ℚ):ℝ)*1
        rw [e,Rat.cast_add,Rat.cast_mul,tangent_cast]
        norm_num
      · norm_num [firstBox,liftBox,input0]
      norm_num [firstBox,liftBox,input0]
    · change Exact input1 box1 1
      refine ⟨fun i => ?_,fun i => ?_,?_,?_⟩
      all_goals try fin_cases i
      all_goals norm_num [input1,box1,Matrix.cons_val]
    · change Exact input2 box2 1
      refine ⟨fun i => ?_,fun i => ?_,?_,?_⟩
      all_goals try fin_cases i
      all_goals norm_num [input2,box2,resRadQ1,Matrix.cons_val]
    · change Exact input3 box3 1
      refine ⟨fun i => ?_,fun i => ?_,?_,?_⟩
      all_goals try fin_cases i
      all_goals norm_num [input3,box3,resRadQ2,Matrix.cons_val]
    · change Exact input4 box4 1
      refine ⟨fun i => ?_,fun i => ?_,?_,?_⟩
      all_goals try fin_cases i
      all_goals norm_num [input4,box4,resRadQ3,Matrix.cons_val]
    · change Exact input5 box5 1
      refine ⟨fun i => ?_,fun i => ?_,?_,?_⟩
      all_goals try fin_cases i
      all_goals norm_num [input5,box5,resRadQ4,Matrix.cons_val]
    · change Exact input6 box6 1
      refine ⟨fun i => ?_,fun i => ?_,?_,?_⟩
      all_goals try fin_cases i
      all_goals norm_num [input6,box6,resRadQ5,Matrix.cons_val]

open private rateOrdQ0 rateOrdQ1 rateOrdQ2 rateOrdQ3 rateOrdQ4 rateOrdQ5 secOrdQ
    ratePhQ0 ratePhQ1 ratePhQ2 ratePhQ3 ratePhQ4 ratePhQ5 secPhQ
    from Discharge.CoreShrinkWitness

def ordinary : Fin 7 → Inner → ℚ :=
    ![rateOrdQ0,rateOrdQ1,rateOrdQ2,rateOrdQ3,rateOrdQ4,rateOrdQ5,secOrdQ]

def phase : Fin 7 → Inner → ℚ :=
    ![ratePhQ0,ratePhQ1,ratePhQ2,ratePhQ3,ratePhQ4,ratePhQ5,secPhQ]

def available (j : Fin 7) (i : Inner) :=
    min (ordinary j i - (if j = 6 then 0 else 1/10^14)) (phase j i)

theorem available_abs (j : Fin 6) (i : Inner) :
        (available j.castSucc i:ℝ) =
            min ((s.rates ⟨j.val,by omega⟩).ordinary i-1e-14)
                ((s.rates ⟨j.val,by omega⟩).phase i) := by
    have n : j.castSucc ≠ (6 : Fin 7) := Fin.castSucc_ne_last j
    rw [available,if_neg n]
    push_cast
    rw [show (1:ℝ)/10^14 = 1e-14 by norm_num]
    fin_cases j <;> rfl

theorem available_sec (i : Inner) :
        (available 6 i:ℝ) = min (R.ordinary i) (R.phase i) := by
    rw [available,if_pos rfl,sub_zero]
    push_cast
    rfl

def sharp (j : Inner) : ℚ :=
    if j = 1 ∨ j = 2 then 0.008 else if j = 3 ∨ j = 4 then 0.049 else tanVecQ j

def up (x : ℚ) : Bound :=
    ⟨(x.num.toNat * Bound.scale + (x.den-1))/x.den⟩

def candidate (b : Data) : Radii :=
    let c := fun j => b.raw (cutRow j)
    let d := fun j => b.off (cutRow j)
    let k : Fin 4 → ℚ := fun j =>
        min (c j.castSucc+c j.succ) (d j.castSucc+d j.succ+b.angle*change j)
    let widths : Index → ℚ := Fin.cases ((min (c 0) (d 0))/3.294624623518283)
        (Fin.lastCases (c 4+b.edge) k)
    ⟨up b.angle,fun i => up (Fin.lastCases b.edge c i),
        fun j => up (min (b.raw j) (b.off j + b.angle*sharp j)),fun i => up (widths i)⟩

/-- The widths, displacements and prices use the same 520-bit slots.
The checks below apply to the decoded values. -/
def get (z k : ℕ) : Bound := ⟨(z >>> (520*k)) % 2^520⟩

def pack (p : Radii) : ℕ :=
    let cols := [p.phase] ++ List.ofFn p.cut ++ List.ofFn p.action ++ List.ofFn p.width
    cols.foldr (fun x z => x.n + (z <<< 520)) 0

def unpack (z : ℕ) : Radii :=
    ⟨get z 0,fun i => get z (1+i.val),fun j => get z (7+j.val),fun i => get z (23+i.val)⟩

open Lean Elab Command in
run_cmd
    let save := fun (n : Name) (z : ℕ) => do
        liftCoreM <| addAndCompile (.defnDecl {
            name := (← getCurrNamespace) ++ n
            levelParams := []
            type := mkConst ``Nat
            value := mkNatLit z
            hints := .regular 1
            safety := .safe })
    let mut codes := pack (candidate secData)
    let mut prices := 0
    for k in [:7] do
        let j := Fin.ofNat 7 (6-k)
        codes := pack (candidate (absoluteData j)) + (codes <<< (520*29))
        for m in [:16] do
            let x := available j (Fin.ofNat 16 (15-m))
            prices := x.num.toNat * Bound.scale / x.den + (prices <<< 520)
    save `codes codes
    save `prices prices

end Input

open Input

def p (j : Fin 7) := unpack (codes >>> (520*29*j.val))

def v (j : Fin 7) := if j = 6 then unpack (codes >>> (520*29*7)) else p j

def price (j : Fin 7) (i : Inner) := get prices (16*j.val+i.val)

set_option maxHeartbeats 100000000

private theorem here (j : Fin 7) :
        (p j).Handles (s.boxes ⟨j.val,by omega⟩) 1 := by
    have c : ∀ i, Check (absoluteData i) (p i) := by decide +kernel
    exact (c j).sound (abs_exact j) zero_le_one

theorem covered (j : Fin 6) {t u : Edges}
        (he : Endpoints s.model (absolute (s.boxes ⟨j.val,by omega⟩)) t u) :
        Configuration (absolute (s.boxes ⟨j.val,by omega⟩)) t u
            (p j.castSucc) (v j.castSucc) 1 := by
    have n : j.castSucc ≠ (6 : Fin 7) := Fin.castSucc_ne_last j
    rw [v,if_neg n]
    exact ⟨he,direction,one_pos,fun _ => rfl,(fun h => by cases h),raw_le_one _,
        here j.castSucc,here j.castSucc,fun _ => rfl⟩

theorem sec_covered (h : ℝ) (hh : 0 < h) {t u : Edges}
        (he : Endpoints s.model (sec s h) t u) :
        Configuration (sec s h) t u (p 6) (v 6) h := by
    have c : Check secData (v 6) := by decide +kernel
    have e : s.finish = s.boxes 6 := rfl
    have a : (p 6).Handles s.finish 1 := by rw [e]; exact here 6
    exact ⟨he,direction,hh,fun ht => (ht rfl).elim,fun _ => rfl,raw_le_one 12,
        a,c.sound (sec_exact h) hh.le,fun ht => (ht rfl).elim⟩

private theorem under (j : Fin 7) (i : Inner) : (price j i).val ≤ (available j i:ℝ) := by
    have h : ∀ j i, ((price j i).n:ℚ) ≤ available j i*Bound.scale := by decide +kernel
    rw [Bound.val,div_le_iff₀ Bound.scale_real]
    exact_mod_cast h j i

theorem price_ok (j : Fin 6) (i : Inner) :
        (price j.castSucc i).val ≤ min ((s.rates ⟨j.val,by omega⟩).ordinary i-1e-14)
            ((s.rates ⟨j.val,by omega⟩).phase i) :=
    (under _ _).trans_eq (available_abs j i)

theorem sec_price (i : Inner) : (price 6 i).val ≤ min (R.ordinary i) (R.phase i) :=
    (under _ _).trans_eq (available_sec i)

end
end Witsenhausen.Anchor.Discharge.CoreStepsCert.Envelope.Numeric.Cases
