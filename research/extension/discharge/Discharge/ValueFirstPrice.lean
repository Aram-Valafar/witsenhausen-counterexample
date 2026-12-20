import Discharge.Normal
import Discharge.Slope
import Discharge.Series
import Discharge.QuickLeaves
import Discharge.ScalarIntegrals
import Discharge.ValueFirstWitness
import Discharge.ValueFirstSheetR

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal Interval

namespace Witsenhausen.Anchor.Discharge.ValueFirstPrice

open Witsenhausen.Anchor Witsenhausen.Anchor.Discharge Witsenhausen.Anchor.Frozen
open Witsenhausen.Anchor.Discharge.ValueFirstWitness
open Witsenhausen.Anchor.Discharge.ValueFirstSheetR
noncomputable section

private theorem scale_lt_155 : (ScalarIntegrals.Fixed.scale : ℝ) ≤ (10 : ℝ)^155 := by
    have h : ScalarIntegrals.Fixed.scale ≤ 10^155 := by decide +kernel
    exact_mod_cast h

private theorem exp_hi_of {a b hi d : ℕ} {x : ℝ} (hb : 0 < b)
        (heq : (a : ℝ) / b = x)
        (hk : 10^d * ScalarIntegrals.Fixed.decay a b + 10^d * 10^21 ≤
            hi * ScalarIntegrals.Fixed.scale) :
        Real.exp (-x) ≤ (hi / 10^d : ℝ) := by
    have h := (ScalarIntegrals.Fixed.decay_spec a hb).2
    rw [heq, ScalarIntegrals.Fixed.value] at h
    have kr : (10 : ℝ)^d * (ScalarIntegrals.Fixed.decay a b : ℝ) + (10 : ℝ)^d * (10 : ℝ)^21 ≤
            (hi : ℝ) * (ScalarIntegrals.Fixed.scale : ℝ) := by exact_mod_cast hk
    have hs := ScalarIntegrals.Fixed.sreal
    have hsc := scale_lt_155
    generalize (ScalarIntegrals.Fixed.scale : ℝ) = sc at h kr hs hsc
    generalize (ScalarIntegrals.Fixed.decay a b : ℝ) = dec at h kr
    have h10 : (0 : ℝ) < (10 : ℝ)^d := by positivity
    have h2 : (1e-134 : ℝ) * sc ≤ (10 : ℝ)^21 := by linarith
    have hv : dec / sc + 1e-134 ≤ (hi : ℝ) / (10 : ℝ)^d := by
        rw [div_add' _ _ _ hs.ne', div_le_div_iff₀ hs h10]
        have h3 := mul_le_mul_of_nonneg_left h2 h10.le
        linarith only [kr, h3]
    linarith [(abs_le.mp h).1, hv]


/-! ## Increment 2.3: Certified `ties`, `quadratic`, and `steep` -/

def SC100 : ℕ := 2^100
def SC100Z : ℤ := (SC100 : ℤ)
def phi0_100 : ℕ := 505719421207294732937928315906

theorem phi0_approx : |phi 0 - (phi0_100 : ℝ) / (SC100 : ℝ)| ≤ 1e-20 := by
    have hpi_lo : (3.14159265358979323846 : ℝ) < Real.pi := Real.pi_gt_d20
    have hpi_hi : Real.pi < (3.14159265358979323847 : ℝ) := Real.pi_lt_d20
    have hphi : phi 0 = 1 / Real.sqrt (2 * Real.pi) := by
        unfold phi gaussianPDFReal; simp [Real.sqrt_mul]
    rw [hphi, abs_le]
    set a := (phi0_100 : ℝ) / (SC100 : ℝ)
    have ha_lo_pos : (0 : ℝ) < a - 1e-20 := by unfold a phi0_100 SC100; norm_num
    have ha_hi_pos : (0 : ℝ) < a + 1e-20 := by unfold a phi0_100 SC100; norm_num
    have hsq_pos : (0 : ℝ) < Real.sqrt (2 * Real.pi) := Real.sqrt_pos.mpr (by linarith)
    have hlo_sq : (a - 1e-20)^2 * (2 * Real.pi) ≤ 1 := by
        have h1 : (a - 1e-20)^2 * (2 * 3.14159265358979323847) ≤ 1 := by
            unfold a phi0_100 SC100; norm_num
        nlinarith [sq_nonneg (a - 1e-20)]
    have hhi_sq : 1 ≤ (a + 1e-20)^2 * (2 * Real.pi) := by
        have h1 : 1 ≤ (a + 1e-20)^2 * (2 * 3.14159265358979323846) := by
            unfold a phi0_100 SC100; norm_num
        nlinarith [sq_nonneg (a + 1e-20)]
    have h1 : (a - 1e-20) * Real.sqrt (2 * Real.pi) ≤ 1 := by
        have h2 : ((a - 1e-20) * Real.sqrt (2 * Real.pi))^2 ≤ 1^2 := by
            rw [mul_pow, Real.sq_sqrt (by linarith)]; linarith
        nlinarith [mul_pos ha_lo_pos hsq_pos]
    have h2 : 1 ≤ (a + 1e-20) * Real.sqrt (2 * Real.pi) := by
        have h3 : (1 : ℝ)^2 ≤ ((a + 1e-20) * Real.sqrt (2 * Real.pi))^2 := by
            rw [mul_pow, Real.sq_sqrt (by linarith)]; linarith
        nlinarith [mul_pos ha_hi_pos hsq_pos]
    constructor
    · have : a - 1e-20 ≤ 1 / Real.sqrt (2 * Real.pi) := (le_div_iff₀ hsq_pos).mpr h1
      linarith
    · have : 1 / Real.sqrt (2 * Real.pi) ≤ a + 1e-20 := (div_le_iff₀ hsq_pos).mpr h2
      linarith

def qList : Fin 7 → List ℤ
    | ⟨0, _⟩ => [29943086063968472666449357727, 0, 1391595781854627390334198414596, 0, 729312343067524456069102851634, 0, 185681119142606691216061360743, 0, 29718251999012811292490792144, 0, 3321199666957009869791876076, 0, 276318738988120162719182276, 0, 17948771299979482337126257, 0, 946023450535475948199922, 0, 41777013587000496899458, 0, 1586601437284377590943, 0, 52826279599305657711, 0, 1558371790358260589, 0, 40684329197853496, 0, 921666232961679, 0, 17037502984142, 0, 29583531783096]
    | ⟨1, _⟩ => [37238678772293552435070304862, 7329577393189213810273086101, 1412272961098627502326676661932, -52497937881394257972535288901, 739735476668723569498738370443, -24582017224405013336243669679, 188044762777751707084339268580, -3906688255739375301667775819, 30126206756012287240379347543, -163345662141419786473298409, 3389650523671986755086809370, 31167607857611601260421413, 285946909742201816652052293, 6069432616074576028930805, 18956382870890741821999551, 568099547845662873975137, 1024419212284772645598747, 36254942384618321709125, 46481976580058407308215, 1760301153117694103084, 1813485704555923673275, 69038373928691697219, 61954874652979760936, 2282566922670167607, 1875386275055907194, 65932851321822946, 50474080691268635, 1718250528661689, 1197095134115699, 41541500137101, 24214035375249, -2579685086151, 29583531783096]
    | ⟨2, _⟩ => [54139768341746387852027655569, 12927929895576077658713605557, 1463687852029209393365308459276, -100710163773984773811140358972, 768625729676957580230742701524, -49503391799203010370089864013, 195272853402092343707198234117, -8869184453819231179256489005, 31359472888794425289027887873, -631057950339550596658993787, 3575489838462033925418646663, 20735957854663155676667469, 310506886679772531842759582, 8897800225738525792699072, 21542345604762862679015453, 998321245174823685551716, 1234690111620482185128860, 71791450369903510174158, 59890018722747970622506, 3860829704185858141429, 2503669999604255824773, 166231584237779235422, 91512294277699705631, 5976244896837017230, 2958644341550276623, 185136553223866820, 85338204021824046, 5076518419894362, 2205405589048725, 126279671029845, 50922457316752, -2088819770291, 29583531783096]
    | ⟨3, _⟩ => [72029537941041790737713354298, 16800244654932957397323241912, 1525316115228464584182265104485, -144029468769787919077499882472, 809822430868872039111816586527, -74794677056593403218294749474, 207291462514199177958106483061, -15057647140772451451206452270, 33489468137319744170526699435, -1487273688208297480851316720, 3860481399223073730710234383, -51240362409305234410440619, 343096947961109312755264189, 5745957964996809125939188, 24781774287315177681550472, 1052650000495123160289913, 1505942984950157095481986, 93204632580498100539695, 78645715049040611843889, 5858451401972968806007, 3575682851694312842630, 289887248483373785426, 142808799878575251945, 11862068706381288225, 5048752642961498844, 413786480010273906, 159168752667038710, 12581914485031660, 4506785239778643, 339752898742926, 115312432902036, 10095830649804, 29583531783096]
    | ⟨4, _⟩ => [86645884561292237790384932853, 19865937277465295617587606991, 1583723596466960744085238287629, -185032779574739033845254270595, 856605552809761360542654485512, -101278830612447408396997828725, 223152127725259882201071133382, -22322632302089884696905330572, 36549050063497667571057365947, -2657532557236567947328815541, 4260456728377568225419718231, -177219796718484862714868853, 383456234710469372724345067, -3767703789867713695645720, 28252300086473503609946934, 564916114122725229557497, 1774089802722181880364932, 80762374317738229832260, 97326886042651631237260, 6347653262117771578200, 4726521562398984760966, 372256177566685894522, 204498270585007112624, 17755736273917109232, 7912023714282981192, 716674570999838153, 274658889846508408, 25051666672791226, 8588529286022945, 770583229535957, 243038778928012, 53530306899347, 29583531783096]
    | ⟨5, _⟩ => [98119280042841222991974044692, 22853408334366242018401261692, 1636323569394040522171972343179, -225981015217787552085947568596, 905371809984733100823015569670, -129984318736465243633514999412, 241617412604960865015900097285, -30727041845809318221817975055, 40405373978662780421914109008, -4094651688675301308817571230, 4785022321279351558258946545, -344017673618454909641859037, 435418252276866403041497504, -18080224995698132062350810, 32345069294796899464632224, -385124607594007318286816, 2050730033008188180898434, 31660804570170023143812, 114379529418872934017980, 4480845048456010019590, 5715711543191396453411, 334110508822341825634, 258380670427317129838, 18880273917521533283, 10613620434207214333, 884628319457503835, 396985115748447259, 35690175844345124, 13538416795610497, 1265084478144387, 421578785351399, 138491612249203, 29583531783096]
    | ⟨6, _⟩ => [107580459671104175789674276372, 3783848172494152313111203397, 1690595779808941045687279165126, -282188919465527392788467213138, 959059318846054544667670497580, -165372646878323521344047717530, 262847889440164898556653203861, -40993713212552428396373214778, 44996171297138626373535045431, -5866219078560725682393099204, 5426910078153757192653297444, -552943772973471600842869013, 500015290806127625994166892, -36513490316534901471975292, 37397471428595016825595051, -1680143962417727640320163, 2376946028115706390026204, -43766585951702975828478, 132694215259582288055186, 773138414543925589101, 6653752761357547163688, 181931265976314710489, 304090833013538675258, 13990338042135219830, 12789495856796963971, 792339971269677133, 498425353078084361, 37604631785910787, 18095853199482323, 1570575738291238, 614830049593886, 264025926472711, 29583531783096]



private theorem list_getD_eq {α : Type*} (l : List α) (d : α) {k : ℕ} (h : k < l.length) :
        l.getD k d = l[k] := by
    rw [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem h, Option.getD_some]

private theorem list_getD_out {α : Type*} (l : List α) (d : α) {k : ℕ} (h : l.length ≤ k) :
        l.getD k d = d := by
    rw [List.getD_eq_getElem?_getD, List.getElem?_eq_none h, Option.getD_none]

private theorem abs_int_cast (a : ℤ) : |(a : ℝ)| = (a.natAbs : ℝ) := by
    rw [← Int.cast_abs, Int.abs_eq_natAbs, Int.cast_natCast]

private theorem int_ediv_err (x d : ℤ) (hd : 0 < d) :
        |((x / d : ℤ) : ℝ) - (x : ℝ) / (d : ℝ)| ≤ 1 := by
    have hmod := Int.mul_ediv_add_emod x d
    have hr0 : 0 ≤ x % d := Int.emod_nonneg x (by omega)
    have hr1 : x % d < d := Int.emod_lt_of_pos x hd
    have hd_r : (0 : ℝ) < (d : ℝ) := by exact_mod_cast hd
    have hmod_r : (d : ℝ) * ((x / d : ℤ) : ℝ) + ((x % d : ℤ) : ℝ) = (x : ℝ) := by exact_mod_cast hmod
    have hr0_r : (0 : ℝ) ≤ ((x % d : ℤ) : ℝ) := by exact_mod_cast hr0
    have hr1_r : ((x % d : ℤ) : ℝ) ≤ (d : ℝ) := by exact_mod_cast hr1.le
    have heq : ((x / d : ℤ) : ℝ) - (x : ℝ) / (d : ℝ) = -(((x % d : ℤ) : ℝ) / (d : ℝ)) := by
        field_simp [hd_r.ne']; linarith
    rw [heq, abs_neg, abs_of_nonneg (div_nonneg hr0_r hd_r.le)]
    exact (div_le_one hd_r).mpr hr1_r

private theorem ceil_div_nat (a b : ℕ) (hb : 0 < b) :
        a ≤ b * ((a + b - 1) / b) := by
    have h1 := Nat.div_add_mod (a + b - 1) b
    have h2 := Nat.mod_lt (a + b - 1) hb
    omega

theorem small_coeff_eq_e15 (i : Fin 7) (j : Fin 16) :
        small.coeff i j = (Trial.curves ⟨6 + i.val, by omega⟩ j : ℝ) / (E15N : ℝ) := by
    unfold small E15N; norm_num

def evalRawL : List ℤ → ℝ → ℝ
    | [], _ => 0
    | a :: as, z => (a : ℝ) + z * evalRawL as z

def evalPowL (cs : List ℤ) (z : ℝ) : ℝ :=
    evalRawL cs z / (SC100 : ℝ)

def addL : List ℤ → List ℤ → List ℤ
    | [], ys => ys
    | xs, [] => xs
    | x :: xs, y :: ys => (x + y) :: addL xs ys

def scaleL (s : ℤ) : List ℤ → List ℤ
    | [] => []
    | x :: xs => (s * x) :: scaleL s xs

def mulRawL : List ℤ → List ℤ → List ℤ
    | [], _ => []
    | a :: as, bs => addL (scaleL a bs) (0 :: mulRawL as bs)

def divSC100L : List ℤ → List ℤ
    | [] => []
    | a :: as => (a / SC100Z) :: divSC100L as

def mulPowL (a b : List ℤ) : List ℤ := divSC100L (mulRawL a b)

private theorem evalRawL_add (xs ys : List ℤ) (z : ℝ) :
        evalRawL (addL xs ys) z = evalRawL xs z + evalRawL ys z := by
    induction xs generalizing ys with
    | nil => cases ys <;> simp [addL, evalRawL]
    | cons x xs ih =>
        cases ys with
        | nil => simp [addL, evalRawL]
        | cons y ys => simp only [addL, evalRawL, ih ys, Int.cast_add]; ring

private theorem evalRawL_scale (s : ℤ) (xs : List ℤ) (z : ℝ) :
        evalRawL (scaleL s xs) z = (s : ℝ) * evalRawL xs z := by
    induction xs with
    | nil => simp [scaleL, evalRawL]
    | cons x xs ih => simp only [scaleL, evalRawL, ih, Int.cast_mul]; ring

private theorem evalRawL_mul (xs ys : List ℤ) (z : ℝ) :
        evalRawL (mulRawL xs ys) z = evalRawL xs z * evalRawL ys z := by
    induction xs with
    | nil => simp [mulRawL, evalRawL]
    | cons x xs ih =>
        simp only [mulRawL, evalRawL_add, evalRawL_scale, evalRawL, ih, Int.cast_zero, zero_add]
        ring

private theorem evalPowL_divSC100_err (xs : List ℤ) {z : ℝ} (hz : |z| ≤ 1) :
        |evalPowL (divSC100L xs) z - evalRawL xs z / ((SC100 : ℝ) * (SC100 : ℝ))| ≤
            (xs.length : ℝ) / (SC100 : ℝ) := by
    have hsc_pos : (0 : ℝ) < (SC100 : ℝ) := by norm_num [SC100]
    induction xs with
    | nil => simp [divSC100L, evalPowL, evalRawL]
    | cons x xs ih =>
        have hdiv : |((x / SC100Z : ℤ) : ℝ) - (x : ℝ) / (SC100 : ℝ)| ≤ 1 := by
            have hmod := Int.mul_ediv_add_emod x SC100Z
            have hrem0 : 0 ≤ x % SC100Z := Int.emod_nonneg x (by unfold SC100Z SC100; decide)
            have hrem1 : x % SC100Z < SC100Z := Int.emod_lt_of_pos x (by unfold SC100Z SC100; decide)
            have hmod_r : (SC100 : ℝ) * ((x / SC100Z : ℤ) : ℝ) + ((x % SC100Z : ℤ) : ℝ) = (x : ℝ) := by
                have : ((SC100Z * (x / SC100Z) + x % SC100Z : ℤ) : ℝ) = (x : ℝ) := by exact_mod_cast hmod
                simpa [SC100Z] using this
            have hr0 : (0 : ℝ) ≤ ((x % SC100Z : ℤ) : ℝ) := by exact_mod_cast hrem0
            have hr1 : ((x % SC100Z : ℤ) : ℝ) ≤ (SC100 : ℝ) := by
                have : x % SC100Z ≤ SC100Z := hrem1.le
                simpa [SC100Z] using (Int.cast_le (R := ℝ)).mpr this
            have heq : ((x / SC100Z : ℤ) : ℝ) - (x : ℝ) / (SC100 : ℝ) =
                    -(((x % SC100Z : ℤ) : ℝ) / (SC100 : ℝ)) := by
                field_simp [hsc_pos.ne']; linarith
            rw [heq, abs_neg, abs_of_nonneg (div_nonneg hr0 hsc_pos.le)]
            exact (div_le_one hsc_pos).mpr hr1
        have hstep : evalPowL (divSC100L (x :: xs)) z -
                evalRawL (x :: xs) z / ((SC100 : ℝ) * (SC100 : ℝ)) =
                (((x / SC100Z : ℤ) : ℝ) - (x : ℝ) / (SC100 : ℝ)) / (SC100 : ℝ) +
                z * (evalPowL (divSC100L xs) z - evalRawL xs z / ((SC100 : ℝ) * (SC100 : ℝ))) := by
            simp only [divSC100L, evalPowL, evalRawL]; field_simp [hsc_pos.ne']; ring
        rw [hstep]
        have h1 : |(((x / SC100Z : ℤ) : ℝ) - (x : ℝ) / (SC100 : ℝ)) / (SC100 : ℝ)| ≤ 1 / (SC100 : ℝ) := by
            rw [abs_div, abs_of_pos hsc_pos]; exact div_le_div_of_nonneg_right hdiv hsc_pos.le
        have h2 : |z * (evalPowL (divSC100L xs) z - evalRawL xs z / ((SC100 : ℝ) * (SC100 : ℝ)))| ≤
                (xs.length : ℝ) / (SC100 : ℝ) := by
            rw [abs_mul]
            calc |z| * |evalPowL (divSC100L xs) z - evalRawL xs z / ((SC100 : ℝ) * (SC100 : ℝ))|
                ≤ 1 * ((xs.length : ℝ) / (SC100 : ℝ)) := mul_le_mul hz ih (abs_nonneg _) (by norm_num)
              _ = (xs.length : ℝ) / (SC100 : ℝ) := one_mul _
        simp only [List.length_cons, Nat.cast_add, Nat.cast_one]
        calc |(((x / SC100Z : ℤ) : ℝ) - (x : ℝ) / (SC100 : ℝ)) / (SC100 : ℝ) +
                z * (evalPowL (divSC100L xs) z - evalRawL xs z / ((SC100 : ℝ) * (SC100 : ℝ)))|
            ≤ |(((x / SC100Z : ℤ) : ℝ) - (x : ℝ) / (SC100 : ℝ)) / (SC100 : ℝ)| +
                |z * (evalPowL (divSC100L xs) z - evalRawL xs z / ((SC100 : ℝ) * (SC100 : ℝ)))| := abs_add_le _ _
          _ ≤ 1 / (SC100 : ℝ) + (xs.length : ℝ) / (SC100 : ℝ) := add_le_add h1 h2
          _ = ((xs.length : ℝ) + 1) / (SC100 : ℝ) := by ring

private theorem evalPowL_mulPowL_err (xs ys : List ℤ) {z : ℝ} (hz : |z| ≤ 1) :
        |evalPowL (mulPowL xs ys) z - evalPowL xs z * evalPowL ys z| ≤
            ((mulRawL xs ys).length : ℝ) / (SC100 : ℝ) := by
    have h1 := evalPowL_divSC100_err (mulRawL xs ys) hz
    rw [evalRawL_mul] at h1
    have heq : evalRawL xs z * evalRawL ys z / ((SC100 : ℝ) * (SC100 : ℝ)) =
            evalPowL xs z * evalPowL ys z := by unfold evalPowL; ring
    rwa [heq] at h1

private theorem evalRawL_eq_sum (xs : List ℤ) (z : ℝ) :
        evalRawL xs z = ∑ k ∈ Finset.range xs.length, (xs.getD k 0 : ℝ) * z ^ k := by
    induction xs with
    | nil => simp [evalRawL]
    | cons x xs ih =>
        simp only [evalRawL, List.length_cons, Finset.sum_range_succ', pow_zero, mul_one,
            List.getD_cons_zero, List.getD_cons_succ, ih, Finset.mul_sum]
        rw [add_comm]
        congr 1
        refine Finset.sum_congr rfl fun k _ => by rw [pow_succ']; ring

def eNegZ : List ℤ :=
    [SC100Z, 0,
     -(SC100Z / 2), 0,
     SC100Z / 8, 0,
     -(SC100Z / 48), 0,
     SC100Z / 384, 0,
     -(SC100Z / 3840), 0,
     SC100Z / 46080, 0,
     -(SC100Z / 645120), 0,
     SC100Z / 10321920]

private theorem eNegZ_spec {z : ℝ} (hz : |z| ≤ 0.35) :
        |Real.exp (-(z^2 / 2)) - evalPowL eNegZ z| ≤
            (z^2 / 2)^9 / (Nat.factorial 9 : ℝ) * Real.exp (z^2 / 2) + 9 / (SC100 : ℝ) := by
    have ht := exp_taylor_tail (-(z^2 / 2)) 9
    have habs : |-(z^2 / 2)| = z^2 / 2 := by rw [abs_neg, abs_of_nonneg (by positivity)]
    rw [habs] at ht
    have hsc_pos : (0 : ℝ) < (SC100 : ℝ) := by norm_num [SC100]
    have hdiff : |(∑ k ∈ Finset.range 9, (-(z^2 / 2)) ^ k / (Nat.factorial k : ℝ)) - evalPowL eNegZ z| ≤
            9 / (SC100 : ℝ) := by
        have hz1 : |z| ≤ 1 := by linarith
        have hpow_le (k : ℕ) : |z ^ k| ≤ 1 := by rw [abs_pow]; exact pow_le_one₀ (abs_nonneg _) hz1
        have hterm (d : ℕ) (hd : 0 < d) (s : ℝ) (hs : |s| = 1) (k : ℕ) :
                |s * ((1 : ℝ) / (d : ℝ) - ((SC100Z / (d : ℤ) : ℤ) : ℝ) / (SC100 : ℝ)) * z ^ k| ≤
                1 / (SC100 : ℝ) := by
            have hrem0 : 0 ≤ SC100Z % (d : ℤ) := Int.emod_nonneg SC100Z (by omega)
            have hrem1 : SC100Z % (d : ℤ) < (d : ℤ) := Int.emod_lt_of_pos SC100Z (by omega)
            have hmod := Int.mul_ediv_add_emod SC100Z (d : ℤ)
            have hmod_r : (d : ℝ) * ((SC100Z / (d : ℤ) : ℤ) : ℝ) + ((SC100Z % (d : ℤ) : ℤ) : ℝ) = (SC100 : ℝ) := by
                have : (((d : ℤ) * (SC100Z / (d : ℤ)) + SC100Z % (d : ℤ) : ℤ) : ℝ) = (SC100Z : ℝ) := by exact_mod_cast hmod
                simpa [SC100Z] using this
            have hd_pos : (0 : ℝ) < (d : ℝ) := Nat.cast_pos.mpr hd
            have hr0 : (0 : ℝ) ≤ ((SC100Z % (d : ℤ) : ℤ) : ℝ) := by exact_mod_cast hrem0
            have hr1 : ((SC100Z % (d : ℤ) : ℤ) : ℝ) ≤ (d : ℝ) := by exact_mod_cast hrem1.le
            have hq : (1 : ℝ) / (d : ℝ) - ((SC100Z / (d : ℤ) : ℤ) : ℝ) / (SC100 : ℝ) =
                    ((SC100Z % (d : ℤ) : ℤ) : ℝ) / ((d : ℝ) * (SC100 : ℝ)) := by
                field_simp [hd_pos.ne', hsc_pos.ne']; linarith
            rw [hq, abs_mul, abs_mul, hs, one_mul, abs_of_nonneg (div_nonneg hr0 (mul_pos hd_pos hsc_pos).le)]
            have hf : ((SC100Z % (d : ℤ) : ℤ) : ℝ) / ((d : ℝ) * (SC100 : ℝ)) ≤ 1 / (SC100 : ℝ) := by
                rw [div_le_div_iff₀ (mul_pos hd_pos hsc_pos) hsc_pos]; nlinarith
            calc _ ≤ (1 / (SC100 : ℝ)) * 1 := mul_le_mul hf (hpow_le k) (abs_nonneg _) (by positivity)
              _ = 1 / (SC100 : ℝ) := mul_one _
        have hsum_eq : (∑ k ∈ Finset.range 9, (-(z^2 / 2)) ^ k / (Nat.factorial k : ℝ)) - evalPowL eNegZ z =
                (1 * (1 / (1 : ℝ) - ((SC100Z / (1 : ℤ) : ℤ) : ℝ) / (SC100 : ℝ)) * z ^ 0) +
                ((-1) * (1 / (2 : ℝ) - ((SC100Z / (2 : ℤ) : ℤ) : ℝ) / (SC100 : ℝ)) * z ^ 2) +
                (1 * (1 / (8 : ℝ) - ((SC100Z / (8 : ℤ) : ℤ) : ℝ) / (SC100 : ℝ)) * z ^ 4) +
                ((-1) * (1 / (48 : ℝ) - ((SC100Z / (48 : ℤ) : ℤ) : ℝ) / (SC100 : ℝ)) * z ^ 6) +
                (1 * (1 / (384 : ℝ) - ((SC100Z / (384 : ℤ) : ℤ) : ℝ) / (SC100 : ℝ)) * z ^ 8) +
                ((-1) * (1 / (3840 : ℝ) - ((SC100Z / (3840 : ℤ) : ℤ) : ℝ) / (SC100 : ℝ)) * z ^ 10) +
                (1 * (1 / (46080 : ℝ) - ((SC100Z / (46080 : ℤ) : ℤ) : ℝ) / (SC100 : ℝ)) * z ^ 12) +
                ((-1) * (1 / (645120 : ℝ) - ((SC100Z / (645120 : ℤ) : ℤ) : ℝ) / (SC100 : ℝ)) * z ^ 14) +
                (1 * (1 / (10321920 : ℝ) - ((SC100Z / (10321920 : ℤ) : ℤ) : ℝ) / (SC100 : ℝ)) * z ^ 16) := by
            simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial, evalPowL, eNegZ, evalRawL,
                Int.cast_neg, Int.cast_zero, SC100Z, Int.ediv_one, Int.cast_natCast]
            push_cast; ring
        rw [hsum_eq]
        have t0 := hterm 1 (by decide) 1 (by norm_num) 0
        have t1 := hterm 2 (by decide) (-1) (by norm_num) 2
        have t2 := hterm 8 (by decide) 1 (by norm_num) 4
        have t3 := hterm 48 (by decide) (-1) (by norm_num) 6
        have t4 := hterm 384 (by decide) 1 (by norm_num) 8
        have t5 := hterm 3840 (by decide) (-1) (by norm_num) 10
        have t6 := hterm 46080 (by decide) 1 (by norm_num) 12
        have t7 := hterm 645120 (by decide) (-1) (by norm_num) 14
        have t8 := hterm 10321920 (by decide) 1 (by norm_num) 16
        push_cast at t0 t1 t2 t3 t4 t5 t6 t7 t8
        calc _ ≤ _ := abs_add_le _ _
          _ ≤ (1 / (SC100 : ℝ) + 1 / (SC100 : ℝ) + 1 / (SC100 : ℝ) + 1 / (SC100 : ℝ) +
                1 / (SC100 : ℝ) + 1 / (SC100 : ℝ) + 1 / (SC100 : ℝ) + 1 / (SC100 : ℝ)) + 1 / (SC100 : ℝ) := by
                refine add_le_add ?_ t8
                refine (abs_add_le _ _).trans (add_le_add ?_ t7)
                refine (abs_add_le _ _).trans (add_le_add ?_ t6)
                refine (abs_add_le _ _).trans (add_le_add ?_ t5)
                refine (abs_add_le _ _).trans (add_le_add ?_ t4)
                refine (abs_add_le _ _).trans (add_le_add ?_ t3)
                refine (abs_add_le _ _).trans (add_le_add ?_ t2)
                exact (abs_add_le _ _).trans (add_le_add t0 t1)
          _ = 9 / (SC100 : ℝ) := by ring
    have heq : Real.exp (-(z^2 / 2)) - evalPowL eNegZ z =
            (Real.exp (-(z^2 / 2)) - ∑ k ∈ Finset.range 9, (-(z^2 / 2)) ^ k / (Nat.factorial k : ℝ)) +
            ((∑ k ∈ Finset.range 9, (-(z^2 / 2)) ^ k / (Nat.factorial k : ℝ)) - evalPowL eNegZ z) := by ring
    rw [heq]
    exact (abs_add_le _ _).trans (add_le_add ht hdiff)

private theorem eNegZ_spec_15 {z : ℝ} (hz : |z| ≤ 0.15) :
        |Real.exp (-(z^2 / 2)) - evalPowL eNegZ z| ≤ 1e-22 := by
    have h := eNegZ_spec (by linarith : |z| ≤ 0.35)
    have hz2 : z^2 / 2 ≤ 0.01125 := by
        have := sq_abs z; nlinarith [abs_nonneg z, (abs_le.mp hz).1, (abs_le.mp hz).2]
    have hexp : Real.exp (z^2 / 2) ≤ 2 := by
        have h1 : Real.exp (z^2 / 2) ≤ Real.exp (1 / 2) := Real.exp_le_exp.mpr (by linarith)
        have h2 : Real.exp (1 / 2) ≤ 2 := by
            have h5 : Real.exp (1/2 : ℝ) * Real.exp (-(1/2 : ℝ)) = 1 := by rw [← Real.exp_add]; norm_num
            have h6 : (1/2 : ℝ) ≤ Real.exp (-(1/2 : ℝ)) := by
                have := Real.add_one_le_exp (-(1/2 : ℝ)); linarith
            nlinarith [Real.exp_pos (1/2 : ℝ)]
        linarith
    have hpow : (z^2 / 2)^9 ≤ (0.01125 : ℝ)^9 := pow_le_pow_left₀ (by positivity) hz2 9
    have hsc : 9 / (SC100 : ℝ) ≤ 1e-28 := by unfold SC100; norm_num
    have hnum : (0.01125 : ℝ)^9 / (Nat.factorial 9 : ℝ) * 2 ≤ 5e-23 := by norm_num [Nat.factorial]
    have hterm : (z^2 / 2)^9 / (Nat.factorial 9 : ℝ) * Real.exp (z^2 / 2) ≤
            (0.01125 : ℝ)^9 / (Nat.factorial 9 : ℝ) * 2 := by
        apply mul_le_mul (div_le_div_of_nonneg_right hpow (by positivity)) hexp (Real.exp_pos _).le (by positivity)
    linarith

private theorem eNegZ_spec_35 {z : ℝ} (hz : |z| ≤ 0.35) :
        |Real.exp (-(z^2 / 2)) - evalPowL eNegZ z| ≤ 1e-16 := by
    have h := eNegZ_spec hz
    have hz2 : z^2 / 2 ≤ 0.06125 := by
        have := sq_abs z; nlinarith [abs_nonneg z, (abs_le.mp hz).1, (abs_le.mp hz).2]
    have hexp : Real.exp (z^2 / 2) ≤ 2 := by
        have h1 : Real.exp (z^2 / 2) ≤ Real.exp (1 / 2) := Real.exp_le_exp.mpr (by linarith)
        have h2 : Real.exp (1 / 2) ≤ 2 := by
            have h5 : Real.exp (1/2 : ℝ) * Real.exp (-(1/2 : ℝ)) = 1 := by rw [← Real.exp_add]; norm_num
            have h6 : (1/2 : ℝ) ≤ Real.exp (-(1/2 : ℝ)) := by
                have := Real.add_one_le_exp (-(1/2 : ℝ)); linarith
            nlinarith [Real.exp_pos (1/2 : ℝ)]
        linarith
    have hpow : (z^2 / 2)^9 ≤ (0.06125 : ℝ)^9 := pow_le_pow_left₀ (by positivity) hz2 9
    have hsc : 9 / (SC100 : ℝ) ≤ 1e-28 := by unfold SC100; norm_num
    have hnum : (0.06125 : ℝ)^9 / (Nat.factorial 9 : ℝ) * 2 ≤ 7e-17 := by norm_num [Nat.factorial]
    have hterm : (z^2 / 2)^9 / (Nat.factorial 9 : ℝ) * Real.exp (z^2 / 2) ≤
            (0.06125 : ℝ)^9 / (Nat.factorial 9 : ℝ) * 2 := by
        apply mul_le_mul (div_le_div_of_nonneg_right hpow (by positivity)) hexp (Real.exp_pos _).le (by positivity)
    linarith


/-! ### Exact Integer Bridge from `Qpoly` / `Rpoly` to `qList`, `rList`, `dRList`, `ddRList` -/

private def qNum (i : Fin 7) (k : Fin 33) : ℤ :=
    let b := bandState sheetRFinal i
    let tA : ℤ := if h : k.val < 31 then (sheetRInt b ⟨k.val, h⟩).1 * (16 : ℤ) ^ k.val else 0
    let tB : ℤ := if h : 1 ≤ k.val ∧ k.val ≤ 31 then
        2 * (sheetRInt b ⟨k.val - 1, by omega⟩).2.1 * (16 : ℤ) ^ (k.val - 1) * (k.val : ℤ) else 0
    let tC : ℤ := if h : 2 ≤ k.val then
        (sheetRInt b ⟨k.val - 2, by omega⟩).2.2 * (16 : ℤ) ^ (k.val - 2) * (k.val : ℤ) * ((k.val - 1 : ℕ) : ℤ) else 0
    tA + tB + tC

private def qDen (k : ℕ) : ℕ := 384 * Nat.factorial k * (sc144 * sc144)

private def qExactReal (i : Fin 7) (k : Fin 33) : ℝ :=
    phi 0 * ((qNum i k : ℝ) / (qDen k.val : ℝ))

private theorem Qpoly_eq_sum_qExact (i : Fin 7) (z : ℝ) :
        Qpoly i z = ∑ k : Fin 33, qExactReal i k * z ^ k.val := by
    unfold Qpoly
    set b := bandState sheetRFinal i
    have hsplit : (∑ m : Fin 31,
            let t := sheetRInt b m
            ((t.1 : ℝ) + 2 * (t.2.1 : ℝ) * z + (t.2.2 : ℝ) * z^2) * modeScale m.val * z ^ m.val) =
            (∑ m : Fin 31, ((sheetRInt b m).1 : ℝ) * modeScale m.val * z ^ m.val) +
            (∑ m : Fin 31, (2 * ((sheetRInt b m).2.1 : ℝ)) * modeScale m.val * z ^ (m.val + 1)) +
            (∑ m : Fin 31, ((sheetRInt b m).2.2 : ℝ) * modeScale m.val * z ^ (m.val + 2)) := by
        rw [← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
        refine Finset.sum_congr rfl fun m _ => by simp only []; rw [pow_succ, pow_succ]; ring
    dsimp only
    rw [hsplit, mul_add, mul_add, Finset.mul_sum, Finset.mul_sum, Finset.mul_sum]
    -- Rewrite each of the 3 sums as a sum over Fin 33 with indicator
    have hA : (∑ m : Fin 31, (phi 0 / 384) * (((sheetRInt b m).1 : ℝ) * modeScale m.val * z ^ m.val)) =
            ∑ k : Fin 33, (if h : k.val < 31 then
                phi 0 * (((sheetRInt b ⟨k.val, h⟩).1 * (16 : ℤ) ^ k.val : ℤ) : ℝ) / (qDen k.val : ℝ) else 0) * z ^ k.val := by
        rw [Fin.sum_univ_eq_sum_range (fun k => (if h : k < 31 then
                phi 0 * (((sheetRInt b ⟨k, h⟩).1 * (16 : ℤ) ^ k : ℤ) : ℝ) / (qDen k : ℝ) else 0) * z ^ k),
            show (33 : ℕ) = 31 + 2 by rfl, Finset.sum_range_add]
        have htail : (∑ x ∈ Finset.range 2, (if h : 31 + x < 31 then
                phi 0 * (((sheetRInt b ⟨31 + x, h⟩).1 * (16 : ℤ) ^ (31 + x) : ℤ) : ℝ) / (qDen (31 + x) : ℝ) else 0) * z ^ (31 + x)) = 0 :=
            Finset.sum_eq_zero fun x _ => by rw [dif_neg (by omega), zero_mul]
        rw [htail, add_zero]
        have hl : (∑ m : Fin 31, (phi 0 / 384) * (((sheetRInt b m).1 : ℝ) * modeScale m.val * z ^ m.val)) =
                ∑ k ∈ Finset.range 31, if h : k < 31 then (phi 0 / 384) * (((sheetRInt b ⟨k, h⟩).1 : ℝ) * modeScale k * z ^ k) else 0 := by
            rw [← Fin.sum_univ_eq_sum_range]
            exact Finset.sum_congr rfl fun m _ => by rw [dif_pos m.isLt]
        rw [hl]
        refine Finset.sum_congr rfl fun k hk => ?_
        have hk31 : k < 31 := Finset.mem_range.mp hk
        rw [dif_pos hk31, dif_pos hk31]
        unfold modeScale qDen; push_cast; ring
    have hB : (∑ m : Fin 31, (phi 0 / 384) * ((2 * ((sheetRInt b m).2.1 : ℝ)) * modeScale m.val * z ^ (m.val + 1))) =
            ∑ k : Fin 33, (if h : 1 ≤ k.val ∧ k.val ≤ 31 then
                phi 0 * ((2 * (sheetRInt b ⟨k.val - 1, by omega⟩).2.1 * (16 : ℤ) ^ (k.val - 1) * (k.val : ℤ) : ℤ) : ℝ) / (qDen k.val : ℝ) else 0) * z ^ k.val := by
        rw [Fin.sum_univ_eq_sum_range (fun k => (if h : 1 ≤ k ∧ k ≤ 31 then
                phi 0 * ((2 * (sheetRInt b ⟨k - 1, by omega⟩).2.1 * (16 : ℤ) ^ (k - 1) * (k : ℤ) : ℤ) : ℝ) / (qDen k : ℝ) else 0) * z ^ k),
            Finset.sum_range_succ, dif_neg (by omega), zero_mul, add_zero,
            Finset.sum_range_succ', dif_neg (by omega), zero_mul, add_zero]
        have hl : (∑ m : Fin 31, (phi 0 / 384) * ((2 * ((sheetRInt b m).2.1 : ℝ)) * modeScale m.val * z ^ (m.val + 1))) =
                ∑ k ∈ Finset.range 31, if h : k < 31 then (phi 0 / 384) * ((2 * ((sheetRInt b ⟨k, h⟩).2.1 : ℝ)) * modeScale k * z ^ (k + 1)) else 0 := by
            rw [← Fin.sum_univ_eq_sum_range]
            exact Finset.sum_congr rfl fun m _ => by rw [dif_pos m.isLt]
        rw [hl]
        refine Finset.sum_congr rfl fun m hm => ?_
        have hm31 : m < 31 := Finset.mem_range.mp hm
        rw [dif_pos hm31, dif_pos (by omega)]
        simp only [Nat.add_sub_cancel]
        have hfac : ((Nat.factorial (m + 1) : ℕ) : ℝ) = ((m + 1 : ℕ) : ℝ) * (Nat.factorial m : ℝ) := by
            rw [Nat.factorial_succ]; push_cast; ring
        have hmpos : ((m + 1 : ℕ) : ℝ) ≠ 0 := by positivity
        unfold modeScale qDen; push_cast; rw [hfac]; field_simp [hmpos]; push_cast; ring
    have hC : (∑ m : Fin 31, (phi 0 / 384) * (((sheetRInt b m).2.2 : ℝ) * modeScale m.val * z ^ (m.val + 2))) =
            ∑ k : Fin 33, (if h : 2 ≤ k.val then
                phi 0 * (((sheetRInt b ⟨k.val - 2, by omega⟩).2.2 * (16 : ℤ) ^ (k.val - 2) * (k.val : ℤ) * ((k.val - 1 : ℕ) : ℤ) : ℤ) : ℝ) / (qDen k.val : ℝ) else 0) * z ^ k.val := by
        have hrhs : (∑ k : Fin 33, (if h : 2 ≤ k.val then
                phi 0 * (((sheetRInt b ⟨k.val - 2, by omega⟩).2.2 * (16 : ℤ) ^ (k.val - 2) * (k.val : ℤ) * ((k.val - 1 : ℕ) : ℤ) : ℤ) : ℝ) / (qDen k.val : ℝ) else 0) * z ^ k.val) =
                ∑ k ∈ Finset.range 33, (if h : 2 ≤ k ∧ k < 33 then
                phi 0 * (((sheetRInt b ⟨k - 2, by omega⟩).2.2 * (16 : ℤ) ^ (k - 2) * (k : ℤ) * ((k - 1 : ℕ) : ℤ) : ℤ) : ℝ) / (qDen k : ℝ) else 0) * z ^ k := by
            rw [← Fin.sum_univ_eq_sum_range]
            exact Finset.sum_congr rfl fun k _ => by by_cases hk : 2 ≤ k.val <;> simp [hk, k.isLt]
        rw [hrhs,
            Finset.sum_range_succ', dif_neg (by omega), zero_mul, add_zero,
            Finset.sum_range_succ', dif_neg (by omega), zero_mul, add_zero]
        have hl : (∑ m : Fin 31, (phi 0 / 384) * (((sheetRInt b m).2.2 : ℝ) * modeScale m.val * z ^ (m.val + 2))) =
                ∑ k ∈ Finset.range 31, if h : k < 31 then (phi 0 / 384) * (((sheetRInt b ⟨k, h⟩).2.2 : ℝ) * modeScale k * z ^ (k + 2)) else 0 := by
            rw [← Fin.sum_univ_eq_sum_range]
            exact Finset.sum_congr rfl fun m _ => by rw [dif_pos m.isLt]
        rw [hl]
        refine Finset.sum_congr rfl fun m hm => ?_
        have hm31 : m < 31 := Finset.mem_range.mp hm
        rw [dif_pos hm31, dif_pos (by omega)]
        have hs1 : m + 1 + 1 - 2 = m := by omega
        have hs2 : m + 1 + 1 - 1 = m + 1 := by omega
        have hfac : ((Nat.factorial (m + 1 + 1) : ℕ) : ℝ) =
                ((m + 1 + 1 : ℕ) : ℝ) * ((m + 1 : ℕ) : ℝ) * (Nat.factorial m : ℝ) := by
            rw [Nat.factorial_succ, Nat.factorial_succ]; push_cast; ring
        have hm1 : ((m + 1 : ℕ) : ℝ) ≠ 0 := by positivity
        have hm2 : ((m + 1 + 1 : ℕ) : ℝ) ≠ 0 := by positivity
        unfold modeScale qDen
        simp only [hs1, hs2]
        push_cast; rw [hfac]; field_simp [hm1, hm2]; push_cast; ring
    rw [hA, hB, hC, ← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun k _ => ?_
    unfold qExactReal qNum
    simp only [b, Int.cast_add, add_div, mul_add, add_mul]
    congr 1; congr 1
    · split_ifs <;> ring
    · split_ifs <;> ring
    · split_ifs <;> ring

private theorem Qpoly1_eq_sum_qExact (i : Fin 7) (z : ℝ) :
        Qpoly1 i z = ∑ k : Fin 32, ((k.val + 1 : ℕ) : ℝ) * qExactReal i ⟨k.val + 1, by omega⟩ * z ^ k.val := by
    have h1 := hasDerivAt_Qpoly i z
    have h2 : HasDerivAt (fun x => ∑ k : Fin 33, qExactReal i k * x ^ k.val)
            (∑ k : Fin 33, qExactReal i k * ((k.val : ℝ) * z ^ (k.val - 1))) z := by
        refine HasDerivAt.fun_sum fun k _ => ?_
        simpa using ((hasDerivAt_id z).pow k.val).const_mul (qExactReal i k)
    have hfun : Qpoly i = fun x => ∑ k : Fin 33, qExactReal i k * x ^ k.val :=
        funext (Qpoly_eq_sum_qExact i)
    rw [hfun] at h1
    have heq := h1.unique h2
    rw [heq, Fin.sum_univ_succ]
    simp only [Fin.val_zero, Nat.cast_zero, zero_mul, mul_zero, zero_add, Fin.val_succ, Nat.add_sub_cancel]
    refine Finset.sum_congr rfl fun k _ => by
        have hfin : k.succ = ⟨k.val + 1, by omega⟩ := rfl
        rw [hfin]; push_cast; ring

private theorem Qpoly2_eq_sum_qExact (i : Fin 7) (z : ℝ) :
        Qpoly2 i z = ∑ k : Fin 31, ((k.val + 2 : ℕ) : ℝ) * ((k.val + 1 : ℕ) : ℝ) *
            qExactReal i ⟨k.val + 2, by omega⟩ * z ^ k.val := by
    have h1 := hasDerivAt_Qpoly1 i z
    have h2 : HasDerivAt (fun x => ∑ k : Fin 32, ((k.val + 1 : ℕ) : ℝ) * qExactReal i ⟨k.val + 1, by omega⟩ * x ^ k.val)
            (∑ k : Fin 32, ((k.val + 1 : ℕ) : ℝ) * qExactReal i ⟨k.val + 1, by omega⟩ * ((k.val : ℝ) * z ^ (k.val - 1))) z := by
        refine HasDerivAt.fun_sum fun k _ => ?_
        simpa using ((hasDerivAt_id z).pow k.val).const_mul _
    have hfun : Qpoly1 i = fun x => ∑ k : Fin 32, ((k.val + 1 : ℕ) : ℝ) * qExactReal i ⟨k.val + 1, by omega⟩ * x ^ k.val :=
        funext (Qpoly1_eq_sum_qExact i)
    rw [hfun] at h1
    have heq := h1.unique h2
    rw [heq, Fin.sum_univ_succ]
    simp only [Fin.val_zero, Nat.cast_zero, zero_mul, mul_zero, zero_add, Fin.val_succ, Nat.add_sub_cancel]
    refine Finset.sum_congr rfl fun k _ => by
        have : (k.val + 1 + 1 : ℕ) = k.val + 2 := by omega
        simp only [this]; push_cast; ring


set_option maxHeartbeats 10000000 in
private theorem check_qList_cert : ∀ (i : Fin 7) (k : Fin 33),
    |(phi0_100 : ℤ) * qNum i k - (qList i).getD k.val 0 * (qDen k.val : ℤ)| ≤ (qDen k.val : ℤ) ∧
    |qNum i k| ≤ 5 * (qDen k.val : ℤ) := by
    decide +kernel


private theorem qList_len (i : Fin 7) : (qList i).length = 33 := by
    fin_cases i <;> rfl

private theorem qExact_approx (i : Fin 7) (k : Fin 33) :
        |qExactReal i k - ((qList i).getD k.val 0 : ℝ) / (SC100 : ℝ)| ≤ 6e-20 := by
    have hcert := check_qList_cert i k
    have hden_pos : (0 : ℝ) < (qDen k.val : ℝ) := by
        unfold qDen sc144; positivity
    have hsc_pos : (0 : ℝ) < (SC100 : ℝ) := by norm_num [SC100]
    have h1 : |((phi0_100 : ℝ) / (SC100 : ℝ)) * ((qNum i k : ℝ) / (qDen k.val : ℝ)) -
            ((qList i).getD k.val 0 : ℝ) / (SC100 : ℝ)| ≤ 1 / (SC100 : ℝ) := by
        have hr : |((phi0_100 : ℝ) * (qNum i k : ℝ) - ((qList i).getD k.val 0 : ℝ) * (qDen k.val : ℝ))| ≤ (qDen k.val : ℝ) := by
            exact_mod_cast hcert.1
        have heq : ((phi0_100 : ℝ) / (SC100 : ℝ)) * ((qNum i k : ℝ) / (qDen k.val : ℝ)) -
                ((qList i).getD k.val 0 : ℝ) / (SC100 : ℝ) =
                ((phi0_100 : ℝ) * (qNum i k : ℝ) - ((qList i).getD k.val 0 : ℝ) * (qDen k.val : ℝ)) /
                ((SC100 : ℝ) * (qDen k.val : ℝ)) := by field_simp [hsc_pos.ne', hden_pos.ne']
        rw [heq, abs_div, abs_of_pos (mul_pos hsc_pos hden_pos),
            div_le_div_iff₀ (mul_pos hsc_pos hden_pos) hsc_pos]
        nlinarith
    have hmag : |(qNum i k : ℝ) / (qDen k.val : ℝ)| ≤ 5 := by
        rw [abs_div, abs_of_pos hden_pos, div_le_iff₀ hden_pos]
        exact_mod_cast hcert.2
    have h2 : |(phi 0 - (phi0_100 : ℝ) / (SC100 : ℝ)) * ((qNum i k : ℝ) / (qDen k.val : ℝ))| ≤ 5e-20 := by
        rw [abs_mul]
        calc _ ≤ 1e-20 * 5 := mul_le_mul phi0_approx hmag (abs_nonneg _) (by norm_num)
          _ = 5e-20 := by norm_num
    have hsc1 : 1 / (SC100 : ℝ) ≤ 1e-29 := by unfold SC100; norm_num
    have heq : qExactReal i k - ((qList i).getD k.val 0 : ℝ) / (SC100 : ℝ) =
            (phi 0 - (phi0_100 : ℝ) / (SC100 : ℝ)) * ((qNum i k : ℝ) / (qDen k.val : ℝ)) +
            (((phi0_100 : ℝ) / (SC100 : ℝ)) * ((qNum i k : ℝ) / (qDen k.val : ℝ)) -
             ((qList i).getD k.val 0 : ℝ) / (SC100 : ℝ)) := by unfold qExactReal; ring
    rw [heq]
    linarith [abs_add_le
        ((phi 0 - (phi0_100 : ℝ) / (SC100 : ℝ)) * ((qNum i k : ℝ) / (qDen k.val : ℝ)))
        (((phi0_100 : ℝ) / (SC100 : ℝ)) * ((qNum i k : ℝ) / (qDen k.val : ℝ)) -
         ((qList i).getD k.val 0 : ℝ) / (SC100 : ℝ))]


def derivL : List ℤ → List ℤ
    | [] => []
    | _ :: xs => (xs.zipIdx 1).map fun (a, k) => (k : ℤ) * a

private def dQList (i : Fin 7) : List ℤ :=
    addL (derivL (qList i)) (0 :: scaleL (-1) (qList i))

def ddQList (i : Fin 7) : List ℤ :=
    addL (addL (derivL (derivL (qList i))) (0 :: scaleL (-2) (derivL (qList i))))
         (addL (0 :: 0 :: qList i) (scaleL (-1) (qList i)))

private def rList (i : Fin 7) : List ℤ := mulPowL eNegZ (qList i)
private def dRList (i : Fin 7) : List ℤ := mulPowL eNegZ (dQList i)
def ddRList (i : Fin 7) : List ℤ := mulPowL eNegZ (ddQList i)

private theorem evalRawL_derivL (xs : List ℤ) (z : ℝ) :
        evalRawL (derivL xs) z =
            ∑ k ∈ Finset.range (xs.length - 1), ((k + 1 : ℕ) : ℝ) * (xs.getD (k + 1) 0 : ℝ) * z ^ k := by
    cases xs with
    | nil => simp [derivL, evalRawL]
    | cons x xs =>
        rw [evalRawL_eq_sum]
        simp only [derivL, List.length_cons, Nat.add_sub_cancel, List.length_map, List.length_zipIdx]
        refine Finset.sum_congr rfl fun k hk => ?_
        have hkl : k < xs.length := Finset.mem_range.mp hk
        have hget : ((xs.zipIdx 1).map (fun (a, n) => (n : ℤ) * a)).getD k 0 =
                ((k + 1 : ℕ) : ℤ) * xs.getD k 0 := by
            have h1 : k < ((xs.zipIdx 1).map (fun (a, n) => (n : ℤ) * a)).length := by simpa using hkl
            rw [list_getD_eq _ _ h1, List.getElem_map, List.getElem_zipIdx]
            have h2 : xs[k] = xs.getD k 0 := (list_getD_eq _ _ hkl).symm
            rw [h2]; push_cast; ring
        rw [hget, List.getD_cons_succ]; push_cast; ring

private theorem Qpoly_list_err (i : Fin 7) {z : ℝ} (hz : |z| ≤ 0.35) :
        |Qpoly i z - evalPowL (qList i) z| ≤ (6e-20 : ℝ) * (1 / (1 - |z|)) := by
    rw [Qpoly_eq_sum_qExact, evalPowL, evalRawL_eq_sum, qList_len]
    have hlhs : (∑ k : Fin 33, qExactReal i k * z ^ k.val) =
            ∑ k ∈ Finset.range 33, (if h : k < 33 then qExactReal i ⟨k, h⟩ * z ^ k else 0) := by
        rw [← Fin.sum_univ_eq_sum_range]
        exact Finset.sum_congr rfl fun k _ => by rw [dif_pos k.isLt]
    rw [hlhs]
    have hrhs : (∑ k ∈ Finset.range 33, (((qList i).getD k 0 : ℝ) * z ^ k)) / (SC100 : ℝ) =
            ∑ k ∈ Finset.range 33, (((qList i).getD k 0 : ℝ) / (SC100 : ℝ)) * z ^ k := by
        rw [Finset.sum_div]; refine Finset.sum_congr rfl fun k _ => by ring
    rw [hrhs, ← Finset.sum_sub_distrib]
    refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
    have hterm : ∀ k ∈ Finset.range 33,
            |(if h : k < 33 then qExactReal i ⟨k, h⟩ * z ^ k else 0) -
                ((qList i).getD k 0 : ℝ) / (SC100 : ℝ) * z ^ k| ≤ (6e-20 : ℝ) * |z| ^ k := by
        intro k hk
        have hk33 : k < 33 := Finset.mem_range.mp hk
        rw [dif_pos hk33, ← sub_mul, abs_mul, abs_pow]
        exact mul_le_mul_of_nonneg_right (qExact_approx i ⟨k, hk33⟩) (pow_nonneg (abs_nonneg _) _)
    refine (Finset.sum_le_sum hterm).trans ?_
    rw [← Finset.mul_sum]
    refine mul_le_mul_of_nonneg_left ?_ (by norm_num)
    have hlt : |z| < 1 := by linarith
    have hgeom := geom_sum_eq (ne_of_lt hlt) 33
    have h1 : 0 ≤ 1 - |z| := by linarith
    have h2 : (|z| ^ 33 - 1) / (|z| - 1) = (1 - |z| ^ 33) / (1 - |z|) := by
        field_simp [(sub_ne_zero.mpr (ne_of_lt hlt)), (sub_ne_zero.mpr (ne_of_gt hlt))]; ring
    rw [hgeom, h2]
    exact div_le_div_of_nonneg_right (by linarith [pow_nonneg (abs_nonneg z) 33]) h1

private theorem Qpoly1_list_err (i : Fin 7) {z : ℝ} (hz : |z| ≤ 0.35) :
        |Qpoly1 i z - evalPowL (derivL (qList i)) z| ≤ (6e-20 : ℝ) * (1 / (1 - |z|)^2) := by
    rw [Qpoly1_eq_sum_qExact, evalPowL, evalRawL_derivL, qList_len]
    have h32 : 33 - 1 = 32 := rfl
    rw [h32, Finset.sum_div]
    have hlhs : (∑ k : Fin 32, ((k.val + 1 : ℕ) : ℝ) * qExactReal i ⟨k.val + 1, by omega⟩ * z ^ k.val) =
            ∑ k ∈ Finset.range 32, (if h : k < 32 then ((k + 1 : ℕ) : ℝ) * qExactReal i ⟨k + 1, by omega⟩ * z ^ k else 0) := by
        rw [← Fin.sum_univ_eq_sum_range]
        exact Finset.sum_congr rfl fun k _ => by rw [dif_pos k.isLt]
    rw [hlhs]
    rw [← Finset.sum_sub_distrib]
    refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
    have hterm : ∀ k ∈ Finset.range 32,
            |(if h : k < 32 then ((k + 1 : ℕ) : ℝ) * qExactReal i ⟨k + 1, by omega⟩ * z ^ k else 0) -
                ((k + 1 : ℕ) : ℝ) * ((qList i).getD (k + 1) 0 : ℝ) * z ^ k / (SC100 : ℝ)| ≤
            (6e-20 : ℝ) * (((k + 1 : ℕ) : ℝ) * |z| ^ k) := by
        intro k hk
        have hk32 : k < 32 := Finset.mem_range.mp hk
        rw [dif_pos hk32]
        have heq : ((k + 1 : ℕ) : ℝ) * qExactReal i ⟨k + 1, by omega⟩ * z ^ k -
                ((k + 1 : ℕ) : ℝ) * ((qList i).getD (k + 1) 0 : ℝ) * z ^ k / (SC100 : ℝ) =
                (qExactReal i ⟨k + 1, by omega⟩ - ((qList i).getD (k + 1) 0 : ℝ) / (SC100 : ℝ)) *
                (((k + 1 : ℕ) : ℝ) * z ^ k) := by ring
        have hk1 : |((k + 1 : ℕ) : ℝ)| = ((k + 1 : ℕ) : ℝ) := abs_of_nonneg (Nat.cast_nonneg _)
        rw [heq, abs_mul, abs_mul, abs_pow, hk1]
        exact mul_le_mul_of_nonneg_right (qExact_approx i ⟨k + 1, by omega⟩) (mul_nonneg (Nat.cast_nonneg _) (pow_nonneg (abs_nonneg _) _))
    refine (Finset.sum_le_sum hterm).trans ?_
    rw [← Finset.mul_sum]
    refine mul_le_mul_of_nonneg_left ?_ (by norm_num)
    -- ∑_{k=0}^{31} (k+1) * r^k <= 1 / (1 - r)^2 for 0 <= r < 1
    set r := |z|
    have hr0 : 0 ≤ r := abs_nonneg z
    have hr1 : 0 < 1 - r := by linarith
    have hsq : (1 - r)^2 * ∑ k ∈ Finset.range 32, ((k + 1 : ℕ) : ℝ) * r ^ k ≤ 1 := by
        have hmul : ∀ n : ℕ, (1 - r) * ∑ k ∈ Finset.range n, ((k + 1 : ℕ) : ℝ) * r ^ k =
                (∑ k ∈ Finset.range n, r ^ k) - (n : ℝ) * r ^ n := by
            intro n; induction n with
            | zero => simp
            | succ n ih =>
                rw [Finset.sum_range_succ, mul_add, ih, Finset.sum_range_succ, pow_succ]
                push_cast; ring
        rw [sq, mul_assoc, hmul 32, mul_sub]
        have hgeom : (1 - r) * ∑ k ∈ Finset.range 32, r ^ k = 1 - r ^ 32 := by
            have := geom_sum_eq (ne_of_lt (show r < 1 by linarith)) 32
            rw [this]; field_simp [hr1.ne', (show r - 1 ≠ 0 by linarith)]; ring
        rw [hgeom]
        have hnn : 0 ≤ r ^ 32 + (1 - r) * ((32 : ℝ) * r ^ 32) := by positivity
        push_cast; linarith only [hnn]
    exact (le_div_iff₀ (sq_pos_of_pos hr1)).mpr (by rw [mul_comm]; exact hsq)

private theorem Qpoly2_list_err (i : Fin 7) {z : ℝ} (hz : |z| ≤ 0.35) :
        |Qpoly2 i z - evalPowL (derivL (derivL (qList i))) z| ≤ (6e-20 : ℝ) * 100 := by
    rw [Qpoly2_eq_sum_qExact, evalPowL, evalRawL_derivL]
    have hlen : (derivL (qList i)).length = 32 := by
        have h := qList_len i
        cases hq : qList i with
        | nil => rw [hq] at h; simp at h
        | cons a as => rw [hq] at h; simp [derivL] at h ⊢; omega
    rw [hlen]
    have h31 : 32 - 1 = 31 := rfl
    rw [h31, Finset.sum_div]
    have hlhs : (∑ k : Fin 31, ((k.val + 2 : ℕ) : ℝ) * ((k.val + 1 : ℕ) : ℝ) * qExactReal i ⟨k.val + 2, by omega⟩ * z ^ k.val) =
            ∑ k ∈ Finset.range 31, (if h : k < 31 then ((k + 2 : ℕ) : ℝ) * ((k + 1 : ℕ) : ℝ) * qExactReal i ⟨k + 2, by omega⟩ * z ^ k else 0) := by
        rw [← Fin.sum_univ_eq_sum_range]
        exact Finset.sum_congr rfl fun k _ => by rw [dif_pos k.isLt]
    rw [hlhs, ← Finset.sum_sub_distrib]
    refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
    have hget_d (k : ℕ) (hk : k < 31) : (derivL (qList i)).getD (k + 1) 0 =
            ((k + 2 : ℕ) : ℤ) * (qList i).getD (k + 2) 0 := by
        have hql := qList_len i
        cases hq : qList i with
        | nil => rw [hq] at hql; simp at hql
        | cons a as =>
            rw [hq] at hql; simp only [List.length_cons] at hql
            have hk1 : k + 1 < as.length := by omega
            have h1 : k + 1 < ((as.zipIdx 1).map (fun (x, n) => (n : ℤ) * x)).length := by simpa using hk1
            simp only [derivL]
            rw [list_getD_eq _ _ h1, List.getElem_map, List.getElem_zipIdx]
            have h2 : as[k + 1] = as.getD (k + 1) 0 := (list_getD_eq _ _ hk1).symm
            rw [h2, List.getD_cons_succ]; push_cast; ring
    have hterm : ∀ k ∈ Finset.range 31,
            |(if h : k < 31 then ((k + 2 : ℕ) : ℝ) * ((k + 1 : ℕ) : ℝ) * qExactReal i ⟨k + 2, by omega⟩ * z ^ k else 0) -
                ((k + 1 : ℕ) : ℝ) * (((derivL (qList i)).getD (k + 1) 0 : ℝ)) * z ^ k / (SC100 : ℝ)| ≤
            (6e-20 : ℝ) * (((k + 2 : ℕ) : ℝ) * ((k + 1 : ℕ) : ℝ) * (0.35 : ℝ) ^ k) := by
        intro k hk
        have hk31 : k < 31 := Finset.mem_range.mp hk
        rw [dif_pos hk31, hget_d k hk31]
        have heq : ((k + 2 : ℕ) : ℝ) * ((k + 1 : ℕ) : ℝ) * qExactReal i ⟨k + 2, by omega⟩ * z ^ k -
                ((k + 1 : ℕ) : ℝ) * ((((k + 2 : ℕ) : ℤ) * (qList i).getD (k + 2) 0 : ℤ) : ℝ) * z ^ k / (SC100 : ℝ) =
                (qExactReal i ⟨k + 2, by omega⟩ - ((qList i).getD (k + 2) 0 : ℝ) / (SC100 : ℝ)) *
                (((k + 2 : ℕ) : ℝ) * ((k + 1 : ℕ) : ℝ) * z ^ k) := by push_cast; ring
        have hk2 : |((k + 2 : ℕ) : ℝ)| = ((k + 2 : ℕ) : ℝ) := abs_of_nonneg (Nat.cast_nonneg _)
        have hk1 : |((k + 1 : ℕ) : ℝ)| = ((k + 1 : ℕ) : ℝ) := abs_of_nonneg (Nat.cast_nonneg _)
        rw [heq, abs_mul, abs_mul, abs_mul, abs_pow, hk2, hk1]
        have hp : |z| ^ k ≤ (0.35 : ℝ) ^ k := pow_le_pow_left₀ (abs_nonneg _) hz k
        have hnn1 : 0 ≤ ((k + 2 : ℕ) : ℝ) * ((k + 1 : ℕ) : ℝ) := mul_nonneg (Nat.cast_nonneg _) (Nat.cast_nonneg _)
        exact mul_le_mul (qExact_approx i ⟨k + 2, by omega⟩)
            (mul_le_mul_of_nonneg_left hp hnn1) (mul_nonneg hnn1 (pow_nonneg (abs_nonneg _) _)) (by norm_num)
    refine (Finset.sum_le_sum hterm).trans ?_
    rw [← Finset.mul_sum]
    refine mul_le_mul_of_nonneg_left ?_ (by norm_num)
    -- ∑_{k=0}^{30} (k+2)*(k+1)*0.35^k <= 2 / (1 - 0.35)^3 < 8 <= 100
    have h1 : ∀ k ∈ Finset.range 31, ((k + 2 : ℕ) : ℝ) * ((k + 1 : ℕ) : ℝ) * (0.35 : ℝ) ^ k ≤
            3 * (0.85 : ℝ) ^ k := by
        intro k _
        have hpoly_all : ∀ n : ℕ, ((n + 2 : ℕ) : ℝ) * ((n + 1 : ℕ) : ℝ) * (0.35 / 0.85 : ℝ) ^ n ≤ 3 := by
            intro n; induction n with
            | zero => norm_num
            | succ k ih =>
                cases k with
                | zero => norm_num
                | succ m =>
                    have hrat : ((m + 2 + 2 : ℕ) : ℝ) * (0.35 / 0.85 : ℝ) ≤ ((m + 2 : ℕ) : ℝ) := by
                        have hm : (0 : ℝ) ≤ (m : ℝ) := Nat.cast_nonneg m
                        push_cast; linarith
                    have hstep := mul_le_mul_of_nonneg_right hrat
                        (show 0 ≤ ((m + 1 + 2 : ℕ) : ℝ) * (0.35 / 0.85 : ℝ) ^ (m + 1) by positivity)
                    have hr : ((m + 1 + 1 + 2 : ℕ) : ℝ) * ((m + 1 + 1 + 1 : ℕ) : ℝ) * (0.35 / 0.85 : ℝ) ^ (m + 1 + 1) ≤
                            ((m + 1 + 2 : ℕ) : ℝ) * ((m + 1 + 1 : ℕ) : ℝ) * (0.35 / 0.85 : ℝ) ^ (m + 1) := by
                        rw [pow_succ]
                        have hL : ((m + 1 + 1 + 2 : ℕ) : ℝ) * ((m + 1 + 1 + 1 : ℕ) : ℝ) * ((0.35 / 0.85 : ℝ) ^ (m + 1) * (0.35 / 0.85)) =
                                ((m + 2 + 2 : ℕ) : ℝ) * (0.35 / 0.85) * (((m + 1 + 2 : ℕ) : ℝ) * (0.35 / 0.85 : ℝ) ^ (m + 1)) := by
                            push_cast; ring
                        have hR : ((m + 2 : ℕ) : ℝ) * (((m + 1 + 2 : ℕ) : ℝ) * (0.35 / 0.85 : ℝ) ^ (m + 1)) =
                                ((m + 1 + 2 : ℕ) : ℝ) * ((m + 1 + 1 : ℕ) : ℝ) * (0.35 / 0.85 : ℝ) ^ (m + 1) := by
                            push_cast; ring
                        linarith only [hstep, hL, hR]
                    linarith only [hr, ih]
        have hpoly := hpoly_all k
        have hpos : (0 : ℝ) < (0.85 : ℝ) ^ k := by positivity
        have := mul_le_mul_of_nonneg_right hpoly hpos.le
        rwa [mul_assoc, ← mul_pow, div_mul_cancel₀ _ (by norm_num : (0.85 : ℝ) ≠ 0)] at this
    refine (Finset.sum_le_sum h1).trans ?_
    rw [← Finset.mul_sum]
    have hgeom : (∑ k ∈ Finset.range 31, (0.85 : ℝ) ^ k) ≤ 1 / (1 - 0.85) := by
        rw [geom_sum_eq (by norm_num : (0.85 : ℝ) ≠ 1)]
        have hp : 0 ≤ (0.85 : ℝ) ^ 31 := by positivity
        linarith
    linarith


private def absSumL : List ℤ → ℕ
    | [] => 0
    | a :: as => a.natAbs + absSumL as

private theorem abs_evalPowL_le (xs : List ℤ) {z : ℝ} (hz : |z| ≤ 1) :
        |evalPowL xs z| ≤ (absSumL xs : ℝ) / (SC100 : ℝ) := by
    have hsc_pos : (0 : ℝ) < (SC100 : ℝ) := by norm_num [SC100]
    unfold evalPowL
    rw [abs_div, abs_of_pos hsc_pos]
    refine div_le_div_of_nonneg_right ?_ hsc_pos.le
    induction xs with
    | nil => simp [evalRawL, absSumL]
    | cons a as ih =>
        simp only [evalRawL, absSumL, Nat.cast_add]
        have h1 : |(a : ℝ)| = (a.natAbs : ℝ) := abs_int_cast a
        have h2 : |z * evalRawL as z| ≤ (absSumL as : ℝ) := by
            rw [abs_mul]
            calc |z| * |evalRawL as z| ≤ 1 * (absSumL as : ℝ) := mul_le_mul hz ih (abs_nonneg _) (by norm_num)
              _ = (absSumL as : ℝ) := one_mul _
        linarith [abs_add_le (a : ℝ) (z * evalRawL as z)]

private theorem check_Q_l1 : ∀ i : Fin 7,
        absSumL (qList i) ≤ 20 * SC100 ∧
        absSumL (dQList i) ≤ 200 * SC100 ∧
        absSumL (ddQList i) ≤ 5000 * SC100 ∧
        (mulRawL eNegZ (qList i)).length ≤ 55 ∧
        (mulRawL eNegZ (dQList i)).length ≤ 55 ∧
        (mulRawL eNegZ (ddQList i)).length ≤ 55 := by
    decide +kernel

private theorem Rfun_rList_15 (i : Fin 7) {z : ℝ} (hz : |z| ≤ 0.15) :
        |Rfun (small.coeff i (0 : Fin 16) + z) - evalPowL (rList i) z| ≤ 1e-18 := by
    have hspec := (sheetR_final_spec_15 i z hz).1
    have hq := Qpoly_list_err i (by linarith : |z| ≤ 0.35)
    have he := eNegZ_spec_15 hz
    have hmul := evalPowL_mulPowL_err eNegZ (qList i) (by linarith : |z| ≤ 1)
    have hq_b : |evalPowL (qList i) z| ≤ 20 := by
        have h1 := abs_evalPowL_le (qList i) (by linarith : |z| ≤ 1)
        have h2 : (absSumL (qList i) : ℝ) ≤ 20 * (SC100 : ℝ) := by exact_mod_cast (check_Q_l1 i).1
        have hsc : (0 : ℝ) < (SC100 : ℝ) := by norm_num [SC100]
        linarith [(div_le_iff₀ hsc).mpr h2]
    have hexp_le : Real.exp (-(z^2 / 2)) ≤ 1 := Real.exp_le_one_iff.mpr (by nlinarith [sq_nonneg z])
    have hexp_nn : 0 ≤ Real.exp (-(z^2 / 2)) := (Real.exp_pos _).le
    have hlen : ((mulRawL eNegZ (qList i)).length : ℝ) / (SC100 : ℝ) ≤ 1e-28 := by
        have h1 : ((mulRawL eNegZ (qList i)).length : ℝ) ≤ 55 := by exact_mod_cast (check_Q_l1 i).2.2.2.1
        have h2 : (55 : ℝ) / (SC100 : ℝ) ≤ 1e-28 := by unfold SC100; norm_num
        linarith [div_le_div_of_nonneg_right h1 (show (0 : ℝ) ≤ SC100 by norm_num [SC100])]
    have hdenom : 1 / (1 - |z|) ≤ 1.2 := by
        rw [div_le_iff₀ (by linarith : 0 < 1 - |z|)]; linarith
    have hq_num : |Qpoly i z - evalPowL (qList i) z| ≤ 2e-19 := by nlinarith
    have hRpoly_err : |Rpoly i z - evalPowL (rList i) z| ≤ 3e-19 := by
        have heq : Rpoly i z - evalPowL (rList i) z =
                Real.exp (-(z^2 / 2)) * (Qpoly i z - evalPowL (qList i) z) +
                (Real.exp (-(z^2 / 2)) - evalPowL eNegZ z) * evalPowL (qList i) z -
                (evalPowL (rList i) z - evalPowL eNegZ z * evalPowL (qList i) z) := by
            unfold Rpoly; ring
        rw [heq]
        have t1 : |Real.exp (-(z^2 / 2)) * (Qpoly i z - evalPowL (qList i) z)| ≤ 2e-19 := by
            rw [abs_mul, abs_of_nonneg hexp_nn]; nlinarith [abs_nonneg (Qpoly i z - evalPowL (qList i) z)]
        have t2 : |(Real.exp (-(z^2 / 2)) - evalPowL eNegZ z) * evalPowL (qList i) z| ≤ 2e-21 := by
            rw [abs_mul]
            calc _ ≤ 1e-22 * 20 := mul_le_mul he hq_b (abs_nonneg _) (by norm_num)
              _ = 2e-21 := by norm_num
        unfold rList at hmul ⊢
        linarith [abs_sub (Real.exp (-(z^2 / 2)) * (Qpoly i z - evalPowL (qList i) z) +
            (Real.exp (-(z^2 / 2)) - evalPowL eNegZ z) * evalPowL (qList i) z)
            (evalPowL (mulPowL eNegZ (qList i)) z - evalPowL eNegZ z * evalPowL (qList i) z),
            abs_add_le (Real.exp (-(z^2 / 2)) * (Qpoly i z - evalPowL (qList i) z))
            ((Real.exp (-(z^2 / 2)) - evalPowL eNegZ z) * evalPowL (qList i) z)]
    have htri := abs_add_le (Rfun (small.coeff i (0 : Fin 16) + z) - Rpoly i z) (Rpoly i z - evalPowL (rList i) z)
    rw [sub_add_sub_cancel] at htri
    linarith

private theorem dQList_eval (i : Fin 7) (z : ℝ) :
        evalPowL (dQList i) z = evalPowL (derivL (qList i)) z - z * evalPowL (qList i) z := by
    unfold dQList evalPowL
    rw [evalRawL_add, evalRawL, evalRawL_scale]
    simp only [Int.cast_zero, zero_add, Int.cast_neg, Int.cast_one]; ring

private theorem ddQList_eval (i : Fin 7) (z : ℝ) :
        evalPowL (ddQList i) z = evalPowL (derivL (derivL (qList i))) z -
            2 * z * evalPowL (derivL (qList i)) z + (z^2 - 1) * evalPowL (qList i) z := by
    unfold ddQList evalPowL
    rw [evalRawL_add, evalRawL_add, evalRawL_add, evalRawL, evalRawL_scale,
        evalRawL, evalRawL, evalRawL_scale]
    simp only [Int.cast_zero, zero_add, Int.cast_neg, Int.cast_ofNat, Int.cast_one]; ring

private theorem Rfun1_dRList_15 (i : Fin 7) {z : ℝ} (hz : |z| ≤ 0.15) :
        |Rfun1 (small.coeff i (0 : Fin 16) + z) - evalPowL (dRList i) z| ≤ 2.5e-18 := by
    have hspec := (sheetR_final_spec_15 i z hz).2.1
    have hq0 := Qpoly_list_err i (by linarith : |z| ≤ 0.35)
    have hq1 := Qpoly1_list_err i (by linarith : |z| ≤ 0.35)
    have he := eNegZ_spec_15 hz
    have hmul := evalPowL_mulPowL_err eNegZ (dQList i) (by linarith : |z| ≤ 1)
    have hdq_b : |evalPowL (dQList i) z| ≤ 200 := by
        have h1 := abs_evalPowL_le (dQList i) (by linarith : |z| ≤ 1)
        have h2 : (absSumL (dQList i) : ℝ) ≤ 200 * (SC100 : ℝ) := by exact_mod_cast (check_Q_l1 i).2.1
        have hsc : (0 : ℝ) < (SC100 : ℝ) := by norm_num [SC100]
        linarith [(div_le_iff₀ hsc).mpr h2]
    have hexp_le : Real.exp (-(z^2 / 2)) ≤ 1 := Real.exp_le_one_iff.mpr (by nlinarith [sq_nonneg z])
    have hexp_nn : 0 ≤ Real.exp (-(z^2 / 2)) := (Real.exp_pos _).le
    have hlen : ((mulRawL eNegZ (dQList i)).length : ℝ) / (SC100 : ℝ) ≤ 1e-28 := by
        have h1 : ((mulRawL eNegZ (dQList i)).length : ℝ) ≤ 55 := by exact_mod_cast (check_Q_l1 i).2.2.2.2.1
        have h2 : (55 : ℝ) / (SC100 : ℝ) ≤ 1e-28 := by unfold SC100; norm_num
        linarith [div_le_div_of_nonneg_right h1 (show (0 : ℝ) ≤ SC100 by norm_num [SC100])]
    have hd1 : 1 / (1 - |z|) ≤ 1.2 := by rw [div_le_iff₀ (by linarith : 0 < 1 - |z|)]; linarith
    have hd2 : 1 / (1 - |z|)^2 ≤ 1.4 := by rw [div_le_iff₀ (by nlinarith : 0 < (1 - |z|)^2)]; nlinarith
    have hdq_err : |(Qpoly1 i z - z * Qpoly i z) - evalPowL (dQList i) z| ≤ 5e-19 := by
        rw [dQList_eval]
        have heq : (Qpoly1 i z - z * Qpoly i z) - (evalPowL (derivL (qList i)) z - z * evalPowL (qList i) z) =
                (Qpoly1 i z - evalPowL (derivL (qList i)) z) - z * (Qpoly i z - evalPowL (qList i) z) := by ring
        rw [heq]
        have tz : |z * (Qpoly i z - evalPowL (qList i) z)| ≤ 0.15 * ((6e-20 : ℝ) * 1.2) := by
            rw [abs_mul]; exact mul_le_mul hz (by nlinarith) (abs_nonneg _) (by norm_num)
        linarith [abs_sub (Qpoly1 i z - evalPowL (derivL (qList i)) z) (z * (Qpoly i z - evalPowL (qList i) z))]
    have hR1_err : |Rpoly1 i z - evalPowL (dRList i) z| ≤ 6e-19 := by
        have heq : Rpoly1 i z - evalPowL (dRList i) z =
                Real.exp (-(z^2 / 2)) * ((Qpoly1 i z - z * Qpoly i z) - evalPowL (dQList i) z) +
                (Real.exp (-(z^2 / 2)) - evalPowL eNegZ z) * evalPowL (dQList i) z -
                (evalPowL (dRList i) z - evalPowL eNegZ z * evalPowL (dQList i) z) := by
            unfold Rpoly1; ring
        rw [heq]
        have t1 : |Real.exp (-(z^2 / 2)) * ((Qpoly1 i z - z * Qpoly i z) - evalPowL (dQList i) z)| ≤ 5e-19 := by
            rw [abs_mul, abs_of_nonneg hexp_nn]; nlinarith [abs_nonneg ((Qpoly1 i z - z * Qpoly i z) - evalPowL (dQList i) z)]
        have t2 : |(Real.exp (-(z^2 / 2)) - evalPowL eNegZ z) * evalPowL (dQList i) z| ≤ 2e-20 := by
            rw [abs_mul]
            calc _ ≤ 1e-22 * 200 := mul_le_mul he hdq_b (abs_nonneg _) (by norm_num)
              _ = 2e-20 := by norm_num
        unfold dRList at hmul ⊢
        linarith [abs_sub (Real.exp (-(z^2 / 2)) * ((Qpoly1 i z - z * Qpoly i z) - evalPowL (dQList i) z) +
            (Real.exp (-(z^2 / 2)) - evalPowL eNegZ z) * evalPowL (dQList i) z)
            (evalPowL (mulPowL eNegZ (dQList i)) z - evalPowL eNegZ z * evalPowL (dQList i) z),
            abs_add_le (Real.exp (-(z^2 / 2)) * ((Qpoly1 i z - z * Qpoly i z) - evalPowL (dQList i) z))
            ((Real.exp (-(z^2 / 2)) - evalPowL eNegZ z) * evalPowL (dQList i) z)]
    have htri := abs_add_le (Rfun1 (small.coeff i (0 : Fin 16) + z) - Rpoly1 i z) (Rpoly1 i z - evalPowL (dRList i) z)
    rw [sub_add_sub_cancel] at htri
    linarith

private theorem Rfun1_dRList_35 (i : Fin 7) {z : ℝ} (hz : |z| ≤ 0.35) :
        |Rfun1 (small.coeff i (0 : Fin 16) + z) - evalPowL (dRList i) z| ≤ 4e-13 := by
    have hspec := (sheetR_final_spec_35 i z hz).2.1
    have hq0 := Qpoly_list_err i hz
    have hq1 := Qpoly1_list_err i hz
    have he := eNegZ_spec_35 hz
    have hmul := evalPowL_mulPowL_err eNegZ (dQList i) (by linarith : |z| ≤ 1)
    have hdq_b : |evalPowL (dQList i) z| ≤ 200 := by
        have h1 := abs_evalPowL_le (dQList i) (by linarith : |z| ≤ 1)
        have h2 : (absSumL (dQList i) : ℝ) ≤ 200 * (SC100 : ℝ) := by exact_mod_cast (check_Q_l1 i).2.1
        have hsc : (0 : ℝ) < (SC100 : ℝ) := by norm_num [SC100]
        linarith [(div_le_iff₀ hsc).mpr h2]
    have hexp_le : Real.exp (-(z^2 / 2)) ≤ 1 := Real.exp_le_one_iff.mpr (by nlinarith [sq_nonneg z])
    have hexp_nn : 0 ≤ Real.exp (-(z^2 / 2)) := (Real.exp_pos _).le
    have hlen : ((mulRawL eNegZ (dQList i)).length : ℝ) / (SC100 : ℝ) ≤ 1e-28 := by
        have h1 : ((mulRawL eNegZ (dQList i)).length : ℝ) ≤ 55 := by exact_mod_cast (check_Q_l1 i).2.2.2.2.1
        have h2 : (55 : ℝ) / (SC100 : ℝ) ≤ 1e-28 := by unfold SC100; norm_num
        linarith [div_le_div_of_nonneg_right h1 (show (0 : ℝ) ≤ SC100 by norm_num [SC100])]
    have hd1 : 1 / (1 - |z|) ≤ 2 := by rw [div_le_iff₀ (by linarith : 0 < 1 - |z|)]; linarith
    have hd2 : 1 / (1 - |z|)^2 ≤ 3 := by rw [div_le_iff₀ (by nlinarith : 0 < (1 - |z|)^2)]; nlinarith
    have hdq_err : |(Qpoly1 i z - z * Qpoly i z) - evalPowL (dQList i) z| ≤ 1e-17 := by
        rw [dQList_eval]
        have heq : (Qpoly1 i z - z * Qpoly i z) - (evalPowL (derivL (qList i)) z - z * evalPowL (qList i) z) =
                (Qpoly1 i z - evalPowL (derivL (qList i)) z) - z * (Qpoly i z - evalPowL (qList i) z) := by ring
        rw [heq]
        have tz : |z * (Qpoly i z - evalPowL (qList i) z)| ≤ 0.35 * ((6e-20 : ℝ) * 2) := by
            rw [abs_mul]; exact mul_le_mul hz (by nlinarith) (abs_nonneg _) (by norm_num)
        linarith [abs_sub (Qpoly1 i z - evalPowL (derivL (qList i)) z) (z * (Qpoly i z - evalPowL (qList i) z))]
    have hR1_err : |Rpoly1 i z - evalPowL (dRList i) z| ≤ 1e-13 := by
        have heq : Rpoly1 i z - evalPowL (dRList i) z =
                Real.exp (-(z^2 / 2)) * ((Qpoly1 i z - z * Qpoly i z) - evalPowL (dQList i) z) +
                (Real.exp (-(z^2 / 2)) - evalPowL eNegZ z) * evalPowL (dQList i) z -
                (evalPowL (dRList i) z - evalPowL eNegZ z * evalPowL (dQList i) z) := by
            unfold Rpoly1; ring
        rw [heq]
        have t1 : |Real.exp (-(z^2 / 2)) * ((Qpoly1 i z - z * Qpoly i z) - evalPowL (dQList i) z)| ≤ 1e-17 := by
            rw [abs_mul, abs_of_nonneg hexp_nn]; nlinarith [abs_nonneg ((Qpoly1 i z - z * Qpoly i z) - evalPowL (dQList i) z)]
        have t2 : |(Real.exp (-(z^2 / 2)) - evalPowL eNegZ z) * evalPowL (dQList i) z| ≤ 2e-14 := by
            rw [abs_mul]
            calc _ ≤ 1e-16 * 200 := mul_le_mul he hdq_b (abs_nonneg _) (by norm_num)
              _ = 2e-14 := by norm_num
        unfold dRList at hmul ⊢
        linarith [abs_sub (Real.exp (-(z^2 / 2)) * ((Qpoly1 i z - z * Qpoly i z) - evalPowL (dQList i) z) +
            (Real.exp (-(z^2 / 2)) - evalPowL eNegZ z) * evalPowL (dQList i) z)
            (evalPowL (mulPowL eNegZ (dQList i)) z - evalPowL eNegZ z * evalPowL (dQList i) z),
            abs_add_le (Real.exp (-(z^2 / 2)) * ((Qpoly1 i z - z * Qpoly i z) - evalPowL (dQList i) z))
            ((Real.exp (-(z^2 / 2)) - evalPowL eNegZ z) * evalPowL (dQList i) z)]
    have htri := abs_add_le (Rfun1 (small.coeff i (0 : Fin 16) + z) - Rpoly1 i z) (Rpoly1 i z - evalPowL (dRList i) z)
    rw [sub_add_sub_cancel] at htri
    linarith

theorem Rfun2_ddRList_35 (i : Fin 7) {z : ℝ} (hz : |z| ≤ 0.35) :
        |Rfun2 (small.coeff i (0 : Fin 16) + z) - evalPowL (ddRList i) z| ≤ 1e-10 := by
    have hspec := (sheetR_final_spec_35 i z hz).2.2
    have hq0 := Qpoly_list_err i hz
    have hq1 := Qpoly1_list_err i hz
    have hq2 := Qpoly2_list_err i hz
    have he := eNegZ_spec_35 hz
    have hmul := evalPowL_mulPowL_err eNegZ (ddQList i) (by linarith : |z| ≤ 1)
    have hddq_b : |evalPowL (ddQList i) z| ≤ 5000 := by
        have h1 := abs_evalPowL_le (ddQList i) (by linarith : |z| ≤ 1)
        have h2 : (absSumL (ddQList i) : ℝ) ≤ 5000 * (SC100 : ℝ) := by exact_mod_cast (check_Q_l1 i).2.2.1
        have hsc : (0 : ℝ) < (SC100 : ℝ) := by norm_num [SC100]
        linarith [(div_le_iff₀ hsc).mpr h2]
    have hexp_le : Real.exp (-(z^2 / 2)) ≤ 1 := Real.exp_le_one_iff.mpr (by nlinarith [sq_nonneg z])
    have hexp_nn : 0 ≤ Real.exp (-(z^2 / 2)) := (Real.exp_pos _).le
    have hlen : ((mulRawL eNegZ (ddQList i)).length : ℝ) / (SC100 : ℝ) ≤ 1e-28 := by
        have h1 : ((mulRawL eNegZ (ddQList i)).length : ℝ) ≤ 55 := by exact_mod_cast (check_Q_l1 i).2.2.2.2.2
        have h2 : (55 : ℝ) / (SC100 : ℝ) ≤ 1e-28 := by unfold SC100; norm_num
        linarith [div_le_div_of_nonneg_right h1 (show (0 : ℝ) ≤ SC100 by norm_num [SC100])]
    have hd1 : 1 / (1 - |z|) ≤ 2 := by rw [div_le_iff₀ (by linarith : 0 < 1 - |z|)]; linarith
    have hd2 : 1 / (1 - |z|)^2 ≤ 3 := by rw [div_le_iff₀ (by nlinarith : 0 < (1 - |z|)^2)]; nlinarith
    have hddq_err : |(Qpoly2 i z - 2 * z * Qpoly1 i z + (z^2 - 1) * Qpoly i z) - evalPowL (ddQList i) z| ≤ 1e-15 := by
        rw [ddQList_eval]
        have heq : (Qpoly2 i z - 2 * z * Qpoly1 i z + (z^2 - 1) * Qpoly i z) -
                (evalPowL (derivL (derivL (qList i))) z - 2 * z * evalPowL (derivL (qList i)) z + (z^2 - 1) * evalPowL (qList i) z) =
                (Qpoly2 i z - evalPowL (derivL (derivL (qList i))) z) -
                2 * z * (Qpoly1 i z - evalPowL (derivL (qList i)) z) +
                (z^2 - 1) * (Qpoly i z - evalPowL (qList i) z) := by ring
        rw [heq]
        have t1 : |2 * z * (Qpoly1 i z - evalPowL (derivL (qList i)) z)| ≤ 1 * ((6e-20 : ℝ) * 3) := by
            rw [abs_mul, abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 2)]
            exact mul_le_mul (by linarith) (by nlinarith) (abs_nonneg _) (by norm_num)
        have hz21 : |z^2 - 1| ≤ 1 := by
            rw [abs_le]; constructor <;> nlinarith [sq_abs z, (abs_le.mp hz).1, (abs_le.mp hz).2]
        have t2 : |(z^2 - 1) * (Qpoly i z - evalPowL (qList i) z)| ≤ 1 * ((6e-20 : ℝ) * 2) := by
            rw [abs_mul]; exact mul_le_mul hz21 (by nlinarith) (abs_nonneg _) (by norm_num)
        have htri1 := abs_add_le ((Qpoly2 i z - evalPowL (derivL (derivL (qList i))) z) -
            2 * z * (Qpoly1 i z - evalPowL (derivL (qList i)) z))
            ((z^2 - 1) * (Qpoly i z - evalPowL (qList i) z))
        have htri2 := abs_sub (Qpoly2 i z - evalPowL (derivL (derivL (qList i))) z)
            (2 * z * (Qpoly1 i z - evalPowL (derivL (qList i)) z))
        linarith only [htri1, htri2, hq2, t1, t2]
    have hR2_err : |Rpoly2 i z - evalPowL (ddRList i) z| ≤ 1e-12 := by
        have heq : Rpoly2 i z - evalPowL (ddRList i) z =
                Real.exp (-(z^2 / 2)) * ((Qpoly2 i z - 2 * z * Qpoly1 i z + (z^2 - 1) * Qpoly i z) - evalPowL (ddQList i) z) +
                (Real.exp (-(z^2 / 2)) - evalPowL eNegZ z) * evalPowL (ddQList i) z -
                (evalPowL (ddRList i) z - evalPowL eNegZ z * evalPowL (ddQList i) z) := by
            unfold Rpoly2; ring
        rw [heq]
        have t1 : |Real.exp (-(z^2 / 2)) * ((Qpoly2 i z - 2 * z * Qpoly1 i z + (z^2 - 1) * Qpoly i z) - evalPowL (ddQList i) z)| ≤ 1e-15 := by
            rw [abs_mul, abs_of_nonneg hexp_nn]; nlinarith [abs_nonneg ((Qpoly2 i z - 2 * z * Qpoly1 i z + (z^2 - 1) * Qpoly i z) - evalPowL (ddQList i) z)]
        have t2 : |(Real.exp (-(z^2 / 2)) - evalPowL eNegZ z) * evalPowL (ddQList i) z| ≤ 5e-13 := by
            rw [abs_mul]
            calc _ ≤ 1e-16 * 5000 := mul_le_mul he hddq_b (abs_nonneg _) (by norm_num)
              _ = 5e-13 := by norm_num
        unfold ddRList at hmul ⊢
        have htA := abs_sub (Real.exp (-(z^2 / 2)) * ((Qpoly2 i z - 2 * z * Qpoly1 i z + (z^2 - 1) * Qpoly i z) - evalPowL (ddQList i) z) +
            (Real.exp (-(z^2 / 2)) - evalPowL eNegZ z) * evalPowL (ddQList i) z)
            (evalPowL (mulPowL eNegZ (ddQList i)) z - evalPowL eNegZ z * evalPowL (ddQList i) z)
        have htB := abs_add_le (Real.exp (-(z^2 / 2)) * ((Qpoly2 i z - 2 * z * Qpoly1 i z + (z^2 - 1) * Qpoly i z) - evalPowL (ddQList i) z))
            ((Real.exp (-(z^2 / 2)) - evalPowL eNegZ z) * evalPowL (ddQList i) z)
        linarith only [htA, htB, t1, t2, hmul, hlen]
    have htri := abs_add_le (Rfun2 (small.coeff i (0 : Fin 16) + z) - Rpoly2 i z) (Rpoly2 i z - evalPowL (ddRList i) z)
    rw [sub_add_sub_cancel] at htri
    linarith only [htri, hspec, hR2_err]


/-! ### Leaf 11: `ties` (`|small.fee k (small.cuts k)| ≤ 2 * r.H k`) -/

private def evalPowAtE15 (cs : List ℤ) (zInt : ℤ) : ℤ :=
    match cs with
    | [] => 0
    | a :: as => a + (zInt * evalPowAtE15 as zInt) / (E15N : ℤ)

private theorem evalPowAtE15_spec (cs : List ℤ) (zInt : ℤ) (hz : |zInt| ≤ (E15N : ℤ)) :
        |(evalPowAtE15 cs zInt : ℝ) / (SC100 : ℝ) - evalPowL cs ((zInt : ℝ) / (E15N : ℝ))| ≤
            (cs.length : ℝ) / (SC100 : ℝ) := by
    have hsc_pos : (0 : ℝ) < (SC100 : ℝ) := by norm_num [SC100]
    have hE_pos : (0 : ℝ) < (E15N : ℝ) := by norm_num [E15N]
    have hz_le : |(zInt : ℝ) / (E15N : ℝ)| ≤ 1 := by
        rw [abs_div, abs_of_pos hE_pos, div_le_one hE_pos]; exact_mod_cast hz
    unfold evalPowL
    induction cs with
    | nil => simp [evalPowAtE15, evalRawL]
    | cons a as ih =>
        set q := evalPowAtE15 as zInt
        have hdiv : |(((zInt * q) / (E15N : ℤ) : ℤ) : ℝ) - ((zInt : ℝ) / (E15N : ℝ)) * (q : ℝ)| ≤ 1 := by
            have hmod := Int.mul_ediv_add_emod (zInt * q) (E15N : ℤ)
            have hrem0 : 0 ≤ (zInt * q) % (E15N : ℤ) := Int.emod_nonneg _ (by unfold E15N; decide)
            have hrem1 : (zInt * q) % (E15N : ℤ) < (E15N : ℤ) := Int.emod_lt_of_pos _ (by unfold E15N; decide)
            have hmod_r : (E15N : ℝ) * (((zInt * q) / (E15N : ℤ) : ℤ) : ℝ) +
                    (((zInt * q) % (E15N : ℤ) : ℤ) : ℝ) = (zInt : ℝ) * (q : ℝ) := by
                have : (((E15N : ℤ) * ((zInt * q) / (E15N : ℤ)) + (zInt * q) % (E15N : ℤ) : ℤ) : ℝ) =
                    ((zInt * q : ℤ) : ℝ) := by exact_mod_cast hmod
                simpa using this
            have hr0 : (0 : ℝ) ≤ (((zInt * q) % (E15N : ℤ) : ℤ) : ℝ) := by exact_mod_cast hrem0
            have hr1 : (((zInt * q) % (E15N : ℤ) : ℤ) : ℝ) ≤ (E15N : ℝ) := by exact_mod_cast hrem1.le
            have heq : (((zInt * q) / (E15N : ℤ) : ℤ) : ℝ) - ((zInt : ℝ) / (E15N : ℝ)) * (q : ℝ) =
                    -((((zInt * q) % (E15N : ℤ) : ℤ) : ℝ) / (E15N : ℝ)) := by
                field_simp [hE_pos.ne']; linarith
            rw [heq, abs_neg, abs_of_nonneg (div_nonneg hr0 hE_pos.le)]
            exact (div_le_one hE_pos).mpr hr1
        have hstep : (evalPowAtE15 (a :: as) zInt : ℝ) / (SC100 : ℝ) -
                evalRawL (a :: as) ((zInt : ℝ) / (E15N : ℝ)) / (SC100 : ℝ) =
                ((((zInt * q) / (E15N : ℤ) : ℤ) : ℝ) - ((zInt : ℝ) / (E15N : ℝ)) * (q : ℝ)) / (SC100 : ℝ) +
                ((zInt : ℝ) / (E15N : ℝ)) * ((q : ℝ) / (SC100 : ℝ) - evalRawL as ((zInt : ℝ) / (E15N : ℝ)) / (SC100 : ℝ)) := by
            simp only [evalPowAtE15, evalRawL, Int.cast_add, q]; ring
        rw [hstep]
        have h1 : |((((zInt * q) / (E15N : ℤ) : ℤ) : ℝ) - ((zInt : ℝ) / (E15N : ℝ)) * (q : ℝ)) / (SC100 : ℝ)| ≤
                1 / (SC100 : ℝ) := by
            rw [abs_div, abs_of_pos hsc_pos]; exact div_le_div_of_nonneg_right hdiv hsc_pos.le
        have h2 : |((zInt : ℝ) / (E15N : ℝ)) * ((q : ℝ) / (SC100 : ℝ) -
                evalRawL as ((zInt : ℝ) / (E15N : ℝ)) / (SC100 : ℝ))| ≤ (as.length : ℝ) / (SC100 : ℝ) := by
            rw [abs_mul]
            calc _ ≤ 1 * ((as.length : ℝ) / (SC100 : ℝ)) := mul_le_mul hz_le ih (abs_nonneg _) (by norm_num)
              _ = (as.length : ℝ) / (SC100 : ℝ) := one_mul _
        simp only [List.length_cons, Nat.cast_add, Nat.cast_one, add_div]
        have htri := abs_add_le
            (((((zInt * q) / (E15N : ℤ) : ℤ) : ℝ) - ((zInt : ℝ) / (E15N : ℝ)) * (q : ℝ)) / (SC100 : ℝ))
            (((zInt : ℝ) / (E15N : ℝ)) * ((q : ℝ) / (SC100 : ℝ) - evalRawL as ((zInt : ℝ) / (E15N : ℝ)) / (SC100 : ℝ)))
        linarith only [htri, h1, h2]

private theorem mode_one (n : ℕ) : Reference.mode 1 n = 1 := by
    have h := refMode_cos 0 n
    simpa [Real.cos_zero] using h

private theorem mode_neg_one (n : ℕ) : Reference.mode (-1) n = (-1 : ℝ) ^ n := by
    have h := refMode_cos Real.pi n
    rw [Real.cos_pi] at h; rw [h]; clear h
    induction n with
    | zero => simp
    | succ n ih => rw [Nat.cast_succ, add_mul, one_mul, Real.cos_add_pi, ih, pow_succ]; ring

private def cutE15 (k : Fin 6) : ℤ := match k.val with
    | 0 => 3294624623518282 | 1 => 9963610305449920 | 2 => 16872317120805412
    | 3 => 24168841239031836 | 4 => 31972096890738512 | _ => 40371663097874120


private theorem trial_edge_e15 (j : Fin 14) : Trial.edge j = (Trial.edges j : ℝ) / (E15N : ℝ) := by
    unfold Trial.edge E15N; norm_num

private theorem small_first_eq : small.first = (-3294624623518282 : ℝ) / (E15N : ℝ) := by
    change Trial.edge 6 = _; rw [trial_edge_e15]
    have h : Trial.edges 6 = -3294624623518282 := by decide
    rw [h]; norm_num

private theorem small_last_eq : small.last = (49000000000000000 : ℝ) / (E15N : ℝ) := by
    change Trial.edge 13 = _; rw [trial_edge_e15]
    have h : Trial.edges 13 = 49000000000000000 := by decide
    rw [h]; norm_num

private theorem small_cuts_eq_e15 (k : Fin 6) : small.cuts k = (cutE15 k : ℝ) / (E15N : ℝ) := by
    fin_cases k <;> norm_num [small, Trial.edge, Trial.edges, cutE15, E15N, Matrix.cons_val]

private def tieZL (k : Fin 6) : ℤ :=
    ∑ j : Fin 15, Trial.curves ⟨6 + k.val, by omega⟩ j.succ

private def tieZR (k : Fin 6) : ℤ :=
    ∑ j : Fin 15, (-1 : ℤ) ^ (j.val + 1) * Trial.curves ⟨7 + k.val, by omega⟩ j.succ

private theorem small_arg_cut_left (k : Fin 6) : small.arg k.castSucc (small.cuts k) = 1 := by
    have hlt : Fin.cons (α := fun _ => ℝ) small.first small.cuts k.castSucc < stop small.cuts small.last k.castSucc := by
        have hs : stop small.cuts small.last k.castSucc = small.cuts k := Fin.snoc_castSucc _ _ _
        rw [hs, small_cuts_eq_e15 k]
        rcases k with ⟨k, hk⟩
        match k, hk with
        | 0, _ => change small.first < _; rw [small_first_eq]; norm_num [cutE15, E15N, Matrix.cons_val]
        | 1, _ => change small.cuts 0 < _; rw [small_cuts_eq_e15]; norm_num [cutE15, E15N, Matrix.cons_val]
        | 2, _ => change small.cuts 1 < _; rw [small_cuts_eq_e15]; norm_num [cutE15, E15N, Matrix.cons_val]
        | 3, _ => change small.cuts 2 < _; rw [small_cuts_eq_e15]; norm_num [cutE15, E15N, Matrix.cons_val]
        | 4, _ => change small.cuts 3 < _; rw [small_cuts_eq_e15]; norm_num [cutE15, E15N, Matrix.cons_val]
        | 5, _ => change small.cuts 4 < _; rw [small_cuts_eq_e15]; norm_num [cutE15, E15N, Matrix.cons_val]
    have hstop : stop small.cuts small.last k.castSucc = small.cuts k := by
        unfold stop; exact Fin.snoc_castSucc _ _ _
    unfold Model.arg
    rw [hstop]
    have hd : small.cuts k - Fin.cons (α := fun _ => ℝ) small.first small.cuts k.castSucc ≠ 0 := by linarith
    field_simp [hd]; ring

private theorem small_arg_cut_right (k : Fin 6) : small.arg k.succ (small.cuts k) = -1 := by
    have hstart : Fin.cons (α := fun _ => ℝ) small.first small.cuts k.succ = small.cuts k := by
        exact Fin.cons_succ _ _ _
    unfold Model.arg; dsimp only
    rw [hstart, sub_self, mul_zero, zero_div, zero_sub]

private theorem small_curve_cut_left (k : Fin 6) :
        small.curve k.castSucc (small.cuts k) =
            small.coeff k.castSucc (0 : Fin 16) + (tieZL k : ℝ) / (E15N : ℝ) := by
    change (∑ j : Fin 16, small.coeff k.castSucc j * Reference.mode (small.arg k.castSucc (small.cuts k)) j) = _
    rw [small_arg_cut_left, Fin.sum_univ_succ]
    simp only [mode_one, mul_one, tieZL, small_coeff_eq_e15]
    push_cast; rw [Finset.sum_div]; rfl


private theorem small_curve_cut_right (k : Fin 6) :
        small.curve k.succ (small.cuts k) =
            small.coeff k.succ (0 : Fin 16) + (tieZR k : ℝ) / (E15N : ℝ) := by
    change (∑ j : Fin 16, small.coeff k.succ j * Reference.mode (small.arg k.succ (small.cuts k)) j) = _
    rw [small_arg_cut_right, Fin.sum_univ_succ]
    simp only [mode_neg_one, tieZR, small_coeff_eq_e15]
    have hidx : (⟨6 + k.succ.val, by omega⟩ : Fin 13) = ⟨7 + k.val, by omega⟩ := Fin.ext (by simp; omega)
    rw [hidx]; push_cast; rw [Finset.sum_div]
    simp only [Fin.val_zero, pow_zero, mul_one]
    congr 1; exact Finset.sum_congr rfl fun j _ => by
        simp only [Fin.val_succ]; ring


-- Exact rational check for ties:
-- 2 * r.H k = 2 * resCut k * rootNum k / 10^23
private def resCutN (k : Fin 6) : ℕ := match k.val with
    | 0 => 33 | 1 => 7 | 2 => 6 | 3 => 3 | 4 => 2 | _ => 850
private def rootE5 (k : Fin 6) : ℕ := match k.val with
    | 0 => 198637 | 1 => 487513 | 2 => 3190350 | 3 => 65798200 | 4 => 5450500000 | _ => 2349500000000
private def gE18Val (i : Fin 7) : ℕ := match i.val with
    | 0 => 1310 | 1 => 2620 | 2 => 3720 | 3 => 4100 | 4 => 5000 | 5 => 2100000 | _ => 554000000000
private def errE18Val (i : Fin 7) : ℕ := match i.val with
    | 0 => 3 | 1 => 3 | 2 => 3 | 3 => 3 | 4 => 3 | 5 => 3 | _ => 1000000
private theorem rG_eq_e18 (i : Fin 7) : r.G i = (gE18Val i : ℝ) / (10^18 : ℝ) := by
    fin_cases i <;> (unfold r gE18Val; dsimp only; norm_num)
private theorem rG_nonneg (i : Fin 7) : 0 ≤ r.G i := by rw [rG_eq_e18]; positivity
private theorem rc_eq_rootE5 (k : Fin 6) : r.c k = ((rootE5 k : ℝ) / 10^5)^2 := by
    fin_cases k <;> (unfold r root rootE5; dsimp only; norm_num)

private theorem rH_eq (k : Fin 6) :
        2 * r.H k = (2 * (resCutN k : ℝ) * (rootE5 k : ℝ)) / (10^23 : ℝ) := by
    change 2 * (ValueFirstWitness.residual (cutIndex k) * root k) = _
    have hc : cutIndex k = ⟨7 + k.val, by omega⟩ := by fin_cases k <;> decide
    rw [hc]
    rcases k with ⟨k, hk⟩
    match k, hk with
    | 0, _ | 1, _ | 2, _ | 3, _ | 4, _ | 5, _ =>
        norm_num [ValueFirstWitness.residual, root, resCutN, rootE5, Matrix.cons_val]

private def check_ties_cert : Bool :=
    (List.finRange 6).all fun k =>
        let zL := tieZL k
        let zR := tieZR k
        let sL := Trial.curves ⟨6 + k.val, by omega⟩ 0 + zL
        let sR := Trial.curves ⟨7 + k.val, by omega⟩ 0 + zR
        let x := cutE15 k
        let dMove := (sL - x)^2 - (sR - x)^2  -- scaled by 1 / (25 * 10^30)
        let rL := evalPowAtE15 (rList k.castSucc) zL
        let rR := evalPowAtE15 (rList k.succ) zR
        let diffZ := dMove * SC100Z + (rL - rR) * (25 * (10^30 : ℤ))
        -- |diffZ| / (25 * 10^30 * SC100) + 3e-18 <= 2 * resCutN k * rootE5 k / 10^23
        let rhsZ := ((2 * (resCutN k : ℤ) * (rootE5 k : ℤ)) * (25 * (10^7 : ℤ)) - 75 * (10^12 : ℤ)) * SC100Z
        decide (|zL| ≤ 15 * 10^13 ∧ |zR| ≤ 15 * 10^13 ∧ |diffZ| ≤ rhsZ)

set_option maxHeartbeats 4000000 in
private theorem check_ties_ok : check_ties_cert = true := by decide +kernel

private theorem ties : ∀ k : Fin 6, |small.fee k (small.cuts k)| ≤ 2 * r.H k := by
    intro k
    have hcert := (List.all_eq_true.mp check_ties_ok) k (List.mem_finRange k)
    simp only [decide_eq_true_eq] at hcert
    obtain ⟨hzL_i, hzR_i, hdiff_i⟩ := hcert
    have hzL : |(tieZL k : ℝ) / (E15N : ℝ)| ≤ 0.15 := by
        rw [abs_div, abs_of_pos (by norm_num [E15N] : (0 : ℝ) < E15N), div_le_iff₀ (by norm_num [E15N])]
        have : |(tieZL k : ℝ)| ≤ (15 * 10^13 : ℝ) := by exact_mod_cast hzL_i
        unfold E15N; push_cast; linarith
    have hzR : |(tieZR k : ℝ) / (E15N : ℝ)| ≤ 0.15 := by
        rw [abs_div, abs_of_pos (by norm_num [E15N] : (0 : ℝ) < E15N), div_le_iff₀ (by norm_num [E15N])]
        have : |(tieZR k : ℝ)| ≤ (15 * 10^13 : ℝ) := by exact_mod_cast hzR_i
        unfold E15N; push_cast; linarith
    have hRL := Rfun_rList_15 k.castSucc hzL
    have hRR := Rfun_rList_15 k.succ hzR
    have heL := evalPowAtE15_spec (rList k.castSucc) (tieZL k) (by unfold E15N; omega)
    have heR := evalPowAtE15_spec (rList k.succ) (tieZR k) (by unfold E15N; omega)
    have hlenL : ((rList k.castSucc).length : ℝ) / (SC100 : ℝ) ≤ 1e-28 := by
        have h1 : (rList k.castSucc).length ≤ 55 := by
            have := (check_Q_l1 k.castSucc).2.2.2.1
            unfold rList mulPowL
            have hdl (xs : List ℤ) : (divSC100L xs).length = xs.length := by
                induction xs with | nil => rfl | cons _ _ ih => simp [divSC100L, ih]
            simpa [hdl] using this
        have h1r : ((rList k.castSucc).length : ℝ) ≤ 55 := by exact_mod_cast h1
        have h2 : (55 : ℝ) / (SC100 : ℝ) ≤ 1e-28 := by unfold SC100; norm_num
        linarith [div_le_div_of_nonneg_right h1r (show (0 : ℝ) ≤ SC100 by norm_num [SC100])]
    have hlenR : ((rList k.succ).length : ℝ) / (SC100 : ℝ) ≤ 1e-28 := by
        have h1 : (rList k.succ).length ≤ 55 := by
            have := (check_Q_l1 k.succ).2.2.2.1
            unfold rList mulPowL
            have hdl (xs : List ℤ) : (divSC100L xs).length = xs.length := by
                induction xs with | nil => rfl | cons _ _ ih => simp [divSC100L, ih]
            simpa [hdl] using this
        have h1r : ((rList k.succ).length : ℝ) ≤ 55 := by exact_mod_cast h1
        have h2 : (55 : ℝ) / (SC100 : ℝ) ≤ 1e-28 := by unfold SC100; norm_num
        linarith [div_le_div_of_nonneg_right h1r (show (0 : ℝ) ≤ SC100 by norm_num [SC100])]
    have hfee_eq : small.fee k (small.cuts k) =
            (((Trial.curves ⟨6 + k.val, by omega⟩ 0 + tieZL k - cutE15 k : ℤ) : ℝ)^2 -
             ((Trial.curves ⟨7 + k.val, by omega⟩ 0 + tieZR k - cutE15 k : ℤ) : ℝ)^2) / (25 * (10^30 : ℝ)) +
            (Rfun (small.coeff k.castSucc (0 : Fin 16) + (tieZL k : ℝ) / (E15N : ℝ)) -
             Rfun (small.coeff k.succ (0 : Fin 16) + (tieZR k : ℝ) / (E15N : ℝ))) := by
        unfold Model.fee Model.bill
        rw [price_eq_move_add_Rfun, price_eq_move_add_Rfun, small_curve_cut_left, small_curve_cut_right]
        unfold Frozen.move
        rw [small_cuts_eq_e15 k]
        have hcL : small.coeff k.castSucc (0 : Fin 16) = (Trial.curves ⟨6 + k.val, by omega⟩ 0 : ℝ) / (E15N : ℝ) := small_coeff_eq_e15 k.castSucc 0
        have hcR : small.coeff k.succ (0 : Fin 16) = (Trial.curves ⟨7 + k.val, by omega⟩ 0 : ℝ) / (E15N : ℝ) := by
            rw [small_coeff_eq_e15]; congr 3; exact Fin.ext (by simp; omega)
        rw [hcL, hcR]; unfold E15N; push_cast; ring
    rw [hfee_eq, rH_eq k]
    set rL := evalPowAtE15 (rList k.castSucc) (tieZL k)
    set rR := evalPowAtE15 (rList k.succ) (tieZR k)
    have hmain : |(((Trial.curves ⟨6 + k.val, by omega⟩ 0 + tieZL k - cutE15 k : ℤ) : ℝ)^2 -
            ((Trial.curves ⟨7 + k.val, by omega⟩ 0 + tieZR k - cutE15 k : ℤ) : ℝ)^2) / (25 * (10^30 : ℝ)) +
            ((rL : ℝ) / (SC100 : ℝ) - (rR : ℝ) / (SC100 : ℝ))| ≤
            (2 * (resCutN k : ℝ) * (rootE5 k : ℝ)) / (10^23 : ℝ) - 3e-18 := by
        have hpos : (0 : ℝ) < 25 * (10^30 : ℝ) * (SC100 : ℝ) := by unfold SC100; positivity
        have hr : |((((Trial.curves ⟨6 + k.val, by omega⟩ 0 + tieZL k - cutE15 k : ℤ) : ℝ)^2 -
                ((Trial.curves ⟨7 + k.val, by omega⟩ 0 + tieZR k - cutE15 k : ℤ) : ℝ)^2) * (SC100 : ℝ) +
                ((rL : ℝ) - (rR : ℝ)) * (25 * (10^30 : ℝ)))| ≤
                ((2 * (resCutN k : ℝ) * (rootE5 k : ℝ)) * (25 * (10^7 : ℝ)) - 75 * (10^12 : ℝ)) * (SC100 : ℝ) := by
            have h1 := (Int.cast_le (R := ℝ)).mpr hdiff_i
            simp only [Int.cast_abs, Int.cast_add, Int.cast_sub, Int.cast_mul, Int.cast_pow,
                Int.cast_ofNat, Int.cast_natCast, SC100Z] at h1
            push_cast; exact h1
        have hdiv := div_le_div_of_nonneg_right hr hpos.le
        rw [← abs_of_pos hpos, ← abs_div] at hdiv
        have hsc_pos : (0 : ℝ) < (SC100 : ℝ) := by norm_num [SC100]
        have hsc_ne : (SC100 : ℝ) ≠ 0 := hsc_pos.ne'
        have hl : ((((Trial.curves ⟨6 + k.val, by omega⟩ 0 + tieZL k - cutE15 k : ℤ) : ℝ)^2 -
                ((Trial.curves ⟨7 + k.val, by omega⟩ 0 + tieZR k - cutE15 k : ℤ) : ℝ)^2) * (SC100 : ℝ) +
                ((rL : ℝ) - (rR : ℝ)) * (25 * (10^30 : ℝ))) / (25 * (10^30 : ℝ) * (SC100 : ℝ)) =
                (((Trial.curves ⟨6 + k.val, by omega⟩ 0 + tieZL k - cutE15 k : ℤ) : ℝ)^2 -
                ((Trial.curves ⟨7 + k.val, by omega⟩ 0 + tieZR k - cutE15 k : ℤ) : ℝ)^2) / (25 * (10^30 : ℝ)) +
                ((rL : ℝ) / (SC100 : ℝ) - (rR : ℝ) / (SC100 : ℝ)) := by
            field_simp [hpos.ne', hsc_ne]
        have hr2 : (((2 * (resCutN k : ℝ) * (rootE5 k : ℝ)) * (25 * (10^7 : ℝ)) - 75 * (10^12 : ℝ)) * (SC100 : ℝ)) /
                (25 * (10^30 : ℝ) * (SC100 : ℝ)) =
                (2 * (resCutN k : ℝ) * (rootE5 k : ℝ)) / (10^23 : ℝ) - 3e-18 := by
            field_simp [hpos.ne', hsc_ne]; ring
        rw [abs_of_pos hpos] at hdiv
        calc _ = _ := congrArg (|·|) hl.symm
          _ ≤ _ := hdiv
          _ = _ := hr2
    have herrL : |Rfun (small.coeff k.castSucc (0 : Fin 16) + (tieZL k : ℝ) / (E15N : ℝ)) - (rL : ℝ) / (SC100 : ℝ)| ≤ 1.1e-18 := by
        have := abs_sub (Rfun (small.coeff k.castSucc (0 : Fin 16) + (tieZL k : ℝ) / (E15N : ℝ)) - evalPowL (rList k.castSucc) ((tieZL k : ℝ) / (E15N : ℝ)))
            ((rL : ℝ) / (SC100 : ℝ) - evalPowL (rList k.castSucc) ((tieZL k : ℝ) / (E15N : ℝ)))
        rw [sub_sub_sub_cancel_right] at this; linarith
    have herrR : |Rfun (small.coeff k.succ (0 : Fin 16) + (tieZR k : ℝ) / (E15N : ℝ)) - (rR : ℝ) / (SC100 : ℝ)| ≤ 1.1e-18 := by
        have := abs_sub (Rfun (small.coeff k.succ (0 : Fin 16) + (tieZR k : ℝ) / (E15N : ℝ)) - evalPowL (rList k.succ) ((tieZR k : ℝ) / (E15N : ℝ)))
            ((rR : ℝ) / (SC100 : ℝ) - evalPowL (rList k.succ) ((tieZR k : ℝ) / (E15N : ℝ)))
        rw [sub_sub_sub_cancel_right] at this; linarith
    have htot : (((Trial.curves ⟨6 + k.val, by omega⟩ 0 + tieZL k - cutE15 k : ℤ) : ℝ)^2 -
            ((Trial.curves ⟨7 + k.val, by omega⟩ 0 + tieZR k - cutE15 k : ℤ) : ℝ)^2) / (25 * (10^30 : ℝ)) +
            (Rfun (small.coeff k.castSucc (0 : Fin 16) + (tieZL k : ℝ) / (E15N : ℝ)) -
             Rfun (small.coeff k.succ (0 : Fin 16) + (tieZR k : ℝ) / (E15N : ℝ))) =
            ((((Trial.curves ⟨6 + k.val, by omega⟩ 0 + tieZL k - cutE15 k : ℤ) : ℝ)^2 -
              ((Trial.curves ⟨7 + k.val, by omega⟩ 0 + tieZR k - cutE15 k : ℤ) : ℝ)^2) / (25 * (10^30 : ℝ)) +
             ((rL : ℝ) / (SC100 : ℝ) - (rR : ℝ) / (SC100 : ℝ))) +
            ((Rfun (small.coeff k.castSucc (0 : Fin 16) + (tieZL k : ℝ) / (E15N : ℝ)) - (rL : ℝ) / (SC100 : ℝ)) -
             (Rfun (small.coeff k.succ (0 : Fin 16) + (tieZR k : ℝ) / (E15N : ℝ)) - (rR : ℝ) / (SC100 : ℝ))) := by ring
    rw [htot]
    linarith [abs_add_le
        ((((Trial.curves ⟨6 + k.val, by omega⟩ 0 + tieZL k - cutE15 k : ℤ) : ℝ)^2 -
          ((Trial.curves ⟨7 + k.val, by omega⟩ 0 + tieZR k - cutE15 k : ℤ) : ℝ)^2) / (25 * (10^30 : ℝ)) +
         ((rL : ℝ) / (SC100 : ℝ) - (rR : ℝ) / (SC100 : ℝ)))
        ((Rfun (small.coeff k.castSucc (0 : Fin 16) + (tieZL k : ℝ) / (E15N : ℝ)) - (rL : ℝ) / (SC100 : ℝ)) -
         (Rfun (small.coeff k.succ (0 : Fin 16) + (tieZR k : ℝ) / (E15N : ℝ)) - (rR : ℝ) / (SC100 : ℝ))),
        abs_sub
        (Rfun (small.coeff k.castSucc (0 : Fin 16) + (tieZL k : ℝ) / (E15N : ℝ)) - (rL : ℝ) / (SC100 : ℝ))
        (Rfun (small.coeff k.succ (0 : Fin 16) + (tieZR k : ℝ) / (E15N : ℝ)) - (rR : ℝ) / (SC100 : ℝ))]


/-! ### Leaf 12: `quadratic` (Convexity + Integer Chebyshev Stationarity + Box Inclusion) -/

private theorem mode_mul (w : ℝ) (hw : |w| ≤ 1) (a b : ℕ) :
        Reference.mode w a * Reference.mode w b =
            (Reference.mode w (a + b) + Reference.mode w (Int.natAbs ((a : ℤ) - (b : ℤ)))) / 2 := by
    obtain ⟨hw1, hw2⟩ := abs_le.mp hw
    set θ := Real.arccos w
    have hcos : Real.cos θ = w := Real.cos_arccos hw1 hw2
    rw [← hcos, refMode_cos, refMode_cos, refMode_cos, refMode_cos]
    have hab : Real.cos (((Int.natAbs ((a : ℤ) - (b : ℤ)) : ℕ) : ℝ) * θ) =
            Real.cos (((a : ℝ) - (b : ℝ)) * θ) := by
        rcases le_total b a with h | h
        · have : ((Int.natAbs ((a : ℤ) - (b : ℤ)) : ℕ) : ℝ) = (a : ℝ) - (b : ℝ) := by
              have h1 : Int.natAbs ((a : ℤ) - (b : ℤ)) = a - b := by omega
              rw [h1, Nat.cast_sub h]
          rw [this]
        · have : ((Int.natAbs ((a : ℤ) - (b : ℤ)) : ℕ) : ℝ) = -((a : ℝ) - (b : ℝ)) := by
              have h1 : Int.natAbs ((a : ℤ) - (b : ℤ)) = b - a := by omega
              rw [h1, Nat.cast_sub h]; ring
          rw [this, neg_mul, Real.cos_neg]
    rw [hab]
    have h1 := Real.cos_add ((a : ℝ) * θ) ((b : ℝ) * θ)
    have h2 := Real.cos_sub ((a : ℝ) * θ) ((b : ℝ) * θ)
    have heq1 : (((a + b : ℕ) : ℝ) * θ) = (a : ℝ) * θ + (b : ℝ) * θ := by push_cast; ring
    have heq2 : ((a : ℝ) - (b : ℝ)) * θ = (a : ℝ) * θ - (b : ℝ) * θ := by ring
    rw [heq1, heq2, h1, h2]; ring

private theorem mode_deriv_bound (m : ℕ) {w : ℝ} (hw : |w| ≤ 1) :
        |deriv (fun x => Reference.mode x m) w| ≤ (m : ℝ) ^ 2 := by
    have hcont : Continuous (deriv (fun x => Reference.mode x m)) :=
        (Cal.mode_smooth m).continuous_deriv (by simp)
    have hopen : ∀ u ∈ Ioo (-1 : ℝ) 1, |deriv (fun x => Reference.mode x m) u| ≤ (m : ℝ) ^ 2 := by
        intro u hu
        set θ := Real.arccos u
        have hcos : Real.cos θ = u := Real.cos_arccos hu.1.le hu.2.le
        have hθ_pos : 0 < θ := Real.arccos_pos.mpr hu.2
        have hθ_lt : θ < Real.pi := lt_of_le_of_ne (Real.arccos_le_pi u) fun heq => by
            have := congrArg Real.cos heq
            rw [hcos, Real.cos_pi] at this; linarith [hu.1]
        have hsin_pos : 0 < Real.sin θ := Real.sin_pos_of_pos_of_lt_pi hθ_pos hθ_lt
        have h1 : HasDerivAt (fun t => Reference.mode (Real.cos t) m)
                (deriv (fun x => Reference.mode x m) (Real.cos θ) * (-Real.sin θ)) θ :=
            (((Cal.mode_smooth m).differentiable (by simp)) (Real.cos θ)).hasDerivAt.comp θ (Real.hasDerivAt_cos θ)
        have h2 : HasDerivAt (fun t => Real.cos ((m : ℝ) * t)) (-Real.sin ((m : ℝ) * θ) * (m : ℝ)) θ := by
            have hc := ((hasDerivAt_id θ).const_mul (m : ℝ))
            simpa using (Real.hasDerivAt_cos ((m : ℝ) * θ)).comp θ hc
        have hfun : (fun t => Reference.mode (Real.cos t) m) = (fun t => Real.cos ((m : ℝ) * t)) :=
            funext fun t => refMode_cos t m
        rw [hfun] at h1
        have heq := h1.unique h2
        have hd : deriv (fun x => Reference.mode x m) u = (m : ℝ) * Real.sin ((m : ℝ) * θ) / Real.sin θ := by
            rw [← hcos]; field_simp [hsin_pos.ne']; linarith
        rw [hd, abs_div, abs_mul, abs_of_nonneg (Nat.cast_nonneg m), abs_of_pos hsin_pos, div_le_iff₀ hsin_pos]
        have hsin_m : ∀ k : ℕ, |Real.sin ((k : ℝ) * θ)| ≤ (k : ℝ) * Real.sin θ := by
            intro k; induction k with
            | zero => simp
            | succ k ih =>
                rw [Nat.cast_succ, add_mul, one_mul, Real.sin_add]
                have h1 := abs_add_le (Real.sin ((k : ℝ) * θ) * Real.cos θ) (Real.cos ((k : ℝ) * θ) * Real.sin θ)
                have h2 : |Real.sin ((k : ℝ) * θ) * Real.cos θ| ≤ |Real.sin ((k : ℝ) * θ)| := by
                    rw [abs_mul]; exact mul_le_of_le_one_right (abs_nonneg _) (Real.abs_cos_le_one θ)
                have h3 : |Real.cos ((k : ℝ) * θ) * Real.sin θ| ≤ Real.sin θ := by
                    rw [abs_mul, abs_of_pos hsin_pos]
                    exact mul_le_of_le_one_left hsin_pos.le (Real.abs_cos_le_one _)
                linarith
        have := mul_le_mul_of_nonneg_left (hsin_m m) (Nat.cast_nonneg m)
        linarith [show (m : ℝ) * ((m : ℝ) * Real.sin θ) = (m : ℝ) ^ 2 * Real.sin θ by ring]
    have hcl : Icc (-1 : ℝ) 1 ⊆ closure (Ioo (-1 : ℝ) 1) := by
        rw [closure_Ioo (by norm_num : (-1 : ℝ) ≠ 1)]
    have hclosed : IsClosed {u : ℝ | |deriv (fun x => Reference.mode x m) u| ≤ (m : ℝ) ^ 2} :=
        isClosed_le hcont.abs continuous_const
    exact hclosed.closure_subset_iff.mpr hopen (hcl (abs_le.mp hw))

-- Convexity: 2/25 + Rfun2 (c_i + z) >= 2 on |z| <= rad_i (0.15 for i < 6, 0.35 for i = 6)
def radNum (i : Fin 7) : ℕ := match i.val with
    | 0 => 15 | 1 => 15 | 2 => 15 | 3 => 15 | 4 => 15 | 5 => 15 | _ => 35

private def absPowAtRad (cs : List ℤ) (rNum : ℕ) : ℕ :=
    match cs with
    | [] => 0
    | a :: as => a.natAbs + (rNum * absPowAtRad as rNum + 99) / 100

private theorem abs_evalPowL_tail_le (cs : List ℤ) (rNum : ℕ) {z : ℝ} (hz : |z| ≤ (rNum : ℝ) / 100) :
        |evalPowL cs z| ≤ (absPowAtRad cs rNum : ℝ) / (SC100 : ℝ) := by
    have hsc_pos : (0 : ℝ) < (SC100 : ℝ) := by norm_num [SC100]
    unfold evalPowL
    rw [abs_div, abs_of_pos hsc_pos]
    refine div_le_div_of_nonneg_right ?_ hsc_pos.le
    induction cs with
    | nil => simp [evalRawL, absPowAtRad]
    | cons a as ih =>
        simp only [evalRawL, absPowAtRad, Nat.cast_add]
        have h1 : |(a : ℝ)| = (a.natAbs : ℝ) := abs_int_cast a
        have h2 : |z * evalRawL as z| ≤ ((rNum : ℝ) / 100) * (absPowAtRad as rNum : ℝ) := by
            rw [abs_mul]; exact mul_le_mul hz ih (abs_nonneg _) (by positivity)
        have hceil : ((rNum : ℝ) / 100) * (absPowAtRad as rNum : ℝ) ≤
                (((rNum * absPowAtRad as rNum + 99) / 100 : ℕ) : ℝ) := by
            have hdiv : rNum * absPowAtRad as rNum ≤ 100 * ((rNum * absPowAtRad as rNum + 99) / 100) := by omega
            have hr : (rNum : ℝ) * (absPowAtRad as rNum : ℝ) ≤
                    100 * (((rNum * absPowAtRad as rNum + 99) / 100 : ℕ) : ℝ) := by exact_mod_cast hdiv
            linarith
        linarith [abs_add_le (a : ℝ) (z * evalRawL as z)]

private def check_conv_cert : Bool :=
    (List.finRange 7).all fun i =>
        match ddRList i with
        | [] => false
        | c0 :: rest =>
            let tail := (radNum i * absPowAtRad rest (radNum i) + 99) / 100
            -- Need 2/25 + c0/SC100 - tail/SC100 - 1e-10 >= 2
            -- <=> 25 * (c0 - tail) >= 48 * SC100 + 100 * SC100 / 10^10 (use safe + SC100 / 10^8)
            decide ((48 * SC100Z + SC100Z / 10^8) ≤ 25 * (c0 - (tail : ℤ)))

set_option maxHeartbeats 4000000 in
private theorem check_conv_ok : check_conv_cert = true := by decide +kernel

private theorem convexity_band (i : Fin 7) {z : ℝ} (hz : |z| ≤ (radNum i : ℝ) / 100) :
        2 ≤ (2 / 25 : ℝ) + Rfun2 (small.coeff i (0 : Fin 16) + z) := by
    have hrad35 : |z| ≤ 0.35 := by
        have : (radNum i : ℝ) / 100 ≤ 0.35 := by fin_cases i <;> norm_num [radNum]
        linarith
    have hcert := (List.all_eq_true.mp check_conv_ok) i (List.mem_finRange i)
    cases hdd : ddRList i with
    | nil => rw [hdd] at hcert; simp at hcert
    | cons c0 rest =>
        rw [hdd] at hcert; simp only [decide_eq_true_eq] at hcert
        have hR2 := Rfun2_ddRList_35 i hrad35
        rw [hdd] at hR2
        have htail := abs_evalPowL_tail_le rest (radNum i) hz
        have hsc_pos : (0 : ℝ) < (SC100 : ℝ) := by norm_num [SC100]
        have heval : evalPowL (c0 :: rest) z = (c0 : ℝ) / (SC100 : ℝ) + z * evalPowL rest z := by
            simp only [evalPowL, evalRawL]; ring
        have hzt : |z * evalPowL rest z| ≤ (((radNum i * absPowAtRad rest (radNum i) + 99) / 100 : ℕ) : ℝ) / (SC100 : ℝ) := by
            rw [abs_mul]
            have h1 := mul_le_mul hz htail (abs_nonneg _) (by positivity)
            have hdiv : radNum i * absPowAtRad rest (radNum i) ≤
                    100 * ((radNum i * absPowAtRad rest (radNum i) + 99) / 100) := by omega
            have hr : (radNum i : ℝ) * (absPowAtRad rest (radNum i) : ℝ) ≤
                    100 * (((radNum i * absPowAtRad rest (radNum i) + 99) / 100 : ℕ) : ℝ) := by exact_mod_cast hdiv
            calc |z| * |evalPowL rest z|
                ≤ ((radNum i : ℝ) / 100) * ((absPowAtRad rest (radNum i) : ℝ) / (SC100 : ℝ)) := h1
              _ = ((radNum i : ℝ) * (absPowAtRad rest (radNum i) : ℝ)) / (100 * (SC100 : ℝ)) := by ring
              _ ≤ (100 * (((radNum i * absPowAtRad rest (radNum i) + 99) / 100 : ℕ) : ℝ)) / (100 * (SC100 : ℝ)) :=
                    div_le_div_of_nonneg_right hr (by positivity)
              _ = (((radNum i * absPowAtRad rest (radNum i) + 99) / 100 : ℕ) : ℝ) / (SC100 : ℝ) := by ring
        have hcr : 48 * (SC100 : ℝ) + ((SC100Z / 10^8 : ℤ) : ℝ) ≤
                25 * ((c0 : ℝ) - (((radNum i * absPowAtRad rest (radNum i) + 99) / 100 : ℕ) : ℝ)) := by
            have := (Int.cast_le (R := ℝ)).mpr hcert
            simpa [SC100Z] using this
        have h108 : (25e-10 : ℝ) * (SC100 : ℝ) ≤ ((SC100Z / 10^8 : ℤ) : ℝ) := by
            unfold SC100Z SC100; norm_num
        have hdiv_cr : (48 / 25 : ℝ) + 1e-10 ≤
                ((c0 : ℝ) - (((radNum i * absPowAtRad rest (radNum i) + 99) / 100 : ℕ) : ℝ)) / (SC100 : ℝ) := by
            rw [le_div_iff₀ hsc_pos]; linarith
        rw [heval] at hR2
        have h1 := (abs_le.mp hR2).1
        have h2 := (abs_le.mp hzt).1
        rw [sub_div] at hdiv_cr
        linarith only [h1, h2, hdiv_cr]


/-! ### Integer Chebyshev Algebra (`D_C = 20`, `SC100`) for Stationarity & Derivative Bound -/

private def evalChebZ (cs : List ℤ) (w : ℝ) : ℝ :=
    (∑ m ∈ Finset.range cs.length, (cs.getD m 0 : ℝ) * Reference.mode w m) / (SC100 : ℝ)

private def chebAddZ (a b : List ℤ) : List ℤ := addL a b

private def chebSubZ (a b : List ℤ) : List ℤ := addL a (scaleL (-1) b)

private def chebScaleDivZ (s d : ℤ) (a : List ℤ) : List ℤ :=
    a.map fun x => (s * x) / d

private def chebMulRaw (a b : List ℤ) : List ℤ :=
    let len := a.length + b.length
    (List.range len).map fun k =>
        (a.zipIdx 0).foldl (fun acc (ai, i) =>
            let t1 := if i ≤ k then ai * b.getD (k - i) 0 else 0
            let t2 := ai * b.getD (i + k) 0
            let t3 := if 0 < k && k ≤ i then ai * b.getD (i - k) 0 else 0
            acc + t1 + t2 + t3) 0

private def chebMulTruncZ (a b : List ℤ) (maxDeg : ℕ) : List ℤ × ℕ :=
    let raw := chebMulRaw a b
    let kept := (raw.take (maxDeg + 1)).map fun x => x / (2 * SC100Z)
    let tail := (raw.drop (maxDeg + 1)).foldl (fun acc x => acc + (x.natAbs + 2 * SC100 - 1) / (2 * SC100)) 0
    (kept, tail + kept.length)

private theorem evalChebZ_add (a b : List ℤ) (w : ℝ) :
        evalChebZ (chebAddZ a b) w = evalChebZ a w + evalChebZ b w := by
    unfold evalChebZ chebAddZ
    rw [← add_div]; congr 1
    set N := max a.length b.length
    have hlen : (addL a b).length = max a.length b.length := by
        induction a generalizing b with
        | nil => cases b <;> simp [addL]
        | cons x xs ih => cases b with | nil => simp [addL] | cons y ys => simp [addL, ih ys]
    have hget : ∀ (xs ys : List ℤ) (k : ℕ), (addL xs ys).getD k 0 = xs.getD k 0 + ys.getD k 0 := by
        intro xs; induction xs with
        | nil => intro ys k; cases ys <;> simp [addL]
        | cons x xs ih =>
            intro ys k
            cases ys with
            | nil => simp [addL]
            | cons y ys =>
                cases k with
                | zero => simp [addL]
                | succ k => simp only [addL, List.getD_cons_succ]; exact ih ys k
    have hext (xs : List ℤ) (h : xs.length ≤ N) :
            (∑ m ∈ Finset.range xs.length, (xs.getD m 0 : ℝ) * Reference.mode w m) =
            ∑ m ∈ Finset.range N, (xs.getD m 0 : ℝ) * Reference.mode w m := by
        rw [show N = xs.length + (N - xs.length) by omega, Finset.sum_range_add]
        have hz : (∑ x ∈ Finset.range (N - xs.length), (xs.getD (xs.length + x) 0 : ℝ) * Reference.mode w (xs.length + x)) = 0 :=
            Finset.sum_eq_zero fun x _ => by rw [list_getD_out _ _ (by omega)]; simp
        rw [hz, add_zero]
    rw [hlen, hext a (le_max_left _ _), hext b (le_max_right _ _), ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun m _ => by rw [hget a b m]; push_cast; ring

private theorem evalChebZ_sub (a b : List ℤ) (w : ℝ) :
        evalChebZ (chebSubZ a b) w = evalChebZ a w - evalChebZ b w := by
    unfold chebSubZ
    change evalChebZ (chebAddZ a (scaleL (-1) b)) w = _
    rw [evalChebZ_add]
    have hneg : evalChebZ (scaleL (-1) b) w = -evalChebZ b w := by
        unfold evalChebZ
        have hlen : (scaleL (-1) b).length = b.length := by
            induction b with | nil => rfl | cons _ _ ih => simp [scaleL, ih]
        have hget : ∀ (xs : List ℤ) (k : ℕ), (scaleL (-1) xs).getD k 0 = -(xs.getD k 0) := by
            intro xs; induction xs with
            | nil => intro k; simp [scaleL]
            | cons x xs ih =>
                intro k; cases k with
                | zero => simp [scaleL]
                | succ k => simp only [scaleL, List.getD_cons_succ]; exact ih k
        rw [hlen, ← neg_div, ← Finset.sum_neg_distrib]
        congr 1; refine Finset.sum_congr rfl fun m _ => by rw [hget b m]; push_cast; ring
    rw [hneg]; ring

private theorem foldl_add_eq_sum {α : Type*} (l : List α) (f : α → ℤ) (init : ℤ) :
        l.foldl (fun acc x => acc + f x) init = init + (l.map f).sum := by
    induction l generalizing init with
    | nil => simp
    | cons x xs ih => simp [ih (init + f x), add_assoc]

private theorem zipIdx_sum_eq {α : Type*} (l : List α) (f : α → ℕ → ℤ) (start : ℕ) :
        ((l.zipIdx start).map fun (a, i) => f a i).sum =
            ∑ i ∈ Finset.range l.length, if h : i < l.length then f l[i] (start + i) else 0 := by
    induction l generalizing start with
    | nil => simp
    | cons x xs ih =>
        simp only [List.zipIdx_cons, List.map_cons, List.sum_cons, List.length_cons,
            Finset.sum_range_succ', Nat.zero_lt_succ, ↓reduceDIte, List.getElem_cons_zero,
            Nat.add_zero, ih (start + 1)]
        rw [add_comm]
        congr 1; refine Finset.sum_congr rfl fun i hi => ?_
        have h1 : i < xs.length := Finset.mem_range.mp hi
        have h2 : i + 1 < xs.length + 1 := by omega
        rw [dif_pos h1, dif_pos h2, List.getElem_cons_succ, show start + 1 + i = start + (i + 1) by omega]

private theorem evalChebRaw_mul (a b : List ℤ) {w : ℝ} (hw : |w| ≤ 1) :
        (∑ k ∈ Finset.range (chebMulRaw a b).length,
            ((chebMulRaw a b).getD k 0 : ℝ) * Reference.mode w k) / (2 * (SC100 : ℝ) * (SC100 : ℝ)) =
        evalChebZ a w * evalChebZ b w := by
    have hlen : (chebMulRaw a b).length = a.length + b.length := by simp [chebMulRaw]
    rw [hlen]
    have hget : ∀ k ∈ Finset.range (a.length + b.length),
            ((chebMulRaw a b).getD k 0 : ℝ) =
            ∑ i ∈ Finset.range a.length, ∑ j ∈ Finset.range b.length,
                ((a.getD i 0 : ℝ) * (b.getD j 0 : ℝ)) *
                ((if i + j = k then (1 : ℝ) else 0) + (if Int.natAbs ((i : ℤ) - (j : ℤ)) = k then (1 : ℝ) else 0)) := by
        intro k hk
        have hk' : k < a.length + b.length := Finset.mem_range.mp hk
        have h1 : k < (chebMulRaw a b).length := by simpa [hlen] using hk'
        rw [list_getD_eq _ _ h1]
        simp only [chebMulRaw, List.getElem_map, List.getElem_range]
        have hfold := foldl_add_eq_sum (a.zipIdx 0) (fun p =>
            (if p.2 ≤ k then p.1 * b.getD (k - p.2) 0 else 0) +
            p.1 * b.getD (p.2 + k) 0 +
            (if 0 < k && k ≤ p.2 then p.1 * b.getD (p.2 - k) 0 else 0)) 0
        have hfold' : (a.zipIdx 0).foldl (fun acc (ai, i) =>
                let t1 := if i ≤ k then ai * b.getD (k - i) 0 else 0
                let t2 := ai * b.getD (i + k) 0
                let t3 := if 0 < k && k ≤ i then ai * b.getD (i - k) 0 else 0
                acc + t1 + t2 + t3) 0 =
                ((a.zipIdx 0).map fun p =>
                    (if p.2 ≤ k then p.1 * b.getD (k - p.2) 0 else 0) +
                    p.1 * b.getD (p.2 + k) 0 +
                    (if 0 < k && k ≤ p.2 then p.1 * b.getD (p.2 - k) 0 else 0)).sum := by
            simpa only [zero_add, add_assoc] using hfold
        rw [hfold', zipIdx_sum_eq a (fun ai i =>
            (if i ≤ k then ai * b.getD (k - i) 0 else 0) +
            ai * b.getD (i + k) 0 +
            (if 0 < k && k ≤ i then ai * b.getD (i - k) 0 else 0)) 0]
        push_cast
        refine Finset.sum_congr rfl fun i hi => ?_
        have hi' : i < a.length := Finset.mem_range.mp hi
        rw [dif_pos hi', Nat.zero_add, list_getD_eq a 0 hi']
        have hsum_split : (∑ j ∈ Finset.range b.length,
                ((a[i] : ℝ) * (b.getD j 0 : ℝ)) *
                ((if i + j = k then (1 : ℝ) else 0) + (if Int.natAbs ((i : ℤ) - (j : ℤ)) = k then (1 : ℝ) else 0))) =
                (∑ j ∈ Finset.range b.length, if i + j = k then (a[i] : ℝ) * (b.getD j 0 : ℝ) else 0) +
                (∑ j ∈ Finset.range b.length, if Int.natAbs ((i : ℤ) - (j : ℤ)) = k then (a[i] : ℝ) * (b.getD j 0 : ℝ) else 0) := by
            rw [← Finset.sum_add_distrib]
            refine Finset.sum_congr rfl fun j _ => by split_ifs <;> ring
        rw [hsum_split]
        have hS1 : (∑ j ∈ Finset.range b.length, if i + j = k then (a[i] : ℝ) * (b.getD j 0 : ℝ) else 0) =
                if i ≤ k then (a[i] : ℝ) * (b.getD (k - i) 0 : ℝ) else 0 := by
            by_cases hik : i ≤ k
            · rw [if_pos hik]
              have hc : ∀ j ∈ Finset.range b.length,
                      (if i + j = k then (a[i] : ℝ) * (b.getD j 0 : ℝ) else 0) =
                      (if k - i = j then (a[i] : ℝ) * (b.getD j 0 : ℝ) else 0) :=
                  fun j _ => by congr 1; exact propext (by omega)
              rw [Finset.sum_congr rfl hc, Finset.sum_ite_eq]
              by_cases hmem : k - i < b.length
              · rw [if_pos (Finset.mem_range.mpr hmem)]
              · rw [if_neg (by simp [Finset.mem_range, hmem]), list_getD_out b 0 (by omega)]; simp
            · rw [if_neg hik]
              exact Finset.sum_eq_zero fun j _ => if_neg (by omega)
        have hS2 : (∑ j ∈ Finset.range b.length, if Int.natAbs ((i : ℤ) - (j : ℤ)) = k then (a[i] : ℝ) * (b.getD j 0 : ℝ) else 0) =
                (a[i] : ℝ) * (b.getD (i + k) 0 : ℝ) +
                (if 0 < k ∧ k ≤ i then (a[i] : ℝ) * (b.getD (i - k) 0 : ℝ) else 0) := by
            by_cases hk0 : k = 0
            · subst hk0
              simp only [lt_self_iff_false, false_and, ↓reduceIte, add_zero]
              have hc : ∀ j ∈ Finset.range b.length,
                      (if Int.natAbs ((i : ℤ) - (j : ℤ)) = 0 then (a[i] : ℝ) * (b.getD j 0 : ℝ) else 0) =
                      (if i = j then (a[i] : ℝ) * (b.getD j 0 : ℝ) else 0) :=
                  fun j _ => by congr 1; exact propext (by omega)
              rw [Finset.sum_congr rfl hc, Finset.sum_ite_eq]
              by_cases hmem : i < b.length
              · rw [if_pos (Finset.mem_range.mpr hmem)]
              · rw [if_neg (by simp [Finset.mem_range, hmem]), list_getD_out b 0 (by omega)]; simp
            · have hkpos : 0 < k := by omega
              have hc : ∀ j ∈ Finset.range b.length,
                      (if Int.natAbs ((i : ℤ) - (j : ℤ)) = k then (a[i] : ℝ) * (b.getD j 0 : ℝ) else 0) =
                      (if i + k = j then (a[i] : ℝ) * (b.getD j 0 : ℝ) else 0) +
                      (if k ≤ i ∧ i - k = j then (a[i] : ℝ) * (b.getD j 0 : ℝ) else 0) := by
                  intro j _
                  by_cases h1 : i + k = j
                  · rw [if_pos (by omega), if_pos h1, if_neg (by omega), add_zero]
                  · by_cases h2 : k ≤ i ∧ i - k = j
                    · rw [if_pos (by omega), if_neg h1, if_pos h2, zero_add]
                    · rw [if_neg (by omega), if_neg h1, if_neg h2, add_zero]
              rw [Finset.sum_congr rfl hc, Finset.sum_add_distrib, Finset.sum_ite_eq]
              have hA : (if i + k ∈ Finset.range b.length then (a[i] : ℝ) * (b.getD (i + k) 0 : ℝ) else 0) =
                      (a[i] : ℝ) * (b.getD (i + k) 0 : ℝ) := by
                  by_cases hmem : i + k < b.length
                  · rw [if_pos (Finset.mem_range.mpr hmem)]
                  · rw [if_neg (by simp [Finset.mem_range, hmem]), list_getD_out b 0 (by omega)]; simp
              have hB : (∑ j ∈ Finset.range b.length, if k ≤ i ∧ i - k = j then (a[i] : ℝ) * (b.getD j 0 : ℝ) else 0) =
                      if 0 < k ∧ k ≤ i then (a[i] : ℝ) * (b.getD (i - k) 0 : ℝ) else 0 := by
                  by_cases hki : k ≤ i
                  · simp only [hkpos, hki, and_self, true_and, ↓reduceIte, Finset.sum_ite_eq]
                    by_cases hmem : i - k < b.length
                    · rw [if_pos (Finset.mem_range.mpr hmem)]
                    · rw [if_neg (by simp [Finset.mem_range, hmem]), list_getD_out b 0 (by omega)]; simp
                  · simp [hki]
              rw [hA, hB]
        rw [hS1, hS2]
        simp only [Bool.and_eq_true, decide_eq_true_eq]
        split_ifs <;> push_cast <;> ring
    have hsum : (∑ k ∈ Finset.range (a.length + b.length),
            ((chebMulRaw a b).getD k 0 : ℝ) * Reference.mode w k) =
            2 * (∑ i ∈ Finset.range a.length, (a.getD i 0 : ℝ) * Reference.mode w i) *
                (∑ j ∈ Finset.range b.length, (b.getD j 0 : ℝ) * Reference.mode w j) := by
        calc (∑ k ∈ Finset.range (a.length + b.length), ((chebMulRaw a b).getD k 0 : ℝ) * Reference.mode w k)
            = ∑ k ∈ Finset.range (a.length + b.length),
                ∑ i ∈ Finset.range a.length, ∑ j ∈ Finset.range b.length,
                ((a.getD i 0 : ℝ) * (b.getD j 0 : ℝ)) *
                ((if i + j = k then Reference.mode w k else 0) +
                 (if Int.natAbs ((i : ℤ) - (j : ℤ)) = k then Reference.mode w k else 0)) := by
                refine Finset.sum_congr rfl fun k hk => ?_
                rw [hget k hk, Finset.sum_mul]
                refine Finset.sum_congr rfl fun i _ => ?_
                rw [Finset.sum_mul]
                refine Finset.sum_congr rfl fun j _ => ?_
                split_ifs <;> ring
          _ = ∑ i ∈ Finset.range a.length, ∑ j ∈ Finset.range b.length,
                ∑ k ∈ Finset.range (a.length + b.length),
                ((a.getD i 0 : ℝ) * (b.getD j 0 : ℝ)) *
                ((if i + j = k then Reference.mode w k else 0) +
                 (if Int.natAbs ((i : ℤ) - (j : ℤ)) = k then Reference.mode w k else 0)) := by
                rw [Finset.sum_comm]; refine Finset.sum_congr rfl fun i _ => Finset.sum_comm
          _ = ∑ i ∈ Finset.range a.length, ∑ j ∈ Finset.range b.length,
                ((a.getD i 0 : ℝ) * (b.getD j 0 : ℝ)) *
                (Reference.mode w (i + j) + Reference.mode w (Int.natAbs ((i : ℤ) - (j : ℤ)))) := by
                refine Finset.sum_congr rfl fun i hi => Finset.sum_congr rfl fun j hj => ?_
                have hi' : i < a.length := Finset.mem_range.mp hi
                have hj' : j < b.length := Finset.mem_range.mp hj
                rw [← Finset.mul_sum, Finset.sum_add_distrib]
                congr 1
                rw [Finset.sum_ite_eq, if_pos (Finset.mem_range.mpr (by omega)),
                    Finset.sum_ite_eq, if_pos (Finset.mem_range.mpr (by omega))]
          _ = 2 * (∑ i ∈ Finset.range a.length, (a.getD i 0 : ℝ) * Reference.mode w i) *
                (∑ j ∈ Finset.range b.length, (b.getD j 0 : ℝ) * Reference.mode w j) := by
                rw [mul_assoc, Finset.sum_mul_sum, Finset.mul_sum]
                refine Finset.sum_congr rfl fun i _ => ?_
                rw [Finset.mul_sum]
                refine Finset.sum_congr rfl fun j _ => ?_
                have hm := mode_mul w hw i j
                have h2m : 2 * (Reference.mode w i * Reference.mode w j) =
                        Reference.mode w (i + j) + Reference.mode w (Int.natAbs ((i : ℤ) - (j : ℤ))) := by linarith
                calc (a.getD i 0 : ℝ) * (b.getD j 0 : ℝ) *
                        (Reference.mode w (i + j) + Reference.mode w (Int.natAbs ((i : ℤ) - (j : ℤ))))
                    = (a.getD i 0 : ℝ) * (b.getD j 0 : ℝ) * (2 * (Reference.mode w i * Reference.mode w j)) := by rw [← h2m]
                  _ = 2 * ((a.getD i 0 : ℝ) * Reference.mode w i * ((b.getD j 0 : ℝ) * Reference.mode w j)) := by ring
    rw [hsum]; unfold evalChebZ; ring

private theorem chebMulTruncZ_spec (a b : List ℤ) (maxDeg : ℕ) {w : ℝ} (hw : |w| ≤ 1) :
        |evalChebZ (chebMulTruncZ a b maxDeg).1 w - evalChebZ a w * evalChebZ b w| ≤
            ((chebMulTruncZ a b maxDeg).2 : ℝ) / (SC100 : ℝ) := by
    rw [← evalChebRaw_mul a b hw]
    set raw := chebMulRaw a b
    set K := min (maxDeg + 1) raw.length
    have hsc_pos : (0 : ℝ) < (SC100 : ℝ) := by norm_num [SC100]
    have h2sc_pos : (0 : ℝ) < 2 * (SC100 : ℝ) := by positivity
    have hlen_kept : (chebMulTruncZ a b maxDeg).1.length = K := by
        simp [chebMulTruncZ, K, raw]
    have hsplit : (∑ k ∈ Finset.range raw.length, (raw.getD k 0 : ℝ) * Reference.mode w k) =
            (∑ k ∈ Finset.range K, (raw.getD k 0 : ℝ) * Reference.mode w k) +
            (∑ k ∈ Finset.range (raw.length - K), (raw.getD (K + k) 0 : ℝ) * Reference.mode w (K + k)) := by
        rw [← Finset.sum_range_add, show K + (raw.length - K) = raw.length by omega]
    unfold evalChebZ
    rw [hlen_kept, hsplit, add_div]
    have hkept_err : |(∑ m ∈ Finset.range K, (((chebMulTruncZ a b maxDeg).1.getD m 0 : ℝ) * Reference.mode w m)) / (SC100 : ℝ) -
            (∑ k ∈ Finset.range K, (raw.getD k 0 : ℝ) * Reference.mode w k) / (2 * (SC100 : ℝ) * (SC100 : ℝ))| ≤
            (K : ℝ) / (SC100 : ℝ) := by
        rw [Finset.sum_div, Finset.sum_div, ← Finset.sum_sub_distrib]
        refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
        have hterm : ∀ k ∈ Finset.range K,
                |((chebMulTruncZ a b maxDeg).1.getD k 0 : ℝ) * Reference.mode w k / (SC100 : ℝ) -
                    (raw.getD k 0 : ℝ) * Reference.mode w k / (2 * (SC100 : ℝ) * (SC100 : ℝ))| ≤
                1 / (SC100 : ℝ) := by
            intro k hk
            have hkK : k < K := Finset.mem_range.mp hk
            have hk1 : k < (chebMulTruncZ a b maxDeg).1.length := by omega
            have hk2 : k < raw.length := by omega
            have hget : (chebMulTruncZ a b maxDeg).1.getD k 0 = raw.getD k 0 / (2 * SC100Z) := by
                rw [list_getD_eq _ _ hk1, list_getD_eq _ _ hk2]
                simp [chebMulTruncZ, raw]
            rw [hget]
            set x := raw.getD k 0
            have hmod := Int.mul_ediv_add_emod x (2 * SC100Z)
            have hrem0 : 0 ≤ x % (2 * SC100Z) := Int.emod_nonneg x (by unfold SC100Z SC100; decide)
            have hrem1 : x % (2 * SC100Z) < 2 * SC100Z := Int.emod_lt_of_pos x (by unfold SC100Z SC100; decide)
            have hmod_r : (2 * (SC100 : ℝ)) * ((x / (2 * SC100Z) : ℤ) : ℝ) + ((x % (2 * SC100Z) : ℤ) : ℝ) = (x : ℝ) := by
                have : ((2 * SC100Z * (x / (2 * SC100Z)) + x % (2 * SC100Z) : ℤ) : ℝ) = (x : ℝ) := by exact_mod_cast hmod
                simpa [SC100Z] using this
            have hr0 : (0 : ℝ) ≤ ((x % (2 * SC100Z) : ℤ) : ℝ) := by exact_mod_cast hrem0
            have hr1 : ((x % (2 * SC100Z) : ℤ) : ℝ) ≤ 2 * (SC100 : ℝ) := by
                have : x % (2 * SC100Z) ≤ 2 * SC100Z := hrem1.le
                simpa [SC100Z] using (Int.cast_le (R := ℝ)).mpr this
            have heq : ((x / (2 * SC100Z) : ℤ) : ℝ) * Reference.mode w k / (SC100 : ℝ) -
                    (x : ℝ) * Reference.mode w k / (2 * (SC100 : ℝ) * (SC100 : ℝ)) =
                    -((((x % (2 * SC100Z) : ℤ) : ℝ) / (2 * (SC100 : ℝ))) * Reference.mode w k / (SC100 : ℝ)) := by
                have h2sc_ne : (2 * (SC100 : ℝ)) ≠ 0 := h2sc_pos.ne'
                field_simp [hsc_pos.ne', h2sc_ne]
                have hmul := congrArg (· * Reference.mode w k) hmod_r
                linarith
            rw [heq, abs_neg, abs_div, abs_of_pos hsc_pos, abs_mul,
                abs_of_nonneg (div_nonneg hr0 h2sc_pos.le)]
            refine div_le_div_of_nonneg_right ?_ hsc_pos.le
            calc _ ≤ 1 * 1 := mul_le_mul ((div_le_one h2sc_pos).mpr hr1) (abs_mode_le hw k) (abs_nonneg _) (by norm_num)
              _ = 1 := one_mul 1
        refine (Finset.sum_le_sum hterm).trans ?_
        rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul, ← mul_div_assoc, mul_one]
    have htail_err : |(∑ k ∈ Finset.range (raw.length - K), (raw.getD (K + k) 0 : ℝ) * Reference.mode w (K + k)) /
            (2 * (SC100 : ℝ) * (SC100 : ℝ))| ≤
            (((raw.drop (maxDeg + 1)).foldl (fun acc x => acc + (x.natAbs + 2 * SC100 - 1) / (2 * SC100)) 0 : ℕ) : ℝ) / (SC100 : ℝ) := by
        have hdrop_sum : ∀ (l : List ℤ) (init : ℕ),
                l.foldl (fun acc x => acc + (x.natAbs + 2 * SC100 - 1) / (2 * SC100)) init =
                init + ∑ j ∈ Finset.range l.length, ((l.getD j 0).natAbs + 2 * SC100 - 1) / (2 * SC100) := by
            intro l; induction l with
            | nil => intro init; simp
            | cons x xs ih =>
                intro init
                simp only [List.foldl_cons, List.length_cons, Finset.sum_range_succ',
                    List.getD_cons_zero, List.getD_cons_succ, ih]
                omega
        rw [hdrop_sum, Nat.zero_add, List.length_drop, show raw.length - (maxDeg + 1) = raw.length - K by omega]
        have hd_pos : (0 : ℝ) < 2 * (SC100 : ℝ) * (SC100 : ℝ) := by positivity
        rw [abs_div, abs_of_pos hd_pos]
        refine (div_le_div_of_nonneg_right (Finset.abs_sum_le_sum_abs _ _) hd_pos.le).trans ?_
        rw [Finset.sum_div, Nat.cast_sum, Finset.sum_div]
        refine Finset.sum_le_sum fun k hk => ?_
        have hk' : k < raw.length - K := Finset.mem_range.mp hk
        have hget_drop : (raw.drop (maxDeg + 1)).getD k 0 = raw.getD (K + k) 0 := by
            have h1 : k < (raw.drop (maxDeg + 1)).length := by simp; omega
            have h2 : K + k < raw.length := by omega
            have hKeq : maxDeg + 1 = K := by omega
            rw [list_getD_eq _ _ h1, list_getD_eq _ _ h2, List.getElem_drop]
            congr 1; omega
        rw [hget_drop, abs_mul]
        set x := raw.getD (K + k) 0
        have hx1 : |(x : ℝ) * Reference.mode w (K + k)| ≤ (x.natAbs : ℝ) := by
            rw [abs_mul, abs_int_cast x]
            exact mul_le_of_le_one_right (Nat.cast_nonneg _) (abs_mode_le hw _)
        have hceil : x.natAbs ≤ (2 * SC100) * ((x.natAbs + 2 * SC100 - 1) / (2 * SC100)) :=
            ceil_div_nat x.natAbs (2 * SC100) (by unfold SC100; positivity)
        have hcr : (x.natAbs : ℝ) ≤ (2 * (SC100 : ℝ)) * (((x.natAbs + 2 * SC100 - 1) / (2 * SC100) : ℕ) : ℝ) := by
            exact_mod_cast hceil
        calc |(x : ℝ)| * |Reference.mode w (K + k)| / (2 * (SC100 : ℝ) * (SC100 : ℝ))
            = |(x : ℝ) * Reference.mode w (K + k)| / (2 * (SC100 : ℝ) * (SC100 : ℝ)) := by rw [abs_mul]
          _ ≤ (x.natAbs : ℝ) / (2 * (SC100 : ℝ) * (SC100 : ℝ)) := div_le_div_of_nonneg_right hx1 (by positivity)
          _ ≤ ((2 * (SC100 : ℝ)) * (((x.natAbs + 2 * SC100 - 1) / (2 * SC100) : ℕ) : ℝ)) /
                (2 * (SC100 : ℝ) * (SC100 : ℝ)) := div_le_div_of_nonneg_right hcr (by positivity)
          _ = (((x.natAbs + 2 * SC100 - 1) / (2 * SC100) : ℕ) : ℝ) / (SC100 : ℝ) := by
                field_simp [hsc_pos.ne']
    have h2eq : ((chebMulTruncZ a b maxDeg).2 : ℝ) / (SC100 : ℝ) =
            (((raw.drop (maxDeg + 1)).foldl (fun acc x => acc + (x.natAbs + 2 * SC100 - 1) / (2 * SC100)) 0 : ℕ) : ℝ) / (SC100 : ℝ) +
            (K : ℝ) / (SC100 : ℝ) := by
        simp only [chebMulTruncZ, raw, List.length_map, List.length_take, K, Nat.cast_add, add_div]
    rw [h2eq]
    have hsub : (∑ m ∈ Finset.range K, (((chebMulTruncZ a b maxDeg).1.getD m 0 : ℝ) * Reference.mode w m)) / (SC100 : ℝ) -
            ((∑ k ∈ Finset.range K, (raw.getD k 0 : ℝ) * Reference.mode w k) / (2 * (SC100 : ℝ) * (SC100 : ℝ)) +
             (∑ k ∈ Finset.range (raw.length - K), (raw.getD (K + k) 0 : ℝ) * Reference.mode w (K + k)) / (2 * (SC100 : ℝ) * (SC100 : ℝ))) =
            ((∑ m ∈ Finset.range K, (((chebMulTruncZ a b maxDeg).1.getD m 0 : ℝ) * Reference.mode w m)) / (SC100 : ℝ) -
             (∑ k ∈ Finset.range K, (raw.getD k 0 : ℝ) * Reference.mode w k) / (2 * (SC100 : ℝ) * (SC100 : ℝ))) -
            (∑ k ∈ Finset.range (raw.length - K), (raw.getD (K + k) 0 : ℝ) * Reference.mode w (K + k)) / (2 * (SC100 : ℝ) * (SC100 : ℝ)) := by ring
    rw [hsub]
    linarith [abs_sub
        ((∑ m ∈ Finset.range K, (((chebMulTruncZ a b maxDeg).1.getD m 0 : ℝ) * Reference.mode w m)) / (SC100 : ℝ) -
         (∑ k ∈ Finset.range K, (raw.getD k 0 : ℝ) * Reference.mode w k) / (2 * (SC100 : ℝ) * (SC100 : ℝ)))
        ((∑ k ∈ Finset.range (raw.length - K), (raw.getD (K + k) 0 : ℝ) * Reference.mode w (K + k)) / (2 * (SC100 : ℝ) * (SC100 : ℝ)))]


def bandLE15 (i : Fin 7) : ℤ := match i.val with
    | 0 => -3294624723518283 | 1 => 3294624523518283 | 2 => 9963610205449927 | 3 => 16872317020805644 | 4 => 24168841139096252 | 5 => 31972057192235628 | _ => 40312000000000000
def bandRE15 (i : Fin 7) : ℤ := match i.val with
    | 0 => 3294624723518283 | 1 => 9963610405449927 | 2 => 16872317220805644 | 3 => 24168841339096252 | 4 => 31972137192235628 | 5 => 40432000000000000 | _ => 47550000000000000
def lRefE15 (i : Fin 7) : ℤ := match i.val with
    | 0 => -3294624623518282 | 1 => 3294624623518282 | 2 => 9963610305449920 | 3 => 16872317120805412 | 4 => 24168841239031836 | 5 => 31972096890738512 | _ => 40371663097874120
def rRefE15 (i : Fin 7) : ℤ := match i.val with
    | 0 => 3294624623518282 | 1 => 9963610305449920 | 2 => 16872317120805412 | 3 => 24168841239031836 | 4 => 31972096890738512 | 5 => 40371663097874120 | _ => 49000000000000000

private def bandMidR (i : Fin 7) : ℝ := ((bandLE15 i + bandRE15 i : ℤ) : ℝ) / (2 * (E15N : ℝ))
private def bandHalfR (i : Fin 7) : ℝ := ((bandRE15 i - bandLE15 i : ℤ) : ℝ) / (2 * (E15N : ℝ))
private def alphaInt (i : Fin 7) : ℤ :=
    (((bandLE15 i + bandRE15 i) - (lRefE15 i + rRefE15 i)) * SC100Z) / (rRefE15 i - lRefE15 i)
private def betaInt (i : Fin 7) : ℤ :=
    ((bandRE15 i - bandLE15 i) * SC100Z) / (rRefE15 i - lRefE15 i)

-- Build T_j(alpha + beta * w) in SC100 Chebyshev basis with certified error!
private def buildChebT (aInt bInt : ℤ) : ℕ → List (List ℤ × ℕ)
    | 0 => [([SC100Z], 0)]
    | 1 => [([SC100Z], 0), ([aInt, bInt], 2)]
    | n + 2 =>
        let prev := buildChebT aInt bInt (n + 1)
        let (tCurr, eCurr) := prev.getLast!
        let (tPrev, ePrev) := prev.getD n ([], 0)
        let (prod, eMul) := chebMulTruncZ [2 * aInt, 2 * bInt] tCurr (n + 2)
        -- |2*alpha + 2*beta*w| <= 2*(|aInt| + |bInt| + 2)/SC100 <= 3
        -- |T_curr| <= 2
        let eNew := ePrev + 3 * eCurr + eMul + 10
        prev ++ [(chebSubZ prod tPrev, eNew)]

-- Wait: for |alpha + beta*w| slightly > 1 (by ~0.017 on band 5/6!), let's track max |T_j| <= 3 cleanly!
-- Actually we can compute exact L1 bound of tCurr!
private def chebBuildLoop (i : Fin 7) (aI bI : ℤ) :
        ℕ → ℕ → List ℤ → List ℤ → ℕ → ℕ → List ℤ → ℕ → List ℤ × ℕ
    | 0, _, _, _, _, _, acc, eAcc => (acc, eAcc)
    | fuel + 1, j, tPrev, tCurr, ePrev, eCurr, acc, eAcc =>
        if h : j < 16 then
            let cj := Trial.curves ⟨6 + i.val, by omega⟩ ⟨j, h⟩
            let scaled := tCurr.map fun x => (cj * x) / (E15N : ℤ)
            let tL1 := absSumL tCurr
            let eStep := (cj.natAbs * eCurr + E15N - 1) / E15N + scaled.length
            let acc' := chebAddZ acc scaled
            let eAcc' := eAcc + eStep
            if fuel == 0 then (acc', eAcc')
            else
                let (prod, eMul) := chebMulTruncZ [2 * aI, 2 * bI] tCurr 16
                let tNext := chebSubZ prod tPrev
                let eNext := ePrev + 3 * eCurr + eMul + 4 * ((tL1 + SC100 - 1) / SC100)
                chebBuildLoop i aI bI fuel (j + 1) tCurr tNext eCurr eNext acc' eAcc'
        else (acc, eAcc)

private def chebBuildBand (i : Fin 7) : List ℤ × ℕ :=
    chebBuildLoop i (alphaInt i) (betaInt i) 15 1 [SC100Z] [alphaInt i, betaInt i] 0 2 [] 0

private theorem chebBuildBand_def (i : Fin 7) :
        chebBuildBand i =
        chebBuildLoop i (alphaInt i) (betaInt i) 15 1 [SC100Z] [alphaInt i, betaInt i] 0 2 [] 0 := rfl

private def chebForceLoop (uC : List ℤ) (uL1 : ℕ) (dR : List ℤ) (D_C : ℕ) :
        ℕ → ℕ → List ℤ → ℕ → List ℤ → ℕ → List ℤ × ℕ
    | 0, _, _, _, acc, eAcc => (acc, eAcc)
    | fuel + 1, k, pw, ePw, acc, eAcc =>
        let dk := dR.getD k 0
        let term := pw.map fun x => (dk * x) / SC100Z
        let eTerm := (dk.natAbs * ePw + SC100 - 1) / SC100 + term.length
        let acc' := chebAddZ acc term
        let eAcc' := eAcc + eTerm
        if fuel == 0 then (acc', eAcc')
        else
            let (pw', eMul) := chebMulTruncZ pw uC D_C
            let ePw' := (ePw * uL1 + SC100 - 1) / SC100 + eMul
            chebForceLoop uC uL1 dR D_C fuel (k + 1) pw' ePw' acc' eAcc'

private def chebForceBandGen (i : Fin 7) (uC : List ℤ) (eU : ℕ) : List ℤ × ℕ :=
    let uL1 := absSumL uC
    let dR := dRList i
    let K_DR := if i.val < 6 then 24 else 18
    let D_C := 20
    let c0 := Trial.curves ⟨6 + i.val, by omega⟩ 0
    let mid2 := bandLE15 i + bandRE15 i
    let half2 := bandRE15 i - bandLE15 i
    let f0 := ((2 * c0 - mid2) * SC100Z) / (25 * (E15N : ℤ))
    let f1 := (-half2 * SC100Z) / (25 * (E15N : ℤ))
    let baseF := chebAddZ [f0, f1] (uC.map fun x => (2 * x) / 25)
    let eBase := 2 + uC.length + (2 * eU + 24) / 25
    let lp := chebForceLoop uC uL1 dR D_C (K_DR + 1) 0 [SC100Z] 0 baseF eBase
    let rBound := (uL1 + eU) * 100 / SC100 + 1
    let tailErr := (dR.drop (K_DR + 1)).zipIdx (K_DR + 1) |>.foldl (fun acc (dk, k) =>
        acc + (dk.natAbs * (rBound ^ k) + 100 ^ k - 1) / (100 ^ k)) 0
    let lipErr := 50 * eU
    (lp.1, lp.2 + tailErr + lipErr)

private def chebForceBand (i : Fin 7) : List ℤ × ℕ :=
    chebForceBandGen i (chebBuildBand i).1 (chebBuildBand i).2

private theorem chebForceBandGen_eq (i : Fin 7) (uC : List ℤ) (eU : ℕ) :
        let uL1 := absSumL uC
        let dR := dRList i
        let K_DR := if i.val < 6 then 24 else 18
        let c0 := Trial.curves ⟨6 + i.val, by omega⟩ 0
        let mid2 := bandLE15 i + bandRE15 i
        let half2 := bandRE15 i - bandLE15 i
        let f0 := ((2 * c0 - mid2) * SC100Z) / (25 * (E15N : ℤ))
        let f1 := (-half2 * SC100Z) / (25 * (E15N : ℤ))
        let baseF := chebAddZ [f0, f1] (uC.map fun x => (2 * x) / 25)
        let eBase := 2 + uC.length + (2 * eU + 24) / 25
        let lp := chebForceLoop uC uL1 dR 20 (K_DR + 1) 0 [SC100Z] 0 baseF eBase
        let rBound := (uL1 + eU) * 100 / SC100 + 1
        let tailErr := (dR.drop (K_DR + 1)).zipIdx (K_DR + 1) |>.foldl (fun acc (dk, k) =>
            acc + (dk.natAbs * (rBound ^ k) + 100 ^ k - 1) / (100 ^ k)) 0
        chebForceBandGen i uC eU = (lp.1, lp.2 + tailErr + 50 * eU) := rfl


private def check_stat_band_gen (i : Fin 7) (cb fb : List ℤ × ℕ) : Bool :=
    let gE18 : Fin 7 → ℕ := ![1310, 2620, 3720, 4100, 5000, 2100000, 554000000000]
    let rErrE18 : Fin 7 → ℕ := ![3, 3, 3, 3, 3, 3, 1000000]
    let radLim := if i.val < 6 then 14 * SC100 / 100 else 30 * SC100 / 100
    decide (absSumL cb.1 + cb.2 ≤ radLim ∧
        2 * ((alphaInt i).natAbs + (betaInt i).natAbs + 2) ≤ 3 * SC100 ∧
        (absSumL fb.1 + fb.2) * 10^18 + rErrE18 i * SC100 ≤ 2 * gE18 i * SC100)

private theorem check_stat_band_gen_sound (i : Fin 7) (cb fb : List ℤ × ℕ)
        (h : check_stat_band_gen i cb fb = true) :
        absSumL cb.1 + cb.2 ≤ (if i.val < 6 then 14 * SC100 / 100 else 30 * SC100 / 100) ∧
        2 * ((alphaInt i).natAbs + (betaInt i).natAbs + 2) ≤ 3 * SC100 ∧
        (absSumL fb.1 + fb.2) * 10^18 + ((![3, 3, 3, 3, 3, 3, 1000000] : Fin 7 → ℕ) i) * SC100 ≤
            2 * ((![1310, 2620, 3720, 4100, 5000, 2100000, 554000000000] : Fin 7 → ℕ) i) * SC100 :=
    of_decide_eq_true h

private def check_stat_band (i : Fin 7) : Bool :=
    check_stat_band_gen i (chebBuildBand i) (chebForceBand i)

section
set_option Elab.async false
set_option maxHeartbeats 20000000
private theorem check_stat_0 : check_stat_band 0 = true := by decide +kernel
private theorem check_stat_1 : check_stat_band 1 = true := by decide +kernel
private theorem check_stat_2 : check_stat_band 2 = true := by decide +kernel
private theorem check_stat_3 : check_stat_band 3 = true := by decide +kernel
private theorem check_stat_4 : check_stat_band 4 = true := by decide +kernel
private theorem check_stat_5 : check_stat_band 5 = true := by decide +kernel
private theorem check_stat_6 : check_stat_band 6 = true := by decide +kernel
end

private theorem check_stat_ok (i : Fin 7) : check_stat_band i = true := by
    fin_cases i
    · exact check_stat_0
    · exact check_stat_1
    · exact check_stat_2
    · exact check_stat_3
    · exact check_stat_4
    · exact check_stat_5
    · exact check_stat_6


-- Exact real Chebyshev expansion of small.curve i (mid + half * w) - c0
private theorem small_arg_reparam (i : Fin 7) (w : ℝ) :
        small.arg i (bandMidR i + bandHalfR i * w) =
            (((bandLE15 i + bandRE15 i) - (lRefE15 i + rRefE15 i) : ℤ) : ℝ) / ((rRefE15 i - lRefE15 i : ℤ) : ℝ) +
            ((bandRE15 i - bandLE15 i : ℤ) : ℝ) / ((rRefE15 i - lRefE15 i : ℤ) : ℝ) * w := by
    have hl : Fin.cons (α := fun _ => ℝ) small.first small.cuts i = (lRefE15 i : ℝ) / (E15N : ℝ) := by
        rcases i with ⟨i, hi⟩
        match i, hi with
        | 0, _ => change small.first = _; rw [small_first_eq]; norm_num [lRefE15, E15N, Matrix.cons_val]
        | 1, _ => change small.cuts 0 = _; rw [small_cuts_eq_e15]; norm_num [cutE15, lRefE15, E15N, Matrix.cons_val]
        | 2, _ => change small.cuts 1 = _; rw [small_cuts_eq_e15]; norm_num [cutE15, lRefE15, E15N, Matrix.cons_val]
        | 3, _ => change small.cuts 2 = _; rw [small_cuts_eq_e15]; norm_num [cutE15, lRefE15, E15N, Matrix.cons_val]
        | 4, _ => change small.cuts 3 = _; rw [small_cuts_eq_e15]; norm_num [cutE15, lRefE15, E15N, Matrix.cons_val]
        | 5, _ => change small.cuts 4 = _; rw [small_cuts_eq_e15]; norm_num [cutE15, lRefE15, E15N, Matrix.cons_val]
        | 6, _ => change small.cuts 5 = _; rw [small_cuts_eq_e15]; norm_num [cutE15, lRefE15, E15N, Matrix.cons_val]
    have hr : stop small.cuts small.last i = (rRefE15 i : ℝ) / (E15N : ℝ) := by
        rcases i with ⟨i, hi⟩
        match i, hi with
        | 0, _ => change small.cuts 0 = _; rw [small_cuts_eq_e15]; norm_num [cutE15, rRefE15, E15N, Matrix.cons_val]
        | 1, _ => change small.cuts 1 = _; rw [small_cuts_eq_e15]; norm_num [cutE15, rRefE15, E15N, Matrix.cons_val]
        | 2, _ => change small.cuts 2 = _; rw [small_cuts_eq_e15]; norm_num [cutE15, rRefE15, E15N, Matrix.cons_val]
        | 3, _ => change small.cuts 3 = _; rw [small_cuts_eq_e15]; norm_num [cutE15, rRefE15, E15N, Matrix.cons_val]
        | 4, _ => change small.cuts 4 = _; rw [small_cuts_eq_e15]; norm_num [cutE15, rRefE15, E15N, Matrix.cons_val]
        | 5, _ => change small.cuts 5 = _; rw [small_cuts_eq_e15]; norm_num [cutE15, rRefE15, E15N, Matrix.cons_val]
        | 6, _ => change small.last = _; rw [small_last_eq]; norm_num [rRefE15, E15N, Matrix.cons_val]
    have hden : ((rRefE15 i - lRefE15 i : ℤ) : ℝ) ≠ 0 := by
        fin_cases i <;> norm_num [rRefE15, lRefE15, Matrix.cons_val]
    have hE : (E15N : ℝ) ≠ 0 := by norm_num [E15N]
    unfold Model.arg bandMidR bandHalfR; dsimp only
    rw [hl, hr]
    push_cast at hden ⊢
    field_simp [hden, hE]; ring

private theorem chebBuildBand_spec (i : Fin 7) {w : ℝ} (hw : |w| ≤ 1) :
        |small.curve i (bandMidR i + bandHalfR i * w) - small.coeff i (0 : Fin 16) -
            evalChebZ (chebBuildBand i).1 w| ≤ ((chebBuildBand i).2 : ℝ) / (SC100 : ℝ) := by
    have hab : 2 * ((alphaInt i).natAbs + (betaInt i).natAbs + 2) ≤ 3 * SC100 :=
        (check_stat_band_gen_sound i (chebBuildBand i) (chebForceBand i) (check_stat_ok i)).2.1
    have hsc_pos : (0 : ℝ) < (SC100 : ℝ) := by norm_num [SC100]
    have hE_pos : (0 : ℝ) < (E15N : ℝ) := by norm_num [E15N]
    set aR : ℝ := (((bandLE15 i + bandRE15 i) - (lRefE15 i + rRefE15 i) : ℤ) : ℝ) / ((rRefE15 i - lRefE15 i : ℤ) : ℝ)
    set bR : ℝ := ((bandRE15 i - bandLE15 i : ℤ) : ℝ) / ((rRefE15 i - lRefE15 i : ℤ) : ℝ)
    set u := aR + bR * w
    have harg : small.arg i (bandMidR i + bandHalfR i * w) = u := small_arg_reparam i w
    have ha_err : |(alphaInt i : ℝ) / (SC100 : ℝ) - aR| ≤ 1 / (SC100 : ℝ) := by
        have hdp : 0 < rRefE15 i - lRefE15 i := by fin_cases i <;> decide
        have h1 := int_ediv_err (((bandLE15 i + bandRE15 i) - (lRefE15 i + rRefE15 i)) * SC100Z) (rRefE15 i - lRefE15 i) hdp
        have hdp_ne : ((rRefE15 i - lRefE15 i : ℤ) : ℝ) ≠ 0 := by
            have : (0 : ℝ) < ((rRefE15 i - lRefE15 i : ℤ) : ℝ) := by exact_mod_cast hdp
            exact this.ne'
        have heq : (alphaInt i : ℝ) / (SC100 : ℝ) - aR =
                (((alphaInt i : ℝ) - (((((bandLE15 i + bandRE15 i) - (lRefE15 i + rRefE15 i)) * SC100Z : ℤ) : ℝ) /
                  ((rRefE15 i - lRefE15 i : ℤ) : ℝ))) / (SC100 : ℝ)) := by
            unfold aR SC100Z; push_cast; field_simp [hsc_pos.ne', hdp_ne]
        rw [heq, abs_div, abs_of_pos hsc_pos]
        exact div_le_div_of_nonneg_right (by simpa [alphaInt] using h1) hsc_pos.le
    have hb_err : |(betaInt i : ℝ) / (SC100 : ℝ) - bR| ≤ 1 / (SC100 : ℝ) := by
        have hdp : 0 < rRefE15 i - lRefE15 i := by fin_cases i <;> decide
        have h1 := int_ediv_err ((bandRE15 i - bandLE15 i) * SC100Z) (rRefE15 i - lRefE15 i) hdp
        have hdp_ne : ((rRefE15 i - lRefE15 i : ℤ) : ℝ) ≠ 0 := by
            have : (0 : ℝ) < ((rRefE15 i - lRefE15 i : ℤ) : ℝ) := by exact_mod_cast hdp
            exact this.ne'
        have heq : (betaInt i : ℝ) / (SC100 : ℝ) - bR =
                (((betaInt i : ℝ) - ((((bandRE15 i - bandLE15 i) * SC100Z : ℤ) : ℝ) /
                  ((rRefE15 i - lRefE15 i : ℤ) : ℝ))) / (SC100 : ℝ)) := by
            unfold bR SC100Z; push_cast; field_simp [hsc_pos.ne', hdp_ne]
        rw [heq, abs_div, abs_of_pos hsc_pos]
        exact div_le_div_of_nonneg_right (by simpa [betaInt] using h1) hsc_pos.le
    have h2u_le : |2 * u| ≤ 3 := by
        have hab_r : 2 * (((alphaInt i).natAbs : ℝ) + ((betaInt i).natAbs : ℝ) + 2) ≤ 3 * (SC100 : ℝ) := by
            exact_mod_cast hab
        have ha_abs : |aR| ≤ (((alphaInt i).natAbs : ℝ) + 1) / (SC100 : ℝ) := by
            have h1 : |(alphaInt i : ℝ) / (SC100 : ℝ)| = ((alphaInt i).natAbs : ℝ) / (SC100 : ℝ) := by
                rw [abs_div, abs_of_pos hsc_pos, abs_int_cast (alphaInt i)]
            have h2 := abs_sub_abs_le_abs_sub aR ((alphaInt i : ℝ) / (SC100 : ℝ)); rw [abs_sub_comm] at h2; rw [add_div]; linarith only [h1, h2, ha_err]
        have hb_abs : |bR| ≤ (((betaInt i).natAbs : ℝ) + 1) / (SC100 : ℝ) := by
            have h1 : |(betaInt i : ℝ) / (SC100 : ℝ)| = ((betaInt i).natAbs : ℝ) / (SC100 : ℝ) := by
                rw [abs_div, abs_of_pos hsc_pos, abs_int_cast (betaInt i)]
            have h2 := abs_sub_abs_le_abs_sub bR ((betaInt i : ℝ) / (SC100 : ℝ)); rw [abs_sub_comm] at h2; rw [add_div]; linarith only [h1, h2, hb_err]
        have hu_le : |u| ≤ |aR| + |bR| := by
            have hbw : |bR * w| ≤ |bR| := by rw [abs_mul]; exact mul_le_of_le_one_right (abs_nonneg _) hw
            linarith [abs_add_le aR (bR * w)]
        rw [abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 2)]
        have : 2 * (|aR| + |bR|) ≤ 3 := by
            rw [← mul_le_mul_iff_left₀ hsc_pos]
            have : (SC100 : ℝ) * (2 * ((((alphaInt i).natAbs : ℝ) + 1) / (SC100 : ℝ) + (((betaInt i).natAbs : ℝ) + 1) / (SC100 : ℝ))) =
                2 * (((alphaInt i).natAbs : ℝ) + ((betaInt i).natAbs : ℝ) + 2) := by field_simp [hsc_pos.ne']; ring
            nlinarith only [hab_r, ha_abs, hb_abs, hsc_pos, this]
        linarith only [hu_le, this]
    have hcurve : small.curve i (bandMidR i + bandHalfR i * w) - small.coeff i (0 : Fin 16) =
            ∑ j ∈ Finset.Ico 1 16, if h : j < 16 then small.coeff i (⟨j, h⟩ : Fin 16) * Reference.mode u j else 0 := by
        change (∑ j : Fin 16, small.coeff i j * Reference.mode (small.arg i (bandMidR i + bandHalfR i * w)) j) - small.coeff i (0 : Fin 16) = _
        rw [harg, Fin.sum_univ_succ]
        simp only [Reference.mode, mul_one, add_sub_cancel_left]
        have h1 : (∑ x : Fin 15, small.coeff i x.succ * Reference.mode u x.succ) =
                ∑ j ∈ Finset.range 15, if h : j < 15 then small.coeff i (⟨j + 1, by omega⟩ : Fin 16) * Reference.mode u (j + 1) else 0 := by
            rw [← Fin.sum_univ_eq_sum_range]
            exact Finset.sum_congr rfl fun x _ => by rw [dif_pos x.isLt]; rfl
        rw [h1]
        have hico : Finset.Ico 1 16 = (Finset.range 15).map ⟨(· + 1), fun _ _ h => by dsimp only at h; omega⟩ := by
            ext x; simp only [Finset.mem_Ico, Finset.mem_map, Finset.mem_range, Function.Embedding.coeFn_mk]
            constructor
            · intro ⟨h1, h2⟩; exact ⟨x - 1, by omega, by omega⟩
            · rintro ⟨a, ha, rfl⟩; omega
        rw [hico, Finset.sum_map]
        refine Finset.sum_congr rfl fun j hj => ?_
        have hj15 : j < 15 := Finset.mem_range.mp hj
        simp only [Function.Embedding.coeFn_mk, dif_pos hj15, dif_pos (show j + 1 < 16 by omega)]
    have hloop : ∀ (fuel j : ℕ), fuel + j = 16 → 1 ≤ j →
            ∀ (tPrev tCurr : List ℤ) (ePrev eCurr : ℕ) (acc : List ℤ) (eAcc : ℕ),
            |evalChebZ tPrev w - Reference.mode u (j - 1)| ≤ (ePrev : ℝ) / (SC100 : ℝ) →
            |evalChebZ tCurr w - Reference.mode u j| ≤ (eCurr : ℝ) / (SC100 : ℝ) →
            |evalChebZ acc w - ∑ m ∈ Finset.Ico 1 j, if h : m < 16 then small.coeff i ⟨m, h⟩ * Reference.mode u m else 0| ≤ (eAcc : ℝ) / (SC100 : ℝ) →
            |evalChebZ (chebBuildLoop i (alphaInt i) (betaInt i) fuel j tPrev tCurr ePrev eCurr acc eAcc).1 w -
                ∑ m ∈ Finset.Ico 1 16, if h : m < 16 then small.coeff i ⟨m, h⟩ * Reference.mode u m else 0| ≤
                ((chebBuildLoop i (alphaInt i) (betaInt i) fuel j tPrev tCurr ePrev eCurr acc eAcc).2 : ℝ) / (SC100 : ℝ) := by
        intro fuel
        induction fuel with
        | zero =>
            intro j hfj _ tPrev tCurr ePrev eCurr acc eAcc _ _ hacc
            have hj_eq : j = 16 := by omega
            subst hj_eq; simpa [chebBuildLoop] using hacc
        | succ d ih =>
            intro j hfj hj1 tPrev tCurr ePrev eCurr acc eAcc hP hC hacc
            have hjlt : j < 16 := by omega
            unfold chebBuildLoop
            rw [dif_pos hjlt]
            dsimp only
            set cj := Trial.curves ⟨6 + i.val, by omega⟩ ⟨j, hjlt⟩
            set scaled := tCurr.map fun x => (cj * x) / (E15N : ℤ)
            set eStep := (cj.natAbs * eCurr + E15N - 1) / E15N + scaled.length
            have hsc_err : |evalChebZ scaled w - small.coeff i ⟨j, hjlt⟩ * Reference.mode u j| ≤ (eStep : ℝ) / (SC100 : ℝ) := by
                have hscaled_diff : |evalChebZ scaled w - (cj : ℝ) / (E15N : ℝ) * evalChebZ tCurr w| ≤
                        (scaled.length : ℝ) / (SC100 : ℝ) := by
                    unfold evalChebZ
                    have hlen_s : scaled.length = tCurr.length := by simp [scaled]
                    rw [hlen_s, mul_div_assoc', ← sub_div, Finset.mul_sum, ← Finset.sum_sub_distrib]
                    rw [abs_div, abs_of_pos hsc_pos]
                    refine div_le_div_of_nonneg_right ((Finset.abs_sum_le_sum_abs _ _).trans ?_) hsc_pos.le
                    have hterm : ∀ k ∈ Finset.range tCurr.length,
                            |(scaled.getD k 0 : ℝ) * Reference.mode w k -
                                (cj : ℝ) / (E15N : ℝ) * ((tCurr.getD k 0 : ℝ) * Reference.mode w k)| ≤ 1 := by
                        intro k hk
                        have hk' : k < tCurr.length := Finset.mem_range.mp hk
                        have hgs : scaled.getD k 0 = (cj * tCurr.getD k 0) / (E15N : ℤ) := by
                            rw [list_getD_eq _ _ (by omega), list_getD_eq _ _ hk']
                            simp [scaled]
                        rw [hgs]
                        set x := cj * tCurr.getD k 0
                        have hmod := Int.mul_ediv_add_emod x (E15N : ℤ)
                        have hr0 : 0 ≤ x % (E15N : ℤ) := Int.emod_nonneg x (by unfold E15N; decide)
                        have hr1 : x % (E15N : ℤ) < (E15N : ℤ) := Int.emod_lt_of_pos x (by unfold E15N; decide)
                        have hmod_r : (E15N : ℝ) * ((x / (E15N : ℤ) : ℤ) : ℝ) + ((x % (E15N : ℤ) : ℤ) : ℝ) = (x : ℝ) := by
                            have : (((E15N : ℤ) * (x / (E15N : ℤ)) + x % (E15N : ℤ) : ℤ) : ℝ) = (x : ℝ) := by exact_mod_cast hmod
                            simpa using this
                        have heq : ((x / (E15N : ℤ) : ℤ) : ℝ) * Reference.mode w k -
                                (cj : ℝ) / (E15N : ℝ) * ((tCurr.getD k 0 : ℝ) * Reference.mode w k) =
                                -(((x % (E15N : ℤ) : ℤ) : ℝ) / (E15N : ℝ)) * Reference.mode w k := by
                            have hx : (x : ℝ) = (cj : ℝ) * (tCurr.getD k 0 : ℝ) := by simp [x]
                            have hlin : (E15N : ℝ) * ((x / (E15N : ℤ) : ℤ) : ℝ) - (cj : ℝ) * (tCurr.getD k 0 : ℝ) =
                                    -((x % (E15N : ℤ) : ℤ) : ℝ) := by linarith only [hmod_r, hx]
                            field_simp [hE_pos.ne']; linear_combination (Reference.mode w k) * hlin
                        rw [heq, abs_mul, abs_neg, abs_of_nonneg (div_nonneg (by exact_mod_cast hr0) hE_pos.le)]
                        have hq1 : ((x % (E15N : ℤ) : ℤ) : ℝ) / (E15N : ℝ) ≤ 1 :=
                            (div_le_one hE_pos).mpr (by exact_mod_cast hr1.le)
                        calc _ ≤ 1 * 1 := mul_le_mul hq1 (abs_mode_le hw k) (abs_nonneg _) (by norm_num)
                          _ = 1 := one_mul 1
                    refine (Finset.sum_le_sum hterm).trans ?_
                    rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul, mul_one]
                have hc_eq : small.coeff i ⟨j, hjlt⟩ = (cj : ℝ) / (E15N : ℝ) := small_coeff_eq_e15 i ⟨j, hjlt⟩
                rw [hc_eq]
                have h2 : |(cj : ℝ) / (E15N : ℝ) * (evalChebZ tCurr w - Reference.mode u j)| ≤
                        (((cj.natAbs * eCurr + E15N - 1) / E15N : ℕ) : ℝ) / (SC100 : ℝ) := by
                    rw [abs_mul, abs_div, abs_of_pos hE_pos,
                        abs_int_cast cj]
                    have h1 := mul_le_mul_of_nonneg_left hC (div_nonneg (Nat.cast_nonneg cj.natAbs) hE_pos.le)
                    have hceil : cj.natAbs * eCurr ≤ E15N * ((cj.natAbs * eCurr + E15N - 1) / E15N) :=
                        ceil_div_nat (cj.natAbs * eCurr) E15N (by unfold E15N; positivity)
                    have hcr : (cj.natAbs : ℝ) * (eCurr : ℝ) ≤ (E15N : ℝ) * (((cj.natAbs * eCurr + E15N - 1) / E15N : ℕ) : ℝ) := by
                        exact_mod_cast hceil
                    calc _ ≤ (cj.natAbs : ℝ) / (E15N : ℝ) * ((eCurr : ℝ) / (SC100 : ℝ)) := h1
                      _ = ((cj.natAbs : ℝ) * (eCurr : ℝ)) / ((E15N : ℝ) * (SC100 : ℝ)) := by ring
                      _ ≤ ((E15N : ℝ) * (((cj.natAbs * eCurr + E15N - 1) / E15N : ℕ) : ℝ)) / ((E15N : ℝ) * (SC100 : ℝ)) :=
                            div_le_div_of_nonneg_right hcr (by positivity)
                      _ = (((cj.natAbs * eCurr + E15N - 1) / E15N : ℕ) : ℝ) / (SC100 : ℝ) := by
                            field_simp [hE_pos.ne']
                have htri := abs_add_le (evalChebZ scaled w - (cj : ℝ) / (E15N : ℝ) * evalChebZ tCurr w)
                    ((cj : ℝ) / (E15N : ℝ) * (evalChebZ tCurr w - Reference.mode u j))
                have heq : (evalChebZ scaled w - (cj : ℝ) / (E15N : ℝ) * evalChebZ tCurr w) +
                        (cj : ℝ) / (E15N : ℝ) * (evalChebZ tCurr w - Reference.mode u j) =
                        evalChebZ scaled w - (cj : ℝ) / (E15N : ℝ) * Reference.mode u j := by ring
                rw [heq] at htri
                simp only [eStep, Nat.cast_add, add_div]; linarith
            have hacc' : |evalChebZ (chebAddZ acc scaled) w -
                    ∑ m ∈ Finset.Ico 1 (j + 1), if h : m < 16 then small.coeff i ⟨m, h⟩ * Reference.mode u m else 0| ≤
                    ((eAcc + eStep : ℕ) : ℝ) / (SC100 : ℝ) := by
                rw [evalChebZ_add, Finset.sum_Ico_succ_top hj1, dif_pos hjlt]
                have heq : (evalChebZ acc w + evalChebZ scaled w) -
                        ((∑ m ∈ Finset.Ico 1 j, if h : m < 16 then small.coeff i ⟨m, h⟩ * Reference.mode u m else 0) +
                         small.coeff i ⟨j, hjlt⟩ * Reference.mode u j) =
                        (evalChebZ acc w - ∑ m ∈ Finset.Ico 1 j, if h : m < 16 then small.coeff i ⟨m, h⟩ * Reference.mode u m else 0) +
                        (evalChebZ scaled w - small.coeff i ⟨j, hjlt⟩ * Reference.mode u j) := by ring
                rw [heq, Nat.cast_add, add_div]
                have htri := abs_add_le
                    (evalChebZ acc w - ∑ m ∈ Finset.Ico 1 j, if h : m < 16 then small.coeff i ⟨m, h⟩ * Reference.mode u m else 0)
                    (evalChebZ scaled w - small.coeff i ⟨j, hjlt⟩ * Reference.mode u j)
                linarith only [htri, hacc, hsc_err]
            by_cases hd0 : d = 0
            · subst hd0
              have hj15 : j = 15 := by omega
              subst hj15
              simp only [beq_self_eq_true, ↓reduceIte]; exact hacc'
            · have hbeq : (d == 0) = false := beq_false_of_ne hd0
              rw [if_neg (by simp [hbeq])]
              refine ih (j + 1) (by omega) (by omega) tCurr _ eCurr _ _ _ hC ?_ hacc'
              -- Show |evalChebZ tNext w - Reference.mode u (j + 1)| <= eNext / SC100
              set pM := chebMulTruncZ [2 * alphaInt i, 2 * betaInt i] tCurr 16
              have hmul := chebMulTruncZ_spec [2 * alphaInt i, 2 * betaInt i] tCurr 16 hw
              have h2ab : evalChebZ [2 * alphaInt i, 2 * betaInt i] w =
                      2 * ((alphaInt i : ℝ) / (SC100 : ℝ) + (betaInt i : ℝ) / (SC100 : ℝ) * w) := by
                  unfold evalChebZ
                  simp only [List.length_cons, List.length_nil, Finset.sum_range_succ, Finset.sum_range_zero,
                      List.getD_cons_zero, List.getD_cons_succ, Reference.mode, mul_one, zero_add]
                  push_cast; ring
              have h2ab_err : |evalChebZ [2 * alphaInt i, 2 * betaInt i] w - 2 * u| ≤ 4 / (SC100 : ℝ) := by
                  rw [h2ab]
                  have heq : 2 * ((alphaInt i : ℝ) / (SC100 : ℝ) + (betaInt i : ℝ) / (SC100 : ℝ) * w) - 2 * u =
                          2 * ((alphaInt i : ℝ) / (SC100 : ℝ) - aR) + 2 * (((betaInt i : ℝ) / (SC100 : ℝ) - bR) * w) := by
                      unfold u; ring
                  rw [heq]
                  have ht1 : |2 * ((alphaInt i : ℝ) / (SC100 : ℝ) - aR)| ≤ 2 / (SC100 : ℝ) := by
                      rw [abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 2)]
                      linarith only [ha_err, show 2 * ((1 : ℝ) / (SC100 : ℝ)) = 2 / (SC100 : ℝ) by ring]
                  have ht2 : |2 * (((betaInt i : ℝ) / (SC100 : ℝ) - bR) * w)| ≤ 2 / (SC100 : ℝ) := by
                      rw [abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 2), abs_mul]
                      have hmul := mul_le_mul hb_err hw (abs_nonneg _) (by positivity)
                      linarith only [hmul, show 2 * ((1 : ℝ) / (SC100 : ℝ) * 1) = 2 / (SC100 : ℝ) by ring]
                  have htri := abs_add_le (2 * ((alphaInt i : ℝ) / (SC100 : ℝ) - aR))
                      (2 * (((betaInt i : ℝ) / (SC100 : ℝ) - bR) * w))
                  linarith only [htri, ht1, ht2, show (2 : ℝ) / (SC100 : ℝ) + 2 / (SC100 : ℝ) = 4 / (SC100 : ℝ) by ring]
              have htL1 : |evalChebZ tCurr w| ≤ ((absSumL tCurr + SC100 - 1) / SC100 : ℕ) := by
                  have h1 : |evalChebZ tCurr w| ≤ (absSumL tCurr : ℝ) / (SC100 : ℝ) := by
                      unfold evalChebZ; rw [abs_div, abs_of_pos hsc_pos]
                      refine div_le_div_of_nonneg_right ((Finset.abs_sum_le_sum_abs _ _).trans ?_) hsc_pos.le
                      have hsum_l1 : ∀ (l : List ℤ),
                              (∑ m ∈ Finset.range l.length, |(l.getD m 0 : ℝ) * Reference.mode w m|) ≤ (absSumL l : ℝ) := by
                          intro l; induction l with
                          | nil => simp [absSumL]
                          | cons x xs ih =>
                              simp only [List.length_cons, Finset.sum_range_succ', List.getD_cons_zero,
                                  List.getD_cons_succ, absSumL, Nat.cast_add]
                              have hx : |(x : ℝ) * Reference.mode w 0| ≤ (x.natAbs : ℝ) := by
                                  rw [abs_mul, abs_int_cast x]
                                  exact mul_le_of_le_one_right (Nat.cast_nonneg _) (abs_mode_le hw 0)
                              have hshift : (∑ k ∈ Finset.range xs.length, |(xs.getD k 0 : ℝ) * Reference.mode w (k + 1)|) ≤
                                      (absSumL xs : ℝ) := by
                                  have hstep (k : ℕ) : |(xs.getD k 0 : ℝ) * Reference.mode w (k + 1)| ≤ ((xs.getD k 0).natAbs : ℝ) := by
                                      rw [abs_mul, abs_int_cast (xs.getD k 0)]
                                      exact mul_le_of_le_one_right (Nat.cast_nonneg _) (abs_mode_le hw _)
                                  have hsum_abs (ys : List ℤ) : (∑ k ∈ Finset.range ys.length, ((ys.getD k 0).natAbs : ℝ)) = (absSumL ys : ℝ) := by
                                      induction ys with
                                      | nil => simp [absSumL]
                                      | cons a as iha =>
                                          simp only [List.length_cons, Finset.sum_range_succ', List.getD_cons_zero,
                                              List.getD_cons_succ, absSumL, Nat.cast_add, iha]; ring
                                  exact (Finset.sum_le_sum fun k _ => hstep k).trans_eq (hsum_abs xs)
                              linarith
                      exact hsum_l1 tCurr
                  have hceil : absSumL tCurr ≤ SC100 * ((absSumL tCurr + SC100 - 1) / SC100) :=
                      ceil_div_nat (absSumL tCurr) SC100 (by unfold SC100; positivity)
                  have hcr : (absSumL tCurr : ℝ) ≤ (SC100 : ℝ) * (((absSumL tCurr + SC100 - 1) / SC100 : ℕ) : ℝ) := by
                      exact_mod_cast hceil
                  exact h1.trans ((div_le_iff₀ hsc_pos).mpr (by linarith))
              have hrec : Reference.mode u (j + 1) = 2 * u * Reference.mode u j - Reference.mode u (j - 1) := by
                  cases j with
                  | zero => omega
                  | succ k => simp [Reference.mode]
              rw [evalChebZ_sub, hrec]
              have heq : (evalChebZ pM.1 w - evalChebZ tPrev w) - (2 * u * Reference.mode u j - Reference.mode u (j - 1)) =
                      (evalChebZ pM.1 w - evalChebZ [2 * alphaInt i, 2 * betaInt i] w * evalChebZ tCurr w) +
                      (evalChebZ [2 * alphaInt i, 2 * betaInt i] w - 2 * u) * evalChebZ tCurr w +
                      (2 * u) * (evalChebZ tCurr w - Reference.mode u j) -
                      (evalChebZ tPrev w - Reference.mode u (j - 1)) := by ring
              rw [heq]
              have t1 : |(evalChebZ [2 * alphaInt i, 2 * betaInt i] w - 2 * u) * evalChebZ tCurr w| ≤
                      (4 * (((absSumL tCurr + SC100 - 1) / SC100 : ℕ) : ℝ)) / (SC100 : ℝ) := by
                  rw [abs_mul]
                  calc _ ≤ (4 / (SC100 : ℝ)) * (((absSumL tCurr + SC100 - 1) / SC100 : ℕ) : ℝ) :=
                          mul_le_mul h2ab_err htL1 (abs_nonneg _) (by positivity)
                    _ = (4 * (((absSumL tCurr + SC100 - 1) / SC100 : ℕ) : ℝ)) / (SC100 : ℝ) := by ring
              have t2 : |(2 * u) * (evalChebZ tCurr w - Reference.mode u j)| ≤ (3 * (eCurr : ℝ)) / (SC100 : ℝ) := by
                  rw [abs_mul]
                  calc _ ≤ 3 * ((eCurr : ℝ) / (SC100 : ℝ)) := mul_le_mul h2u_le hC (abs_nonneg _) (by norm_num)
                    _ = (3 * (eCurr : ℝ)) / (SC100 : ℝ) := by ring
              simp only [Nat.cast_add, Nat.cast_mul, Nat.cast_ofNat, add_div]
              have htri1 := abs_sub
                  ((evalChebZ pM.1 w - evalChebZ [2 * alphaInt i, 2 * betaInt i] w * evalChebZ tCurr w) +
                   (evalChebZ [2 * alphaInt i, 2 * betaInt i] w - 2 * u) * evalChebZ tCurr w +
                   (2 * u) * (evalChebZ tCurr w - Reference.mode u j))
                  (evalChebZ tPrev w - Reference.mode u (j - 1))
              have htri2 := abs_add_le
                  ((evalChebZ pM.1 w - evalChebZ [2 * alphaInt i, 2 * betaInt i] w * evalChebZ tCurr w) +
                   (evalChebZ [2 * alphaInt i, 2 * betaInt i] w - 2 * u) * evalChebZ tCurr w)
                  ((2 * u) * (evalChebZ tCurr w - Reference.mode u j))
              have htri3 := abs_add_le
                  (evalChebZ pM.1 w - evalChebZ [2 * alphaInt i, 2 * betaInt i] w * evalChebZ tCurr w)
                  ((evalChebZ [2 * alphaInt i, 2 * betaInt i] w - 2 * u) * evalChebZ tCurr w)
              linarith only [htri1, htri2, htri3, hmul, t1, t2, hP]
    have h0 : |evalChebZ [SC100Z] w - Reference.mode u 0| ≤ ((0 : ℕ) : ℝ) / (SC100 : ℝ) := by
        unfold evalChebZ; simp [Reference.mode, SC100Z, hsc_pos.ne']
    have h1 : |evalChebZ [alphaInt i, betaInt i] w - Reference.mode u 1| ≤ ((2 : ℕ) : ℝ) / (SC100 : ℝ) := by
        have heq : evalChebZ [alphaInt i, betaInt i] w - Reference.mode u 1 =
                ((alphaInt i : ℝ) / (SC100 : ℝ) - aR) + ((betaInt i : ℝ) / (SC100 : ℝ) - bR) * w := by
            unfold evalChebZ u
            simp only [List.length_cons, List.length_nil, Finset.sum_range_succ, Finset.sum_range_zero,
                List.getD_cons_zero, List.getD_cons_succ, Reference.mode, mul_one, zero_add]; ring
        rw [heq]
        have ht2 : |((betaInt i : ℝ) / (SC100 : ℝ) - bR) * w| ≤ 1 / (SC100 : ℝ) := by
            rw [abs_mul]
            have hmul := mul_le_mul hb_err hw (abs_nonneg _) (by positivity)
            linarith only [hmul, show (1 : ℝ) / (SC100 : ℝ) * 1 = 1 / (SC100 : ℝ) by ring]
        have htri := abs_add_le ((alphaInt i : ℝ) / (SC100 : ℝ) - aR) (((betaInt i : ℝ) / (SC100 : ℝ) - bR) * w)
        push_cast
        linarith only [htri, ha_err, ht2, show (1 : ℝ) / (SC100 : ℝ) + 1 / (SC100 : ℝ) = 2 / (SC100 : ℝ) by ring]
    have hacc0 : |evalChebZ [] w - ∑ m ∈ Finset.Ico 1 1, if h : m < 16 then small.coeff i ⟨m, h⟩ * Reference.mode u m else 0| ≤ ((0 : ℕ) : ℝ) / (SC100 : ℝ) := by
        unfold evalChebZ; simp
    have hgen : ∀ (n : ℕ), n = 15 →
            |evalChebZ (chebBuildLoop i (alphaInt i) (betaInt i) n 1 [SC100Z] [alphaInt i, betaInt i] 0 2 [] 0).1 w -
                ∑ m ∈ Finset.Ico 1 16, if h : m < 16 then small.coeff i ⟨m, h⟩ * Reference.mode u m else 0| ≤
                ((chebBuildLoop i (alphaInt i) (betaInt i) n 1 [SC100Z] [alphaInt i, betaInt i] 0 2 [] 0).2 : ℝ) / (SC100 : ℝ) := by
        intro n hn
        exact hloop n 1 (by omega) le_rfl [SC100Z] [alphaInt i, betaInt i] 0 2 [] 0 h0 h1 hacc0
    rw [hcurve, abs_sub_comm, chebBuildBand_def]
    exact hgen 15 rfl


private theorem abs_evalChebZ_le (cs : List ℤ) {w : ℝ} (hw : |w| ≤ 1) :
        |evalChebZ cs w| ≤ (absSumL cs : ℝ) / (SC100 : ℝ) := by
    have hsc_pos : (0 : ℝ) < (SC100 : ℝ) := by norm_num [SC100]
    unfold evalChebZ; rw [abs_div, abs_of_pos hsc_pos]
    refine div_le_div_of_nonneg_right ((Finset.abs_sum_le_sum_abs _ _).trans ?_) hsc_pos.le
    have hsum_abs (ys : List ℤ) : (∑ k ∈ Finset.range ys.length, ((ys.getD k 0).natAbs : ℝ)) = (absSumL ys : ℝ) := by
        induction ys with
        | nil => simp [absSumL]
        | cons a as iha =>
            simp only [List.length_cons, Finset.sum_range_succ', List.getD_cons_zero,
                List.getD_cons_succ, absSumL, Nat.cast_add, iha]; ring
    refine (Finset.sum_le_sum fun k _ => ?_).trans_eq (hsum_abs cs)
    rw [abs_mul, abs_int_cast (cs.getD k 0)]
    exact mul_le_of_le_one_right (Nat.cast_nonneg _) (abs_mode_le hw _)

private theorem check_dR_lip : ∀ i : Fin 7,
        let rN := if i.val < 6 then 15 else 35
        absPowAtRad (derivL (dRList i)) rN ≤ 50 * SC100 := by
    decide +kernel

private theorem dR_lip (i : Fin 7) {z1 z2 : ℝ}
        (h1 : |z1| ≤ (radNum i : ℝ) / 100) (h2 : |z2| ≤ (radNum i : ℝ) / 100) :
        |evalPowL (dRList i) z1 - evalPowL (dRList i) z2| ≤ 50 * |z1 - z2| := by
    have hderiv (x : ℝ) : HasDerivAt (evalPowL (dRList i)) (evalPowL (derivL (dRList i)) x) x := by
        unfold evalPowL
        have heq1 : (fun t => evalRawL (dRList i) t / (SC100 : ℝ)) =
                (fun t => (∑ k ∈ Finset.range (dRList i).length, ((dRList i).getD k 0 : ℝ) * t ^ k) / (SC100 : ℝ)) :=
            funext fun t => by rw [evalRawL_eq_sum]
        rw [heq1, evalRawL_derivL]
        have hd : HasDerivAt (fun t => ∑ k ∈ Finset.range (dRList i).length, ((dRList i).getD k 0 : ℝ) * t ^ k)
                (∑ k ∈ Finset.range ((dRList i).length - 1),
                    ((k + 1 : ℕ) : ℝ) * ((dRList i).getD (k + 1) 0 : ℝ) * x ^ k) x := by
            have hsum := HasDerivAt.fun_sum (u := Finset.range (dRList i).length)
                (fun k _ => ((hasDerivAt_id x).pow k).const_mul ((dRList i).getD k 0 : ℝ))
            refine hsum.congr_deriv ?_
            cases hlen : (dRList i).length with
            | zero => simp
            | succ n =>
                rw [Finset.sum_range_succ']
                simp only [Nat.cast_zero, zero_mul, mul_zero, add_zero, Nat.add_sub_cancel, id_eq, mul_one]
                refine Finset.sum_congr rfl fun k _ => by push_cast; ring
        exact hd.div_const _
    by_cases heq : z1 = z2
    · subst heq; simp
    ·
      have hbound (a b : ℝ) (hab : a < b) (ha : |a| ≤ (radNum i : ℝ) / 100) (hb : |b| ≤ (radNum i : ℝ) / 100) :
              |evalPowL (dRList i) b - evalPowL (dRList i) a| ≤ 50 * (b - a) := by
          obtain ⟨c, hc, hslope⟩ := exists_hasDerivAt_eq_slope (evalPowL (dRList i)) (evalPowL (derivL (dRList i)))
              hab (fun x _ => (hderiv x).continuousAt.continuousWithinAt) (fun x _ => hderiv x)
          have hc_abs : |c| ≤ (radNum i : ℝ) / 100 := by
              rw [abs_le]; constructor <;> linarith [hc.1, hc.2, (abs_le.mp ha).1, (abs_le.mp hb).2]
          have hd_le : |evalPowL (derivL (dRList i)) c| ≤ 50 := by
              have h1 := abs_evalPowL_tail_le (derivL (dRList i)) (radNum i) hc_abs
              have h2 : absPowAtRad (derivL (dRList i)) (radNum i) ≤ 50 * SC100 := by
                  have hc := check_dR_lip i
                  have hreq : radNum i = if i.val < 6 then 15 else 35 := by fin_cases i <;> rfl
                  rwa [hreq]
              have h2r : (absPowAtRad (derivL (dRList i)) (radNum i) : ℝ) ≤ 50 * (SC100 : ℝ) := by exact_mod_cast h2
              have hsc_pos : (0 : ℝ) < (SC100 : ℝ) := by norm_num [SC100]
              linarith [(div_le_iff₀ hsc_pos).mpr h2r]
          have heq_sub : evalPowL (dRList i) b - evalPowL (dRList i) a = evalPowL (derivL (dRList i)) c * (b - a) := by
              have hne : b - a ≠ 0 := by linarith
              field_simp [hne] at hslope; linarith
          rw [heq_sub, abs_mul, abs_of_pos (sub_pos.mpr hab)]
          exact mul_le_mul_of_nonneg_right hd_le (sub_pos.mpr hab).le
      rcases lt_or_gt_of_ne heq with h | h
      · rw [abs_sub_comm z1 z2, abs_of_pos (sub_pos.mpr h), abs_sub_comm]; exact hbound z1 z2 h h1 h2
      · rw [abs_of_pos (sub_pos.mpr h)]; exact hbound z2 z1 h h2 h1

private theorem radNum_lt6 (i : Fin 7) (hi : i.val < 6) : (radNum i : ℝ) / 100 = 0.15 := by
    rcases i with ⟨iv, hiv⟩; dsimp only at hi
    match iv, hi with | 0, _ | 1, _ | 2, _ | 3, _ | 4, _ | 5, _ => norm_num [radNum]

private theorem radNum_le35 (i : Fin 7) : (radNum i : ℝ) / 100 ≤ 0.35 := by
    fin_cases i <;> norm_num [radNum]

private theorem radNum_bound_ok (i : Fin 7) :
        (if i.val < 6 then 14 * SC100 / 100 else 30 * SC100 / 100) * 100 ≤ radNum i * SC100 := by
    fin_cases i <;> decide +kernel

private theorem dRList_len_ge (i : Fin 7) :
        (if i.val < 6 then 24 else 18) + 1 ≤ (dRList i).length := by
    fin_cases i <;> decide +kernel

private theorem errE18_eq (i : Fin 7) :
        (if i.val < 6 then (3e-18 : ℝ) else 1e-12) = (errE18Val i : ℝ) / (10^18 : ℝ) := by
    fin_cases i <;> norm_num [errE18Val]

private theorem gE18Val_eq_arr (i : Fin 7) :
        gE18Val i = (![1310, 2620, 3720, 4100, 5000, 2100000, 554000000000] : Fin 7 → ℕ) i := by
    fin_cases i <;> rfl

private theorem errE18Val_eq_arr (i : Fin 7) :
        errE18Val i = (![3, 3, 3, 3, 3, 3, 1000000] : Fin 7 → ℕ) i := by
    fin_cases i <;> rfl

theorem stationarity_band (i : Fin 7) {x : ℝ}
        (hx : x ∈ Icc ((bandLE15 i : ℝ) / (E15N : ℝ)) ((bandRE15 i : ℝ) / (E15N : ℝ))) :
        |small.curve i x - small.coeff i (0 : Fin 16)| ≤ (radNum i : ℝ) / 100 ∧
        |(2 / 25 : ℝ) * (small.curve i x - x) + Rfun1 (small.curve i x)| ≤ 2 * r.G i := by
    have hstat_all := check_stat_band_gen_sound i (chebBuildBand i) (chebForceBand i) (check_stat_ok i)
    have hstat_u : absSumL (chebBuildBand i).1 + (chebBuildBand i).2 ≤
            if i.val < 6 then 14 * SC100 / 100 else 30 * SC100 / 100 := hstat_all.1
    have hstat_f : (absSumL (chebForceBand i).1 + (chebForceBand i).2) * 10^18 +
            ((![3, 3, 3, 3, 3, 3, 1000000] : Fin 7 → ℕ) i) * SC100 ≤
            2 * ((![1310, 2620, 3720, 4100, 5000, 2100000, 554000000000] : Fin 7 → ℕ) i) * SC100 := hstat_all.2.2
    have hsc_pos : (0 : ℝ) < (SC100 : ℝ) := by norm_num [SC100]
    have hE_pos : (0 : ℝ) < (E15N : ℝ) := by norm_num [E15N]
    have hhalf_pos : 0 < bandHalfR i := by
        unfold bandHalfR
        have : 0 < bandRE15 i - bandLE15 i := by fin_cases i <;> decide
        have hr : (0 : ℝ) < ((bandRE15 i - bandLE15 i : ℤ) : ℝ) := by exact_mod_cast this
        positivity
    set w := (x - bandMidR i) / bandHalfR i
    have hx_eq : x = bandMidR i + bandHalfR i * w := by
        unfold w; field_simp [hhalf_pos.ne']; ring
    have hw : |w| ≤ 1 := by
        unfold w bandMidR bandHalfR
        rw [abs_le]
        have hpos : (0 : ℝ) < ((bandRE15 i - bandLE15 i : ℤ) : ℝ) / (2 * (E15N : ℝ)) := hhalf_pos
        rw [le_div_iff₀ hpos, div_le_iff₀ hpos]
        have hL := hx.1; have hR := hx.2
        have heq1 : ((bandLE15 i + bandRE15 i : ℤ) : ℝ) / (2 * (E15N : ℝ)) -
                ((bandRE15 i - bandLE15 i : ℤ) : ℝ) / (2 * (E15N : ℝ)) = (bandLE15 i : ℝ) / (E15N : ℝ) := by
            push_cast; ring
        have heq2 : ((bandLE15 i + bandRE15 i : ℤ) : ℝ) / (2 * (E15N : ℝ)) +
                ((bandRE15 i - bandLE15 i : ℤ) : ℝ) / (2 * (E15N : ℝ)) = (bandRE15 i : ℝ) / (E15N : ℝ) := by
            push_cast; ring
        constructor <;> linarith only [hL, hR, heq1, heq2]
    rw [hx_eq]
    have hu_err := chebBuildBand_spec i hw
    change (absSumL (chebBuildBand i).1 + (chebBuildBand i).2) ≤ _ at hstat_u
    change (absSumL (chebForceBandGen i (chebBuildBand i).1 (chebBuildBand i).2).1 +
            (chebForceBandGen i (chebBuildBand i).1 (chebBuildBand i).2).2) * 10^18 + _ ≤ _ at hstat_f
    generalize (chebBuildBand i).1 = uC at hu_err hstat_u hstat_f
    generalize (chebBuildBand i).2 = eU at hu_err hstat_u hstat_f
    have hu_abs : |evalChebZ uC w| ≤ (absSumL uC : ℝ) / (SC100 : ℝ) := abs_evalChebZ_le uC hw
    set z_ex := small.curve i (bandMidR i + bandHalfR i * w) - small.coeff i (0 : Fin 16)
    have hz_ex_le : |z_ex| ≤ ((absSumL uC + eU : ℕ) : ℝ) / (SC100 : ℝ) := by
        have htri := abs_add_le (z_ex - evalChebZ uC w) (evalChebZ uC w)
        rw [sub_add_cancel] at htri
        push_cast; rw [add_div]; linarith
    have hradLim : ((absSumL uC + eU : ℕ) : ℝ) / (SC100 : ℝ) ≤ (radNum i : ℝ) / 100 := by
        have h3 : (absSumL uC + eU) * 100 ≤ radNum i * SC100 := (Nat.mul_le_mul_right 100 hstat_u).trans (radNum_bound_ok i)
        have h3r : ((absSumL uC + eU : ℕ) : ℝ) * 100 ≤ (radNum i : ℝ) * (SC100 : ℝ) := by exact_mod_cast h3
        rw [div_le_div_iff₀ hsc_pos (by norm_num : (0 : ℝ) < 100)]; linarith only [h3r]
    have hz_rad : |z_ex| ≤ (radNum i : ℝ) / 100 := hz_ex_le.trans hradLim
    have hu_rad : |evalChebZ uC w| ≤ (radNum i : ℝ) / 100 := by
        have h1 : (absSumL uC : ℝ) ≤ ((absSumL uC + eU : ℕ) : ℝ) := by exact_mod_cast Nat.le_add_right _ _
        have h2 := div_le_div_of_nonneg_right h1 hsc_pos.le
        linarith only [hu_abs, h2, hradLim]
    refine ⟨hz_rad, ?_⟩
    -- Now bound |2/25*(s - x) + Rfun1 s| using chebForceBand i!
    have hs_eq : small.curve i (bandMidR i + bandHalfR i * w) = small.coeff i (0 : Fin 16) + z_ex := by
        unfold z_ex; ring
    rw [hs_eq]
    have hR1_err : |Rfun1 (small.coeff i (0 : Fin 16) + z_ex) - evalPowL (dRList i) z_ex| ≤
            if i.val < 6 then 3e-18 else 1e-12 := by
        by_cases hi : i.val < 6
        · rw [if_pos hi]
          exact (Rfun1_dRList_15 i (hz_rad.trans_eq (radNum_lt6 i hi))).trans (by norm_num)
        · rw [if_neg hi]
          exact (Rfun1_dRList_35 i (hz_rad.trans (radNum_le35 i))).trans (by norm_num)
    have hlip : |evalPowL (dRList i) z_ex - evalPowL (dRList i) (evalChebZ uC w)| ≤
            ((50 * eU : ℕ) : ℝ) / (SC100 : ℝ) := by
        calc |evalPowL (dRList i) z_ex - evalPowL (dRList i) (evalChebZ uC w)|
            ≤ 50 * |z_ex - evalChebZ uC w| := dR_lip i hz_rad hu_rad
          _ ≤ 50 * ((eU : ℝ) / (SC100 : ℝ)) := mul_le_mul_of_nonneg_left hu_err (by norm_num)
          _ = ((50 * eU : ℕ) : ℝ) / (SC100 : ℝ) := by push_cast; ring
    -- Now prove chebForceBand loop tracks 2/25*(c0 + uC - (mid + half*w)) + evalPowL (dRList i) uC!
    set uVal := evalChebZ uC w
    set K_DR := if i.val < 6 then 24 else 18
    set uL1 := absSumL uC
    set c0 := Trial.curves ⟨6 + i.val, by omega⟩ 0
    set mid2 := bandLE15 i + bandRE15 i
    set half2 := bandRE15 i - bandLE15 i
    set f0 := ((2 * c0 - mid2) * SC100Z) / (25 * (E15N : ℤ))
    set f1 := (-half2 * SC100Z) / (25 * (E15N : ℤ))
    set baseF := chebAddZ [f0, f1] (uC.map fun x => (2 * x) / 25)
    set eBase := 2 + uC.length + (2 * eU + 24) / 25
    have hbase_err : |evalChebZ baseF w - (2 / 25 : ℝ) * (small.coeff i (0 : Fin 16) + z_ex - (bandMidR i + bandHalfR i * w))| ≤
            (eBase : ℝ) / (SC100 : ℝ) := by
        -- 2/25 * (c0 - mid - half * w) = (2*c0 - mid2) / (25*E15N) + (-half2) / (25*E15N) * w
        have hlin_eq : (2 / 25 : ℝ) * (small.coeff i (0 : Fin 16) - (bandMidR i + bandHalfR i * w)) =
                ((2 * c0 - mid2 : ℤ) : ℝ) / (25 * (E15N : ℝ)) + ((-half2 : ℤ) : ℝ) / (25 * (E15N : ℝ)) * w := by
            have hc0 : small.coeff i (0 : Fin 16) = (c0 : ℝ) / (E15N : ℝ) := small_coeff_eq_e15 i 0
            rw [hc0]; unfold bandMidR bandHalfR mid2 half2; push_cast; ring
        have hdiv25 (n : ℤ) : |(((n * SC100Z) / (25 * (E15N : ℤ)) : ℤ) : ℝ) / (SC100 : ℝ) - (n : ℝ) / (25 * (E15N : ℝ))| ≤
                1 / (SC100 : ℝ) := by
            have hd_pos : 0 < 25 * (E15N : ℤ) := by unfold E15N; decide
            have hd_r : (0 : ℝ) < 25 * (E15N : ℝ) := by positivity
            have hmod := Int.mul_ediv_add_emod (n * SC100Z) (25 * (E15N : ℤ))
            have hr0 : 0 ≤ (n * SC100Z) % (25 * (E15N : ℤ)) := Int.emod_nonneg _ (by omega)
            have hr1 : (n * SC100Z) % (25 * (E15N : ℤ)) < 25 * (E15N : ℤ) := Int.emod_lt_of_pos _ hd_pos
            have hmod_r : (25 * (E15N : ℝ)) * (((n * SC100Z) / (25 * (E15N : ℤ)) : ℤ) : ℝ) +
                    (((n * SC100Z) % (25 * (E15N : ℤ)) : ℤ) : ℝ) = (n : ℝ) * (SC100 : ℝ) := by
                have : (((25 * (E15N : ℤ)) * ((n * SC100Z) / (25 * (E15N : ℤ))) +
                    (n * SC100Z) % (25 * (E15N : ℤ)) : ℤ) : ℝ) = ((n * SC100Z : ℤ) : ℝ) := by exact_mod_cast hmod
                simpa [SC100Z] using this
            have heq : (((n * SC100Z) / (25 * (E15N : ℤ)) : ℤ) : ℝ) / (SC100 : ℝ) - (n : ℝ) / (25 * (E15N : ℝ)) =
                    -((((n * SC100Z) % (25 * (E15N : ℤ)) : ℤ) : ℝ) / ((25 * (E15N : ℝ)) * (SC100 : ℝ))) := by
                field_simp [hsc_pos.ne', hd_r.ne']; linarith only [hmod_r]
            rw [heq, abs_neg, abs_of_nonneg (div_nonneg (by exact_mod_cast hr0) (by positivity)),
                div_le_div_iff₀ (by positivity) hsc_pos]
            have hr1_r : (((n * SC100Z) % (25 * (E15N : ℤ)) : ℤ) : ℝ) ≤ 25 * (E15N : ℝ) := by exact_mod_cast hr1.le
            nlinarith only [hr1_r, hsc_pos]
        have hf01 : |evalChebZ [f0, f1] w - (2 / 25 : ℝ) * (small.coeff i (0 : Fin 16) - (bandMidR i + bandHalfR i * w))| ≤
                2 / (SC100 : ℝ) := by
            rw [hlin_eq]
            have hev : evalChebZ [f0, f1] w = (f0 : ℝ) / (SC100 : ℝ) + ((f1 : ℝ) / (SC100 : ℝ)) * w := by
                unfold evalChebZ
                simp only [List.length_cons, List.length_nil, Finset.sum_range_succ, Finset.sum_range_zero,
                    List.getD_cons_zero, List.getD_cons_succ, Reference.mode, mul_one, zero_add]; ring
            rw [hev]
            have heq : ((f0 : ℝ) / (SC100 : ℝ) + (f1 : ℝ) / (SC100 : ℝ) * w) -
                    (((2 * c0 - mid2 : ℤ) : ℝ) / (25 * (E15N : ℝ)) + ((-half2 : ℤ) : ℝ) / (25 * (E15N : ℝ)) * w) =
                    ((f0 : ℝ) / (SC100 : ℝ) - ((2 * c0 - mid2 : ℤ) : ℝ) / (25 * (E15N : ℝ))) +
                    (((f1 : ℝ) / (SC100 : ℝ) - ((-half2 : ℤ) : ℝ) / (25 * (E15N : ℝ))) * w) := by ring
            rw [heq]
            have t1 := hdiv25 (2 * c0 - mid2)
            have t2 : |(((f1 : ℝ) / (SC100 : ℝ) - ((-half2 : ℤ) : ℝ) / (25 * (E15N : ℝ))) * w)| ≤ 1 / (SC100 : ℝ) := by
                rw [abs_mul]
                have := hdiv25 (-half2)
                calc _ ≤ (1 / (SC100 : ℝ)) * 1 := mul_le_mul (by simpa [f1] using this) hw (abs_nonneg _) (by positivity)
                  _ = 1 / (SC100 : ℝ) := mul_one _
            have htri := abs_add_le ((f0 : ℝ) / (SC100 : ℝ) - ((2 * c0 - mid2 : ℤ) : ℝ) / (25 * (E15N : ℝ)))
                (((f1 : ℝ) / (SC100 : ℝ) - ((-half2 : ℤ) : ℝ) / (25 * (E15N : ℝ))) * w)
            linarith only [htri, t1, t2, show (1 : ℝ) / (SC100 : ℝ) + 1 / (SC100 : ℝ) = 2 / (SC100 : ℝ) by ring]
        have hu25 : |evalChebZ (uC.map fun x => (2 * x) / 25) w - (2 / 25 : ℝ) * uVal| ≤ (uC.length : ℝ) / (SC100 : ℝ) := by
            unfold uVal; unfold evalChebZ
            have hlen : (uC.map fun x => (2 * x) / 25).length = uC.length := by simp
            rw [hlen, mul_div_assoc', ← sub_div, Finset.mul_sum, ← Finset.sum_sub_distrib,
                abs_div, abs_of_pos hsc_pos]
            refine div_le_div_of_nonneg_right ((Finset.abs_sum_le_sum_abs _ _).trans ?_) hsc_pos.le
            have hterm : ∀ k ∈ Finset.range uC.length,
                    |((((uC.map fun x => (2 * x) / 25).getD k 0 : ℤ) : ℝ) * Reference.mode w k) -
                        (2 / 25 : ℝ) * ((uC.getD k 0 : ℝ) * Reference.mode w k)| ≤ 1 := by
                intro k hk
                have hk' : k < uC.length := Finset.mem_range.mp hk
                have hget : (uC.map fun x => (2 * x) / 25).getD k 0 = (2 * uC.getD k 0) / 25 := by
                    rw [list_getD_eq _ _ (by omega), list_getD_eq _ _ hk']; simp
                rw [hget]
                set x := 2 * uC.getD k 0
                have hmod := Int.mul_ediv_add_emod x 25
                have hr0 : 0 ≤ x % 25 := Int.emod_nonneg x (by decide)
                have hr1 : x % 25 < 25 := Int.emod_lt_of_pos x (by decide)
                have hmod_r : (25 : ℝ) * ((x / 25 : ℤ) : ℝ) + ((x % 25 : ℤ) : ℝ) = (x : ℝ) := by
                    have : ((25 * (x / 25) + x % 25 : ℤ) : ℝ) = (x : ℝ) := by exact_mod_cast hmod
                    simpa using this
                have heq : ((x / 25 : ℤ) : ℝ) * Reference.mode w k - (2 / 25 : ℝ) * ((uC.getD k 0 : ℝ) * Reference.mode w k) =
                        -(((x % 25 : ℤ) : ℝ) / 25) * Reference.mode w k := by
                    have hx : (x : ℝ) = 2 * (uC.getD k 0 : ℝ) := by simp [x]
                    have hx1 : ((x / 25 : ℤ) : ℝ) = (2 * (uC.getD k 0 : ℝ) - ((x % 25 : ℤ) : ℝ)) / 25 := by linarith only [hmod_r, hx]
                    rw [hx1]; ring
                rw [heq, abs_mul, abs_neg, abs_of_nonneg (div_nonneg (by exact_mod_cast hr0) (by norm_num))]
                have hq1 : ((x % 25 : ℤ) : ℝ) / 25 ≤ 1 := by
                    have hle : ((x % 25 : ℤ) : ℝ) ≤ 25 := by exact_mod_cast hr1.le
                    linarith only [hle]
                calc _ ≤ 1 * 1 := mul_le_mul hq1 (abs_mode_le hw k) (abs_nonneg _) (by norm_num)
                  _ = 1 := one_mul 1
            refine (Finset.sum_le_sum hterm).trans ?_
            rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul, mul_one]
        have hu_z : |(2 / 25 : ℝ) * (uVal - z_ex)| ≤ (((2 * eU + 24) / 25 : ℕ) : ℝ) / (SC100 : ℝ) := by
            rw [abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 2 / 25), abs_sub_comm]
            have hceil : 2 * eU ≤ 25 * ((2 * eU + 24) / 25) := by omega
            have hcr : 2 * (eU : ℝ) ≤ 25 * (((2 * eU + 24) / 25 : ℕ) : ℝ) := by exact_mod_cast hceil
            calc (2 / 25 : ℝ) * |z_ex - uVal| ≤ (2 / 25 : ℝ) * ((eU : ℝ) / (SC100 : ℝ)) :=
                    mul_le_mul_of_nonneg_left hu_err (by norm_num)
              _ ≤ (((2 * eU + 24) / 25 : ℕ) : ℝ) / (SC100 : ℝ) := by
                    rw [div_mul_div_comm, div_le_div_iff₀ (mul_pos (by norm_num) hsc_pos) hsc_pos]; nlinarith only [hcr, hsc_pos]
        unfold baseF; rw [evalChebZ_add]
        have heq : (evalChebZ [f0, f1] w + evalChebZ (uC.map fun x => (2 * x) / 25) w) -
                (2 / 25 : ℝ) * (small.coeff i (0 : Fin 16) + z_ex - (bandMidR i + bandHalfR i * w)) =
                (evalChebZ [f0, f1] w - (2 / 25 : ℝ) * (small.coeff i (0 : Fin 16) - (bandMidR i + bandHalfR i * w))) +
                (evalChebZ (uC.map fun x => (2 * x) / 25) w - (2 / 25 : ℝ) * uVal) +
                (2 / 25 : ℝ) * (uVal - z_ex) := by ring
        rw [heq]; simp only [eBase, Nat.cast_add, Nat.cast_ofNat, add_div]
        have htri1 := abs_add_le
            ((evalChebZ [f0, f1] w - (2 / 25 : ℝ) * (small.coeff i (0 : Fin 16) - (bandMidR i + bandHalfR i * w))) +
             (evalChebZ (uC.map fun x => (2 * x) / 25) w - (2 / 25 : ℝ) * uVal))
            ((2 / 25 : ℝ) * (uVal - z_ex))
        have htri2 := abs_add_le
            (evalChebZ [f0, f1] w - (2 / 25 : ℝ) * (small.coeff i (0 : Fin 16) - (bandMidR i + bandHalfR i * w)))
            (evalChebZ (uC.map fun x => (2 * x) / 25) w - (2 / 25 : ℝ) * uVal)
        linarith only [htri1, htri2, hf01, hu25, hu_z]
    -- Loop invariant for chebForceBand.loop!
    set linTarget := (2 / 25 : ℝ) * (small.coeff i (0 : Fin 16) + z_ex - (bandMidR i + bandHalfR i * w))
    have hfloop : ∀ (fuel k : ℕ), fuel + k = K_DR + 1 →
            ∀ (pw : List ℤ) (ePw : ℕ) (acc : List ℤ) (eAcc : ℕ),
            |evalChebZ pw w - uVal ^ k| ≤ (ePw : ℝ) / (SC100 : ℝ) →
            |evalChebZ acc w - (linTarget + ∑ j ∈ Finset.range k, (((dRList i).getD j 0 : ℝ) / (SC100 : ℝ)) * uVal ^ j)| ≤
                (eAcc : ℝ) / (SC100 : ℝ) →
            let res := chebForceLoop uC uL1 (dRList i) 20 fuel k pw ePw acc eAcc
            |evalChebZ res.1 w - (linTarget + ∑ j ∈ Finset.range (K_DR + 1), (((dRList i).getD j 0 : ℝ) / (SC100 : ℝ)) * uVal ^ j)| ≤
                (res.2 : ℝ) / (SC100 : ℝ) := by
        intro fuel
        induction fuel with
        | zero =>
            intro k hfk pw ePw acc eAcc _ hacc
            have hkeq : k = K_DR + 1 := by omega
            subst hkeq; simpa [chebForceLoop] using hacc
        | succ d ih =>
            intro k hfk pw ePw acc eAcc hpw hacc
            unfold chebForceLoop; dsimp only
            set dk := (dRList i).getD k 0
            set term := pw.map fun x => (dk * x) / SC100Z
            set eTerm := (dk.natAbs * ePw + SC100 - 1) / SC100 + term.length
            have ht_err : |evalChebZ term w - ((dk : ℝ) / (SC100 : ℝ)) * uVal ^ k| ≤ (eTerm : ℝ) / (SC100 : ℝ) := by
                have h1 : |evalChebZ term w - ((dk : ℝ) / (SC100 : ℝ)) * evalChebZ pw w| ≤ (term.length : ℝ) / (SC100 : ℝ) := by
                    unfold evalChebZ
                    have hlen : term.length = pw.length := by simp [term]
                    rw [hlen, mul_div_assoc', ← sub_div, Finset.mul_sum, ← Finset.sum_sub_distrib,
                        abs_div, abs_of_pos hsc_pos]
                    refine div_le_div_of_nonneg_right ((Finset.abs_sum_le_sum_abs _ _).trans ?_) hsc_pos.le
                    have hterm : ∀ m ∈ Finset.range pw.length,
                            |(term.getD m 0 : ℝ) * Reference.mode w m -
                                (dk : ℝ) / (SC100 : ℝ) * ((pw.getD m 0 : ℝ) * Reference.mode w m)| ≤ 1 := by
                        intro m hm
                        have hm' : m < pw.length := Finset.mem_range.mp hm
                        have hget : term.getD m 0 = (dk * pw.getD m 0) / SC100Z := by
                            rw [list_getD_eq _ _ (by omega), list_getD_eq _ _ hm']; simp [term]
                        rw [hget]
                        set x := dk * pw.getD m 0
                        have hmod := Int.mul_ediv_add_emod x SC100Z
                        have hr0 : 0 ≤ x % SC100Z := Int.emod_nonneg x (by unfold SC100Z SC100; decide)
                        have hr1 : x % SC100Z < SC100Z := Int.emod_lt_of_pos x (by unfold SC100Z SC100; decide)
                        have hmod_r : (SC100 : ℝ) * ((x / SC100Z : ℤ) : ℝ) + ((x % SC100Z : ℤ) : ℝ) = (x : ℝ) := by
                            have : ((SC100Z * (x / SC100Z) + x % SC100Z : ℤ) : ℝ) = (x : ℝ) := by exact_mod_cast hmod
                            simpa [SC100Z] using this
                        have heq : ((x / SC100Z : ℤ) : ℝ) * Reference.mode w m -
                                (dk : ℝ) / (SC100 : ℝ) * ((pw.getD m 0 : ℝ) * Reference.mode w m) =
                                -(((x % SC100Z : ℤ) : ℝ) / (SC100 : ℝ)) * Reference.mode w m := by
                            have hx : (x : ℝ) = (dk : ℝ) * (pw.getD m 0 : ℝ) := by simp [x]
                            have hlin : (SC100 : ℝ) * ((x / SC100Z : ℤ) : ℝ) - (dk : ℝ) * (pw.getD m 0 : ℝ) =
                                    -((x % SC100Z : ℤ) : ℝ) := by linarith only [hmod_r, hx]
                            field_simp [hsc_pos.ne']; linear_combination (Reference.mode w m) * hlin
                        rw [heq, abs_mul, abs_neg, abs_of_nonneg (div_nonneg (by exact_mod_cast hr0) hsc_pos.le)]
                        have hq1 : ((x % SC100Z : ℤ) : ℝ) / (SC100 : ℝ) ≤ 1 := by
                            have : ((x % SC100Z : ℤ) : ℝ) ≤ (SC100 : ℝ) := by
                                simpa [SC100Z] using (Int.cast_le (R := ℝ)).mpr hr1.le
                            exact (div_le_one hsc_pos).mpr this
                        calc _ ≤ 1 * 1 := mul_le_mul hq1 (abs_mode_le hw m) (abs_nonneg _) (by norm_num)
                          _ = 1 := one_mul 1
                    refine (Finset.sum_le_sum hterm).trans ?_
                    rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul, mul_one]
                have h2 : |((dk : ℝ) / (SC100 : ℝ)) * (evalChebZ pw w - uVal ^ k)| ≤
                        (((dk.natAbs * ePw + SC100 - 1) / SC100 : ℕ) : ℝ) / (SC100 : ℝ) := by
                    rw [abs_mul, abs_div, abs_of_pos hsc_pos,
                        abs_int_cast dk]
                    have hceil : dk.natAbs * ePw ≤ SC100 * ((dk.natAbs * ePw + SC100 - 1) / SC100) :=
                        ceil_div_nat (dk.natAbs * ePw) SC100 (by unfold SC100; positivity)
                    have hcr : (dk.natAbs : ℝ) * (ePw : ℝ) ≤ (SC100 : ℝ) * (((dk.natAbs * ePw + SC100 - 1) / SC100 : ℕ) : ℝ) := by
                        exact_mod_cast hceil
                    calc _ ≤ ((dk.natAbs : ℝ) / (SC100 : ℝ)) * ((ePw : ℝ) / (SC100 : ℝ)) :=
                            mul_le_mul_of_nonneg_left hpw (div_nonneg (Nat.cast_nonneg _) hsc_pos.le)
                      _ = ((dk.natAbs : ℝ) * (ePw : ℝ)) / ((SC100 : ℝ) * (SC100 : ℝ)) := by ring
                      _ ≤ ((SC100 : ℝ) * (((dk.natAbs * ePw + SC100 - 1) / SC100 : ℕ) : ℝ)) / ((SC100 : ℝ) * (SC100 : ℝ)) :=
                            div_le_div_of_nonneg_right hcr (mul_pos hsc_pos hsc_pos).le
                      _ = (((dk.natAbs * ePw + SC100 - 1) / SC100 : ℕ) : ℝ) / (SC100 : ℝ) := by
                            field_simp [hsc_pos.ne']
                have heq : evalChebZ term w - ((dk : ℝ) / (SC100 : ℝ)) * uVal ^ k =
                        (evalChebZ term w - ((dk : ℝ) / (SC100 : ℝ)) * evalChebZ pw w) +
                        ((dk : ℝ) / (SC100 : ℝ)) * (evalChebZ pw w - uVal ^ k) := by ring
                rw [heq]; simp only [eTerm, Nat.cast_add, add_div]
                have htri := abs_add_le (evalChebZ term w - ((dk : ℝ) / (SC100 : ℝ)) * evalChebZ pw w)
                    (((dk : ℝ) / (SC100 : ℝ)) * (evalChebZ pw w - uVal ^ k))
                linarith only [htri, h1, h2]
            have hacc' : |evalChebZ (chebAddZ acc term) w -
                    (linTarget + ∑ j ∈ Finset.range (k + 1), (((dRList i).getD j 0 : ℝ) / (SC100 : ℝ)) * uVal ^ j)| ≤
                    ((eAcc + eTerm : ℕ) : ℝ) / (SC100 : ℝ) := by
                rw [evalChebZ_add, Finset.sum_range_succ]
                have heq : (evalChebZ acc w + evalChebZ term w) -
                        (linTarget + ((∑ j ∈ Finset.range k, (((dRList i).getD j 0 : ℝ) / (SC100 : ℝ)) * uVal ^ j) +
                         (((dRList i).getD k 0 : ℝ) / (SC100 : ℝ)) * uVal ^ k)) =
                        (evalChebZ acc w - (linTarget + ∑ j ∈ Finset.range k, (((dRList i).getD j 0 : ℝ) / (SC100 : ℝ)) * uVal ^ j)) +
                        (evalChebZ term w - ((dk : ℝ) / (SC100 : ℝ)) * uVal ^ k) := by ring
                rw [heq, Nat.cast_add, add_div]
                have htri := abs_add_le
                    (evalChebZ acc w - (linTarget + ∑ j ∈ Finset.range k, (((dRList i).getD j 0 : ℝ) / (SC100 : ℝ)) * uVal ^ j))
                    (evalChebZ term w - ((dk : ℝ) / (SC100 : ℝ)) * uVal ^ k)
                linarith only [htri, hacc, ht_err]
            by_cases hd0 : d = 0
            · subst hd0
              have hk_eq : k + 1 = K_DR + 1 := by omega
              simp only [beq_self_eq_true, ↓reduceIte]; rwa [hk_eq] at hacc'
            · have hbeq : (d == 0) = false := beq_false_of_ne hd0
              rw [if_neg (by simp [hbeq])]
              refine ih (k + 1) (by omega) _ _ _ _ ?_ hacc'
              have hmul := chebMulTruncZ_spec pw uC 20 hw
              have hstep : |(evalChebZ pw w - uVal ^ k) * uVal| ≤ (((ePw * uL1 + SC100 - 1) / SC100 : ℕ) : ℝ) / (SC100 : ℝ) := by
                  rw [abs_mul]
                  have hceil : ePw * uL1 ≤ SC100 * ((ePw * uL1 + SC100 - 1) / SC100) :=
                      ceil_div_nat (ePw * uL1) SC100 (by unfold SC100; positivity)
                  have hcr : (ePw : ℝ) * (uL1 : ℝ) ≤ (SC100 : ℝ) * (((ePw * uL1 + SC100 - 1) / SC100 : ℕ) : ℝ) := by
                      exact_mod_cast hceil
                  calc |evalChebZ pw w - uVal ^ k| * |uVal|
                      ≤ ((ePw : ℝ) / (SC100 : ℝ)) * ((uL1 : ℝ) / (SC100 : ℝ)) :=
                          mul_le_mul hpw hu_abs (abs_nonneg _) (div_nonneg (Nat.cast_nonneg _) hsc_pos.le)
                    _ = ((ePw : ℝ) * (uL1 : ℝ)) / ((SC100 : ℝ) * (SC100 : ℝ)) := by ring
                    _ ≤ ((SC100 : ℝ) * (((ePw * uL1 + SC100 - 1) / SC100 : ℕ) : ℝ)) / ((SC100 : ℝ) * (SC100 : ℝ)) :=
                          div_le_div_of_nonneg_right hcr (mul_pos hsc_pos hsc_pos).le
                    _ = (((ePw * uL1 + SC100 - 1) / SC100 : ℕ) : ℝ) / (SC100 : ℝ) := by
                          field_simp [hsc_pos.ne']
              have heq : evalChebZ (chebMulTruncZ pw uC 20).1 w - uVal ^ (k + 1) =
                      (evalChebZ (chebMulTruncZ pw uC 20).1 w - evalChebZ pw w * uVal) +
                      (evalChebZ pw w - uVal ^ k) * uVal := by rw [pow_succ]; ring
              rw [heq, Nat.cast_add, add_div]
              have htri := abs_add_le
                  (evalChebZ (chebMulTruncZ pw uC 20).1 w - evalChebZ pw w * uVal)
                  ((evalChebZ pw w - uVal ^ k) * uVal)
              linarith only [htri, hmul, hstep]
    have hpw0 : |evalChebZ [SC100Z] w - uVal ^ 0| ≤ ((0 : ℕ) : ℝ) / (SC100 : ℝ) := by
        unfold evalChebZ; simp [Reference.mode, SC100Z, hsc_pos.ne']
    have hacc0 : |evalChebZ baseF w - (linTarget + ∑ j ∈ Finset.range 0, (((dRList i).getD j 0 : ℝ) / (SC100 : ℝ)) * uVal ^ j)| ≤
            (eBase : ℝ) / (SC100 : ℝ) := by
        simpa [Finset.sum_range_zero, add_zero] using hbase_err
    have hloop_fin := hfloop (K_DR + 1) 0 (by omega) [SC100Z] 0 baseF eBase hpw0 hacc0
    -- Tail of evalPowL (dRList i) uVal beyond K_DR!
    set rBound := (uL1 + eU) * 100 / SC100 + 1
    have huVal_rB : |uVal| ≤ (rBound : ℝ) / 100 := by
        have hlt : (uL1 + eU) * 100 < rBound * SC100 := by
            have hsc : 0 < SC100 := by unfold SC100; positivity
            have h1 := Nat.div_add_mod ((uL1 + eU) * 100) SC100
            have h2 := Nat.mod_lt ((uL1 + eU) * 100) hsc
            have h3 : rBound * SC100 = SC100 * ((uL1 + eU) * 100 / SC100) + SC100 := by unfold rBound; ring
            omega
        have h1 : (uL1 : ℝ) * 100 ≤ (rBound : ℝ) * (SC100 : ℝ) := by
            have : uL1 * 100 ≤ rBound * SC100 := by omega
            exact_mod_cast this
        calc |uVal| ≤ (uL1 : ℝ) / (SC100 : ℝ) := hu_abs
          _ ≤ (rBound : ℝ) / 100 := by rw [div_le_div_iff₀ hsc_pos (by norm_num : (0 : ℝ) < 100)]; linarith only [h1]
    set tailErr := ((dRList i).drop (K_DR + 1)).zipIdx (K_DR + 1) |>.foldl (fun acc (dk, k) =>
        acc + (dk.natAbs * (rBound ^ k) + 100 ^ k - 1) / (100 ^ k)) 0
    have htail_dR : |evalPowL (dRList i) uVal -
            ∑ j ∈ Finset.range (K_DR + 1), (((dRList i).getD j 0 : ℝ) / (SC100 : ℝ)) * uVal ^ j| ≤
            (tailErr : ℝ) / (SC100 : ℝ) := by
        unfold evalPowL; rw [evalRawL_eq_sum, Finset.sum_div]
        have hlen_ge : K_DR + 1 ≤ (dRList i).length := dRList_len_ge i
        rw [show (dRList i).length = (K_DR + 1) + ((dRList i).length - (K_DR + 1)) by omega,
            Finset.sum_range_add]
        have hcancel : (∑ x ∈ Finset.range (K_DR + 1), (((dRList i).getD x 0 : ℝ) * uVal ^ x) / (SC100 : ℝ)) =
                ∑ j ∈ Finset.range (K_DR + 1), (((dRList i).getD j 0 : ℝ) / (SC100 : ℝ)) * uVal ^ j :=
            Finset.sum_congr rfl fun j _ => by ring
        rw [hcancel, add_sub_cancel_left]
        have hfold_tail : ∀ (l : List (ℤ × ℕ)) (init : ℕ),
                l.foldl (fun acc (dk, k) => acc + (dk.natAbs * (rBound ^ k) + 100 ^ k - 1) / (100 ^ k)) init =
                init + ∑ m ∈ Finset.range l.length,
                    ((l.getD m (0, 0)).1.natAbs * (rBound ^ (l.getD m (0, 0)).2) + 100 ^ (l.getD m (0, 0)).2 - 1) /
                    (100 ^ (l.getD m (0, 0)).2) := by
            intro l; induction l with
            | nil => intro init; simp
            | cons x xs ih =>
                intro init
                simp only [List.foldl_cons, List.length_cons, Finset.sum_range_succ',
                    List.getD_cons_zero, List.getD_cons_succ, ih]; omega
        have htail_eq : tailErr = ∑ m ∈ Finset.range ((dRList i).length - (K_DR + 1)),
                (((dRList i).getD (K_DR + 1 + m) 0).natAbs * (rBound ^ (K_DR + 1 + m)) + 100 ^ (K_DR + 1 + m) - 1) /
                (100 ^ (K_DR + 1 + m)) := by
            unfold tailErr
            rw [hfold_tail, Nat.zero_add, List.length_zipIdx, List.length_drop]
            refine Finset.sum_congr rfl fun m hm => ?_
            have hm' : m < (dRList i).length - (K_DR + 1) := Finset.mem_range.mp hm
            have h1 : m < (((dRList i).drop (K_DR + 1)).zipIdx (K_DR + 1)).length := by simp; omega
            have h2 : m < ((dRList i).drop (K_DR + 1)).length := by simp; omega
            have h3 : K_DR + 1 + m < (dRList i).length := by omega
            have hget : (((dRList i).drop (K_DR + 1)).zipIdx (K_DR + 1)).getD m (0, 0) =
                    ((dRList i).getD (K_DR + 1 + m) 0, K_DR + 1 + m) := by
                rw [list_getD_eq _ _ h1, List.getElem_zipIdx, List.getElem_drop,
                    list_getD_eq _ _ h3]
            rw [hget]
        rw [htail_eq, Nat.cast_sum, Finset.sum_div]
        refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun m _ => ?_)
        set k := K_DR + 1 + m
        set dk := (dRList i).getD k 0
        rw [abs_div, abs_of_pos hsc_pos, abs_mul, abs_pow,
            abs_int_cast dk]
        refine div_le_div_of_nonneg_right ?_ hsc_pos.le
        have hp : |uVal| ^ k ≤ ((rBound : ℝ) / 100) ^ k := pow_le_pow_left₀ (abs_nonneg _) huVal_rB k
        have hceil : dk.natAbs * (rBound ^ k) ≤ 100 ^ k * ((dk.natAbs * (rBound ^ k) + 100 ^ k - 1) / (100 ^ k)) :=
            ceil_div_nat (dk.natAbs * (rBound ^ k)) (100 ^ k) (by positivity)
        have hcr : (dk.natAbs : ℝ) * (rBound : ℝ) ^ k ≤
                (100 : ℝ) ^ k * (((dk.natAbs * (rBound ^ k) + 100 ^ k - 1) / (100 ^ k) : ℕ) : ℝ) := by
            exact_mod_cast hceil
        calc (dk.natAbs : ℝ) * |uVal| ^ k
            ≤ (dk.natAbs : ℝ) * ((rBound : ℝ) / 100) ^ k := mul_le_mul_of_nonneg_left hp (Nat.cast_nonneg _)
          _ = ((dk.natAbs : ℝ) * (rBound : ℝ) ^ k) / (100 : ℝ) ^ k := by rw [div_pow]; ring
          _ ≤ ((100 : ℝ) ^ k * (((dk.natAbs * (rBound ^ k) + 100 ^ k - 1) / (100 ^ k) : ℕ) : ℝ)) / (100 : ℝ) ^ k :=
                div_le_div_of_nonneg_right hcr (by positivity)
          _ = (((dk.natAbs * (rBound ^ k) + 100 ^ k - 1) / (100 ^ k) : ℕ) : ℝ) := by
                field_simp [(show (100 : ℝ) ^ k ≠ 0 by positivity)]
    -- Assemble final triangle inequality for chebForceBandGen i uC eU!
    set fC := (chebForceBandGen i uC eU).1
    set eF := (chebForceBandGen i uC eU).2
    have hforce_eval : |evalChebZ fC w| ≤ (absSumL fC : ℝ) / (SC100 : ℝ) := abs_evalChebZ_le fC hw
    have hforce_diff : |(linTarget + evalPowL (dRList i) z_ex) - evalChebZ fC w| ≤ (eF : ℝ) / (SC100 : ℝ) := by
        have hfC_eq : fC = (chebForceLoop uC uL1 (dRList i) 20 (K_DR + 1) 0 [SC100Z] 0 baseF eBase).1 := by
            show (chebForceBandGen i uC eU).1 = _
            rw [chebForceBandGen_eq]
        have heF_eq : eF = (chebForceLoop uC uL1 (dRList i) 20 (K_DR + 1) 0 [SC100Z] 0 baseF eBase).2 + tailErr + 50 * eU := by
            show (chebForceBandGen i uC eU).2 = _
            rw [chebForceBandGen_eq]
        rw [hfC_eq, heF_eq]; simp only [Nat.cast_add, add_div]
        have heq : (linTarget + evalPowL (dRList i) z_ex) -
                evalChebZ (chebForceLoop uC uL1 (dRList i) 20 (K_DR + 1) 0 [SC100Z] 0 baseF eBase).1 w =
                (evalPowL (dRList i) z_ex - evalPowL (dRList i) uVal) +
                (evalPowL (dRList i) uVal - ∑ j ∈ Finset.range (K_DR + 1), (((dRList i).getD j 0 : ℝ) / (SC100 : ℝ)) * uVal ^ j) -
                (evalChebZ (chebForceLoop uC uL1 (dRList i) 20 (K_DR + 1) 0 [SC100Z] 0 baseF eBase).1 w -
                 (linTarget + ∑ j ∈ Finset.range (K_DR + 1), (((dRList i).getD j 0 : ℝ) / (SC100 : ℝ)) * uVal ^ j)) := by ring
        rw [heq]
        have htri1 := abs_sub
            ((evalPowL (dRList i) z_ex - evalPowL (dRList i) uVal) +
             (evalPowL (dRList i) uVal - ∑ j ∈ Finset.range (K_DR + 1), (((dRList i).getD j 0 : ℝ) / (SC100 : ℝ)) * uVal ^ j))
            (evalChebZ (chebForceLoop uC uL1 (dRList i) 20 (K_DR + 1) 0 [SC100Z] 0 baseF eBase).1 w -
             (linTarget + ∑ j ∈ Finset.range (K_DR + 1), (((dRList i).getD j 0 : ℝ) / (SC100 : ℝ)) * uVal ^ j))
        have htri2 := abs_add_le
            (evalPowL (dRList i) z_ex - evalPowL (dRList i) uVal)
            (evalPowL (dRList i) uVal - ∑ j ∈ Finset.range (K_DR + 1), (((dRList i).getD j 0 : ℝ) / (SC100 : ℝ)) * uVal ^ j)
        linarith only [htri1, htri2, hlip, htail_dR, hloop_fin]
    have hcert_le : ((absSumL fC + eF : ℕ) : ℝ) / (SC100 : ℝ) + (if i.val < 6 then 3e-18 else 1e-12) ≤ 2 * r.G i := by
        have hle := hstat_f
        have hg_eq : 2 * r.G i = (2 * (gE18Val i : ℝ)) / (10^18 : ℝ) := by
            rw [rG_eq_e18 i]; ring
        rw [hg_eq, errE18_eq i]
        have hr : ((absSumL fC + eF : ℕ) : ℝ) * (10^18 : ℝ) +
                (errE18Val i : ℝ) * (SC100 : ℝ) ≤
                2 * (gE18Val i : ℝ) * (SC100 : ℝ) := by
            have hle' : (absSumL fC + eF) * 10^18 + errE18Val i * SC100 ≤ 2 * gE18Val i * SC100 := by
                rw [gE18Val_eq_arr i, errE18Val_eq_arr i]; exact hle
            exact_mod_cast hle'
        rw [div_add_div _ _ hsc_pos.ne' (by norm_num : (10^18 : ℝ) ≠ 0),
            div_le_div_iff₀ (by positivity) (by norm_num : (0 : ℝ) < 10^18)]
        nlinarith only [hr]
    have hfin_eq : (2 / 25 : ℝ) * (small.coeff i (0 : Fin 16) + z_ex - (bandMidR i + bandHalfR i * w)) +
            Rfun1 (small.coeff i (0 : Fin 16) + z_ex) =
            evalChebZ fC w +
            ((linTarget + evalPowL (dRList i) z_ex) - evalChebZ fC w) +
            (Rfun1 (small.coeff i (0 : Fin 16) + z_ex) - evalPowL (dRList i) z_ex) := by
        unfold linTarget; ring
    rw [hfin_eq]
    have htri1 := abs_add_le
        (evalChebZ fC w + ((linTarget + evalPowL (dRList i) z_ex) - evalChebZ fC w))
        (Rfun1 (small.coeff i (0 : Fin 16) + z_ex) - evalPowL (dRList i) z_ex)
    have htri2 := abs_add_le (evalChebZ fC w) ((linTarget + evalPowL (dRList i) z_ex) - evalChebZ fC w)
    push_cast at hcert_le; rw [add_div] at hcert_le
    linarith only [htri1, htri2, hforce_eval, hforce_diff, hR1_err, hcert_le]


theorem twice_integrated_taylor_K {f f' f'' : ℝ → ℝ} {s u G K : ℝ}
        (hfs : f s = 0)
        (hd1 : ∀ t, HasDerivAt f (f' t) t)
        (hd2 : ∀ t, HasDerivAt f' (f'' t) t)
        (hstat : |f' s| ≤ 2 * G)
        (hconv : ∀ t ∈ [[s, u]], 2 * K ≤ f'' t) :
        K * (u - s)^2 ≤ f u + 2 * G * |u - s| := by
    let h (t : ℝ) := f t - f' s * (t - s) - K * (t - s)^2
    let h' (t : ℝ) := f' t - f' s - 2 * K * (t - s)
    have hh1 (t : ℝ) : HasDerivAt h (h' t) t := by
        have h1 : HasDerivAt (fun x => f' s * (x - s)) (f' s) t := by
            have := ((hasDerivAt_id t).sub_const s).const_mul (f' s); simpa using this
        have h2 : HasDerivAt (fun x => K * (x - s)^2) (2 * K * (t - s)) t := by
            have := (((hasDerivAt_id t).sub_const s).pow 2).const_mul K
            exact this.congr_deriv (by simp [pow_one]; ring)
        exact ((hd1 t).sub h1).sub h2
    have hh2 (t : ℝ) : HasDerivAt h' (f'' t - 2 * K) t := by
        have h1 : HasDerivAt (fun x => 2 * K * (x - s)) (2 * K) t := by
            have := ((hasDerivAt_id t).sub_const s).const_mul (2 * K); simpa using this
        exact ((hd2 t).sub_const (f' s)).sub h1
    have hhs : h s = 0 := by simp [h, hfs]
    have hh's : h' s = 0 := by simp [h']
    have hhu : 0 ≤ h u := by
        rcases le_total s u with hsu | hus
        · have hmono' : MonotoneOn h' (Icc s u) := monotoneOn_of_deriv_nonneg (convex_Icc s u)
              (fun x _ => (hh2 x).continuousAt.continuousWithinAt)
              (fun x _ => (hh2 x).differentiableAt.differentiableWithinAt)
              (fun x hx => by
                  rw [interior_Icc] at hx
                  rw [(hh2 x).deriv]
                  have hx' : x ∈ [[s, u]] := by rw [uIcc_of_le hsu]; exact Ioo_subset_Icc_self hx
                  linarith only [hconv x hx'])
          have hmono : MonotoneOn h (Icc s u) := monotoneOn_of_deriv_nonneg (convex_Icc s u)
              (fun x _ => (hh1 x).continuousAt.continuousWithinAt)
              (fun x _ => (hh1 x).differentiableAt.differentiableWithinAt)
              (fun x hx => by
                  rw [interior_Icc] at hx
                  rw [(hh1 x).deriv, ← hh's]
                  exact hmono' ⟨le_rfl, hsu⟩ (Ioo_subset_Icc_self hx) hx.1.le)
          rw [← hhs]; exact hmono ⟨le_rfl, hsu⟩ ⟨hsu, le_rfl⟩ hsu
        · have hmono' : MonotoneOn h' (Icc u s) := monotoneOn_of_deriv_nonneg (convex_Icc u s)
              (fun x _ => (hh2 x).continuousAt.continuousWithinAt)
              (fun x _ => (hh2 x).differentiableAt.differentiableWithinAt)
              (fun x hx => by
                  rw [interior_Icc] at hx
                  rw [(hh2 x).deriv]
                  have hx' : x ∈ [[s, u]] := by rw [uIcc_of_ge hus]; exact Ioo_subset_Icc_self hx
                  linarith only [hconv x hx'])
          have hanti : AntitoneOn h (Icc u s) := antitoneOn_of_deriv_nonpos (convex_Icc u s)
              (fun x _ => (hh1 x).continuousAt.continuousWithinAt)
              (fun x _ => (hh1 x).differentiableAt.differentiableWithinAt)
              (fun x hx => by
                  rw [interior_Icc] at hx
                  rw [(hh1 x).deriv, ← hh's]
                  exact hmono' (Ioo_subset_Icc_self hx) ⟨hus, le_rfl⟩ hx.2.le)
          rw [← hhs]; exact hanti ⟨le_rfl, hus⟩ ⟨hus, le_rfl⟩ hus
    have hprod : -(2 * G * |u - s|) ≤ f' s * (u - s) := by
        have h1 : |f' s * (u - s)| ≤ 2 * G * |u - s| := by
            rw [abs_mul]; exact mul_le_mul_of_nonneg_right hstat (abs_nonneg _)
        exact (abs_le.mp h1).1
    unfold h at hhu; linarith

private theorem twice_integrated_taylor {f f' f'' : ℝ → ℝ} {s u G : ℝ}
        (hfs : f s = 0)
        (hd1 : ∀ t, HasDerivAt f (f' t) t)
        (hd2 : ∀ t, HasDerivAt f' (f'' t) t)
        (hstat : |f' s| ≤ 2 * G)
        (hconv : ∀ t ∈ [[s, u]], 2 ≤ f'' t) :
        (u - s)^2 ≤ f u + 2 * G * |u - s| := by
    simpa using twice_integrated_taylor_K (K := 1) hfs hd1 hd2 hstat (by simpa using hconv)

-- Box containment for X.box small.R i x u -> |u - small.coeff i 0| <= radNum i / 100
private theorem ref_curve_diff_c0 :
        ∀ k : Reference.Index,
            |Reference.curves k 0 0 - Reference.curves k 0 2 + Reference.curves k 0 4 -
                Trial.curves ⟨6 + k.val, by omega⟩ 0| +
            (∑ j : Fin 15, |Reference.curves k j.succ 0 - Reference.curves k j.succ 2 +
                Reference.curves k j.succ 4|) ≤ 140000000000000 := by
    decide +kernel

theorem narrow_part_subset {X : Layout 6} (hX : narrow.accepts X) (i : Fin 7) {x : ℝ}
        (hx : x ∈ part X.cuts small.R i) :
        x ∈ Icc ((bandLE15 i : ℝ) / (E15N : ℝ)) ((bandRE15 i : ℝ) / (E15N : ℝ)) := by
    have h0 : X.cuts 0 ∈ Icc (3.294624623518283 - 1e-7 : ℝ) (3.294624623518283 + 1e-7) := hX.1 0
    have h1 : X.cuts 1 ∈ Icc (9.963610305449927 - 1e-7 : ℝ) (9.963610305449927 + 1e-7) := hX.1 1
    have h2 : X.cuts 2 ∈ Icc (16.872317120805644 - 1e-7 : ℝ) (16.872317120805644 + 1e-7) := hX.1 2
    have h3 : X.cuts 3 ∈ Icc (24.168841239096252 - 1e-7 : ℝ) (24.168841239096252 + 1e-7) := hX.1 3
    have h4 : X.cuts 4 ∈ Icc (31.972097192235628 - 0.00004 : ℝ) (31.972097192235628 + 0.00004) := hX.1 4
    have h5 : X.cuts 5 ∈ Icc (40.312 : ℝ) 40.432 := hX.1 5
    fin_cases i
    · change x ∈ Ioo 0 (X.cuts 0) at hx
      unfold bandLE15 bandRE15 E15N; norm_num [Matrix.cons_val]; constructor <;> linarith [hx.1, hx.2, h0.2]
    · change x ∈ Ioo (X.cuts 0) (X.cuts 1) at hx
      unfold bandLE15 bandRE15 E15N; norm_num [Matrix.cons_val]; constructor <;> linarith [hx.1, hx.2, h0.1, h1.2]
    · change x ∈ Ioo (X.cuts 1) (X.cuts 2) at hx
      unfold bandLE15 bandRE15 E15N; norm_num [Matrix.cons_val]; constructor <;> linarith [hx.1, hx.2, h1.1, h2.2]
    · change x ∈ Ioo (X.cuts 2) (X.cuts 3) at hx
      unfold bandLE15 bandRE15 E15N; norm_num [Matrix.cons_val]; constructor <;> linarith [hx.1, hx.2, h2.1, h3.2]
    · change x ∈ Ioo (X.cuts 3) (X.cuts 4) at hx
      unfold bandLE15 bandRE15 E15N; norm_num [Matrix.cons_val]; constructor <;> linarith [hx.1, hx.2, h3.1, h4.2]
    · change x ∈ Ioo (X.cuts 4) (X.cuts 5) at hx
      unfold bandLE15 bandRE15 E15N; norm_num [Matrix.cons_val]; constructor <;> linarith [hx.1, hx.2, h4.1, h5.2]
    · change x ∈ Ioo (X.cuts 5) 47.55 at hx
      unfold bandLE15 bandRE15 E15N; norm_num [Matrix.cons_val]; constructor <;> linarith [hx.1, hx.2, h5.1]

theorem narrow_box_rad {X : Layout 6} (hX : narrow.accepts X) (i : Fin 7) {x u : ℝ}
        (hx : x ∈ part X.cuts small.R i) (hu : X.box small.R i x u) :
        |u - small.coeff i (0 : Fin 16)| ≤ (radNum i : ℝ) / 100 := by
    by_cases hi : i.val < 6
    · set k : Reference.Index := ⟨i.val, hi⟩
      set v := stop X.cuts small.R i
      set a := if i.val = 0 then -v else start X.cuts i
      have hbox : |u - Reference.signal k 0 (nominal k a v x)| ≤
              profileRadius k (nominal k a v x) := by
          simpa [Layout.box, hi, k, a, v] using hu
      have hpr : profileRadius k (nominal k a v x) ≤ 0.0034 := by
          unfold profileRadius; split_ifs <;> norm_num
      have h0 : X.cuts 0 ∈ Icc (3.294624623518283 - 1e-7 : ℝ) (3.294624623518283 + 1e-7) := hX.1 0
      have h1 : X.cuts 1 ∈ Icc (9.963610305449927 - 1e-7 : ℝ) (9.963610305449927 + 1e-7) := hX.1 1
      have h2 : X.cuts 2 ∈ Icc (16.872317120805644 - 1e-7 : ℝ) (16.872317120805644 + 1e-7) := hX.1 2
      have h3 : X.cuts 3 ∈ Icc (24.168841239096252 - 1e-7 : ℝ) (24.168841239096252 + 1e-7) := hX.1 3
      have h4 : X.cuts 4 ∈ Icc (31.972097192235628 - 0.00004 : ℝ) (31.972097192235628 + 0.00004) := hX.1 4
      have h5 : X.cuts 5 ∈ Icc (40.312 : ℝ) 40.432 := hX.1 5
      have hxa : x ∈ Icc a v := by
          by_cases h0i : i.val = 0
          · have hi0 : i = 0 := Fin.ext h0i
            have hs : start X.cuts i = 0 := by simp [hi0, start]
            have hv0 : 0 < v := by linarith [hx.1, hx.2, hs]
            simp only [a, h0i, if_true]; exact ⟨by linarith [hx.1, hs], hx.2.le⟩
          · simp only [a, h0i, if_false]; exact ⟨hx.1.le, hx.2.le⟩
      have hlo : Reference.prev k 0 < Reference.base k := by
          have hgen : ∀ m : Reference.Index, Reference.prev m 0 < Reference.base m := by
              intro m; fin_cases m <;> simp [Reference.prev, Reference.cut_zero, Reference.base] <;> norm_num
          exact hgen k
      have huv_span : a < v ∧ Reference.base k - Reference.prev k 0 - 1 < v - a := by
          have hv_eq : v = X.cuts k := by
              have hk_cs : k.castSucc = i := Fin.ext rfl
              unfold v stop; rw [← hk_cs]; exact Fin.snoc_castSucc _ _ _
          have ha_eq : a = if k.val = 0 then -X.cuts 0 else X.cuts ⟨k.val - 1, by omega⟩ := by
              unfold a
              by_cases h0k : k.val = 0
              · have hi0 : i.val = 0 := h0k
                have hk0 : k = 0 := Fin.ext h0k
                rw [if_pos hi0, if_pos h0k, hv_eq, hk0]
              · have hi0 : i.val ≠ 0 := h0k
                rw [if_neg hi0, if_neg h0k]
                have his : i = (⟨k.val - 1, by omega⟩ : Fin 6).succ := Fin.ext (by simp [k]; omega)
                conv_lhs => rw [his]
                unfold start; exact Fin.cons_succ _ _ _
          rw [hv_eq, ha_eq]
          have hk_gen : ∀ m : Reference.Index,
                  (if m.val = 0 then -X.cuts 0 else X.cuts ⟨m.val - 1, by omega⟩) < X.cuts m ∧
                  Reference.base m - Reference.prev m 0 - 1 <
                  X.cuts m - (if m.val = 0 then -X.cuts 0 else X.cuts ⟨m.val - 1, by omega⟩) := by
              rintro ⟨mv, hmv⟩
              match mv, hmv with
              | 0, _ =>
                  change -X.cuts 0 < X.cuts 0 ∧ Reference.base 0 - Reference.prev 0 0 - 1 < X.cuts 0 - -X.cuts 0
                  simp [Reference.prev, Reference.cut_zero, Reference.base]
                  norm_num; constructor <;> linarith [h0.1, h0.2]
              | 1, _ =>
                  change X.cuts 0 < X.cuts 1 ∧ Reference.base 1 - Reference.prev 1 0 - 1 < X.cuts 1 - X.cuts 0
                  simp [Reference.prev, Reference.cut_zero, Reference.base]
                  norm_num; constructor <;> linarith [h0.1, h0.2, h1.1, h1.2]
              | 2, _ =>
                  change X.cuts 1 < X.cuts 2 ∧ Reference.base 2 - Reference.prev 2 0 - 1 < X.cuts 2 - X.cuts 1
                  simp [Reference.prev, Reference.cut_zero, Reference.base]
                  norm_num; constructor <;> linarith [h1.1, h1.2, h2.1, h2.2]
              | 3, _ =>
                  change X.cuts 2 < X.cuts 3 ∧ Reference.base 3 - Reference.prev 3 0 - 1 < X.cuts 3 - X.cuts 2
                  simp [Reference.prev, Reference.cut_zero, Reference.base]
                  norm_num; constructor <;> linarith [h2.1, h2.2, h3.1, h3.2]
              | 4, _ =>
                  change X.cuts 3 < X.cuts 4 ∧ Reference.base 4 - Reference.prev 4 0 - 1 < X.cuts 4 - X.cuts 3
                  simp [Reference.prev, Reference.cut_zero, Reference.base]
                  norm_num; constructor <;> linarith [h3.1, h3.2, h4.1, h4.2]
              | 5, _ =>
                  change X.cuts 4 < X.cuts 5 ∧ Reference.base 5 - Reference.prev 5 0 - 1 < X.cuts 5 - X.cuts 4
                  simp [Reference.prev, Reference.cut_zero, Reference.base]
                  norm_num; constructor <;> linarith [h4.1, h4.2, h5.1, h5.2]
          exact hk_gen k
      have hz_mem : nominal k a v x ∈ Icc (Reference.prev k 0) (Reference.base k) := by
          unfold nominal; dsimp only
          by_cases hk0 : k = 0
          · rw [if_pos hk0]
            have hd : 0 < v - a := sub_pos.mpr huv_span.1
            have q0 : 0 ≤ (x - a) / (v - a) := div_nonneg (sub_nonneg.mpr hxa.1) hd.le
            have q1 : (x - a) / (v - a) ≤ 1 := (div_le_one hd).mpr (sub_le_sub_right hxa.2 _)
            have hba : 0 < Reference.base k - Reference.prev k 0 := sub_pos.mpr hlo
            rw [mul_div_right_comm]; constructor <;> nlinarith
          · rw [if_neg hk0]
            set w := a + (Reference.base k - Reference.prev k 0 - 1)
            have hwv : 0 < v - w := by unfold w; linarith [huv_span.2]
            split
            · next hxw => constructor <;> linarith [hxa.1, hxw]
            · next hxw =>
                have h1' : (v - x) / (v - w) ≤ 1 := (div_le_one hwv).mpr (by linarith)
                have h0' : 0 ≤ (v - x) / (v - w) := div_nonneg (sub_nonneg.mpr hxa.2) hwv.le
                have hba1 : (1 : ℝ) ≤ Reference.base k - Reference.prev k 0 := by
                    have hgen : ∀ m : Reference.Index, (1 : ℝ) ≤ Reference.base m - Reference.prev m 0 := by
                        intro m; fin_cases m <;> simp [Reference.prev, Reference.cut_zero, Reference.base] <;> norm_num
                    exact hgen k
                constructor <;> linarith
      set z := nominal k a v x
      have hw1 : |2 * (z - Reference.prev k 0) / (Reference.cut k 0 - Reference.prev k 0) - 1| ≤ 1 := by
          rw [Reference.cut_zero]
          have hd : 0 < Reference.base k - Reference.prev k 0 := sub_pos.mpr hlo
          have q0 : 0 ≤ (z - Reference.prev k 0) / (Reference.base k - Reference.prev k 0) :=
              div_nonneg (sub_nonneg.mpr hz_mem.1) hd.le
          have q1 : (z - Reference.prev k 0) / (Reference.base k - Reference.prev k 0) ≤ 1 :=
              (div_le_one hd).mpr (sub_le_sub_right hz_mem.2 _)
          rw [mul_div_assoc, abs_le]; constructor <;> linarith
      have hsig_diff : |Reference.signal k 0 z - small.coeff i (0 : Fin 16)| ≤ 0.14 := by
          have hph (c : Fin 6 → ℤ) : Reference.phasePoly c 0 = ((c 0 - c 2 + c 4 : ℤ) : ℝ) / 10^15 := by
              unfold Reference.phasePoly; push_cast; ring
          unfold Reference.signal; dsimp only
          rw [Fin.sum_univ_succ]
          simp only [Reference.mode, mul_one]
          have hc0 : small.coeff i (0 : Fin 16) = (Trial.curves ⟨6 + k.val, by omega⟩ 0 : ℝ) / 10^15 := by
              unfold small; rfl
          rw [hc0, add_sub_right_comm]
          refine (abs_add_le _ _).trans ?_
          have hterm0 : |Reference.phasePoly (Reference.curves k 0) 0 -
                  (Trial.curves ⟨6 + k.val, by omega⟩ 0 : ℝ) / 10^15| =
                  (|Reference.curves k 0 0 - Reference.curves k 0 2 + Reference.curves k 0 4 -
                      Trial.curves ⟨6 + k.val, by omega⟩ 0| : ℤ) / (10^15 : ℝ) := by
              rw [hph, ← sub_div, abs_div, abs_of_pos (by norm_num : (0 : ℝ) < 10^15)]
              push_cast; rfl
          have hrest : |∑ j : Fin 15, Reference.phasePoly (Reference.curves k j.succ) 0 *
                  Reference.mode (2 * (z - Reference.prev k 0) / (Reference.cut k 0 - Reference.prev k 0) - 1) j.succ| ≤
                  ((∑ j : Fin 15, |Reference.curves k j.succ 0 - Reference.curves k j.succ 2 +
                      Reference.curves k j.succ 4| : ℤ) : ℝ) / (10^15 : ℝ) := by
              refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
              have hle : (∑ j : Fin 15, |Reference.phasePoly (Reference.curves k j.succ) 0 *
                      Reference.mode _ j.succ|) ≤ ∑ j : Fin 15, |Reference.phasePoly (Reference.curves k j.succ) 0| :=
                  Finset.sum_le_sum fun j _ => by
                      rw [abs_mul]; exact mul_le_of_le_one_right (abs_nonneg _) (abs_mode_le hw1 _)
              refine hle.trans_eq ?_
              simp only [hph, abs_div, abs_of_pos (by norm_num : (0 : ℝ) < 10^15), ← Finset.sum_div]
              push_cast; rfl
          rw [hterm0]
          have hcert : ((|Reference.curves k 0 0 - Reference.curves k 0 2 + Reference.curves k 0 4 -
                  Trial.curves ⟨6 + k.val, by omega⟩ 0| +
                  ∑ j : Fin 15, |Reference.curves k j.succ 0 - Reference.curves k j.succ 2 +
                      Reference.curves k j.succ 4| : ℤ) : ℝ) ≤ 140000000000000 := by
              exact_mod_cast ref_curve_diff_c0 k
          push_cast at hcert
          have hcert_div := div_le_div_of_nonneg_right hcert (by norm_num : (0 : ℝ) ≤ 10^15)
          rw [add_div] at hcert_div
          push_cast at hrest ⊢
          linarith [hrest, hcert_div]
      have hrad15 : (radNum i : ℝ) / 100 = 0.15 := by
          rcases i with ⟨iv, hiv⟩; dsimp only at hi
          match iv, hi with | 0, _ | 1, _ | 2, _ | 3, _ | 4, _ | 5, _ => norm_num [radNum]
      rw [hrad15]
      have htri := abs_add_le (u - Reference.signal k 0 z) (Reference.signal k 0 z - small.coeff i (0 : Fin 16))
      rw [sub_add_sub_cancel] at htri; linarith
    · have hi6 : i = 6 := Fin.ext (by omega)
      subst hi6
      have hbox : u ∈ Icc (X.outgoing 6) (X.outgoing 6 + (x - X.cuts 5) / 23) := by
          simpa [Layout.box, start] using hu
      have hout : X.outgoing 6 ∈ Icc (44.441 : ℝ) 44.709 := hX.2 6
      have hc5 : X.cuts 5 ∈ Icc (40.312 : ℝ) 40.432 := hX.1 5
      have hx6 : x ∈ Ioo (X.cuts 5) 47.55 := hx
      have hc6 : small.coeff 6 (0 : Fin 16) = 44.718960195615008 := by
          rw [small_coeff_eq_e15]
          have hc : Trial.curves ⟨6 + (6 : Fin 7).val, by omega⟩ 0 = 44718960195615008 := by decide
          rw [hc]; unfold E15N; norm_num
      rw [hc6, abs_le]
      norm_num [radNum]
      constructor <;> linarith [hbox.1, hbox.2, hout.1, hout.2, hc5.1, hc5.2, hx6.1, hx6.2]

theorem score_lower_of_dd {X : Layout 6} (hX : narrow.accepts X) (i : Fin 7) {x u K : ℝ}
        (hx : x ∈ part X.cuts small.R i)
        (hK : ∀ t ∈ [[small.curve i x, u]], 2 * K ≤ (2 / 25 : ℝ) + Rfun2 t) :
        K * (u - small.curve i x)^2 ≤ small.score r i x u := by
    have hx_band := narrow_part_subset hX i hx
    have ⟨_, hstat⟩ := stationarity_band i hx_band
    unfold Model.score
    let f (t : ℝ) := small.priceDiff i x t
    let f' (t : ℝ) := (2 / 25 : ℝ) * (t - x) + Rfun1 t
    let f'' (t : ℝ) := (2 / 25 : ℝ) + Rfun2 t
    have hfs : f (small.curve i x) = 0 := by unfold f Model.priceDiff Model.bill; ring
    have hd1 (t : ℝ) : HasDerivAt f (f' t) t := by
        unfold f f' Model.priceDiff
        have heq : (fun y => price small.h small.g x y - small.bill i x) =
                (fun y => (y - x)^2 / 25 + Rfun y - small.bill i x) :=
            funext fun y => by rw [price_eq_move_add_Rfun]; unfold Frozen.move; ring
        rw [heq]
        have h1 : HasDerivAt (fun y => (y - x)^2 / 25) ((2 / 25 : ℝ) * (t - x)) t := by
            have := (((hasDerivAt_id t).sub_const x).pow 2).div_const 25
            exact this.congr_deriv (by simp [pow_one]; ring)
        exact ((h1.add (hasDerivAt_Rfun t)).sub_const _).congr_deriv (by ring)
    have hd2 (t : ℝ) : HasDerivAt f' (f'' t) t := by
        unfold f' f''
        have h1 : HasDerivAt (fun y => (2 / 25 : ℝ) * (y - x)) (2 / 25 : ℝ) t := by
            have := ((hasDerivAt_id t).sub_const x).const_mul (2 / 25 : ℝ); simpa using this
        exact h1.add (hasDerivAt_Rfun1 t)
    exact twice_integrated_taylor_K hfs hd1 hd2 hstat hK

private theorem quadratic {X : Layout 6} (hX : narrow.accepts X) (_ : valid X.cuts small.R) :
        ∀ i x, x ∈ part X.cuts small.R i → ∀ u, X.box small.R i x u →
            (u - small.curve i x)^2 ≤ small.score r i x u := by
    intro i x hx u hu
    have hx_band := narrow_part_subset hX i hx
    have ⟨hs_rad, hstat⟩ := stationarity_band i hx_band
    have hu_rad := narrow_box_rad hX i hx hu
    unfold Model.score
    let f (t : ℝ) := small.priceDiff i x t
    let f' (t : ℝ) := (2 / 25 : ℝ) * (t - x) + Rfun1 t
    let f'' (t : ℝ) := (2 / 25 : ℝ) + Rfun2 t
    have hfs : f (small.curve i x) = 0 := by unfold f Model.priceDiff Model.bill; ring
    have hd1 (t : ℝ) : HasDerivAt f (f' t) t := by
        unfold f f' Model.priceDiff
        have heq : (fun y => price small.h small.g x y - small.bill i x) =
                (fun y => (y - x)^2 / 25 + Rfun y - small.bill i x) :=
            funext fun y => by rw [price_eq_move_add_Rfun]; unfold Frozen.move; ring
        rw [heq]
        have h1 : HasDerivAt (fun y => (y - x)^2 / 25) ((2 / 25 : ℝ) * (t - x)) t := by
            have := (((hasDerivAt_id t).sub_const x).pow 2).div_const 25
            exact this.congr_deriv (by simp [pow_one]; ring)
        exact ((h1.add (hasDerivAt_Rfun t)).sub_const _).congr_deriv (by ring)
    have hd2 (t : ℝ) : HasDerivAt f' (f'' t) t := by
        unfold f' f''
        have h1 : HasDerivAt (fun y => (2 / 25 : ℝ) * (y - x)) (2 / 25 : ℝ) t := by
            have := ((hasDerivAt_id t).sub_const x).const_mul (2 / 25 : ℝ); simpa using this
        exact h1.add (hasDerivAt_Rfun1 t)
    have hconv : ∀ t ∈ [[small.curve i x, u]], 2 ≤ f'' t := by
        intro t ht
        have ht_rad : |t - small.coeff i (0 : Fin 16)| ≤ (radNum i : ℝ) / 100 := by
            have hmin : min (small.curve i x) u ≤ t := ht.1
            have hmax : t ≤ max (small.curve i x) u := ht.2
            rw [abs_le]
            constructor
            · have : min (small.curve i x) u - small.coeff i (0 : Fin 16) ≥ -((radNum i : ℝ) / 100) := by
                  rcases min_cases (small.curve i x) u with ⟨h, _⟩ | ⟨h, _⟩ <;> rw [h]
                  · exact (abs_le.mp hs_rad).1
                  · exact (abs_le.mp hu_rad).1
              linarith
            · have : max (small.curve i x) u - small.coeff i (0 : Fin 16) ≤ (radNum i : ℝ) / 100 := by
                  rcases max_cases (small.curve i x) u with ⟨h, _⟩ | ⟨h, _⟩ <;> rw [h]
                  · exact (abs_le.mp hs_rad).2
                  · exact (abs_le.mp hu_rad).2
              linarith
        have h := convexity_band i ht_rad
        rwa [add_sub_cancel] at h
    exact twice_integrated_taylor hfs hd1 hd2 hstat hconv


/-! ### Leaf 13: `steep` (`2 * r.c k * sourcePDF z ≤ deriv (small.fee k) z`) -/

private theorem mode_cosh (t : ℝ) (n : ℕ) : Reference.mode (Real.cosh t) n = Real.cosh ((n : ℝ) * t) := by
    induction n using Nat.strong_induction_on with
    | h n ih =>
        match n with
        | 0 => simp [Reference.mode]
        | 1 => simp [Reference.mode]
        | k + 2 =>
            simp only [Reference.mode, ih (k + 1) (by omega), ih k (by omega)]
            push_cast
            have h1 := Real.cosh_add ((k : ℝ) * t + t) t
            have h2 := Real.cosh_sub ((k : ℝ) * t + t) t
            have heq1 : ((k : ℝ) + 2) * t = ((k : ℝ) * t + t) + t := by ring
            have heq2 : (k : ℝ) * t = ((k : ℝ) * t + t) - t := by ring
            have heq3 : ((k : ℝ) + 1) * t = (k : ℝ) * t + t := by ring
            rw [heq1, heq3, h1]; rw [heq2, h2]; ring

private theorem mode_neg_symm (x : ℝ) (n : ℕ) : Reference.mode (-x) n = (-1 : ℝ) ^ n * Reference.mode x n := by
    induction n using Nat.strong_induction_on with
    | h n ih =>
        match n with
        | 0 => simp [Reference.mode]
        | 1 => simp [Reference.mode]
        | k + 2 =>
            simp only [Reference.mode, ih (k + 1) (by omega), ih k (by omega)]
            rw [pow_succ, pow_succ]; ring

private theorem mode_deriv_ext_bound (m : ℕ) {w : ℝ} (hw : |w| ≤ 1.02) :
        |deriv (fun x => Reference.mode x m) w| ≤ (m : ℝ) ^ 2 * (5 / 4 : ℝ) ^ m := by
    by_cases hw1 : |w| ≤ 1
    · have h1 := mode_deriv_bound m hw1
      have hpow : (1 : ℝ) ≤ (5 / 4 : ℝ) ^ m := one_le_pow₀ (by norm_num)
      nlinarith [sq_nonneg (m : ℝ)]
    · push_neg at hw1
      have hneg_deriv (x : ℝ) : deriv (fun u => Reference.mode u m) (-x) =
              -((-1 : ℝ) ^ m) * deriv (fun u => Reference.mode u m) x := by
          have h1 : HasDerivAt (fun u => Reference.mode (-u) m)
                  (deriv (fun u => Reference.mode u m) (-x) * (-1)) x :=
              (((Cal.mode_smooth m).differentiable (by simp)) (-x)).hasDerivAt.comp x (hasDerivAt_id x).neg
          have h2 : HasDerivAt (fun u => (-1 : ℝ) ^ m * Reference.mode u m)
                  ((-1 : ℝ) ^ m * deriv (fun u => Reference.mode u m) x) x :=
              (((Cal.mode_smooth m).differentiable (by simp)) x).hasDerivAt.const_mul _
          have hfun : (fun u => Reference.mode (-u) m) = (fun u => (-1 : ℝ) ^ m * Reference.mode u m) :=
              funext fun u => mode_neg_symm u m
          rw [hfun] at h1
          linarith [h1.unique h2]
      have hpos_case : ∀ x : ℝ, 1 < x → x ≤ 1.02 →
              |deriv (fun u => Reference.mode u m) x| ≤ (m : ℝ) ^ 2 * (5 / 4 : ℝ) ^ m := by
          intro x hx1 hx2
          set t := Real.log (x + Real.sqrt (x^2 - 1))
          have hx2_pos : 0 < x^2 - 1 := by nlinarith
          have hsq_pos : 0 < Real.sqrt (x^2 - 1) := Real.sqrt_pos.mpr hx2_pos
          have hsum_pos : 0 < x + Real.sqrt (x^2 - 1) := by linarith
          have hprod : (x + Real.sqrt (x^2 - 1)) * (x - Real.sqrt (x^2 - 1)) = 1 := by
              have := Real.sq_sqrt hx2_pos.le; nlinarith
          have hexp_t : Real.exp t = x + Real.sqrt (x^2 - 1) := Real.exp_log hsum_pos
          have hexp_nt : Real.exp (-t) = x - Real.sqrt (x^2 - 1) := by
              rw [Real.exp_neg, hexp_t]; exact inv_eq_of_mul_eq_one_right hprod
          have hcosh : Real.cosh t = x := by rw [Real.cosh_eq, hexp_t, hexp_nt]; ring
          have hsinh : Real.sinh t = Real.sqrt (x^2 - 1) := by rw [Real.sinh_eq, hexp_t, hexp_nt]; ring
          have ht_pos : 0 < t := by
              rw [← Real.exp_lt_exp, Real.exp_zero, hexp_t]; linarith
          have hexp_le : Real.exp t ≤ 5 / 4 := by
              rw [hexp_t]
              have hsq : Real.sqrt (x^2 - 1) ≤ 0.23 := by
                  rw [Real.sqrt_le_left (by norm_num)]; nlinarith
              linarith
          have h1 : HasDerivAt (fun s => Reference.mode (Real.cosh s) m)
                  (deriv (fun u => Reference.mode u m) (Real.cosh t) * Real.sinh t) t :=
              (((Cal.mode_smooth m).differentiable (by simp)) (Real.cosh t)).hasDerivAt.comp t (Real.hasDerivAt_cosh t)
          have h2 : HasDerivAt (fun s => Real.cosh ((m : ℝ) * s)) (Real.sinh ((m : ℝ) * t) * (m : ℝ)) t := by
              have hc := ((hasDerivAt_id t).const_mul (m : ℝ))
              simpa using (Real.hasDerivAt_cosh ((m : ℝ) * t)).comp t hc
          have hfun : (fun s => Reference.mode (Real.cosh s) m) = (fun s => Real.cosh ((m : ℝ) * s)) :=
              funext fun s => mode_cosh s m
          rw [hfun] at h1
          have heq := h1.unique h2
          have hsh_pos : 0 < Real.sinh t := by rw [hsinh]; exact hsq_pos
          have hd : deriv (fun u => Reference.mode u m) x = (m : ℝ) * Real.sinh ((m : ℝ) * t) / Real.sinh t := by
              rw [← hcosh]; field_simp [hsh_pos.ne']; linarith
          rw [hd, abs_div, abs_mul, abs_of_nonneg (Nat.cast_nonneg m), abs_of_pos hsh_pos, div_le_iff₀ hsh_pos]
          have hsh_k : ∀ k : ℕ, 0 ≤ Real.sinh ((k : ℝ) * t) ∧
                  Real.sinh ((k : ℝ) * t) ≤ (k : ℝ) * (5 / 4 : ℝ) ^ k * Real.sinh t := by
              intro k; induction k with
              | zero => simp
              | succ k ih =>
                  have hch_k : Real.cosh ((k : ℝ) * t) ≤ (5 / 4 : ℝ) ^ k := by
                      rw [Real.cosh_eq]
                      have h1 : Real.exp ((k : ℝ) * t) ≤ (5 / 4 : ℝ) ^ k := by
                          rw [Real.exp_nat_mul]
                          exact pow_le_pow_left₀ (Real.exp_pos t).le hexp_le k
                      have h2 : Real.exp (-((k : ℝ) * t)) ≤ 1 := Real.exp_le_one_iff.mpr (by nlinarith)
                      have h3 : (1 : ℝ) ≤ (5 / 4 : ℝ) ^ k := one_le_pow₀ (by norm_num)
                      linarith
                  have hch_t : Real.cosh t ≤ 5 / 4 := by rw [hcosh]; linarith
                  rw [Nat.cast_succ, add_mul, one_mul, Real.sinh_add]
                  have hch_nn : 0 ≤ Real.cosh ((k : ℝ) * t) := (Real.cosh_pos _).le
                  have hcht_nn : 0 ≤ Real.cosh t := (Real.cosh_pos _).le
                  constructor
                  · exact add_nonneg (mul_nonneg ih.1 hcht_nn) (mul_nonneg hch_nn hsh_pos.le)
                  · have t1 : Real.sinh ((k : ℝ) * t) * Real.cosh t ≤
                            ((k : ℝ) * (5 / 4 : ℝ) ^ k * Real.sinh t) * (5 / 4) :=
                        mul_le_mul ih.2 hch_t hcht_nn (by positivity)
                    have t2 : Real.cosh ((k : ℝ) * t) * Real.sinh t ≤ (5 / 4 : ℝ) ^ k * Real.sinh t :=
                        mul_le_mul_of_nonneg_right hch_k hsh_pos.le
                    have h3 : (5 / 4 : ℝ) ^ k ≤ (5 / 4 : ℝ) ^ (k + 1) := by
                        rw [pow_succ]; nlinarith [pow_nonneg (by norm_num : (0 : ℝ) ≤ 5 / 4) k]
                    rw [pow_succ] at *
                    nlinarith [hsh_pos]
          rw [abs_of_nonneg (hsh_k m).1]
          have := mul_le_mul_of_nonneg_left (hsh_k m).2 (Nat.cast_nonneg m)
          linarith [show (m : ℝ) * ((m : ℝ) * (5 / 4 : ℝ) ^ m * Real.sinh t) =
              (m : ℝ) ^ 2 * (5 / 4 : ℝ) ^ m * Real.sinh t by ring]
      rcases le_or_gt 0 w with hw0 | hw0
      · rw [abs_of_nonneg hw0] at hw1 hw
        exact hpos_case w hw1 hw
      · rw [abs_of_neg hw0] at hw1 hw
        have h1 := hpos_case (-w) hw1 hw
        have h2 := hneg_deriv (-w)
        rw [neg_neg] at h2
        rw [h2, abs_mul, abs_neg, abs_pow, abs_neg, abs_one, one_pow, one_mul]
        exact h1

private def curveDerivTerm (i : Fin 7) (m : ℕ) : ℕ :=
    if hm : m < 15 then
        let j := m + 1
        let cj := (Trial.curves ⟨6 + i.val, by omega⟩ ⟨j, by omega⟩).natAbs
        cj * j * j * (5 ^ j) * (4 ^ (15 - j))
    else 0

private def curveDerivCheck : Bool :=
    (List.finRange 7).all fun i =>
        let span := (rRefE15 i - lRefE15 i).natAbs
        let sumN := (List.range 15).foldl (fun acc m => acc + curveDerivTerm i m) 0
        decide (2 * 200 * sumN ≤ 9 * span * (4 ^ 15))

set_option maxHeartbeats 4000000 in
private theorem check_curveDeriv_ok : curveDerivCheck = true := by decide +kernel

private theorem small_curve_deriv_bound (i : Fin 7) {x : ℝ}
        (hx : x ∈ Icc ((bandLE15 i : ℝ) / (E15N : ℝ)) ((bandRE15 i : ℝ) / (E15N : ℝ))) :
        |deriv (small.curve i) x| ≤ 0.045 := by
    have hcert := (List.all_eq_true.mp check_curveDeriv_ok) i (List.mem_finRange i)
    simp only [decide_eq_true_eq] at hcert
    have hl : Fin.cons (α := fun _ => ℝ) small.first small.cuts i = (lRefE15 i : ℝ) / (E15N : ℝ) := by
        rcases i with ⟨i, hi⟩
        match i, hi with
        | 0, _ => change small.first = _; rw [small_first_eq]; norm_num [lRefE15, E15N, Matrix.cons_val]
        | 1, _ => change small.cuts 0 = _; rw [small_cuts_eq_e15]; norm_num [cutE15, lRefE15, E15N, Matrix.cons_val]
        | 2, _ => change small.cuts 1 = _; rw [small_cuts_eq_e15]; norm_num [cutE15, lRefE15, E15N, Matrix.cons_val]
        | 3, _ => change small.cuts 2 = _; rw [small_cuts_eq_e15]; norm_num [cutE15, lRefE15, E15N, Matrix.cons_val]
        | 4, _ => change small.cuts 3 = _; rw [small_cuts_eq_e15]; norm_num [cutE15, lRefE15, E15N, Matrix.cons_val]
        | 5, _ => change small.cuts 4 = _; rw [small_cuts_eq_e15]; norm_num [cutE15, lRefE15, E15N, Matrix.cons_val]
        | 6, _ => change small.cuts 5 = _; rw [small_cuts_eq_e15]; norm_num [cutE15, lRefE15, E15N, Matrix.cons_val]
    have hr : stop small.cuts small.last i = (rRefE15 i : ℝ) / (E15N : ℝ) := by
        rcases i with ⟨i, hi⟩
        match i, hi with
        | 0, _ => change small.cuts 0 = _; rw [small_cuts_eq_e15]; norm_num [cutE15, rRefE15, E15N, Matrix.cons_val]
        | 1, _ => change small.cuts 1 = _; rw [small_cuts_eq_e15]; norm_num [cutE15, rRefE15, E15N, Matrix.cons_val]
        | 2, _ => change small.cuts 2 = _; rw [small_cuts_eq_e15]; norm_num [cutE15, rRefE15, E15N, Matrix.cons_val]
        | 3, _ => change small.cuts 3 = _; rw [small_cuts_eq_e15]; norm_num [cutE15, rRefE15, E15N, Matrix.cons_val]
        | 4, _ => change small.cuts 4 = _; rw [small_cuts_eq_e15]; norm_num [cutE15, rRefE15, E15N, Matrix.cons_val]
        | 5, _ => change small.cuts 5 = _; rw [small_cuts_eq_e15]; norm_num [cutE15, rRefE15, E15N, Matrix.cons_val]
        | 6, _ => change small.last = _; rw [small_last_eq]; norm_num [rRefE15, E15N, Matrix.cons_val]
    have harg_le : |small.arg i x| ≤ 1.02 := by
        unfold Model.arg; dsimp only; rw [hl, hr]
        rcases i with ⟨iv, hiv⟩
        match iv, hiv with
        | 0, _ | 1, _ | 2, _ | 3, _ | 4, _ | 5, _ | 6, _ =>
            unfold bandLE15 bandRE15 E15N at hx
            unfold lRefE15 rRefE15 E15N
            norm_num at hx ⊢
            rw [abs_le]; constructor <;> linarith [hx.1, hx.2]
    have hspan_pos : (0 : ℝ) < ((rRefE15 i - lRefE15 i : ℤ) : ℝ) / (E15N : ℝ) := by
        have : 0 < rRefE15 i - lRefE15 i := by fin_cases i <;> decide
        have hrp : (0 : ℝ) < ((rRefE15 i - lRefE15 i : ℤ) : ℝ) := by exact_mod_cast this
        have hE : (0 : ℝ) < (E15N : ℝ) := by norm_num [E15N]
        positivity
    have harg_deriv : HasDerivAt (small.arg i) (2 / (((rRefE15 i - lRefE15 i : ℤ) : ℝ) / (E15N : ℝ))) x := by
        have hfun : small.arg i = fun t => 2 * (t - (lRefE15 i : ℝ) / (E15N : ℝ)) /
                (((rRefE15 i - lRefE15 i : ℤ) : ℝ) / (E15N : ℝ)) - 1 := by
            funext t; unfold Model.arg; dsimp only; rw [hl, hr]
            have hden : (rRefE15 i : ℝ) / (E15N : ℝ) - (lRefE15 i : ℝ) / (E15N : ℝ) =
                    ((rRefE15 i - lRefE15 i : ℤ) : ℝ) / (E15N : ℝ) := by push_cast; ring
            rw [hden]
        rw [hfun]
        have h1 := (((hasDerivAt_id x).sub_const ((lRefE15 i : ℝ) / (E15N : ℝ))).const_mul 2).div_const (((rRefE15 i - lRefE15 i : ℤ) : ℝ) / (E15N : ℝ))
        exact (h1.sub_const 1).congr_deriv (by simp)
    have hcurve_d : HasDerivAt (small.curve i)
            ((2 / (((rRefE15 i - lRefE15 i : ℤ) : ℝ) / (E15N : ℝ))) *
             ∑ j : Fin 15, small.coeff i j.succ * deriv (fun u => Reference.mode u j.succ) (small.arg i x)) x := by
        have hfun : small.curve i = fun t => ∑ j : Fin 16, small.coeff i j * Reference.mode (small.arg i t) j := rfl
        rw [hfun]
        have hsum : HasDerivAt (fun t => ∑ j : Fin 16, small.coeff i j * Reference.mode (small.arg i t) j)
                (∑ j : Fin 16, small.coeff i j * (deriv (fun u => Reference.mode u j) (small.arg i x) *
                    (2 / (((rRefE15 i - lRefE15 i : ℤ) : ℝ) / (E15N : ℝ))))) x := by
            refine HasDerivAt.fun_sum fun j _ => ?_
            have hm := (((Cal.mode_smooth j.val).differentiable (by simp)) (small.arg i x)).hasDerivAt.comp x harg_deriv
            exact hm.const_mul _
        refine hsum.congr_deriv ?_
        rw [Fin.sum_univ_succ]
        have hd0 : deriv (fun u => Reference.mode u 0) (small.arg i x) = 0 := by
            have : (fun u => Reference.mode u 0) = fun _ => (1 : ℝ) := funext fun _ => rfl
            rw [this, deriv_const]
        rw [Fin.val_zero, hd0, zero_mul, mul_zero, zero_add, Finset.mul_sum]
        refine Finset.sum_congr rfl fun j _ => by ring
    rw [hcurve_d.deriv, abs_mul, abs_of_pos (div_pos (by norm_num) hspan_pos)]
    have hsum_le : |∑ j : Fin 15, small.coeff i j.succ * deriv (fun u => Reference.mode u j.succ) (small.arg i x)| ≤
            ∑ m ∈ Finset.range 15, (if hm : m < 15 then
                ((Trial.curves ⟨6 + i.val, by omega⟩ ⟨m + 1, by omega⟩).natAbs : ℝ) / (E15N : ℝ) *
                (((m + 1 : ℕ) : ℝ)^2 * (5 / 4 : ℝ) ^ (m + 1)) else 0) := by
        refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
        have h1 : (∑ j : Fin 15, |small.coeff i j.succ * deriv (fun u => Reference.mode u j.succ) (small.arg i x)|) =
                ∑ m ∈ Finset.range 15, if hm : m < 15 then
                    |small.coeff i (⟨m + 1, by omega⟩ : Fin 16) * deriv (fun u => Reference.mode u (m + 1)) (small.arg i x)| else 0 := by
            rw [← Fin.sum_univ_eq_sum_range]
            exact Finset.sum_congr rfl fun j _ => by rw [dif_pos j.isLt]; rfl
        rw [h1]
        refine Finset.sum_le_sum fun m hm => ?_
        have hm15 : m < 15 := Finset.mem_range.mp hm
        rw [dif_pos hm15, dif_pos hm15, abs_mul]
        have hc : |small.coeff i (⟨m + 1, by omega⟩ : Fin 16)| =
                ((Trial.curves ⟨6 + i.val, by omega⟩ ⟨m + 1, by omega⟩).natAbs : ℝ) / (E15N : ℝ) := by
            rw [small_coeff_eq_e15, abs_div, abs_of_pos (by norm_num [E15N] : (0 : ℝ) < E15N), abs_int_cast]
        rw [hc]
        exact mul_le_mul_of_nonneg_left (mode_deriv_ext_bound (m + 1) harg_le) (by positivity)
    have hfold_eq : ∀ (n : ℕ),
            ((List.range n).foldl (fun acc m => acc + curveDerivTerm i m) 0 : ℕ) =
            ∑ m ∈ Finset.range n, curveDerivTerm i m := by
        intro n; induction n with
        | zero => simp
        | succ n ih =>
            rw [List.range_succ, List.foldl_append, List.foldl_cons, List.foldl_nil, ih, Finset.sum_range_succ]
    have hsum_cast : (∑ m ∈ Finset.range 15, (if hm : m < 15 then
                ((Trial.curves ⟨6 + i.val, by omega⟩ ⟨m + 1, by omega⟩).natAbs : ℝ) / (E15N : ℝ) *
                (((m + 1 : ℕ) : ℝ)^2 * (5 / 4 : ℝ) ^ (m + 1)) else 0)) =
            (((List.range 15).foldl (fun acc m => acc + curveDerivTerm i m) 0 : ℕ) : ℝ) / ((E15N : ℝ) * (4 ^ 15 : ℝ)) := by
        rw [hfold_eq 15, Nat.cast_sum, Finset.sum_div]
        refine Finset.sum_congr rfl fun m hm => ?_
        have hm15 : m < 15 := Finset.mem_range.mp hm
        rw [dif_pos hm15]
        unfold curveDerivTerm; rw [dif_pos hm15]; dsimp only
        have h4 : (4 : ℝ) ^ (m + 1) * (4 : ℝ) ^ (15 - (m + 1)) = (4 : ℝ) ^ 15 := by
            rw [← pow_add, show m + 1 + (15 - (m + 1)) = 15 by omega]
        simp only [Nat.cast_mul, Nat.cast_pow, Nat.cast_ofNat, div_pow]
        rw [← h4]; field_simp [(show (E15N : ℝ) ≠ 0 by norm_num [E15N])]
    have hspan_nat : ((rRefE15 i - lRefE15 i).natAbs : ℝ) = ((rRefE15 i - lRefE15 i : ℤ) : ℝ) := by
        have hpos : 0 ≤ rRefE15 i - lRefE15 i := by fin_cases i <;> decide
        have h1 : ((rRefE15 i - lRefE15 i).natAbs : ℤ) = rRefE15 i - lRefE15 i := Int.natAbs_of_nonneg hpos
        rw [← Int.cast_natCast, h1]
    have hcert_r : 2 * 200 * (((List.range 15).foldl (fun acc m => acc + curveDerivTerm i m) 0 : ℕ) : ℝ) ≤
            9 * ((rRefE15 i - lRefE15 i : ℤ) : ℝ) * (4 ^ 15 : ℝ) := by
        rw [← hspan_nat]; exact_mod_cast hcert
    have h1 := mul_le_mul_of_nonneg_left (hsum_le.trans_eq hsum_cast) (div_pos (by norm_num : (0 : ℝ) < 2) hspan_pos).le
    refine h1.trans ?_
    have hE_pos : (0 : ℝ) < (E15N : ℝ) := by norm_num [E15N]
    have hden_pos : (0 : ℝ) < ((rRefE15 i - lRefE15 i : ℤ) : ℝ) := by
        have : 0 < rRefE15 i - lRefE15 i := by fin_cases i <;> decide
        exact_mod_cast this
    field_simp [hE_pos.ne', hden_pos.ne']
    linarith

private def cutLoE15 (k : Fin 6) : ℕ := match k.val with
    | 0 => 3294624523518283 | 1 => 9963610205449927 | 2 => 16872317020805644 | 3 => 24168841139096252 | 4 => 31972057192235628 | _ => 40312000000000000
private def cutHiE15 (k : Fin 6) : ℕ := match k.val with
    | 0 => 3294624723518283 | 1 => 9963610405449927 | 2 => 16872317220805644 | 3 => 24168841339096252 | 4 => 31972137192235628 | _ => 40432000000000000
private def expLoCutsHi24 (k : Fin 6) : ℕ := match k.val with
    | 0 => 804856711922072181679570 | 1 => 137315982606957887373191 | 2 => 3367779570235165155469 | 3 => 8438908012456275609 | 4 => 1321829834447201 | _ => 7672400317
private def gE18Arr (i : Fin 7) : ℕ := gE18Val i

set_option maxHeartbeats 10000000 in
private theorem check_exp_cut_lo : ∀ k : Fin 6,
        10^24 * ScalarIntegrals.Fixed.decay (cutLoE15 k * cutLoE15 k) (50 * 10^30) + 10^24 * 10^21 ≤
            expLoCutsHi24 k * ScalarIntegrals.Fixed.scale := by
    decide +kernel

private theorem phi0_le_d16 : phi 0 ≤ (3989422804014327 : ℝ) / 10^16 := by
    have h1 := (abs_le.mp phi0_approx).2
    have h2 : (phi0_100 : ℝ) / (SC100 : ℝ) + 1e-20 ≤ (3989422804014327 : ℝ) / 10^16 := by
        unfold phi0_100 SC100; norm_num
    linarith

private theorem sourcePDF_cutLo_le (k : Fin 6) :
        sourcePDF ((cutLoE15 k : ℝ) / (E15N : ℝ)) ≤
            ((3989422804014327 : ℝ) / (5 * 10^16)) * ((expLoCutsHi24 k : ℝ) / (10^24 : ℝ)) := by
    have hpdf : sourcePDF ((cutLoE15 k : ℝ) / (E15N : ℝ)) =
            (phi 0 / 5) * Real.exp (-((((cutLoE15 k : ℝ) / (E15N : ℝ))^2) / 50)) := by
        unfold sourcePDF phi gaussianPDFReal
        simp only [sub_zero, NNReal.coe_ofNat, NNReal.coe_one, mul_one, zero_pow (by norm_num : 2 ≠ 0),
            zero_div, neg_zero, Real.exp_zero, mul_one]
        have hsq : Real.sqrt (2 * Real.pi * 25) = 5 * Real.sqrt (2 * Real.pi) := by
            rw [Real.sqrt_mul (by positivity), show (25 : ℝ) = 5^2 by norm_num, Real.sqrt_sq (by norm_num)]; ring
        rw [hsq]; ring
    rw [hpdf]
    have hexp : Real.exp (-((((cutLoE15 k : ℝ) / (E15N : ℝ))^2) / 50)) ≤ (expLoCutsHi24 k : ℝ) / (10^24 : ℝ) := by
        refine exp_hi_of (a := cutLoE15 k * cutLoE15 k) (b := 50 * 10^30) (hi := expLoCutsHi24 k) (d := 24)
            (by positivity) ?_ (check_exp_cut_lo k)
        unfold E15N; push_cast; ring
    have hphi5 : phi 0 / 5 ≤ (3989422804014327 : ℝ) / (5 * 10^16) := by
        have := phi0_le_d16; linarith
    exact mul_le_mul hphi5 hexp (Real.exp_pos _).le (by norm_num)

private def check_steep_cert : Bool :=
    (List.finRange 6).all fun k =>
        let sL0 := Trial.curves ⟨6 + k.val, by omega⟩ 0 + tieZL k
        let sR0 := Trial.curves ⟨7 + k.val, by omega⟩ 0 + tieZR k
        let radK := max (cutE15 k - (cutLoE15 k : ℤ)).natAbs ((cutHiE15 k : ℤ) - cutE15 k).natAbs
        -- gap >= (sR0 - sL0)/10^15 - 2 * 0.045 * radK / 10^15 = (100*(sR0 - sL0) - 9*radK) / 10^17
        let gap17 : ℤ := 100 * (sR0 - sL0) - 9 * (radK : ℤ)
        -- 2/25 * gap17 / 10^17 = 8 * gap17 / 10^19
        -- force err = 2 * 0.045 * (G_k + G_{k+1}) = 9 * (gE18 k + gE18 (k+1)) / 10^20
        -- RHS = (80 * gap17 - 9 * (gE18 k + gE18 (k+1))) / 10^20
        -- LHS = 2 * (rootE5 k)^2 * 3989422804014327 * expLoCutsHi24 k / (5 * 10^50)
        -- Multiply both by 5 * 10^50:
        let lhs50 : ℤ := 2 * ((rootE5 k : ℤ) ^ 2) * 3989422804014327 * (expLoCutsHi24 k : ℤ)
        let rhs50 : ℤ := 5 * (10^30 : ℤ) * (80 * gap17 - 9 * ((gE18Arr k.castSucc + gE18Arr k.succ : ℕ) : ℤ))
        decide (lhs50 ≤ rhs50)

set_option maxHeartbeats 4000000 in
private theorem check_steep_ok : check_steep_cert = true := by decide +kernel

private theorem hasDerivAt_bill (i : Fin 7) (z : ℝ) :
        HasDerivAt (small.bill i)
            (((2 / 25 : ℝ) * (small.curve i z - z) + Rfun1 (small.curve i z)) * deriv (small.curve i) z -
             (2 / 25 : ℝ) * (small.curve i z - z)) z := by
    have heq : small.bill i = fun x => (small.curve i x - x)^2 / 25 + Rfun (small.curve i x) :=
        funext fun x => by unfold Model.bill; rw [price_eq_move_add_Rfun]; unfold Frozen.move; ring
    rw [heq]
    have hs := (small.smooth i z).hasDerivAt
    have h1 : HasDerivAt (fun x => (small.curve i x - x)^2 / 25)
            ((2 / 25 : ℝ) * (small.curve i z - z) * (deriv (small.curve i) z - 1)) z := by
        have := ((hs.sub (hasDerivAt_id z)).pow 2).div_const 25
        exact this.congr_deriv (by simp only [Pi.sub_apply, id_eq, Nat.cast_ofNat, Nat.reduceSub, pow_one]; ring)
    have h2 : HasDerivAt (fun x => Rfun (small.curve i x))
            (Rfun1 (small.curve i z) * deriv (small.curve i) z) z :=
        (hasDerivAt_Rfun (small.curve i z)).comp z hs
    exact (h1.add h2).congr_deriv (by ring)

private theorem steep {X : Layout 6} (hX : narrow.accepts X) (_ : valid X.cuts small.R) :
        ∀ k z, z ∈ [[small.cuts k, X.cuts k]] →
            2 * r.c k * sourcePDF z ≤ deriv (small.fee k) z := by
    intro k z hz
    have hcert := (List.all_eq_true.mp check_steep_ok) k (List.mem_finRange k)
    simp only [decide_eq_true_eq] at hcert
    have hcut_in : X.cuts k ∈ Icc ((cutLoE15 k : ℝ) / (E15N : ℝ)) ((cutHiE15 k : ℝ) / (E15N : ℝ)) := by
        have h0 : X.cuts 0 ∈ Icc (3.294624623518283 - 1e-7 : ℝ) (3.294624623518283 + 1e-7) := hX.1 0
        have h1 : X.cuts 1 ∈ Icc (9.963610305449927 - 1e-7 : ℝ) (9.963610305449927 + 1e-7) := hX.1 1
        have h2 : X.cuts 2 ∈ Icc (16.872317120805644 - 1e-7 : ℝ) (16.872317120805644 + 1e-7) := hX.1 2
        have h3 : X.cuts 3 ∈ Icc (24.168841239096252 - 1e-7 : ℝ) (24.168841239096252 + 1e-7) := hX.1 3
        have h4 : X.cuts 4 ∈ Icc (31.972097192235628 - 0.00004 : ℝ) (31.972097192235628 + 0.00004) := hX.1 4
        have h5 : X.cuts 5 ∈ Icc (40.312 : ℝ) 40.432 := hX.1 5
        rcases k with ⟨kv, hkv⟩
        match kv, hkv with
        | 0, _ => unfold cutLoE15 cutHiE15 E15N; norm_num [Matrix.cons_val]; exact ⟨by linarith [h0.1], by linarith [h0.2]⟩
        | 1, _ => unfold cutLoE15 cutHiE15 E15N; norm_num [Matrix.cons_val]; exact ⟨by linarith [h1.1], by linarith [h1.2]⟩
        | 2, _ => change X.cuts 2 ∈ _; unfold cutLoE15 cutHiE15 E15N; norm_num; exact ⟨by linarith [h2.1], by linarith [h2.2]⟩
        | 3, _ => change X.cuts 3 ∈ _; unfold cutLoE15 cutHiE15 E15N; norm_num; exact ⟨by linarith [h3.1], by linarith [h3.2]⟩
        | 4, _ => change X.cuts 4 ∈ _; unfold cutLoE15 cutHiE15 E15N; norm_num; exact ⟨by linarith [h4.1], by linarith [h4.2]⟩
        | 5, _ => change X.cuts 5 ∈ _; unfold cutLoE15 cutHiE15 E15N; norm_num; exact ⟨by linarith [h5.1], by linarith [h5.2]⟩
    have hsc_in : small.cuts k ∈ Icc ((cutLoE15 k : ℝ) / (E15N : ℝ)) ((cutHiE15 k : ℝ) / (E15N : ℝ)) := by
        rw [small_cuts_eq_e15 k]
        rcases k with ⟨kv, hkv⟩
        match kv, hkv with
        | 0, _ | 1, _ | 2, _ | 3, _ | 4, _ | 5, _ =>
            norm_num [cutE15, cutLoE15, cutHiE15, E15N, Matrix.cons_val]
    have hz_in : z ∈ Icc ((cutLoE15 k : ℝ) / (E15N : ℝ)) ((cutHiE15 k : ℝ) / (E15N : ℝ)) :=
        uIcc_subset_Icc hsc_in hcut_in hz
    have hsubL : Icc ((cutLoE15 k : ℝ) / (E15N : ℝ)) ((cutHiE15 k : ℝ) / (E15N : ℝ)) ⊆
            Icc ((bandLE15 k.castSucc : ℝ) / (E15N : ℝ)) ((bandRE15 k.castSucc : ℝ) / (E15N : ℝ)) := by
        intro t ht
        rcases k with ⟨kv, hkv⟩
        match kv, hkv with
        | 0, _ | 1, _ | 2, _ | 3, _ | 4, _ | 5, _ =>
            unfold cutLoE15 cutHiE15 E15N at ht; unfold bandLE15 bandRE15 E15N
            norm_num [Matrix.cons_val] at ht ⊢; constructor <;> linarith [ht.1, ht.2]
    have hsubR : Icc ((cutLoE15 k : ℝ) / (E15N : ℝ)) ((cutHiE15 k : ℝ) / (E15N : ℝ)) ⊆
            Icc ((bandLE15 k.succ : ℝ) / (E15N : ℝ)) ((bandRE15 k.succ : ℝ) / (E15N : ℝ)) := by
        intro t ht
        rcases k with ⟨kv, hkv⟩
        match kv, hkv with
        | 0, _ | 1, _ | 2, _ | 3, _ | 4, _ | 5, _ =>
            unfold cutLoE15 cutHiE15 E15N at ht; unfold bandLE15 bandRE15 E15N
            norm_num [Matrix.cons_val] at ht ⊢; constructor <;> linarith [ht.1, ht.2]
    have hstatL := (stationarity_band k.castSucc (hsubL hz_in)).2
    have hstatR := (stationarity_band k.succ (hsubR hz_in)).2
    have hdL := small_curve_deriv_bound k.castSucc (hsubL hz_in)
    have hdR := small_curve_deriv_bound k.succ (hsubR hz_in)
    have hmvt (i : Fin 7) (hsub : Icc ((cutLoE15 k : ℝ) / (E15N : ℝ)) ((cutHiE15 k : ℝ) / (E15N : ℝ)) ⊆
            Icc ((bandLE15 i : ℝ) / (E15N : ℝ)) ((bandRE15 i : ℝ) / (E15N : ℝ))) :
            |small.curve i z - small.curve i (small.cuts k)| ≤ 0.045 * |z - small.cuts k| := by
        by_cases hzeq : z = small.cuts k
        · subst hzeq; simp
        · have hbound (a b : ℝ) (hab : a < b)
                  (ha : a ∈ Icc ((cutLoE15 k : ℝ) / (E15N : ℝ)) ((cutHiE15 k : ℝ) / (E15N : ℝ)))
                  (hb : b ∈ Icc ((cutLoE15 k : ℝ) / (E15N : ℝ)) ((cutHiE15 k : ℝ) / (E15N : ℝ))) :
                  |small.curve i b - small.curve i a| ≤ 0.045 * (b - a) := by
              obtain ⟨c, hc, hslope⟩ := exists_hasDerivAt_eq_slope (small.curve i) (deriv (small.curve i)) hab
                  (fun t _ => (small.cont i).continuousAt.continuousWithinAt)
                  (fun t _ => (small.smooth i t).hasDerivAt)
              have hc_in : c ∈ Icc ((cutLoE15 k : ℝ) / (E15N : ℝ)) ((cutHiE15 k : ℝ) / (E15N : ℝ)) :=
                  ⟨ha.1.trans hc.1.le, hc.2.le.trans hb.2⟩
              have hdc := small_curve_deriv_bound i (hsub hc_in)
              have heq_s : small.curve i b - small.curve i a = deriv (small.curve i) c * (b - a) := by
                  have hne : b - a ≠ 0 := by linarith
                  field_simp [hne] at hslope; linarith
              rw [heq_s, abs_mul, abs_of_pos (sub_pos.mpr hab)]
              exact mul_le_mul_of_nonneg_right hdc (sub_pos.mpr hab).le
          rcases lt_or_gt_of_ne hzeq with h | h
          · rw [abs_sub_comm z _, abs_of_pos (sub_pos.mpr h), abs_sub_comm]
            exact hbound z (small.cuts k) h hz_in hsc_in
          · rw [abs_of_pos (sub_pos.mpr h)]
            exact hbound (small.cuts k) z h hsc_in hz_in
    have hmvL := hmvt k.castSucc hsubL
    have hmvR := hmvt k.succ hsubR
    set radK := max (cutE15 k - (cutLoE15 k : ℤ)).natAbs ((cutHiE15 k : ℤ) - cutE15 k).natAbs
    have hz_dist : |z - small.cuts k| ≤ (radK : ℝ) / (E15N : ℝ) := by
        rw [small_cuts_eq_e15 k, abs_le]
        have hlo_d : (cutE15 k - (cutLoE15 k : ℤ)) ≤ (radK : ℤ) := by
            have : (cutE15 k - (cutLoE15 k : ℤ)).natAbs ≤ radK := le_max_left _ _
            omega
        have hhi_d : ((cutHiE15 k : ℤ) - cutE15 k) ≤ (radK : ℤ) := by
            have : ((cutHiE15 k : ℤ) - cutE15 k).natAbs ≤ radK := le_max_right _ _
            omega
        have hlo_r : ((cutE15 k : ℝ) - (cutLoE15 k : ℝ)) ≤ (radK : ℝ) := by exact_mod_cast hlo_d
        have hhi_r : ((cutHiE15 k : ℝ) - (cutE15 k : ℝ)) ≤ (radK : ℝ) := by exact_mod_cast hhi_d
        have hE : (0 : ℝ) < (E15N : ℝ) := by norm_num [E15N]
        constructor
        · have h1 := div_le_div_of_nonneg_right hlo_r hE.le
          rw [sub_div] at h1; linarith only [hz_in.1, h1]
        · have h2 := div_le_div_of_nonneg_right hhi_r hE.le
          rw [sub_div] at h2; linarith only [hz_in.2, h2]
    have hfee_d : deriv (small.fee k) z =
            (2 / 25 : ℝ) * (small.curve k.succ z - small.curve k.castSucc z) +
            ((2 / 25 : ℝ) * (small.curve k.castSucc z - z) + Rfun1 (small.curve k.castSucc z)) * deriv (small.curve k.castSucc) z -
            ((2 / 25 : ℝ) * (small.curve k.succ z - z) + Rfun1 (small.curve k.succ z)) * deriv (small.curve k.succ) z := by
        have h := (hasDerivAt_bill k.castSucc z).sub (hasDerivAt_bill k.succ z)
        have hfun : small.fee k = small.bill k.castSucc - small.bill k.succ := rfl
        rw [hfun, h.deriv]; ring
    rw [hfee_d]
    have hpdf_mono : sourcePDF z ≤ sourcePDF ((cutLoE15 k : ℝ) / (E15N : ℝ)) := by
        have hnn : 0 ≤ (cutLoE15 k : ℝ) / (E15N : ℝ) := by positivity
        exact sourcePDF_mono hnn hz_in.1
    have hpdf_hi := hpdf_mono.trans (sourcePDF_cutLo_le k)
    have hrc_eq : r.c k = ((rootE5 k : ℝ) / 10^5)^2 := rc_eq_rootE5 k
    have hlhs_le : 2 * r.c k * sourcePDF z ≤
            (2 * ((rootE5 k : ℝ)^2) * 3989422804014327 * (expLoCutsHi24 k : ℝ)) / (5 * (10^50 : ℝ)) := by
        rw [hrc_eq]
        refine (mul_le_mul_of_nonneg_left hpdf_hi (by positivity)).trans_eq ?_; ring
    set gap17 : ℤ := 100 * ((Trial.curves ⟨7 + k.val, by omega⟩ 0 + tieZR k) -
            (Trial.curves ⟨6 + k.val, by omega⟩ 0 + tieZL k)) - 9 * (radK : ℤ)
    have hgap_ge : (gap17 : ℝ) / (10^17 : ℝ) ≤ small.curve k.succ z - small.curve k.castSucc z := by
        have hL0 := small_curve_cut_left k
        have hR0 := small_curve_cut_right k
        have hcL : small.coeff k.castSucc (0 : Fin 16) = (Trial.curves ⟨6 + k.val, by omega⟩ 0 : ℝ) / (E15N : ℝ) := small_coeff_eq_e15 k.castSucc 0
        have hcR : small.coeff k.succ (0 : Fin 16) = (Trial.curves ⟨7 + k.val, by omega⟩ 0 : ℝ) / (E15N : ℝ) := by
            rw [small_coeff_eq_e15]; congr 3; exact Fin.ext (by simp; omega)
        have hmvL' : small.curve k.castSucc z - small.curve k.castSucc (small.cuts k) ≤ 0.045 * ((radK : ℝ) / (E15N : ℝ)) := by
            linarith [(abs_le.mp hmvL).2]
        have hmvR' : -(0.045 * ((radK : ℝ) / (E15N : ℝ))) ≤ small.curve k.succ z - small.curve k.succ (small.cuts k) := by
            linarith [(abs_le.mp hmvR).1]
        rw [hL0, hcL] at hmvL'; rw [hR0, hcR] at hmvR'
        unfold gap17; unfold E15N at hmvL' hmvR'; push_cast; linarith
    have hfL_err : |((2 / 25 : ℝ) * (small.curve k.castSucc z - z) + Rfun1 (small.curve k.castSucc z)) *
            deriv (small.curve k.castSucc) z| ≤ 0.09 * r.G k.castSucc := by
        rw [abs_mul]
        calc _ ≤ (2 * r.G k.castSucc) * 0.045 := mul_le_mul hstatL hdL (abs_nonneg _) (by linarith only [rG_nonneg k.castSucc])
          _ = 0.09 * r.G k.castSucc := by ring
    have hfR_err : |((2 / 25 : ℝ) * (small.curve k.succ z - z) + Rfun1 (small.curve k.succ z)) *
            deriv (small.curve k.succ) z| ≤ 0.09 * r.G k.succ := by
        rw [abs_mul]
        calc _ ≤ (2 * r.G k.succ) * 0.045 := mul_le_mul hstatR hdR (abs_nonneg _) (by linarith only [rG_nonneg k.succ])
          _ = 0.09 * r.G k.succ := by ring
    have hg_eq : 0.09 * r.G k.castSucc + 0.09 * r.G k.succ =
            9 * ((gE18Arr k.castSucc + gE18Arr k.succ : ℕ) : ℝ) / (10^20 : ℝ) := by
        rw [rG_eq_e18 k.castSucc, rG_eq_e18 k.succ]; unfold gE18Arr; push_cast; ring
    have hcert_r : (2 * ((rootE5 k : ℝ)^2) * 3989422804014327 * (expLoCutsHi24 k : ℝ)) / (5 * (10^50 : ℝ)) ≤
            (2 / 25 : ℝ) * ((gap17 : ℝ) / (10^17 : ℝ)) - 9 * ((gE18Arr k.castSucc + gE18Arr k.succ : ℕ) : ℝ) / (10^20 : ℝ) := by
        have hr : 2 * ((rootE5 k : ℝ)^2) * 3989422804014327 * (expLoCutsHi24 k : ℝ) ≤
                5 * (10^30 : ℝ) * (80 * (gap17 : ℝ) - 9 * ((gE18Arr k.castSucc + gE18Arr k.succ : ℕ) : ℝ)) := by
            exact_mod_cast hcert
        linarith
    linarith only [hlhs_le, hgap_ge, (abs_le.mp hfL_err).1, (abs_le.mp hfR_err).2, hg_eq, hcert_r]


theorem first_ties (X : Layout 6) (_ : narrow.accepts X) (_ : valid X.cuts small.R) :
        ∀ k, |small.fee k (small.cuts k)| ≤ 2 * r.H k := ties

theorem first_quadratic (X : Layout 6) (hX : narrow.accepts X) (hv : valid X.cuts small.R) :
        ∀ i x, x ∈ part X.cuts small.R i → ∀ u, X.box small.R i x u →
            (u - small.curve i x)^2 ≤ small.score r i x u := quadratic hX hv

theorem first_steep (X : Layout 6) (hX : narrow.accepts X) (hv : valid X.cuts small.R) :
        ∀ k z, z ∈ [[small.cuts k, X.cuts k]] →
            2 * r.c k * sourcePDF z ≤ deriv (small.fee k) z := steep hX hv

end
end Witsenhausen.Anchor.Discharge.ValueFirstPrice
