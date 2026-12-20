import Discharge.CoreStart
import Discharge.Normal
import Discharge.Series

/-! Stationarity of the phase-zero reference curves.

The source quadrature and the packed Gaussian sums below specialize the
certificates from ScalarIntegrals to the six reference bands. The observation
lattice starts at -11. The extra common exponential in each block keeps
all the geometric ratios and their initial values in the unit interval.
-/

open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace Witsenhausen.Anchor.Discharge.CoreStartBase

open Frozen

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

namespace Source
/- A rounded 72-point Gauss rule. Only its monomial discrepancies and the
locations and weights below are used. The node generator is outside the
trust boundary. -/
private def unit : ℤ := 10^89

private def nodeList : List (ℤ × ℤ) :=
    [(-99944993445296264218185381764720819194303776394249847125012853586272624613367009601642475,
      141151639397343413571906171709048182833703195267548145838113316823493865957211958634377),
      (-99710287164272907846596653635227148142356241463383340684981222052987949020379815168281013,
      328316977466749580190051290237988359823071781861954630903622863187975396966268272255880),
      (-99288495101680190822810384090338051728703681200372299627821358509444521682746006715157191,
      515143601879088690825063475802335592854806742050500307242729889818196563398991132518331),
      (-98680315237583046580807339245460223606149075983667554233062774740164926425429322753240883,
      701027232186186329608132445567622581487516765270516992421281770860513377631049449013359),
      (-97886877855723377179618672995517478240860078515144474473952130688522659449992993810061256,
      885599607370615338395741352752975711654079341890774524505374308066953937138402462383677),
      (-96909669799878042592217093964428382178343421305524731475550227797059159753132862260823898,
      1068510816535189715895830768752297668477149362350386938036010110647519759614357174837941),
      (-95750524757769822566420330579685058776140113744281612565193240772898201341320122953889002,
      1249416561987375776778289136268610311932006205781234510501035979942412412306836181002604),
      (-94411618527253796500718097633072791938460833333760375780395158808663332920534659732803818,
      1427976905455419326655529295827919623183611909849797148902131304935168945506907369679542),
      (-92895464588091801057222379911871446739161884998693842276804305763389258039668090068726159,
      1603856495028515521816121217887276445649651771062734795792816336234007251635983031537269),
      (-91204909268867146992302984651383133351726543757177566541712591406157965822567443142915694,
      1776725078920065359435979545882641780572982257840819441610884524292299754527417519709439),
      (-89343126358809125619589704568611043668697429772027198482617736353335564092485182802388841,
      1946258086329427804301723141531633495923724928498231361367909661626274060772956397884427),
      (-87313611129877890528170816980532848377788232416253300202675823602250230355174841060009626,
      2112137221644055350981951970033962053790032954013742438795776286789150817842635768710057),
      (-85120173765443785111195000087711577285008459400748526127439211444651383892920834745943914,
      2274051055503575445593134306345836666763047526380818801633588164916090750079052820146678),
      (-82766932202275431461656018973524940143195326966844547659867852075968852606663953284981985,
      2431695606441916432634714217577027049004301788054138070802109671745024911156174699529543),
      (-80258304396929185202700296106316977581499273602836933404579457222961772398917876662550261,
      2584774910065589028389772259245042405750958573304585451376796767498668003389906790746840),
      (-77599000029998256214219668381360941887139010503474890321132142098979672924341743300212572,
      2733001573895093443379624824313227283068050238697383415139889318717770110488561266401709),
      (-74794011663283239067080599453847693484056281677903740130872935801731638538597071858472827,
      2876097316470176109512501371003770770861579951692169465447776857801170457457897268461024),
      (-71848605366223496136246157486237559253001238714519739222205755415293169554648925603462916,
      3013793489537547929298274198746710645461169745000693873355745355213540213268294200242968),
      (-68768310829046780749140937830916468025710872911423950138428345228569182573082417618667995,
      3145831582256181397777593548738288541940659288113902227829840620274582923445444601285479),
      (-65558910981120105614889694342024404384357732071661902602368667829067573723141324961809041,
      3271963706429384670431270108320267499303976678111308425824886421911576205761700019785406),
      (-62226431133946819100772379455238009636569507367064592953225667404243710866799735717739325,
      3391953061828605949719614977516785822143066668703113586860987199150393835057634874456774),
      (-58777127669165559920377298328639922393443116648779496352946607854276031570187667399214655,
      3505574380721787043413841051993345624291674516072578361193994387147541609813385982517493),
      (-55217476292771439740025823496724503252859057411775209017535504240628023116878220023285770,
      3612614350763799298563105790220259631502073195386623322719932197332372255404810415589028),
      (-51554159877600352386015865509149243774530130179087060397578258805617910804983894640230011,
      3712872015450289946055521202154504162209075369091563097676510943818950606850668480446803),
      (-47794055916894045718375104040326893676857112387055709471681596834921432269108231705743203,
      3806159151380216383437552814621917170683791732555645246451821984554103122429436393794388),
      (-43944223612496073208387577882104269463851045575122037941049238648288048814376274677190713,
      3892300621616966379996293276585264131771738149854955099155307911807555649890084541026784),
      (-40011890621916161270270767415753935593038448592228864322948218196437247870319870277134765,
      3971134704483490178239863879045562567024277370894050651319419713424665997201436017526970),
      (-36004439489141923754007377254972527982300638505972609353853103458388282684654226918108543,
      4042513397173397004332891425634177618609889778239307981057885425692454185227036468321886),
      (-31929393784671217133298246473717422064673572487119689631588558674030960375982747539343605,
      4106302693607506110193603455150615247219049297449354242351802602259650636491784433757400),
      (-27794403980784760698011086385474248770606168813920923670488182314798223425572556020760457,
      4162382836013859820760780726625958723951869762528001050332543545221766071220827206335413),
      (-23607233088575992505780507780505802309900124939539688250785858021455673266316805793003726,
      4210648539758646414658728178674726788258224349525311833467295224694162100817435133474251),
      (-19375742083702605980313294523111840101055084447582825794276888221615467506062810580359633,
      4251009191005772007780082765554103290560448912578524130868152548646078794913796509598454),
      (-15107875148221003032670709592442268125741050393078056377459431142228569442692474415880616,
      4283389016833881366683981940803429976208445717317834374812434407520025622887105600672155),
      (-10811644756210281480963328769226531826994886326193659774379406361518171172752307668385857,
      4307727227491369974525036059703775001087810101896610591796327380389691558689581853061277),
      (-6495116631185711407467554389264184506219298684723837216325201851452557333407296787824799,
      4323978130522261748526514119232974226370931447476813001697904746676190605026317225679728),
      (-2166394603542404467032637911531922077334028216076841996134443069527960602100398642972930,
      4332111216548653707639383689938117347771552625336472460909360250362007629732610478974630),
      (2166394603542404467032637911531922077334028216076841996134443069527960602100398642972930,
      4332111216548653707639383689938117347771552625336472460909360250362007629732610478974630),
      (6495116631185711407467554389264184506219298684723837216325201851452557333407296787824799,
      4323978130522261748526514119232974226370931447476813001697904746676190605026317225679728),
      (10811644756210281480963328769226531826994886326193659774379406361518171172752307668385857,
      4307727227491369974525036059703775001087810101896610591796327380389691558689581853061277),
      (15107875148221003032670709592442268125741050393078056377459431142228569442692474415880616,
      4283389016833881366683981940803429976208445717317834374812434407520025622887105600672155),
      (19375742083702605980313294523111840101055084447582825794276888221615467506062810580359633,
      4251009191005772007780082765554103290560448912578524130868152548646078794913796509598454),
      (23607233088575992505780507780505802309900124939539688250785858021455673266316805793003726,
      4210648539758646414658728178674726788258224349525311833467295224694162100817435133474251),
      (27794403980784760698011086385474248770606168813920923670488182314798223425572556020760457,
      4162382836013859820760780726625958723951869762528001050332543545221766071220827206335413),
      (31929393784671217133298246473717422064673572487119689631588558674030960375982747539343605,
      4106302693607506110193603455150615247219049297449354242351802602259650636491784433757400),
      (36004439489141923754007377254972527982300638505972609353853103458388282684654226918108543,
      4042513397173397004332891425634177618609889778239307981057885425692454185227036468321886),
      (40011890621916161270270767415753935593038448592228864322948218196437247870319870277134765,
      3971134704483490178239863879045562567024277370894050651319419713424665997201436017526970),
      (43944223612496073208387577882104269463851045575122037941049238648288048814376274677190713,
      3892300621616966379996293276585264131771738149854955099155307911807555649890084541026784),
      (47794055916894045718375104040326893676857112387055709471681596834921432269108231705743203,
      3806159151380216383437552814621917170683791732555645246451821984554103122429436393794388),
      (51554159877600352386015865509149243774530130179087060397578258805617910804983894640230011,
      3712872015450289946055521202154504162209075369091563097676510943818950606850668480446803),
      (55217476292771439740025823496724503252859057411775209017535504240628023116878220023285770,
      3612614350763799298563105790220259631502073195386623322719932197332372255404810415589028),
      (58777127669165559920377298328639922393443116648779496352946607854276031570187667399214655,
      3505574380721787043413841051993345624291674516072578361193994387147541609813385982517493),
      (62226431133946819100772379455238009636569507367064592953225667404243710866799735717739325,
      3391953061828605949719614977516785822143066668703113586860987199150393835057634874456774),
      (65558910981120105614889694342024404384357732071661902602368667829067573723141324961809041,
      3271963706429384670431270108320267499303976678111308425824886421911576205761700019785406),
      (68768310829046780749140937830916468025710872911423950138428345228569182573082417618667995,
      3145831582256181397777593548738288541940659288113902227829840620274582923445444601285479),
      (71848605366223496136246157486237559253001238714519739222205755415293169554648925603462916,
      3013793489537547929298274198746710645461169745000693873355745355213540213268294200242968),
      (74794011663283239067080599453847693484056281677903740130872935801731638538597071858472827,
      2876097316470176109512501371003770770861579951692169465447776857801170457457897268461024),
      (77599000029998256214219668381360941887139010503474890321132142098979672924341743300212572,
      2733001573895093443379624824313227283068050238697383415139889318717770110488561266401709),
      (80258304396929185202700296106316977581499273602836933404579457222961772398917876662550261,
      2584774910065589028389772259245042405750958573304585451376796767498668003389906790746840),
      (82766932202275431461656018973524940143195326966844547659867852075968852606663953284981985,
      2431695606441916432634714217577027049004301788054138070802109671745024911156174699529543),
      (85120173765443785111195000087711577285008459400748526127439211444651383892920834745943914,
      2274051055503575445593134306345836666763047526380818801633588164916090750079052820146678),
      (87313611129877890528170816980532848377788232416253300202675823602250230355174841060009626,
      2112137221644055350981951970033962053790032954013742438795776286789150817842635768710057),
      (89343126358809125619589704568611043668697429772027198482617736353335564092485182802388841,
      1946258086329427804301723141531633495923724928498231361367909661626274060772956397884427),
      (91204909268867146992302984651383133351726543757177566541712591406157965822567443142915694,
      1776725078920065359435979545882641780572982257840819441610884524292299754527417519709439),
      (92895464588091801057222379911871446739161884998693842276804305763389258039668090068726159,
      1603856495028515521816121217887276445649651771062734795792816336234007251635983031537269),
      (94411618527253796500718097633072791938460833333760375780395158808663332920534659732803818,
      1427976905455419326655529295827919623183611909849797148902131304935168945506907369679542),
      (95750524757769822566420330579685058776140113744281612565193240772898201341320122953889002,
      1249416561987375776778289136268610311932006205781234510501035979942412412306836181002604),
      (96909669799878042592217093964428382178343421305524731475550227797059159753132862260823898,
      1068510816535189715895830768752297668477149362350386938036010110647519759614357174837941),
      (97886877855723377179618672995517478240860078515144474473952130688522659449992993810061256,
      885599607370615338395741352752975711654079341890774524505374308066953937138402462383677),
      (98680315237583046580807339245460223606149075983667554233062774740164926425429322753240883,
      701027232186186329608132445567622581487516765270516992421281770860513377631049449013359),
      (99288495101680190822810384090338051728703681200372299627821358509444521682746006715157191,
      515143601879088690825063475802335592854806742050500307242729889818196563398991132518331),
      (99710287164272907846596653635227148142356241463383340684981222052987949020379815168281013,
      328316977466749580190051290237988359823071781861954630903622863187975396966268272255880),
      (99944993445296264218185381764720819194303776394249847125012853586272624613367009601642475,
      141151639397343413571906171709048182833703195267548145838113316823493865957211958634377)]

private def nodes (i : Fin 72) : ℤ × ℤ := nodeList.get ⟨i.val, i.isLt⟩

private def addNodes (f : Fin 72 → ℤ) : ℕ → ℤ
    | 0 => 0
    | n+1 => addNodes f n + f (Fin.ofNat 72 n)

private def discrepancy (k : ℕ) :=
    (k+1 : ℤ) * addNodes (fun i => (nodes i).2 * (nodes i).1 ^ k) 72 -
        (1 - (-1)^(k+1)) * unit^(k+1)

private theorem node_bound : ∀ i, |(nodes i).1| ≤ unit ∧
        0 ≤ (nodes i).2 ∧ (nodes i).2 ≤ unit := by
    decide +kernel

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 4096 in
private theorem check_rule : ∀ k : Fin 144,
        |discrepancy k| * 10^82 ≤ unit^(k.val+1) := by
    decide +kernel

noncomputable section

private def abscissa (i : Fin 72) : ℝ := (nodes i).1 / (unit : ℝ)
private def weight (i : Fin 72) : ℝ := (nodes i).2 / (unit : ℝ)

private def rule (f : ℝ → ℝ) : ℝ := ∑ i, weight i * f (abscissa i)

private theorem node_mem (i : Fin 72) :
        |abscissa i| ≤ 1 ∧ 0 ≤ weight i ∧ weight i ≤ 1 := by
    have u : (0:ℝ) < unit := by norm_num [unit]
    rw [abscissa, weight, abs_div, abs_of_pos u, div_le_one u, div_le_one u]
    exact ⟨by exact_mod_cast (node_bound i).1,
        div_nonneg (by exact_mod_cast (node_bound i).2.1) u.le,
        by exact_mod_cast (node_bound i).2.2⟩

private theorem nodeSum (f : Fin 72 → ℤ) : addNodes f 72 = ∑ i, f i := by
    have h (n : ℕ) : addNodes f n = ∑ i ∈ Finset.range n, f (Fin.ofNat 72 i) := by
        induction n with
        | zero => simp [addNodes]
        | succ n ih => rw [addNodes, ih, Finset.sum_range_succ]
    rw [h, ← Fin.sum_univ_eq_sum_range]
    simp [Fin.ofNat_eq_cast]

private theorem power_price (k : ℕ) (hk : k < 144) :
        |rule (fun x => x^k) - ∫ x in (-1:ℝ)..1, x^k| ≤ 1e-82 := by
    have u : (0:ℝ) < unit := by norm_num [unit]
    have h : |(discrepancy k : ℝ)| * 10^82 ≤ (unit : ℝ)^(k+1) := by
        exact_mod_cast check_rule ⟨k,hk⟩
    have e : rule (fun x => x^k) - (∫ x in (-1:ℝ)..1, x^k) =
            (discrepancy k : ℝ) / ((unit : ℝ)^(k+1) * (k+1)) := by
        rw [integral_pow, one_pow, discrepancy, nodeSum]
        unfold rule weight abscissa
        simp only [div_pow, div_mul_div_comm, ← Finset.sum_div]
        push_cast
        rw [pow_succ]
        field_simp
        ring
    have v := mul_pos (pow_pos u (k+1)) (add_pos_of_nonneg_of_pos (Nat.cast_nonneg k) zero_lt_one)
    rw [e, abs_div, abs_of_pos v, div_le_iff₀ v]
    refine le_trans (b := 1e-82 * (unit:ℝ)^(k+1)) ?_ ?_
    · linarith only [h]
    exact mul_le_mul_of_nonneg_left (le_mul_of_one_le_right (pow_nonneg u.le _)
        (le_add_of_nonneg_left (Nat.cast_nonneg _))) (by norm_num)

private theorem analytic_approx {F : ℂ → ℂ} (d : Differentiable ℂ F)
        (b : ∀ z, ‖z‖ ≤ 4 → ‖F z‖ ≤ 1e11) :
        ∃ c : ℕ → ℝ, (∀ k, |c k| ≤ 1e11) ∧ ∀ x : ℝ, |x| ≤ 1 →
            |(F x).re - ∑ k ∈ Finset.range 144, c k * x^k| ≤ 1e-75 := by
    let p := cauchyPowerSeries F 0 4
    have cb (k : ℕ) : |(p.coeff k).re| ≤ 1e11 * (4⁻¹:ℝ)^k := by
        have v := (p k).le_opNorm (fun _ => (1:ℂ))
        simp only [FormalMultilinearSeries.apply_eq_prod_smul_coeff, Finset.prod_const_one,
            one_smul, norm_one, mul_one] at v
        refine (Complex.abs_re_le_norm _).trans (v.trans
            ((norm_cauchyPowerSeries_le F 0 4 k).trans ?_))
        rw [abs_of_pos (by norm_num : (0:ℝ) < 4)]
        refine mul_le_mul_of_nonneg_right ?_ (by positivity)
        rw [inv_mul_le_iff₀ Real.two_pi_pos]
        have t := intervalIntegral.norm_integral_le_of_norm_le_const
            (a := 0) (b := 2*Real.pi) (C := 1e11)
            (f := fun θ => ‖F (circleMap 0 4 θ)‖) (fun θ _ => by
                rw [norm_norm]
                exact b _ (by rw [norm_circleMap_zero]; norm_num))
        rw [Real.norm_eq_abs, sub_zero, abs_of_pos Real.two_pi_pos, mul_comm (1e11:ℝ)] at t
        exact (le_abs_self _).trans t
    refine ⟨fun k => (p.coeff k).re, fun k => (cb k).trans
        (mul_le_of_le_one_right (by norm_num)
            (pow_le_one₀ (by norm_num) (by norm_num))), ?_⟩
    intro x hx
    have s : HasSum (fun k => (p.coeff k).re * x^k) (F x).re := by
        have t := (d.hasFPowerSeriesOnBall 0 (show (0:NNReal) < 4 by norm_num)).hasSum
            (y := (x:ℂ)) (by simp)
        simpa [p, FormalMultilinearSeries.apply_eq_prod_smul_coeff, smul_eq_mul,
            ← Complex.ofReal_pow, mul_comm] using Complex.hasSum_re t
    let g := fun k => (p.coeff k).re * x^k
    have r : HasSum (fun k => g (k+144)) ((F x).re - ∑ k ∈ Finset.range 144, g k) :=
        (hasSum_nat_add_iff 144).mpr (by rw [sub_add_cancel]; exact s)
    rw [← Real.norm_eq_abs]
    refine (r.norm_le_of_bounded
        ((hasSum_geometric_of_lt_one (by norm_num : (0:ℝ) ≤ 4⁻¹)
            (by norm_num)).mul_left (1e11 * (4⁻¹:ℝ)^144)) ?_).trans (by norm_num)
    intro k
    unfold g
    rw [Real.norm_eq_abs, abs_mul, abs_pow]
    refine ((mul_le_of_le_one_right (abs_nonneg _) (pow_le_one₀ (abs_nonneg _) hx)).trans
        (cb _)).trans_eq ?_
    rw [pow_add, mul_assoc, mul_comm ((4⁻¹:ℝ)^k)]

/-- Uniform quadrature by a disc bound. The 144 checked monomials control the
polynomial part independently of the values at the quadrature nodes. -/
theorem quadrature {f : ℝ → ℝ} {F : ℂ → ℂ}
        (d : Differentiable ℂ F) (r : ∀ x : ℝ, (F x).re = f x)
        (b : ∀ z, ‖z‖ ≤ 4 → ‖F z‖ ≤ 1e11) :
        |rule f - ∫ x in (-1:ℝ)..1, f x| ≤ 1e-68 := by
    obtain ⟨c, hc, e⟩ := analytic_approx d b
    let p (x : ℝ) := ∑ k ∈ Finset.range 144, c k * x^k
    have ep (x : ℝ) (hx : |x| ≤ 1) : |f x - p x| ≤ 1e-75 := by
        rw [← r x]
        exact e x hx
    have u : |rule f - rule p| ≤ 72 * 1e-75 := by
        rw [rule, rule, ← Finset.sum_sub_distrib]
        refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
        apply le_trans (b := ∑ _ : Fin 72, (1e-75:ℝ)) _ (by norm_num)
        apply Finset.sum_le_sum
        intro i _
        obtain ⟨h, a, t⟩ := node_mem i
        rw [← mul_sub, abs_mul, abs_of_nonneg a]
        exact (mul_le_of_le_one_left (abs_nonneg _) t).trans (ep _ h)
    have v : |rule p - ∫ x in (-1:ℝ)..1, p x| ≤ 144 * (1e11 * 1e-82) := by
        have j : rule p = ∑ k ∈ Finset.range 144, c k * rule (fun x => x^k) := by
            simp only [rule, p, Finset.mul_sum]
            rw [Finset.sum_comm]
            exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ =>
                mul_left_comm _ _ _
        rw [j]
        unfold p
        rw [intervalIntegral.integral_finset_sum (fun k _ =>
            (show Continuous fun x : ℝ => c k * x^k by fun_prop).intervalIntegrable _ _),
            ← Finset.sum_sub_distrib]
        refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
        apply le_trans (b := ∑ _ ∈ Finset.range 144, (1e11:ℝ) * 1e-82) _ (by norm_num)
        refine Finset.sum_le_sum fun k hk => ?_
        rw [intervalIntegral.integral_const_mul, ← mul_sub, abs_mul]
        exact mul_le_mul (hc k) (power_price k (Finset.mem_range.mp hk))
            (abs_nonneg _) (by norm_num)
    have w : |(∫ x in (-1:ℝ)..1, f x) - ∫ x in (-1:ℝ)..1, p x| ≤ 2 * 1e-75 := by
        have cf : Continuous f := by
            rw [← funext r]
            exact Complex.continuous_re.comp (d.continuous.comp Complex.continuous_ofReal)
        have cp : Continuous p := by unfold p; fun_prop
        rw [← intervalIntegral.integral_sub (cf.intervalIntegrable _ _)
            (cp.intervalIntegrable _ _), ← Real.norm_eq_abs]
        refine (intervalIntegral.norm_integral_le_of_norm_le_const (C := 1e-75) ?_).trans
            (by norm_num)
        intro x hx
        rw [uIoc_of_le (by norm_num : (-1:ℝ) ≤ 1)] at hx
        rw [Real.norm_eq_abs]
        exact ep _ (abs_le.mpr ⟨hx.1.le,hx.2⟩)
    rw [abs_le] at u v w ⊢
    constructor <;> linarith only [u, v, w]

end

noncomputable section

private def mode (z : ℂ) : ℕ → ℂ
    | 0 => 1
    | 1 => z
    | n+2 => 2*z*mode z (n+1) - mode z n

private theorem mode_real (x : ℝ) (n : ℕ) : mode x n = Reference.mode x n := by
    induction n using Nat.twoStepInduction with
    | zero => simp [mode, Reference.mode]
    | one => rfl
    | more n a b => rw [mode, Reference.mode, a, b]; push_cast; rfl

private theorem mode_diff (n : ℕ) : Differentiable ℂ (fun z => mode z n) := by
    induction n using Nat.twoStepInduction with
    | zero => simp only [mode]; fun_prop
    | one => simp only [mode]; fun_prop
    | more n a b => simp only [mode]; fun_prop

private theorem mode_size {z : ℂ} (h : ‖z‖ ≤ 4) (n : ℕ) : ‖mode z n‖ ≤ 9^n := by
    induction n using Nat.twoStepInduction with
    | zero => simp [mode]
    | one => simpa [mode] using h.trans (by norm_num : (4:ℝ) ≤ 9)
    | more n a b =>
        rw [mode]
        refine (norm_sub_le _ _).trans ?_
        rw [norm_mul, norm_mul, Complex.norm_ofNat]
        refine (add_le_add (mul_le_mul (mul_le_mul_of_nonneg_left h (by norm_num)) b
            (norm_nonneg _) (by norm_num)) a).trans ?_
        rw [pow_succ _ (n+1), pow_succ _ n]
        linarith only [show (0:ℝ) ≤ 9^n by positivity]

private def gauss (z : ℂ) := (phi 0 : ℂ) * Complex.exp (-(z^2/2))

private theorem gauss_real (x : ℝ) : gauss x = (phi x : ℂ) := by
    rw [gauss, phi_exp x]
    push_cast
    rfl

private theorem gauss_size {z : ℂ} {n : ℕ} (h : z.im^2 ≤ 2*n) :
        ‖gauss z‖ ≤ 3^n := by
    have q : (-(z^2/2)).re ≤ (n : ℝ) := by
        rw [sq, Complex.neg_re, Complex.div_ofNat_re, Complex.mul_re]
        nlinarith only [h, sq_nonneg z.re]
    rw [gauss, norm_mul, Complex.norm_real, Real.norm_eq_abs,
        abs_of_pos (phi_pos _), Complex.norm_exp]
    refine (mul_le_of_le_one_left (Real.exp_pos _).le
        (phi_zero_lt.le.trans (by norm_num))).trans ((Real.exp_le_exp.mpr q).trans ?_)
    rw [← mul_one (n:ℝ), Real.exp_nat_mul]
    exact pow_le_pow_left₀ (Real.exp_pos _).le (Real.exp_one_lt_d9.le.trans (by norm_num)) _

variable {n m : ℕ} (P : Model n m) (i : Slot n)

private def left := start P.cuts i
private def right := stop P.cuts P.R i
private def center := (left P i + right P i) / 2
private def span := (right P i - left P i) / 2
private def sampleX (z : ℝ) := center P i + span P i * z

private def argument (z : ℂ) :=
    let a := Fin.cons (α := fun _ => ℝ) P.first P.cuts i
    let b := stop P.cuts P.last i
    2 * (center P i + (span P i : ℂ)*z - a) / (↑b - ↑a) - 1

private def signal (z : ℂ) :=
    ∑ j, (P.coeff i j : ℂ) * mode (argument P i z) j

private theorem signal_real (x : ℝ) :
        signal P i x = (P.curve i (sampleX P i x) : ℂ) := by
    have e : argument P i x = (P.arg i (sampleX P i x) : ℂ) := by
        unfold argument Model.arg sampleX
        push_cast
        rfl
    simp only [signal, e, mode_real, Model.curve, Complex.ofReal_sum, Complex.ofReal_mul]

private theorem signal_diff : Differentiable ℂ (signal P i) := by
    have a : Differentiable ℂ (argument P i) := by unfold argument; fun_prop
    unfold signal
    exact Differentiable.fun_sum fun j _ => ((mode_diff _).comp a).const_mul _

/-- The clipped last band and the half-central band are subintervals of
the intervals on which their Chebyshev coefficients were specified. -/
structure Disc : Prop where
    order : valid P.cuts P.R
    box : ∀ j, Fin.cons (α := fun _ => ℝ) P.first P.cuts j ≤ left P j ∧
        right P j ≤ stop P.cuts P.last j ∧ right P j - left P j ≤ 10 ∧
        |center P j| ≤ 60
    size : ∀ j, (∑ k, |P.coeff j k| * 9^k.val) ≤ 60
    variation : ∀ j, (∑ k, if k.val = 0 then 0 else |P.coeff j k| * 9^k.val) ≤ 2

variable {P}

private theorem arg_size (d : Disc P) {z : ℂ} (h : ‖z‖ ≤ 4) : ‖argument P i z‖ ≤ 4 := by
    let a := Fin.cons (α := fun _ => ℝ) P.first P.cuts i
    let b := stop P.cuts P.last i
    have l : a ≤ left P i := (d.box i).1
    have r : right P i ≤ b := (d.box i).2.1
    have lr : left P i < right P i := d.order i
    have u := sub_pos.mpr (l.trans_lt (lr.trans_le r))
    have v : 0 < span P i := half_pos (sub_pos.mpr lr)
    have e : argument P i z =
            (↑(2 * center P i - a - b : ℝ) + ↑(2 * span P i : ℝ)*z) / ↑(b-a : ℝ) := by
        change 2 * (↑(center P i) + ↑(span P i)*z - ↑a) / (↑b - ↑a) - 1 = _
        have ne : (b:ℂ) - a ≠ 0 := sub_ne_zero.mpr (by exact_mod_cast (sub_pos.mp u).ne')
        push_cast
        field_simp
        ring
    rw [e, norm_div, Complex.norm_real, Real.norm_eq_abs, abs_of_pos u, div_le_iff₀ u]
    refine (norm_add_le _ _).trans ?_
    rw [norm_mul, Complex.norm_real, Complex.norm_real, Real.norm_eq_abs, Real.norm_eq_abs,
        abs_of_pos (by linarith : 0 < 2 * span P i)]
    apply (add_le_add le_rfl (mul_le_mul_of_nonneg_left h (by linarith :
        0 ≤ 2 * span P i))).trans
    rw [← le_sub_iff_add_le, abs_le]
    unfold center span
    constructor <;> linarith only [l,r]

private theorem signal_size (d : Disc P) {z : ℂ} (h : ‖z‖ ≤ 4) :
        ‖signal P i z‖ ≤ 60 ∧ |(signal P i z).im| ≤ 2 := by
    have t (j : Fin P.modes) :
            ‖(P.coeff i j : ℂ) * mode (argument P i z) j‖ ≤ |P.coeff i j| * 9^j.val := by
        rw [norm_mul, Complex.norm_real, Real.norm_eq_abs]
        exact mul_le_mul_of_nonneg_left (mode_size (arg_size i d h) _) (abs_nonneg _)
    unfold signal
    obtain ⟨a,b⟩ := And.intro (d.size i) (d.variation i)
    refine ⟨(norm_sum_le _ _).trans ((Finset.sum_le_sum fun j _ => t j).trans a), ?_⟩
    rw [Complex.im_sum]
    refine (Finset.abs_sum_le_sum_abs _ _).trans ((Finset.sum_le_sum ?_).trans b)
    intro j _
    split
    · rename_i e
      simp [e, mode]
    exact (Complex.abs_im_le_norm _).trans (t j)

private def approx (P : Model n m) (i : Slot n) (f : ℝ → ℝ → ℝ) := span P i *
    rule (fun u => let x := sampleX P i u; sourcePDF x * f x (P.curve i x))

private theorem band_rule (d : Disc P) {f : ℝ → ℝ → ℝ} {F : ℂ → ℂ → ℂ}
        (r : ∀ x t : ℝ, F x t = (f x t : ℂ))
        (diff : ∀ X T : ℂ → ℂ, Differentiable ℂ X → Differentiable ℂ T →
            Differentiable ℂ fun z => F (X z) (T z))
        (b : ∀ x t, ‖x‖ ≤ 80 → ‖t‖ ≤ 60 → |t.im| ≤ 2 → ‖F x t‖ ≤ 2e6) :
        |approx P i f - ∫ x in part P.cuts P.R i, f x (P.curve i x) ∂source| ≤ 5e-68 := by
    have lr : left P i < right P i := d.order i
    have v : 0 < span P i := half_pos (sub_pos.mpr lr)
    have w : span P i ≤ 5 := by unfold span; linarith only [(d.box i).2.2.1]
    let X (z : ℂ) := (center P i : ℂ) + (span P i : ℂ) * z
    let G (z : ℂ) := gauss (X z / 5) / 5 * F (X z) (signal P i z)
    let g (x : ℝ) := sourcePDF x * f x (P.curve i x)
    have gd : Differentiable ℂ G := by
        have xd : Differentiable ℂ X := by unfold X; fun_prop
        exact Differentiable.mul (by unfold gauss; fun_prop)
            (diff _ _ xd (signal_diff _ _))
    have gr (u : ℝ) : (G u).re = g (sampleX P i u) := by
        have xt : X u = (sampleX P i u : ℂ) := by simp [X, sampleX]
        unfold G g
        rw [xt, signal_real, r, sourcePDF, source_pdf, ← div_eq_inv_mul,
            ← Complex.ofReal_ofNat (n := 5), ← Complex.ofReal_div, gauss_real,
            ← Complex.ofReal_div, ← Complex.ofReal_mul, Complex.ofReal_re]
    have gb (z : ℂ) (hz : ‖z‖ ≤ 4) : ‖G z‖ ≤ 1e11 := by
        have xs : ‖X z‖ ≤ 80 := by
            refine (norm_add_le _ _).trans ?_
            rw [norm_mul, Complex.norm_real, Complex.norm_real, Real.norm_eq_abs,
                Real.norm_eq_abs, abs_of_pos v]
            exact (add_le_add (d.box i).2.2.2
                (mul_le_mul w hz (norm_nonneg _) (by norm_num))).trans (by norm_num)
        have xi : (X z / 5).im ^ 2 ≤ 2*(8:ℕ) := by
            have h := mul_le_mul w ((Complex.abs_im_le_norm z).trans hz)
                (abs_nonneg _) (by norm_num)
            have u : |(X z / 5).im| ≤ 4 := by
                rw [Complex.div_ofNat_im, abs_div, Complex.add_im, Complex.ofReal_im, zero_add,
                    Complex.im_ofReal_mul, abs_mul, abs_of_pos v]
                norm_num
                linarith
            simpa only [sq_abs] using (pow_le_pow_left₀ (abs_nonneg _) u 2).trans
                (by norm_num : (4:ℝ)^2 ≤ 2*(8:ℕ))
        obtain ⟨l,k⟩ := signal_size i d hz
        unfold G
        rw [norm_mul, norm_div, Complex.norm_ofNat]
        exact (mul_le_mul (div_le_div_of_nonneg_right (gauss_size xi) (by norm_num))
            (b _ _ xs l k) (norm_nonneg _) (by norm_num)).trans (by norm_num)
    have q := quadrature gd gr gb
    have eq : (∫ x in part P.cuts P.R i, f x (P.curve i x) ∂source) =
            span P i * ∫ u in (-1:ℝ)..1, g (sampleX P i u) := by
        rw [part, source_integral measurableSet_Ioo, Measure.restrict_congr_set Ioo_ae_eq_Ioc,
            ← intervalIntegral.integral_of_le (d.order i).le]
        change (∫ x in left P i..right P i, g x) =
            span P i * ∫ u in (-1:ℝ)..1, g (center P i + span P i * u)
        rw [intervalIntegral.integral_comp_add_mul g v.ne', smul_eq_mul,
            mul_inv_cancel_left₀ v.ne',
            show center P i + span P i * -1 = left P i by unfold center span; ring,
            show center P i + span P i * 1 = right P i by unfold center span; ring]
    rw [eq, approx, ← mul_sub, abs_mul, abs_of_pos v]
    exact (mul_le_mul w q (abs_nonneg _) (by norm_num)).trans (by norm_num)

/-- Interpolate the three shifted moments before taking the quotient. The
shift keeps the atom weights nonnegative for either sign of the observation. -/
private def kernel (y : ℝ) (k : ℕ) (_ t : ℝ) :=
    phi (y-t) * (60+t)^k + phi (y+t) * (60-t)^k

theorem kernel_rule (d : Disc P) (y : ℝ) {k : ℕ} (hk : k ≤ 2) :
        |approx P i (kernel y k) -
            ∫ x in part P.cuts P.R i, kernel y k x (P.curve i x) ∂source| ≤ 5e-68 := by
    let K (t : ℂ) := gauss (y-t)*(60+t)^k
    refine band_rule i d (F := fun _ t => K t + K (-t)) ?_ ?_ ?_
    · intro x t
      dsimp only [K]
      rw [← Complex.ofReal_sub, gauss_real, sub_neg_eq_add, ← Complex.ofReal_add y t,
          gauss_real, kernel, ← sub_eq_add_neg]
      push_cast
      rfl
    · intro X T _ h
      unfold K gauss
      fun_prop
    intro x t _ ht hi
    have b (z : ℂ) (hz : ‖z‖ ≤ 60) (hj : |z.im| ≤ 2) : ‖K z‖ ≤ 1e6 := by
        have u : ((y:ℂ)-z).im^2 ≤ 2*(2:ℕ) := by
            simp only [Complex.sub_im, Complex.ofReal_im, zero_sub, neg_sq]
            exact (sq_le_sq.mpr (hj.trans (le_abs_self _))).trans (by norm_num)
        have v : ‖60+z‖ ≤ 120 := (norm_add_le _ _).trans (by
            rw [Complex.norm_ofNat]
            linarith)
        unfold K
        rw [norm_mul, norm_pow]
        exact (mul_le_mul (gauss_size u) ((pow_le_pow_left₀ (norm_nonneg _) v _).trans
            (pow_le_pow_right₀ (by norm_num) hk)) (by positivity) (by norm_num)).trans
            (by norm_num)
    exact (norm_add_le _ _).trans ((add_le_add (b t ht hi)
        (b (-t) (by simpa) (by simpa))).trans (by norm_num))

private theorem disc_test {D : ℤ} {c : Slot n → Fin P.modes → ℤ}
        (ord : valid P.cuts P.R) (l : P.first ≤ 0) (r : P.R ≤ P.last) (top : P.R ≤ 60)
        (w : ∀ i, right P i - left P i ≤ 10) (pos : 0 < D)
        (coeff : ∀ i k, P.coeff i k = (c i k : ℝ) / D)
        (h : ∀ i, (∑ k, |c i k| * 9^k.val) ≤ 60 * D ∧
            (∑ k, if k.val = 0 then 0 else |c i k| * 9^k.val) ≤ 2 * D) : Disc P := by
    have u : (0:ℝ) < D := by exact_mod_cast pos
    refine ⟨ord, fun j => ⟨?_, ?_, w j, ?_⟩, ?_, ?_⟩
    · cases j using Fin.cases with
      | zero => simpa [left, start] using l
      | succ i => simp [left, start]
    · cases j using Fin.lastCases with
      | last => simpa [right, stop] using r
      | cast i => simp [right, stop]
    · have s := bounds ord j
      rw [center, left, right, abs_le]
      constructor <;> linarith only [s.1, s.2, ord j, top]
    · intro i
      simp only [coeff, abs_div, abs_of_pos u, div_mul_eq_mul_div, ← Finset.sum_div]
      rw [div_le_iff₀ u]
      exact_mod_cast (h i).1
    · intro i
      have e (k : Fin P.modes) :
            (if k.val = 0 then 0 else |P.coeff i k| * 9^k.val) =
            (↑(if k.val = 0 then 0 else |c i k| * 9^k.val : ℤ) : ℝ) / D := by
          split <;> simp [coeff, abs_div, abs_of_pos u, div_mul_eq_mul_div]
      simp only [e, ← Finset.sum_div]
      rw [div_le_iff₀ u]
      exact_mod_cast (h i).2

private theorem sum_error {l : ℕ} {a b : Fin l → ℝ} {e : ℝ}
        (h : ∀ j, |a j - b j| ≤ e) : |∑ j, a j - ∑ j, b j| ≤ l*e := by
    rw [← Finset.sum_sub_distrib]
    exact (Finset.abs_sum_le_sum_abs _ _).trans
        ((Finset.sum_le_sum fun j _ => h j).trans_eq (by simp))

def finiteMoment (P : Model n m) (y : ℝ) (k : ℕ) := ∑ i, approx P i (kernel y k)

private def moment (P : Model n m) (y : ℝ) (k : ℕ) :=
    P.referenceSum fun i x => kernel y k x (P.curve i x)

private theorem moment_error (d : Disc P) (b : n ≤ 7) (y : ℝ) {k : ℕ} (hk : k ≤ 2) :
        |finiteMoment P y k - moment P y k| ≤ 4e-67 := by
    have u : (n:ℝ)+1 ≤ 8 := by exact_mod_cast Nat.succ_le_succ b
    exact (sum_error fun i => kernel_rule i d y hk).trans (by push_cast; linarith)

private theorem mass_eq (P : Model n m) (y : ℝ) : moment P y 0 = P.den y := by
    simp [moment, Model.den, kernel, both]

private theorem first_eq (P : Model n m) (y : ℝ) :
        moment P y 1 = P.num y + 60 * P.den y := by
    unfold moment Model.num Model.den Model.referenceSum
    rw [Finset.mul_sum, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun i _ => ?_
    have r : IntegrableOn (fun x => residual y 0 (P.curve i x))
            (part P.cuts P.R i) source := (residual_int (P.cont i).measurable _ _).integrableOn
    rw [← integral_const_mul, ← integral_add r
        ((both_int (P.cont i).measurable y).integrableOn.const_mul _)]
    refine integral_congr_ae (.of_forall fun x => ?_)
    simp only [kernel, Frozen.residual, Panel.term, sub_neg_eq_add]
    unfold both
    ring

private def forecast (P : Model n m) (y : ℝ) := P.num y / P.den y

private theorem balanced (d : Disc P) (y : ℝ) :
        moment P y 1 = (60 + forecast P y) * moment P y 0 := by
    rw [first_eq, mass_eq, forecast, add_mul, div_mul_cancel₀ _ (Model.den_pos d.order _).ne',
        add_comm]

end

namespace Fixed

open Real

set_option exponentiation.threshold 2048

def scale : ℕ := 2^512

def sqr (x : ℕ) : ℕ → ℕ
    | 0 => x
    | n+1 => let s := sqr x n; (s*s) >>> 512

/-- Horner form of 12! d^12 times the degree-12 exponential sum at a/d. -/
def series (a d : ℕ) :=
    let r := a + 12*d
    let r := a*r + 132*d^2
    let r := a*r + 1320*d^3
    let r := a*r + 11880*d^4
    let r := a*r + 95040*d^5
    let r := a*r + 665280*d^6
    let r := a*r + 3991680*d^7
    let r := a*r + 19958400*d^8
    let r := a*r + 79833600*d^9
    let r := a*r + 239500800*d^10
    let r := a*r + 479001600*d^11
    a*r + 479001600*d^12

def decay (a b : ℕ) : ℕ :=
    if 312*b ≤ a then 0 else
    let d := b * 2^46
    sqr (scale * (479001600 * d^12) / series a d) 46

noncomputable def value (n : ℕ) := (n : ℝ) / scale

theorem spos : 0 < scale := by norm_num [scale]

theorem sreal : (0:ℝ) < scale := Nat.cast_pos.mpr spos

theorem rounded (a : ℕ) {b : ℕ} (p : 0 < b) :
        |((a/b:ℕ) : ℝ) - (a:ℝ)/b| ≤ 1 := by
    have v : (0:ℝ) < b := by exact_mod_cast p
    have l : ((a/b:ℕ) : ℝ) * b ≤ a := by exact_mod_cast Nat.div_mul_le_self a b
    have u : (a:ℝ) < (((a/b:ℕ) : ℝ) + 1) * b := by
        have h := Nat.mod_add_div a b
        have : a < (a / b + 1) * b := by
            rw [Nat.add_mul, one_mul, Nat.mul_comm (a / b) b]
            have := Nat.mod_lt a p
            omega
        exact_mod_cast this
    rw [abs_le]
    constructor
    · rw [le_sub_iff_add_le, ← le_sub_iff_add_le', div_le_iff₀ v]
      linarith
    rw [sub_le_iff_le_add, ← sub_le_iff_le_add', le_div_iff₀ v]
    linarith

theorem val_nonneg (n : ℕ) : 0 ≤ value n := div_nonneg (Nat.cast_nonneg _) sreal.le

private theorem mul_error {a b x y s t e f : ℝ} (ha : |a| ≤ s) (hy : |y| ≤ t)
        (u : |a-x| ≤ e) (v : |b-y| ≤ f) : |a*b-x*y| ≤ s*f + e*t := by
    rw [show a*b-x*y = a*(b-y) + (a-x)*y by ring]
    refine (abs_add_le _ _).trans ?_
    rw [abs_mul, abs_mul]
    exact add_le_add (mul_le_mul ha v (abs_nonneg _) ((abs_nonneg _).trans ha))
        (mul_le_mul u hy (abs_nonneg _) ((abs_nonneg _).trans u))

private theorem chain {x y z a b : ℝ} (u : |x-y| ≤ a) (v : |y-z| ≤ b) :
        |x-z| ≤ a+b := (abs_sub_le _ _ _).trans (add_le_add u v)

private theorem val_round (a : ℕ) {b : ℕ} (hb : 0 < b) :
        |value (a/b) - (a:ℝ) / b / scale| ≤ 1e-154 := by
    rw [value, ← sub_div, abs_div, abs_of_pos sreal]
    exact (div_le_div_of_nonneg_right (rounded a hb) sreal.le).trans (by norm_num [scale])

theorem val_le {n : ℕ} (h : n ≤ scale) : |value n| ≤ 1 := by
    rw [abs_of_nonneg (val_nonneg _), value, div_le_one sreal]
    exact_mod_cast h

theorem trunc_mul (a b : ℕ) :
        |value ((a*b) >>> 512) - value a * value b| ≤ 1e-154 := by
    rw [Nat.shiftRight_eq_div_pow]
    have eq : value a * value b = (↑(a*b:ℕ) : ℝ) / scale / scale := by
        unfold value
        push_cast
        ring
    rw [eq]
    exact val_round (a*b) spos

theorem sqr_le {a : ℕ} (h : a ≤ scale) (n : ℕ) : sqr a n ≤ scale := by
    induction n with
    | zero => exact h
    | succ n ih =>
        rw [sqr, Nat.shiftRight_eq_div_pow]
        exact (Nat.div_le_div_right (Nat.mul_le_mul ih ih)).trans_eq
            (Nat.mul_div_cancel _ spos)

theorem sqr_error {a : ℕ} (h : a ≤ scale) {x e : ℝ} (u : |x| ≤ 1)
        (r : |value a-x| ≤ e) (n : ℕ) :
        |value (sqr a n) - x^(2^n)| ≤ (e+1e-154)*2^n - 1e-154 := by
    induction n with
    | zero => simpa [sqr] using r
    | succ n ih =>
        have j := mul_error (val_le (sqr_le h n))
            (show |x^(2^n)| ≤ 1 by rw [abs_pow]; exact pow_le_one₀ (abs_nonneg _) u) ih ih
        rw [sqr, pow_succ, pow_mul, sq]
        refine (chain (trunc_mul _ _) j).trans ?_
        rw [pow_succ]
        linarith only

private theorem series_eq (a : ℕ) {d : ℕ} (h : 0 < d) :
        (series a d : ℝ) = (479001600 * (d:ℝ)^12) * taylorLower (a / (d:ℝ)) := by
    have hd : (0:ℝ) < d := Nat.cast_pos.mpr h
    unfold series taylorLower
    push_cast
    field_simp
    ring

private theorem small_tail {x : ℝ} (hx : 0 ≤ x) (h : x ≤ 5e-12) :
        exp x ≤ taylorLower x + 1e-150 := by
    have r := Real.exp_bound' hx (h.trans (by norm_num)) (by decide : 0 < 13)
    have b := pow_le_pow_left₀ hx h 13
    norm_num only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial,
        Nat.cast_mul, Nat.cast_add, Nat.cast_one, Nat.cast_ofNat] at r
    unfold taylorLower
    linarith only [r, b]

private theorem start (a : ℕ) {d : ℕ} (hd : 0 < d) (h : (a:ℝ) / d ≤ 5e-12) :
        let w := scale * (479001600 * d^12) / series a d
        w ≤ scale ∧ |value w - exp (-((a:ℝ)/d))| ≤ 2e-150 := by
    let x := (a:ℝ)/d
    let v : ℕ := 479001600 * d^12
    have e : (series a d : ℝ) = v * taylorLower x := by
        rw [series_eq a hd]
        unfold v x
        push_cast
        rfl
    have x0 : 0 ≤ x := by unfold x; positivity
    have t := one_le_taylorLower x0
    have q := taylorLower_le_exp x0
    have u := small_tail x0 h
    have p : (0:ℝ) < v := by unfold v; positivity
    have tv : 0 < taylorLower x := by linarith
    have m : v ≤ series a d := Nat.cast_le (α := ℝ) |>.mp (by
        rw [e]; exact le_mul_of_one_le_right p.le t)
    have r : 0 < series a d := lt_of_lt_of_le (Nat.cast_pos.mp p) m
    refine ⟨(Nat.div_le_div_right (Nat.mul_le_mul_left scale m)).trans_eq
        (Nat.mul_div_cancel _ r), ?_⟩
    have b := val_round (scale*v) r
    rw [Nat.cast_mul, e, show (scale:ℝ)*v / (v * taylorLower x) / scale =
        (taylorLower x)⁻¹ by have := sreal; field_simp] at b
    have z : |(taylorLower x)⁻¹ - exp (-x)| ≤ 1e-150 := by
        rw [Real.exp_neg, inv_sub_inv tv.ne' (Real.exp_pos _).ne', abs_div,
            abs_of_pos (mul_pos tv (Real.exp_pos _)), abs_of_nonneg (sub_nonneg.mpr q)]
        exact (div_le_self (sub_nonneg.mpr q) (one_le_mul_of_one_le_of_one_le t
            (t.trans q))).trans (by linarith only [u])
    exact (chain b z).trans (by norm_num)

theorem decay_spec (a : ℕ) {b : ℕ} (hb : 0 < b) :
        decay a b ≤ scale ∧ |value (decay a b) - exp (-((a:ℝ)/b))| ≤ 1e-134 := by
    have p : (0:ℝ) < b := Nat.cast_pos.mpr hb
    rw [decay]
    split
    · rename_i h
      have u : (312:ℝ) * b ≤ a := by exact_mod_cast h
      refine ⟨Nat.zero_le _, ?_⟩
      rw [show value 0 = 0 by simp [value], zero_sub, abs_neg, Real.abs_exp]
      exact (decays 312 (by rw [le_div_iff₀ p]; exact_mod_cast u)).trans (by norm_num)
    rename_i h
    let d := b*2^46
    have l : (a:ℝ)/d ≤ 5e-12 := by
        have t : (a:ℝ) < 312*b := by exact_mod_cast lt_of_not_ge h
        unfold d
        push_cast
        rw [div_le_iff₀ (by positivity)]
        linarith
    have ⟨w,e⟩ := start a (show 0 < d by unfold d; positivity) l
    refine ⟨sqr_le w _, ?_⟩
    have u := sqr_error w (show |exp (-((a:ℝ)/d))| ≤ 1 by
        rw [Real.abs_exp, exp_le_one_iff]; exact neg_nonpos.mpr (by positivity)) e 46
    rw [← Real.exp_nat_mul, show ((2^46:ℕ) : ℝ) * (-((a:ℝ)/d)) = -(a/b : ℝ) by
        unfold d; push_cast; field_simp] at u
    exact u.trans (by norm_num)

namespace Pi

/- Work backwards from each proposed bound on the half-angle radical.
The final subtraction loses about 94 decimal places, hence the guard digits. -/

private def S : ℤ := 10^210

private def lo (a : ℤ) : ℕ → Bool
    | 0 => decide (0 ≤ a)
    | n+1 => decide (0 ≤ a) && lo (a^2 / S - 2*S) n

private def hi (a : ℤ) : ℕ → Bool
    | 0 => decide (a ≤ 0)
    | n+1 => hi (-((-a^2) / S) - 2*S) n

private theorem lower {n : ℕ} {a : ℤ} (p : lo a n = true) :
        sqrtTwoAddSeries 0 n ≤ (a:ℝ) / S := by
    have s : (0:ℝ) < S := by norm_num [S]
    induction n generalizing a with
    | zero =>
        simp only [lo, decide_eq_true_eq] at p
        rw [sqrtTwoAddSeries]
        exact div_nonneg (by exact_mod_cast p) s.le
    | succ n ih =>
        simp only [lo, Bool.and_eq_true, decide_eq_true_eq] at p
        rw [sqrtTwoAddSeries, sqrt_le_left (div_nonneg (by exact_mod_cast p.1) s.le)]
        have u := ih p.2
        have v := Fix.ediv_le (a^2) (show 0 < S by norm_num [S])
        push_cast at u v
        rw [le_div_iff₀ s] at u v
        rw [div_pow, le_div_iff₀ (by positivity)]
        nlinarith only [v, mul_le_mul_of_nonneg_right u s.le]

private theorem upper {n : ℕ} {a : ℤ} (p : hi a n = true) :
        (a:ℝ) / S ≤ sqrtTwoAddSeries 0 n := by
    have s : (0:ℝ) < S := by norm_num [S]
    induction n generalizing a with
    | zero =>
        simp only [hi, decide_eq_true_eq] at p
        rw [sqrtTwoAddSeries]
        exact div_nonpos_of_nonpos_of_nonneg (by exact_mod_cast p) s.le
    | succ n ih =>
        rw [sqrtTwoAddSeries]
        apply Real.le_sqrt_of_sq_le
        have u := ih (a := -((-a^2)/S) - 2*S) p
        have v := Fix.ediv_le (-a^2) (show 0 < S by norm_num [S])
        push_cast at u v
        rw [div_le_iff₀ s] at u
        rw [le_div_iff₀ s] at v
        rw [div_pow, div_le_iff₀ (by positivity)]
        nlinarith only [v, mul_le_mul_of_nonneg_right u s.le]

private def P : ℕ :=
    3141592653589793238462643383279502884197169399375105820974944592307816406286208998628034825

private def L : ℤ := 2*S -
    (1182881115001500307019458524880206085467563642101369110053583013973828915140977282945781 *
        10^30 + 414865203639495299270877391220)

private def H : ℤ := 2*S -
    (1182881115001500307019458524880206085467563642101369110053583013973828915140977282945781 *
        10^30 + 415617888132894624210760542143)

set_option maxRecDepth 4096 in
private theorem pi_bounds :
        (P:ℝ)/10^90 < π ∧ π < ((P:ℝ)+1)/10^90 := by
    have a : lo L 155 = true := by decide +kernel
    have b : hi H 155 = true := by decide +kernel
    constructor
    · apply Real.pi_lower_bound_start 155
      rw [Nat.cast_zero, zero_div]
      exact (lower a).trans (by norm_num [L, S, P])
    apply Real.pi_upper_bound_start 155 _ (by norm_num [P])
    rw [Nat.cast_zero, zero_div]
    exact le_trans (by norm_num [H, S, P]) (upper b)

def constant : ℕ :=
    398942280401432677939946059934381868475858631164934657665925829670657925899301838501252333

theorem density : |(constant:ℝ)/10^90 - phi 0| ≤ 1e-90 := by
    have l : (constant:ℝ)/10^90 ≤ phi 0 := by
        rw [phi_zero_eq, le_inv_comm₀ (by norm_num [constant]) (by positivity),
            Real.sqrt_le_left (by norm_num [constant])]
        exact (mul_le_mul_of_nonneg_left pi_bounds.2.le (by norm_num)).trans
            (by norm_num [constant, P])
    have h : phi 0 ≤ ((constant:ℝ)+1)/10^90 := by
        rw [phi_zero_eq, inv_le_comm₀ (by positivity) (by norm_num [constant])]
        apply Real.le_sqrt_of_sq_le
        exact le_trans (by norm_num [constant, P])
            (mul_le_mul_of_nonneg_left pi_bounds.1.le (by norm_num))
    rw [abs_le]
    constructor <;> linarith

end Pi

/- Pack adjacent sites into one natural. A 1248-bit digit has room for a
512-bit weight, two powers of a shifted signal and the sum over all nodes.
The mask clears the fractional bits after every simultaneous multiplication. -/
def radix : ℕ := 2^1248

private def pack (n : ℕ) (f : ℕ → ℕ) := ∑ k ∈ Finset.range n, f k * radix^k

private theorem radix_pos : 0 < radix := by norm_num [radix]

private theorem pack_step (n : ℕ) (f : ℕ → ℕ) :
        pack (n+1) f = f 0 + radix * pack n (fun j => f (j+1)) := by
    rw [pack, Finset.sum_range_succ', pack, pow_zero, mul_one, add_comm, Finset.mul_sum]
    apply congrArg (f 0 + ·)
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [pow_succ]
    ring

private theorem pack_join (n : ℕ) (f : ℕ → ℕ) :
        pack (n+n) f = pack n f + (pack n (fun j => f (n+j)) <<< (1248*n)) := by
    rw [pack, Finset.sum_range_add, Nat.shiftLeft_eq, pow_mul, pack, pack, Finset.sum_mul]
    apply congrArg (_ + ·)
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [pow_add]
    unfold radix
    ring

private theorem pack_mul (n a : ℕ) (f : ℕ → ℕ) :
        pack n f * a = pack n (fun k => f k * a) := by
    rw [pack, Finset.sum_mul, pack]
    exact Finset.sum_congr rfl fun _ _ => mul_right_comm _ _ _

private theorem pack_add (n : ℕ) (f g : ℕ → ℕ) :
        pack n f + pack n g = pack n (fun k => f k + g k) := by
    simp only [pack, add_mul, Finset.sum_add_distrib]

def digit (x k : ℕ) := (x >>> (1248*k)) % radix

private theorem pack_digit {n k : ℕ} {f : ℕ → ℕ} (h : ∀ j < n, f j < radix)
        (hk : k < n) : digit (pack n f) k = f k := by
    unfold digit
    rw [Nat.shiftRight_eq_div_pow, pow_mul]
    change pack n f / radix^k % radix = _
    induction k generalizing n f with
    | zero =>
        cases n with
        | zero => omega
        | succ n =>
            rw [pow_zero, Nat.div_one, pack_step, Nat.add_mul_mod_self_left,
                Nat.mod_eq_of_lt (h _ hk)]
    | succ k ih =>
        cases n with
        | zero => omega
        | succ n =>
            rw [pow_succ', ← Nat.div_div_eq_div_mul, pack_step,
                Nat.add_mul_div_left _ _ radix_pos, Nat.div_eq_of_lt (h 0 (by omega)), zero_add]
            exact ih (f := fun i => f (i+1)) (fun j e => h _ (by omega)) (by omega)

def mask : ℕ → ℕ
    | 0 => 2^513-1
    | i+1 => let a := mask i; a + (a <<< (1248*2^i))

private theorem mask_eq (n : ℕ) : mask n = pack (2^n) (fun _ => 2^513-1) := by
    induction n with
    | zero => simp [mask, pack]
    | succ n ih => rw [mask, ih, pow_succ 2 n, mul_two, pack_join]

private theorem cut (n x : ℕ) :
        x &&& pack n (fun _ => 2^513-1) =
            pack n (fun i => x / radix^i % 2^513) := by
    have h : 2^513-1 < radix := by norm_num [radix]
    induction n generalizing x with
    | zero => simp [pack]
    | succ n ih =>
        rw [pack_step, pack_step, pow_zero, Nat.div_one]
        let p := pack n (fun _ => 2^513-1)
        let y := 2^513-1 + radix*p
        have q : y / radix = p ∧ y % radix = 2^513-1 :=
            (Nat.div_mod_unique radix_pos).mpr ⟨rfl,h⟩
        unfold radix at q
        have d : (x &&& y) / radix = (x / radix &&& p) := by
            change (x &&& y) / 2^1248 = (x / 2^1248 &&& p)
            rw [← Nat.shiftRight_eq_div_pow, Nat.shiftRight_and_distrib,
                Nat.shiftRight_eq_div_pow, Nat.shiftRight_eq_div_pow, q.1]
        have m : (x &&& y) % radix = x % 2^513 := by
            change (x &&& y) % 2^1248 = _
            rw [Nat.and_mod_two_pow, q.2, Nat.and_two_pow_sub_one_eq_mod]
            exact Nat.mod_mod_of_dvd _ (pow_dvd_pow _ (by decide : 513 ≤ 1248))
        change x &&& y = _
        rw [← Nat.mod_add_div (x &&& y) radix, d, m, ih]
        simp only [Nat.div_div_eq_div_mul, pow_succ' radix]

private theorem masked {f : ℕ → ℕ} (n : ℕ) (b : ∀ j < 2^n, f j ≤ scale^2) :
        ((pack (2^n) f >>> 512) &&& mask n) = pack (2^n) (fun i => f i / scale) := by
    rw [mask_eq, cut]
    apply Finset.sum_congr rfl
    intro i hi
    apply congrArg (· * radix^i)
    dsimp only
    rw [Nat.shiftRight_eq_div_pow, Nat.div_div_eq_div_mul, mul_comm (2^512),
        ← Nat.div_div_eq_div_mul]
    have u : ∀ j < 2^n, f j < radix := fun j hj =>
        (b j hj).trans_lt (by norm_num [scale, radix])
    have t := pack_digit u (Finset.mem_range.mp hi)
    rw [digit, Nat.shiftRight_eq_div_pow, pow_mul] at t
    change pack (2^n) f / radix^i % radix = f i at t
    have a : f i / scale ≤ scale := (Nat.div_le_div_right (b i (Finset.mem_range.mp hi))).trans_eq
        (by rw [sq, Nat.mul_div_cancel _ spos])
    have r := Nat.mod_add_div (pack (2^n) f / radix^i) radix
    rw [t] at r
    change pack (2^n) f / radix^i / scale % 2^513 = _
    conv_lhs => rw [← r]
    rw [show radix = scale * (2^513 * 2^223) by norm_num [radix, scale],
        mul_assoc scale, Nat.add_mul_div_left _ _ spos, mul_assoc, Nat.add_mul_mod_self_left,
        Nat.mod_eq_of_lt (a.trans_lt (by norm_num [scale]))]

private def stair (q a : ℕ) : ℕ → ℕ → ℕ
    | 0, _ => a
    | n+1, j => if j < 2^n then stair q a n j else
        (stair q a n (j-2^n) * sqr q n) / scale

def geometric (q a : ℕ) : ℕ → ℕ
    | 0 => a
    | n+1 =>
        let z := geometric q a n
        let t := ((z * sqr q n) >>> 512) &&& mask n
        z + (t <<< (1248 * 2^n))

private theorem stair_le {q a : ℕ} (hq : q ≤ scale) (ha : a ≤ scale) (n j : ℕ) :
        stair q a n j ≤ scale := by
    induction n generalizing j with
    | zero => exact ha
    | succ n ih =>
        rw [stair]
        split
        · exact ih _
        exact (Nat.div_le_div_right (Nat.mul_le_mul (ih _) (sqr_le hq _))).trans_eq
            (Nat.mul_div_cancel _ spos)

private theorem geometric_eq {q a : ℕ} (hq : q ≤ scale) (ha : a ≤ scale) (n : ℕ) :
        geometric q a n = pack (2^n) (stair q a n) := by
    induction n with
    | zero => simp [geometric, pack, stair]
    | succ n ih =>
        have t (j : ℕ) : stair q a (n+1) (2^n+j) = stair q a n j * sqr q n / scale := by
            rw [stair, if_neg (by omega), Nat.add_sub_cancel_left]
        rw [geometric, ih, pack_mul, masked _ (fun j _ => (Nat.mul_le_mul (stair_le hq ha n j)
            (sqr_le hq n)).trans_eq (sq _).symm), pow_succ 2 n, mul_two, pack_join]
        simp only [t]
        congr 1
        refine Finset.sum_congr rfl fun j hj => ?_
        rw [stair, if_pos (Finset.mem_range.mp hj)]

private theorem stair_error {q a : ℕ} (hq : q ≤ scale) (ha : a ≤ scale)
        {x y : ℝ} (u : |x| ≤ 1) (e : |value q-x| ≤ 1e-134) (r : |value a-y| ≤ 2e-134)
        (n j : ℕ) (hj : j < 2^n) :
        |value (stair q a n j) - y*x^j| ≤ 2e-134 * (2:ℝ)^n := by
    induction n generalizing j with
    | zero =>
        have : j = 0 := by simpa using hj
        simpa [this, stair] using r
    | succ n ih =>
        rw [stair]
        split
        · rename_i h
          refine (ih j h).trans ?_
          rw [pow_succ]
          linarith only [show (0:ℝ) ≤ 2^n by positivity]
        rename_i h
        have tj : j-2^n < 2^n := by rw [pow_succ] at hj; omega
        have eq : y*x^j = y*x^(j-2^n) * x^(2^n) := by
            rw [mul_assoc, ← pow_add, Nat.sub_add_cancel (by omega)]
        have m := mul_error (val_le (stair_le hq ha n (j-2^n)))
            (show |x^(2^n)| ≤ 1 by rw [abs_pow]; exact pow_le_one₀ (abs_nonneg _) u)
            (ih _ tj) (sqr_error hq u e n)
        rw [eq]
        have f := trunc_mul (stair q a n (j-2^n)) (sqr q n)
        rw [Nat.shiftRight_eq_div_pow] at f
        refine (chain f m).trans ?_
        rw [pow_succ]
        linarith only [show (0:ℝ) ≤ 2^n by positivity]

def U : ℕ := 10^90
def T : ℕ := 10^80
def diff (a b : ℕ) := a-b + (b-a)

private theorem diff_real (a b : ℕ) : (diff a b : ℝ) = |(a:ℝ)-b| := by
    unfold diff
    rcases le_total a b with h|h
    · rw [Nat.sub_eq_zero_of_le h, zero_add, Nat.cast_sub h,
          abs_of_nonpos (sub_nonpos.mpr (by exact_mod_cast h)), neg_sub]
    rw [Nat.sub_eq_zero_of_le h, add_zero, Nat.cast_sub h,
        abs_of_nonneg (sub_nonneg.mpr (by exact_mod_cast h))]

structure Atom where
    u : ℕ
    w : ℕ
    deriving DecidableEq

def Atom.ok (a : Atom) := a.w ≤ U ∧ a.u ≤ 120*U
instance (a : Atom) : Decidable (Atom.ok a) := by unfold Atom.ok; infer_instance

noncomputable def Atom.mass (a : Atom) : ℝ := a.w / (U:ℝ)
noncomputable def Atom.action (a : Atom) : ℝ := a.u / (U:ℝ)

def factor (r : ℕ) (a : Atom) := decay (120*U-a.u) (r*U)
def baseWeight (r p : ℕ) (a : Atom) :=
    a.w * decay ((diff ((p + 49*r)*U) (a.u*r))^2) (2*(r*U)^2) / U

private def entry (r p : ℕ) (a : Atom) (k : ℕ) := stair (factor r a) (baseWeight r p a) 9 k
def vector (r p : ℕ) (a : Atom) :=
    let w := baseWeight r p a
    if w = 0 then 0 else geometric (factor r a) w 9

variable {a : Atom} {r p k : ℕ}

private theorem atom_bounds (h : a.ok) :
        0 ≤ a.mass ∧ a.mass ≤ 1 ∧ 0 ≤ a.action ∧ a.action ≤ 120 := by
    have hu : (0:ℝ) < U := by norm_num [U]
    rw [Atom.mass, Atom.action, div_le_one hu, div_le_iff₀ hu]
    exact ⟨by positivity, by exact_mod_cast h.1, by positivity, by exact_mod_cast h.2⟩

private theorem tilt_spec (hr : 0 < r) (h : a.ok) :
        factor r a ≤ scale ∧
        |value (factor r a) - exp (-((120-a.action)/r))| ≤ 1e-134 := by
    have u : 0 < U := by norm_num [U]
    have e : (↑(120*U-a.u:ℕ):ℝ)/↑(r*U:ℕ) = (120-a.action)/r := by
        rw [Nat.cast_sub h.2, Atom.action]
        push_cast
        field_simp
    rw [← e]
    exact decay_spec _ (Nat.mul_pos hr u)

private theorem weight_spec (hr : 0 < r) (h : a.ok) (p : ℕ) :
        baseWeight r p a ≤ scale ∧ |value (baseWeight r p a) -
            a.mass * exp (-(((p:ℝ)/r + 49 - a.action)^2/2))| ≤ 2e-134 := by
    have u : 0 < U := by norm_num [U]
    let z := (diff ((p + 49*r)*U) (a.u*r))^2
    let b := 2*(r*U)^2
    obtain ⟨m,l⟩ := decay_spec z (show 0 < b by unfold b; positivity)
    have e : (z:ℝ)/b = ((p:ℝ)/r + 49 - a.action)^2/2 := by
        unfold z b Atom.action
        rw [Nat.cast_pow, diff_real, sq_abs]
        push_cast
        field_simp
    rw [e] at l
    refine ⟨(Nat.div_le_div_right (Nat.mul_le_mul h.1 m)).trans_eq
        (Nat.mul_div_cancel_left _ u), ?_⟩
    have q := val_round (a.w * decay z b) u
    rw [Nat.cast_mul, show (a.w:ℝ)*↑(decay z b)/U/scale =
        a.mass * value (decay z b) by unfold Atom.mass value; ring] at q
    refine (chain q ?_).trans (by norm_num : (1e-154:ℝ)+1e-134 ≤ 2e-134)
    rw [← mul_sub, abs_mul, abs_of_nonneg (atom_bounds h).1]
    exact (mul_le_of_le_one_left (abs_nonneg _) (atom_bounds h).2.1).trans l

private theorem entry_bound (hr : 0 < r) (h : a.ok) (p k : ℕ) :
        entry r p a k ≤ scale :=
    stair_le (tilt_spec hr h).1 (weight_spec hr h p).1 _ _

private theorem vector_eq (hr : 0 < r) (h : a.ok) (p : ℕ) :
        vector r p a = pack 512 (entry r p a) := by
    have t : geometric (factor r a) (baseWeight r p a) 9 = pack 512 (entry r p a) :=
        geometric_eq (tilt_spec hr h).1 (weight_spec hr h p).1 _
    rw [vector, ← t]
    split
    · rename_i e
      rw [e]
      have z (i : ℕ) : geometric (factor r a) 0 i = 0 := by
          induction i with
          | zero => rfl
          | succ i ih => simp [geometric, ih]
      exact (z 9).symm
    rfl

noncomputable def atomPrice (a : Atom) (y : ℝ) (l : ℕ) :=
    a.mass * exp (-((y + 60 - a.action)^2/2)) * a.action^l

def adjust (r p k : ℕ) :=
    decay (192*r^2 + 2*p*k + k^2 - 142*k*r) (2*r^2)

private theorem adjust_spec (hr : 384 ≤ r) (p : ℕ) (hk : k < 512) :
        adjust r p k ≤ scale ∧ |value (adjust r p k) -
            exp (-(96 + (p/(r:ℝ)-71)*(k/(r:ℝ)) + (k/(r:ℝ))^2/2))| ≤ 1e-134 := by
    have u : 142*k*r ≤ 192*r^2 + 2*p*k + k^2 := by
        rw [sq, ← mul_assoc 192]
        have h : 142*k ≤ 192*r := by omega
        exact (Nat.mul_le_mul_right r h).trans (by omega)
    have hp : 0 < r := by omega
    unfold adjust
    have m := decay_spec (192*r^2 + 2*p*k + k^2 - 142*k*r) (show 0 < 2*r^2 by positivity)
    have t : (↑(192*r^2 + 2*p*k + k^2 - 142*k*r:ℕ) : ℝ) / ↑(2*r^2:ℕ) =
            96 + (p/(r:ℝ)-71)*(k/(r:ℝ)) + (k/(r:ℝ))^2/2 := by
        rw [Nat.cast_sub u]
        push_cast
        field_simp
        ring
    rwa [t] at m

def shift := decay 96 1

private theorem shift_floor : (1e-42:ℝ) ≤ value shift := by
    have h : 10^42 * shift ≥ scale := by decide +kernel
    rw [value, le_div_iff₀ sreal]
    have u : (scale:ℝ) ≤ 10^42 * (shift:ℝ) := by exact_mod_cast h
    linarith only [u]

private theorem shift_pos : 0 < shift := by
    by_contra! h
    have u := shift_floor
    rw [Nat.eq_zero_of_le_zero h, value, Nat.cast_zero, zero_div] at u
    norm_num at u

private theorem entry_error (hr : 384 ≤ r) (p : ℕ) (hk : k < 512) (h : a.ok) :
        |value (entry r p a k) * value (adjust r p k) / value shift -
            a.mass * exp (-((((p:ℝ)+k)/r + 49-a.action)^2/2))| ≤ 2e-89 := by
    have hp : 0 < r := by omega
    obtain ⟨hq,eq⟩ := tilt_spec hp h
    obtain ⟨hw,ew⟩ := weight_spec hp h p
    obtain ⟨hd,ed⟩ := adjust_spec hr p hk
    have u := atom_bounds h
    have x : |exp (-((120-a.action)/(r:ℝ)))| ≤ 1 := by
        rw [Real.abs_exp, exp_le_one_iff]
        exact neg_nonpos.mpr (div_nonneg (sub_nonneg.mpr u.2.2.2) (by positivity))
    have q := stair_error hq hw x eq ew 9 k hk
    rw [← exp_nat_mul, mul_assoc, ← exp_add] at q
    have v : |a.mass * exp (-(((p:ℝ)/r + 49 - a.action)^2/2) +
            k * -((120-a.action)/r))| ≤ 1 := by
        rw [abs_mul, abs_of_nonneg u.1, Real.abs_exp]
        refine (mul_le_of_le_one_left (exp_pos _).le u.2.1).trans ?_
        rw [exp_le_one_iff]
        exact add_nonpos (neg_nonpos.mpr (by positivity))
            (mul_nonpos_of_nonneg_of_nonpos (by positivity)
                (neg_nonpos.mpr (div_nonneg (sub_nonneg.mpr u.2.2.2) (by positivity))))
    have a1 := mul_error (val_le hd) v ed q
    rw [mul_comm (value (adjust r p k)), mul_left_comm (exp _), ← exp_add] at a1
    let t := -((((p:ℝ)+k)/r + 49-a.action)^2/2)
    have e : -(96 + ((p:ℝ)/r-71)*(k/(r:ℝ)) + (k/(r:ℝ))^2/2) +
            (-(((p:ℝ)/r + 49 - a.action)^2/2) + k * -((120-a.action)/r)) = t + -96 := by
        unfold t
        ring
    rw [e, exp_add, ← mul_assoc] at a1
    have a2 : |exp (-96) - value shift| ≤ 1e-134 := by
        rw [abs_sub_comm]
        simpa only [shift, Nat.cast_ofNat, Nat.cast_one, div_one] using
            (decay_spec 96 (by decide : 0 < 1)).2
    have v2 : |a.mass * exp t| ≤ 1 := by
        rw [abs_mul, abs_of_nonneg u.1, Real.abs_exp]
        exact (mul_le_of_le_one_left (exp_pos _).le u.2.1).trans
            (exp_le_one_iff.mpr (neg_nonpos.mpr (by positivity)))
    have s : 0 < value shift := lt_of_lt_of_le (by norm_num) shift_floor
    rw [div_sub' s.ne', abs_div, abs_of_pos s, div_le_iff₀ s, mul_comm (value shift)]
    have a3 : |a.mass * exp t * exp (-96) - a.mass * exp t * value shift| ≤ 1e-134 := by
        rw [← mul_sub, abs_mul]
        exact (mul_le_of_le_one_left (abs_nonneg _) v2).trans a2
    refine (chain a1 a3).trans ?_
    linarith only [shift_floor]

private theorem atom_error (hr : 384 ≤ r) (p : ℕ) (hk : k < 512) (h : a.ok)
        {l : ℕ} (hl : l ≤ 2) :
        |(↑(entry r p a k * a.u^l : ℕ) : ℝ) * adjust r p k /
            ((scale:ℝ) * shift * U^l) - atomPrice a (((p+k:ℝ)/r)-11) l| ≤ 3e-85 := by
    have j := atom_bounds h
    have s : (0:ℝ) < shift := Nat.cast_pos.mpr shift_pos
    have v : |a.action^l| ≤ 120^2 := by
        rw [abs_pow, abs_of_nonneg j.2.2.1]
        exact (pow_le_pow_left₀ j.2.2.1 j.2.2.2 _).trans (pow_le_pow_right₀ (by norm_num) hl)
    have q := mul_le_mul (entry_error hr p hk h) v (abs_nonneg _) (by norm_num)
    rw [← abs_mul, sub_mul] at q
    unfold atomPrice
    apply le_trans _ (show (2e-89:ℝ)*120^2 ≤ 3e-85 by norm_num)
    rw [show ((p:ℝ)+k)/r-11+60 = ((p:ℝ)+k)/r+49 by ring]
    convert q using 3
    unfold value Atom.action
    push_cast
    have := sreal
    have : (0:ℝ) < U := by norm_num [U]
    rw [div_pow]
    field_simp

def total (r p l : ℕ) : List Atom → ℕ
    | [] => 0
    | a :: as => vector r p a * a.u^l + total r p l as

def read (r p k l z : ℕ) :=
    digit z k * adjust r p k * T / (scale * shift * U^l)

private theorem total_eq (hr : 0 < r) (p l : ℕ) (as : List Atom)
        (h : ∀ a ∈ as, a.ok) :
        total r p l as = pack 512 fun j =>
            (as.map (fun a => entry r p a j * a.u^l)).sum := by
    induction as with
    | nil => simp [total, pack]
    | cons a as ih =>
        rw [total, vector_eq hr (h a (by simp)), pack_mul,
            ih (fun x hx => h x (by simp [hx])), pack_add]
        simp only [List.map_cons, List.sum_cons, entry]

private theorem read_error (hr : 384 ≤ r) (p : ℕ) (hk : k < 512) (as : List Atom)
        (h : ∀ a ∈ as, a.ok) (hn : as.length ≤ 1200) {l : ℕ} (hl : l ≤ 2) :
        |(read r p k l (total r p l as) : ℝ) / T -
            (as.map fun a => atomPrice a (((p+k:ℝ)/r)-11) l).sum| ≤ 2e-80 := by
    have hr0 : 0 < r := by omega
    let f (j : ℕ) (a : Atom) := entry r p a j * a.u^l
    have b (j : ℕ) (xs : List Atom) (hx : ∀ a ∈ xs, a.ok) :
            (xs.map (f j)).sum ≤ xs.length * (scale * (120*U)^2) := by
        induction xs with
        | nil => simp
        | cons a xs ih =>
            rw [List.map_cons, List.sum_cons, List.length_cons, add_mul, one_mul, add_comm]
            refine Nat.add_le_add (ih fun x hx' => hx x (by simp [hx'])) ?_
            apply Nat.mul_le_mul (entry_bound hr0 (hx a (by simp)) p j)
            exact (Nat.pow_le_pow_left (hx a (by simp)).2 _).trans
                (Nat.pow_le_pow_right (by norm_num [U]) hl)
    have u (j : ℕ) (_ : j < 512) : (as.map (f j)).sum < radix :=
        (b j as h).trans_lt ((Nat.mul_le_mul_right _ hn).trans_lt
            (by norm_num [radix, scale, U]))
    let d := scale * shift * U^l
    let y := ((p+k:ℝ)/r)-11
    have v (xs : List Atom) (hx : ∀ a ∈ xs, a.ok) :
            |((xs.map (f k)).sum : ℝ) * adjust r p k / d -
                (xs.map fun a => atomPrice a y l).sum| ≤ xs.length * 3e-85 := by
        induction xs with
        | nil => simp
        | cons a xs ih =>
            simp only [List.map_cons, List.sum_cons, Nat.cast_add, List.length_cons, Nat.cast_one]
            rw [add_mul, add_div, add_sub_add_comm, add_mul, one_mul, add_comm _ (3e-85:ℝ)]
            refine (abs_add_le _ _).trans (add_le_add ?_ (ih fun x e => hx x (by simp [e])))
            have e := atom_error hr p hk (hx a (by simp)) hl
            unfold d
            push_cast
            exact e
    have tu : 0 < U := by norm_num [U]
    have td : 0 < d := Nat.mul_pos (Nat.mul_pos spos shift_pos) (by positivity)
    have tt : (0:ℝ) < T := by norm_num [T]
    let A := (as.map (f k)).sum
    have j := rounded (A * adjust r p k * T) td
    have e : |(↑(A * adjust r p k * T / d:ℕ):ℝ) / T -
            (A:ℝ) * adjust r p k / d| ≤ 1e-80 := by
        have r1 := (div_le_div_of_nonneg_right j (abs_nonneg (T:ℝ)))
        rw [← abs_div, sub_div, Nat.cast_mul, Nat.cast_mul, show (A:ℝ)*adjust r p k*T/d/T =
            (A:ℝ)*adjust r p k/d by field_simp] at r1
        exact r1.trans (by norm_num [T])
    rw [read, total_eq hr0 p l as h, pack_digit u hk]
    exact (chain e (v as h)).trans (by
        have n : (as.length:ℝ) ≤ 1200 := by exact_mod_cast hn
        linarith only [n])

/- Integer data for one clipped Chebyshev band. All four endpoints and
the coefficients use units of 10⁻¹⁵. The original interval has left endpoint
A and right endpoint B, while l and r delimit the actual integral. -/

def D : ℤ := 10^15

structure Band where
    A : ℤ
    B : ℤ
    l : ℤ
    r : ℤ
    c : List ℤ

private def cheb (a b : ℤ) : List ℤ → ℤ → ℤ → ℤ
    | [], _, _ => 0
    | c :: cs, x, y => c*x*b^(cs.length+1) + cheb a b cs y (2*a*y-b^2*x)

private theorem cheb_eq (a b : ℤ) (hb : 0 < b) {m : ℕ} (c : Fin m → ℤ)
        (x y : ℤ) (k : ℕ) (v : ℝ)
        (hx : (x:ℝ) = v * Reference.mode (a/(b:ℝ)) k)
        (hy : (y:ℝ) = v * b * Reference.mode (a/(b:ℝ)) (k+1)) :
        (cheb a b (List.ofFn c) x y : ℝ) =
            v * (b:ℝ)^m * ∑ j, (c j : ℝ) * Reference.mode (a/(b:ℝ)) (k+j.val) := by
    induction m generalizing x y k v with
    | zero => simp [cheb]
    | succ m ih =>
        have p : (0:ℝ) < b := by exact_mod_cast hb
        have t : ((2*a*y-b^2*x : ℤ) : ℝ) =
                v * b * b * Reference.mode (a/(b:ℝ)) (k+2) := by
            rw [Reference.mode]
            push_cast
            rw [hx,hy]
            field_simp
        rw [List.ofFn_succ, cheb, List.length_ofFn, Int.cast_add,
            ih (fun i => c i.succ) y _ (k+1) (v*b) hy t, Fin.sum_univ_succ]
        push_cast
        simp only [Fin.val_zero, Fin.val_succ, Nat.add_zero, Nat.add_right_comm k 1,
            Nat.add_assoc]
        rw [hx, pow_succ]
        ring1

def X (b : Band) (j : Fin 72) : ℤ :=
    (b.l+b.r)*unit + (b.r-b.l)*(nodes j).1

def Z : ℤ := 2*D*unit
def spanD (b : Band) := (b.B-b.A)*unit
def argN (b : Band) (j : Fin 72) := X b j - (b.A+b.B)*unit

def signalD (b : Band) := D*(spanD b)^b.c.length
def signalN (b : Band) (j : Fin 72) := cheb (argN b j) (spanD b) b.c 1 (argN b j)

variable {n m : ℕ} {P : Model n m} {i : Slot n} {b : Band}

structure Represents (b : Band) (P : Model n m) (i : Slot n) : Prop where
    origL : (b.A:ℝ) / D = Fin.cons (α := fun _ => ℝ) P.first P.cuts i
    origR : (b.B:ℝ) / D = stop P.cuts P.last i
    lower : (b.l:ℝ) / D = left P i
    upper : (b.r:ℝ) / D = right P i
    coeff : ∃ c : Fin P.modes → ℤ, b.c = List.ofFn c ∧ ∀ k, (c k:ℝ) / D = P.coeff i k
    ordered : b.A < b.B

private theorem zd : 0 < Z := by norm_num [Z, D, unit]

private theorem x_eq (h : Represents b P i) (j : Fin 72) :
        (X b j:ℝ) / Z = sampleX P i (abscissa j) := by
    rw [sampleX, abscissa, center, span, ← h.lower, ← h.upper, X, Z]
    push_cast
    have hu : (0:ℝ) < unit := by norm_num [unit]
    have hd : (0:ℝ) < D := by norm_num [D]
    field_simp

private theorem signal_pos (h : Represents b P i) : 0 < spanD b :=
    mul_pos (sub_pos.mpr h.ordered) (by norm_num [unit])

private theorem s_eq (h : Represents b P i) (j : Fin 72) :
        (signalN b j:ℝ) / signalD b = P.curve i (sampleX P i (abscissa j)) := by
    have hp := signal_pos h
    have a : (argN b j : ℝ) / spanD b = P.arg i (sampleX P i (abscissa j)) := by
        rw [Model.arg, ← x_eq h, ← h.origL, ← h.origR]
        unfold argN Z spanD
        have v : (b.A:ℝ) < b.B := by exact_mod_cast h.ordered
        have hu : (0:ℝ) < unit := by norm_num [unit]
        have hd : (0:ℝ) < D := by norm_num [D]
        push_cast
        rw [← sub_div]
        have t := sub_pos.mpr v
        field_simp
        ring1
    obtain ⟨c, hc, eq⟩ := h.coeff
    rw [signalN, signalD, hc, List.length_ofFn, cheb_eq _ _ hp c _ _ 0 1
        (by simp [Reference.mode]) (by
            have e : (0:ℝ) < spanD b := by exact_mod_cast hp
            simp [Reference.mode, mul_div_cancel₀ _ e.ne'])]
    rw [a, Int.cast_mul, Int.cast_pow, one_mul]
    have e : (0:ℝ) < spanD b := by exact_mod_cast hp
    rw [mul_comm (D:ℝ), mul_div_mul_left _ _ (pow_ne_zero _ e.ne'), Finset.sum_div]
    unfold Model.curve
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [← eq, Nat.zero_add]
    ring1

structure Node where
    x : ℕ
    u : ℕ
    q : ℕ
    deriving DecidableEq

def area (b : Band) (j : Fin 72) := (b.r-b.l)*(nodes j).2
def shifted (b : Band) (j : Fin 72) := 60 * signalD b + signalN b j
def sourceDecay (b : Band) (j : Fin 72) :=
    decay ((X b j).toNat^2) (50 * Z.toNat^2)

def node (b : Band) (j : Fin 72) : Node :=
    ⟨(X b j).toNat * U / Z.toNat, (shifted b j).toNat * U / (signalD b).toNat,
        (area b j).toNat * Pi.constant * sourceDecay b j / (Z.toNat * 5 * scale)⟩

def Node.pos (z : Node) : Atom := ⟨z.u, z.q * Pi.constant / U⟩
def Node.neg (z : Node) : Atom := ⟨120*U-z.u, z.pos.w⟩

def good (b : Band) (j : Fin 72) : Prop :=
    0 ≤ X b j ∧ 0 ≤ shifted b j ∧ 0 ≤ area b j ∧ area b j ≤ Z ∧
    (node b j).x ≤ 60*U ∧ (node b j).q ≤ U ∧ (node b j).pos.ok

instance (b : Band) (j : Fin 72) : Decidable (good b j) := by
    unfold good
    infer_instance

private theorem ur : (0:ℝ) < U := by norm_num [U]
private theorem un : 0 < U := by norm_num [U]
private theorem tr : (0:ℝ) < T := by norm_num [T]

private theorem roundedUnits (a : ℕ) {b : ℕ} (hb : 0 < b) :
        |((a/b:ℕ):ℝ)/U - (a:ℝ)/b/U| ≤ 1e-90 := by
    rw [← sub_div, abs_div, abs_of_pos ur]
    exact (div_le_div_of_nonneg_right (rounded a hb) ur.le).trans (by norm_num [U])

private theorem nat_real {a : ℤ} (h : 0 ≤ a) : (a.toNat:ℝ) = a := by
    exact_mod_cast Int.toNat_of_nonneg h

private theorem ratio {a b : ℤ} (ha : 0 ≤ a) (hb : 0 < b) :
        |((a.toNat*U/b.toNat:ℕ):ℝ)/U - (a:ℝ)/b| ≤ 1e-90 := by
    have e := roundedUnits (a.toNat * U) (show 0 < b.toNat by omega)
    rw [Nat.cast_mul, nat_real ha, nat_real hb.le,
        mul_div_right_comm, mul_div_cancel_right₀ _ ur.ne'] at e
    exact e

noncomputable def densityAt (P : Model n m) (i : Slot n) (j : Fin 72) :=
    span P i * weight j * sourcePDF (sampleX P i (abscissa j))

private theorem area_eq (h : Represents b P i) (j : Fin 72) :
        (area b j:ℝ)/Z = span P i * weight j := by
    rw [area, Z, span, weight, ← h.lower, ← h.upper]
    have hu : (0:ℝ) < unit := by norm_num [unit]
    have hd : (0:ℝ) < D := by norm_num [D]
    push_cast
    field_simp

variable {j : Fin 72}

private theorem q_error (h : Represents b P i) (g : good b j) :
        |((node b j).q:ℝ)/U - densityAt P i j| ≤ 2e-90 := by
    have zp : 0 < Z.toNat := by have := zd; omega
    have zm : (0:ℝ) < Z := by exact_mod_cast zd
    have bg : |(area b j:ℝ)/Z/5| ≤ 1/5 := by
        rw [abs_of_nonneg (div_nonneg (div_nonneg (by exact_mod_cast g.2.2.1) zm.le)
            (by norm_num))]
        exact div_le_div_of_nonneg_right ((div_le_one zm).mpr
            (by exact_mod_cast g.2.2.2.1)) (by norm_num)
    have e := (decay_spec ((X b j).toNat^2) (show 0 < 50*Z.toNat^2 by positivity)).2
    push_cast at e
    rw [nat_real g.1, nat_real zd.le,
        show (X b j:ℝ)^2/(50*(Z:ℝ)^2) = ((X b j:ℝ)/Z/5)^2/2 by ring1,
        x_eq h] at e
    let x := sampleX P i (abscissa j)
    have a : |(Pi.constant:ℝ)/U| ≤ 1 := by norm_num [Pi.constant,U]
    have c : |exp (-((x/5)^2/2))| ≤ 1 := by
        rw [Real.abs_exp, exp_le_one_iff]
        exact neg_nonpos.mpr (by positivity)
    have u := mul_error a c (show |(Pi.constant:ℝ)/U-phi 0| ≤ 1e-90 by
        simpa only [U,Nat.cast_pow,Nat.cast_ofNat] using Pi.density) e
    have v := mul_le_mul bg u (abs_nonneg _) (by norm_num)
    rw [← abs_mul, mul_sub, area_eq h] at v
    have w := roundedUnits ((area b j).toNat * Pi.constant * sourceDecay b j)
        (Nat.mul_pos (Nat.mul_pos zp (by decide : 0 < 5)) spos)
    push_cast at w
    rw [nat_real g.2.2.1, nat_real zd.le, show
        (area b j:ℝ)*Pi.constant*sourceDecay b j/(Z*5*scale:ℝ)/U =
            (area b j:ℝ)/Z/5*(Pi.constant/(U:ℝ)*value (sourceDecay b j)) by
                unfold value; ring1, area_eq h] at w
    rw [densityAt, sourcePDF, source_pdf, phi_exp]
    rw [← div_eq_inv_mul, ← mul_div_assoc, ← div_mul_eq_mul_div]
    exact (chain w v).trans (by norm_num)

private theorem gaussian_lip (x y : ℝ) :
        |exp (-(x^2/2)) - exp (-(y^2/2))| ≤ |x-y| := by
    let f (t : ℝ) := exp (-(t^2/2))
    have d (t : ℝ) (_ : t ∈ (univ : Set ℝ)) :
            HasDerivWithinAt f (f t * (-t)) univ t := by
        have h := ((((hasDerivAt_id' t).pow 2).div_const 2).neg).exp
        convert h.hasDerivWithinAt using 1
        simp only [f, Pi.neg_apply, Pi.pow_apply]
        ring1
    have u (t : ℝ) (_ : t ∈ (univ : Set ℝ)) : ‖f t * (-t)‖ ≤ 1 := by
        unfold f
        rw [Real.norm_eq_abs, abs_mul, abs_neg, Real.abs_exp, Real.exp_neg,
            inv_mul_le_iff₀ (Real.exp_pos _), mul_one]
        exact le_trans (by nlinarith [sq_nonneg (|t| - 1), sq_abs t])
            (Real.add_one_le_exp (t^2/2))
    simpa only [Real.norm_eq_abs, one_mul] using
        (convex_univ : Convex ℝ (univ : Set ℝ)).norm_image_sub_le_of_norm_hasDerivWithin_le
            d u (mem_univ y) (mem_univ x)

private theorem action_error (h : Represents b P i) (g : good b j) :
        |(node b j).pos.action - (60 + P.curve i (sampleX P i (abscissa j)))| ≤ 1e-90 := by
    have p := signal_pos h
    have d : 0 < signalD b := mul_pos (by norm_num [D]) (pow_pos p _)
    have r := ratio g.2.1 d
    have u : (0:ℝ) < signalD b := by exact_mod_cast d
    rw [show (shifted b j:ℝ) / signalD b = 60 + (signalN b j:ℝ) / signalD b by
        rw [shifted, Int.cast_add, Int.cast_mul, Int.cast_ofNat, add_div,
            mul_div_cancel_right₀ _ u.ne'], s_eq h j] at r
    exact r

private theorem q_cap (g : good b j) : |((node b j).q:ℝ)/U| ≤ 1 := by
    rw [abs_of_nonneg (div_nonneg (Nat.cast_nonneg _) ur.le), div_le_one ur]
    exact_mod_cast g.2.2.2.2.2.1

private theorem mass_error (h : Represents b P i) (g : good b j) :
        |(node b j).pos.mass - densityAt P i j * phi 0| ≤ 4e-90 := by
    have v : |phi 0| ≤ 1 := by
        rw [abs_of_pos (phi_pos _)]
        exact phi_zero_lt16.le.trans (by norm_num)
    have d : |(Pi.constant:ℝ)/U - phi 0| ≤ 1e-90 := by
        simpa only [U,Nat.cast_pow,Nat.cast_ofNat] using Pi.density
    have l := roundedUnits ((node b j).q * Pi.constant) un
    rw [Nat.cast_mul, show ((node b j).q:ℝ)*Pi.constant/U/U =
        (node b j).q/(U:ℝ)*(Pi.constant/(U:ℝ)) by ring1] at l
    exact (chain l (mul_error (q_cap g) v (q_error h g) d)).trans (by norm_num)

private theorem price_error (y t q : ℝ) {l : ℕ} (hl : l ≤ 2) (u : a.ok)
        (s : |a.action - (60+t)| ≤ 1e-90) (w : |a.mass - q * phi 0| ≤ 4e-90) :
        |atomPrice a y l - q * (phi (y-t)*(60+t)^l)| ≤ 1e-84 := by
    obtain ⟨m0,m1,a0,a1⟩ := atom_bounds u
    have z : |a.action| ≤ 120 := by rwa [abs_of_nonneg a0]
    have c : |60+t| ≤ 121 := by
        have d := abs_sub_abs_le_abs_sub (60+t) a.action
        rw [abs_sub_comm (60+t)] at d
        linarith only [d,z,s]
    have p : |a.action^l - (60+t)^l| ≤ 3e-88 := by
        interval_cases l
        · norm_num
        · simpa using s.trans (show (1e-90:ℝ) ≤ 3e-88 by norm_num)
        rw [pow_two, pow_two]
        exact (mul_error z c s s).trans (by norm_num)
    have x : |exp (-((y-t)^2/2))| ≤ 1 := by
        rw [Real.abs_exp, exp_le_one_iff]
        exact neg_nonpos.mpr (by positivity)
    have e := gaussian_lip (y+60-a.action) (y-t)
    rw [show y+60-a.action-(y-t) = -(a.action-(60+t)) by ring1, abs_neg] at e
    have k := mul_error (show |a.mass| ≤ 1 by rwa [abs_of_nonneg m0]) x w (e.trans s)
    have f : |a.mass * exp (-((y+60-a.action)^2/2))| ≤ 1 := by
        rw [abs_mul, abs_of_nonneg m0, Real.abs_exp]
        exact mul_le_one₀ m1 (Real.exp_pos _).le
            (Real.exp_le_one_iff.mpr (neg_nonpos.mpr (by positivity)))
    have b : |(60+t)^l| ≤ 121^2 := by
        rw [abs_pow]
        exact (pow_le_pow_left₀ (abs_nonneg _) c _).trans (pow_le_pow_right₀ (by norm_num) hl)
    rw [phi_exp, ← mul_assoc, ← mul_assoc]
    exact (mul_error f b k p).trans (by norm_num)

private theorem pair_error (z : Node) (y t q : ℝ) {l : ℕ} (hl : l ≤ 2) (u : z.pos.ok)
        (f : |z.pos.action - (60+t)| ≤ 1e-90) (w : |z.pos.mass - q*phi 0| ≤ 4e-90) :
        |atomPrice z.pos y l + atomPrice z.neg y l -
            q * (phi (y-t)*(60+t)^l + phi (y+t)*(60-t)^l)| ≤ 2e-84 := by
    have v : z.neg.ok := ⟨u.1,Nat.sub_le _ _⟩
    have k : z.neg.action = 120 - z.pos.action := by
        have w : z.u ≤ 120*U := u.2
        unfold Atom.action Node.neg Node.pos
        dsimp only
        rw [Nat.cast_sub w, Nat.cast_mul, Nat.cast_ofNat, sub_div,
            mul_div_cancel_right₀ _ ur.ne']
    have fs : |z.neg.action - (60 + -t)| ≤ 1e-90 := by
        rw [k, show 120 - z.pos.action - (60 + -t) =
            -(z.pos.action - (60 + t)) by ring1, abs_neg]
        exact f
    have a := price_error y t _ hl u f w
    have b' := price_error y (-t) q hl v fs w
    rw [sub_neg_eq_add, ← sub_eq_add_neg] at b'
    rw [mul_add, add_sub_add_comm]
    exact (abs_add_le _ _).trans ((add_le_add a b').trans (by norm_num))

def nodesOf (bs : Slot n → Band) :=
    (List.ofFn fun i => List.ofFn (node (bs i))).flatten

def atomsOf (zs : List Node) :=
    zs.flatMap (fun z => [z.pos,z.neg])

structure Valid (bs : Slot n → Band) (P : Model n m) : Prop where
    bands : ∀ i, Represents (bs i) P i
    check : ∀ i j, good (bs i) j
    size : n ≤ 7

variable {bs : Slot n → Band}

private theorem quad_error (h : Valid bs P) (f : ℝ → ℝ → ℝ) (w : Node → ℝ)
        (e : ∀ i j, |w (node (bs i) j) - densityAt P i j *
            f (sampleX P i (abscissa j)) (P.curve i (sampleX P i (abscissa j)))| ≤ 2e-84) :
        |((nodesOf bs).map w).sum - ∑ i, approx P i f| ≤ 2e-81 := by
    simp only [nodesOf, List.map_flatten, List.sum_flatten, List.map_ofFn, Function.comp_def,
        List.sum_ofFn]
    have u (i : Slot n) :
            |(∑ j, w (node (bs i) j)) - approx P i f| ≤ (72:ℝ)*2e-84 := by
        unfold approx rule
        rw [Finset.mul_sum]
        have d := sum_error (e i)
        simpa only [densityAt, mul_assoc, Nat.cast_ofNat] using d
    have v : (n:ℝ)+1 ≤ 8 := by exact_mod_cast Nat.succ_le_succ h.size
    exact (sum_error u).trans (by push_cast; linarith only [v])

private theorem table_error (h : Valid bs P) (y : ℝ) {l : ℕ} (hl : l ≤ 2) :
        |((atomsOf (nodesOf bs)).map fun a => atomPrice a y l).sum - finiteMoment P y l| ≤
            2e-81 := by
    have a : ∀ zs : List Node, ((atomsOf zs).map fun a => atomPrice a y l).sum =
            (zs.map fun z => atomPrice z.pos y l + atomPrice z.neg y l).sum := by
        intro zs
        induction zs with
        | nil => simp [atomsOf]
        | cons z zs ih =>
            simp only [atomsOf, List.flatMap_cons, List.cons_append, List.nil_append,
                List.map_cons, List.sum_cons] at ih ⊢
            rw [ih, add_assoc]
    rw [a]
    refine quad_error h (kernel y l) _ (fun i j => ?_)
    have g := h.check i j
    exact pair_error _ y _ _ hl g.2.2.2.2.2.2 (action_error (h.bands i) g)
        (mass_error (h.bands i) g)

private theorem table_size (h : Valid bs P) : (atomsOf (nodesOf bs)).length ≤ 1200 := by
    have q : ∀ zs : List Node, (atomsOf zs).length = 2*zs.length := by
        intro zs
        induction zs with
        | nil => rfl
        | cons z zs ih =>
            simp only [atomsOf, List.flatMap_cons, List.length_append, List.length_cons,
                List.length_nil] at ih ⊢
            omega
    rw [q]
    simp only [nodesOf, List.length_flatten, List.map_ofFn, Function.comp_def, List.length_ofFn,
        List.sum_ofFn, Finset.sum_const, Finset.card_univ, Fintype.card_fin, smul_eq_mul]
    have := h.size
    omega

private theorem table_ok (h : Valid bs P) :
        ∀ a ∈ atomsOf (nodesOf bs), a.ok := by
    intro a ha
    simp only [atomsOf, nodesOf, List.mem_flatMap, List.mem_flatten, List.mem_ofFn,
        List.mem_cons, List.not_mem_nil, or_false] at ha
    obtain ⟨z,⟨ys,⟨i,rfl⟩,hy⟩,k⟩ := ha
    obtain ⟨j,rfl⟩ := List.mem_ofFn.mp hy
    have t := (h.check i j).2.2.2.2.2.2
    rcases k with rfl|rfl
    · exact t
    exact ⟨t.1,Nat.sub_le _ _⟩

open Panel (coefficient)

def bands (i : Slot 5) : Band :=
    ⟨CoreStart.start i, CoreStart.edge i, if i = 0 then 0 else CoreStart.start i,
        CoreStart.edge i, List.ofFn (coefficient i)⟩

end Fixed

open Fixed (bands D)
open Panel (coefficient scaled)

noncomputable section

def model : Model 5 0 where
    R := Reference.base 5
    h := 1 / 384
    cuts := fun j => Reference.base j.castSucc
    first := -Reference.base 0
    last := Reference.base 5
    modes := 16
    coeff := fun i j => Reference.phasePoly (Reference.curves i j) 0

theorem ends (i : Slot 5) :
        Fin.cons (α := fun _ => ℝ) model.first model.cuts i = Reference.prev i 0 ∧
        left model i = (if i = 0 then 0 else Reference.prev i 0) ∧
        right model i = Reference.base i := by
    simp only [Reference.prev, neg_zero, Reference.cut_zero]
    fin_cases i <;> exact ⟨rfl,rfl,rfl⟩

theorem represents (i : Slot 5) : Fixed.Represents (bands i) model i := by
    obtain ⟨a,b,c⟩ := ends i
    obtain ⟨d,e⟩ := CoreStart.scaledEnds i
    have f : ((bands i).A:ℝ) / D = Reference.prev i 0 := by
        rw [Fixed.D, Int.cast_pow, Int.cast_ofNat]
        exact d.symm
    have g : ((bands i).B:ℝ) / D = Reference.base i := by
        rw [Fixed.D, Int.cast_pow, Int.cast_ofNat]
        exact e.symm
    refine ⟨f.trans a.symm, g.trans c.symm, ?_, g.trans c.symm,
        ⟨coefficient i, rfl, ?_⟩, sub_pos.mp (CoreStart.sheet i).1⟩
    · rw [b, ← f]
      simp [bands, apply_ite Int.cast, ite_div]
    intro j
    rw [Fixed.D, Int.cast_pow, Int.cast_ofNat]
    exact (scaled i j).symm

theorem physical (i : Slot 5) (x : ℝ) :
        model.curve i x = Reference.signal i 0 x := by
    obtain ⟨a,_,b⟩ := ends i
    unfold right at b
    have c : model.last = model.R := rfl
    unfold Model.curve Model.arg Reference.signal
    simp only [a, c, b, Reference.cut_zero]
    rfl

theorem disc : Disc model := by
    have box (i : Slot 5) : left model i < right model i ∧ right model i - left model i ≤ 10 := by
        have u := (represents i).lower
        have v := (represents i).upper
        rw [← u, ← v, ← sub_div]
        have t : (0:ℝ) < D := by norm_num [Fixed.D]
        rw [div_lt_div_iff_of_pos_right t, div_le_iff₀ t]
        have ch : ∀ j, (bands j).l < (bands j).r ∧ (bands j).r - (bands j).l ≤ 10 * D :=
            by decide +kernel
        rw [← Int.cast_sub]
        exact_mod_cast ch i
    refine disc_test (D := 10^15) (c := coefficient) (fun i => (box i).1)
        (by change -(3.294624623518283:ℝ) ≤ 0; norm_num) le_rfl
        (by change (40.375:ℝ) ≤ 60; norm_num) (fun i => (box i).2) (by norm_num) ?_ ?_
    · intro i k
      rw [Int.cast_pow, Int.cast_ofNat]
      exact scaled i k
    change ∀ i : Slot 5, (∑ k : Fin 16, |coefficient i k| * 9^k.val) ≤ 60 * 10^15 ∧
        (∑ k : Fin 16, if k.val = 0 then 0 else |coefficient i k| * 9^k.val) ≤ 2 * 10^15
    simp only [Fin.sum_univ_succ, Finset.univ_eq_empty, Finset.sum_empty]
    decide +kernel

theorem live : 0 < model.R := by change (0:ℝ) < 40.375; norm_num

def law := population model.meas (Anchor.source_Ioo (neg_lt_self live))

theorem cap : Bounded law 38 := by
    refine retained _ _ (by norm_num) ?_
    refine .of_forall (Model.cap disc.order (by norm_num) ?_)
    intro i x k
    rw [physical]
    change x ∈ Icc (left model i) (right model i) at k
    rw [(ends i).2.1, (ends i).2.2] at k
    have b : Reference.prev i 0 ≤ x := by
        refine le_trans ?_ k.1
        split
        · subst i
          norm_num [Reference.prev, Reference.cut_zero, Reference.base]
        exact le_rfl
    have m := CoreStart.dev_bound i ⟨b,k.2⟩
    obtain ⟨_,_,u,v,_⟩ := CoreStart.radius i
    unfold CoreStart.dev at m
    linarith only [abs_sub_abs_le_abs_sub (Reference.signal i 0 x) (Fix.val (CoreStart.band i).μ),
        m,u,v]

theorem actual (y : ℝ) : law.den y = model.den y ∧ law.num y = model.num y := by
    have d := Mirrors.inner model.meas (Model.odd disc.order live) live
    have m (i : Slot 5) (x : ℝ) (hx : x ∈ part model.cuts model.R i) :
            model.extension x = model.curve i x := by
        rw [Model.extension, if_neg (not_lt.mpr ((bounds disc.order i).1.trans hx.1.le)),
            Model.band disc.order hx]
    have a := d.signal (Anchor.source_Ioo (neg_lt_self live)) y
    have b := d.centered (Anchor.source_Ioo (neg_lt_self live)) y 0
    rw [cut_up live disc.order (both_int model.meas y)] at a
    rw [defect, zero_mul, sub_zero, cut_up live disc.order (residual_int model.meas y 0)] at b
    constructor
    · unfold Model.den Model.referenceSum
      refine a.trans (Finset.sum_congr rfl fun i _ => integral_congr_ae ?_)
      filter_upwards [ae_restrict_mem measurableSet_Ioo] with x h
      rw [m i x h]
    unfold Model.num Model.referenceSum
    refine b.trans (Finset.sum_congr rfl fun i _ => integral_congr_ae ?_)
    filter_upwards [ae_restrict_mem measurableSet_Ioo] with x h
    rw [m i x h]

theorem odd_zero : Reference.signal 0 0 =ᵐ[source] reflect (Reference.signal 0 0) := by
    refine .of_forall fun x => ?_
    have a : Reference.prev 0 0 = -Reference.cut 0 0 := by simp [Reference.prev]
    have b : 0 < Reference.cut 0 0 := by
        rw [Reference.cut_zero]
        norm_num [Reference.base]
    let w := Reference.cut 0 0
    have e : 2 * (-x - -w) / (w - -w) - 1 = -(2*(x - -w) / (w - -w) - 1) := by
        have : 0 < w := b
        field_simp
        ring
    unfold w at e
    simp only [reflect, Reference.signal, a, e, ← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [Cal.mode_sign, ← mul_assoc, ← neg_mul]
    have t := Cal.central_sign 0 j
    change -(Reference.phasePoly (Reference.curves 0 j) (200 * -(0:ℝ)) *
        (-1:ℝ)^j.val) = Reference.phasePoly (Reference.curves 0 j) (200 * 0) at t
    simp only [neg_zero,mul_zero] at t
    rw [t]

open Panel (fixedTerm fixedTotal)

def piece (f : Bool) (y t : ℝ) := (if f then t else 1) * phi (y-t)

theorem mirror_total (f : Bool) (y : ℝ) :
        fixedTotal f y = model.referenceSum fun i x =>
            piece f y (model.curve i x) + piece f y (-model.curve i x) := by
    have pos : 0 < Reference.base 0 := by norm_num [Reference.base]
    have m := Mirrors.inner (show Measurable (Reference.signal 0 0) by fun_prop) odd_zero pos
    have int (s : ℝ → ℝ) (h : Measurable s) :
            Integrable (fun x => piece f y (s x)) source := by
        cases f
        · simpa [piece] using kernel_integrable h y
        exact numerator_integrable h y
    have a : fixedTerm f 0 y = ∫ x in part model.cuts model.R 0,
            piece f y (model.curve 0 x) + piece f y (-model.curve 0 x) ∂source := by
        rw [fixedTerm, show Reference.prev 0 0 = -Reference.base 0 by
            simp [Reference.prev, Reference.cut_zero]]
        have e := m.split (f := fun _ t => piece f y t)
            (by cases f <;> simp only [piece, Bool.false_eq_true, if_false,
                if_true] <;> fun_prop) (int _ m.measurable)
        rw [← integral_add (int _ m.measurable).integrableOn
            (int _ m.measurable.neg).integrableOn] at e
        simp only [physical]
        exact e
    rw [Model.referenceSum, Fin.sum_univ_succ, fixedTotal, a, add_right_inj]
    refine Finset.sum_congr rfl fun i _ => ?_
    have b : part model.cuts model.R i.succ =
            Ioo (Reference.prev i.succ 0) (Reference.base i.succ) := by
        change Ioo (left model i.succ) (right model i.succ) = _
        rw [(ends _).2.1, (ends _).2.2, if_neg (Fin.succ_ne_zero _)]
    rw [integral_add (int _ (model.cont i.succ).measurable).integrableOn
        (int _ (model.cont i.succ).measurable.neg).integrableOn, b, fixedTerm, fixedTerm,
        ← integral_const_mul]
    simp only [physical, piece, add_right_inj]
    refine integral_congr_ae (.of_forall fun x => ?_)
    have eq (t : ℝ) : phi (-y-t) = phi (y- -t) := by
        rw [show -y-t = -(y- -t) by ring, phi_even]
    cases f <;> simp [eq]

theorem receiver_eq (y : ℝ) : CoreStart.receiver y = forecast model y := by
    have a : fixedTotal false y = model.den y := by
        simp [mirror_total, piece, Model.den, both]
    have b : fixedTotal true y = model.num y := by
        simp [mirror_total, piece, Model.num, Frozen.residual, Panel.term]
    rw [CoreStart.receiver, a, b, forecast]

end

namespace Fixed

/- Each block certifies the decoder at 512 consecutive observation sites.
The second packing direction accumulates powers of the distance to the
lattice center. Keeping the two directions separate makes all digits
nonnegative. The sentinel in bad records rejected mass or signal bounds. -/

def B : ℕ := 10^35

structure Row where
    w : ℕ
    g : ℕ

def Row.ok (a : Row) := a.w ≤ B ∧ a.g ≤ 120 * B
instance (a : Row) : Decidable a.ok := by unfold Row.ok; infer_instance

def sampleAt (j d n : ℕ) : Row :=
    ⟨decay (diff j 4096 ^ 2) (2*384^2) * B / scale, n * B / d⟩

structure Sums where
    mass : ℕ
    first : ℕ
    second : ℕ
    deriving DecidableEq

def Sums.plus (a b : Sums) : Sums :=
    ⟨a.mass + b.mass, a.first + b.first, a.second + b.second⟩

def Sums.zero : Sums := ⟨0,0,0⟩

def powers (j : ℕ) : ℕ :=
    if j = 0 then 1 else ((radix*j)^33 - 1)/(radix*j - 1)

def cell (j : ℕ) (z : Row) : Sums :=
    let t := powers (diff j 4096) * z.w
    ⟨t,t*z.g,t*z.g^2⟩

structure Ledger where
    neg : Sums
    pos : Sums
    bad : ℕ
    deriving DecidableEq

def Ledger.plus (a b : Ledger) : Ledger :=
    ⟨a.neg.plus b.neg, a.pos.plus b.pos, a.bad+b.bad⟩

def Ledger.zero : Ledger := ⟨.zero,.zero,0⟩

def record (j d n : ℕ) :=
    let z := sampleAt j d n
    let s := cell j z
    let b := if 10^40 ≤ d ∧ z.ok then 0 else 1
    if j < 4096 then Ledger.mk s .zero b else Ledger.mk .zero s b

def rows (q p a b : ℕ) : ℕ → Ledger
    | 0 => .zero
    | k+1 => (rows q p a b k).plus (record (p+k)
        (read 384 (q+p) k 0 a) (read 384 (q+p) k 1 b))

def slab (q p : ℕ) (xs : List Atom) :=
    rows q p (total 384 (q+p) 0 xs) (total 384 (q+p) 1 xs)

inductive Scan (q : ℕ) (xs : List Atom) : ℕ → Ledger → Prop where
    | start : Scan q xs 0 .zero
    | step {p k a c} (b : Ledger) : Scan q xs p a → k ≤ 512 →
        slab q p xs k = b → a.plus b = c → Scan q xs (p+k) c

end Fixed
end Source

open Source Source.Fixed

/-- Grid point closest to the center coefficient of each reference curve. -/
def anchorSite : Reference.Index → ℕ := ![0,2522,5112,7829,10721,13826]

namespace Observation

open Filter Asymptotics
open CoreStart (receiver)

noncomputable section

def mesh : ℝ := 1 / 384

def test (b u t g : ℝ) := (t*(g-u)^2 - 2*(g-u)) + b

def integrand (b u c t : ℝ) :=
    phi (t - (u-c)) * test b u (t - (u-c)) (receiver (c+t))

theorem value_eq (b u c : ℝ) :
        (∫ t, integrand b u c t) = 2 * Panel.fixedGrad u + b := by
    have h := CoreStart.receiver_moderate.err u
    have d := (moderate_id.mul h.sq).sub ((moderate_const 2).mul h)
    rw [CoreStart.gradient_formula]
    dsimp only
    rw [mul_div_cancel₀ _ (by norm_num : (2:ℝ) ≠ 0), velocity_integral CoreStart.receiver_moderate]
    have a : (∫ _ : ℝ, b ∂noise) = b := by simp
    conv_rhs => rhs; rw [← a]
    rw [← integral_add (d.integrable _ _) (integrable_const _), Lateral.Budget.normal]
    conv_rhs => rw [← integral_sub_right_eq_self _ (u-c)]
    refine integral_congr_ae (.of_forall fun t => ?_)
    simp only [integrand, test, err, show u + (t - (u-c)) = c+t by ring]

def extReceiver (z : ℂ) := Frozen.moment law 1 z / Frozen.moment law 0 z

theorem re_axis (x : ℝ) : extReceiver x = (receiver x : ℂ) := by
    have n : (phi x:ℂ) * Frozen.moment law 1 x = ↑(law.num x) := by
        simpa only [pow_one] using real_moment law 1 x
    have d : (phi x:ℂ) * Frozen.moment law 0 x = ↑(law.den x) := by
        simpa only [pow_zero,one_mul,Cloud.raw,Cloud.den] using real_moment law 0 x
    rw [extReceiver, receiver_eq, Source.forecast, ← (actual x).1, ← (actual x).2,
        Complex.ofReal_div, ← n, ← d, mul_div_mul_left _ _ (Complex.ofReal_ne_zero.mpr
            (phi_pos x).ne')]

theorem strip : Width 38 0.03 := ⟨by norm_num,by linarith [Real.pi_gt_three]⟩

theorem ext_bound {z : ℂ} (h : |z.im| ≤ 0.03) : ‖extReceiver z‖ ≤ 760 := by
    rw [extReceiver, norm_div, div_le_iff₀ (cap.positive strip h)]
    have a := cap.upper 1 z
    rw [pow_one] at a
    have b := mul_le_mul_of_nonneg_right (beam_bound cap.width strip (by norm_num))
        (laplace_pos law z.re).le
    linarith only [a,b,cap.lower strip h]

def extensionAt (b u c : ℝ) (z : ℂ) :=
    let t := (mesh:ℂ)*z - ↑(u-c)
    let v := extReceiver ((c:ℂ) + (mesh:ℂ)*z) - u
    (mesh:ℂ) * ((phi 0:ℂ)*Complex.exp (-(t^2/2)) * ((t*v^2 - 2*v) + b))

theorem real_line (b u c x : ℝ) :
        line (extensionAt b u c) 0 x = ↑(mesh * integrand b u c (mesh*x)) := by
    simp only [line, extensionAt, Complex.ofReal_zero, zero_mul, add_zero,
        ← Complex.ofReal_mul, ← Complex.ofReal_add, re_axis]
    rw [integrand, phi_exp (mesh*x-(u-c)), test]
    push_cast
    rfl

theorem differential (b u c : ℝ) (z : ℂ) (hz : |z.im| ≤ 11.52) :
        DifferentiableAt ℂ (extensionAt b u c) z := by
    have k : |((c:ℂ) + (mesh:ℂ)*z).im| ≤ 0.03 := by
        simp only [Complex.add_im, Complex.ofReal_im, zero_add, Complex.im_ofReal_mul,
            abs_mul, abs_of_pos (by norm_num [mesh] : 0 < mesh)]
        unfold mesh
        linarith
    have h : DifferentiableAt ℂ (fun w : ℂ => extReceiver (c + mesh*w)) z :=
        (((cap.entire 1 _).div (cap.entire 0 _) (norm_pos_iff.mp (cap.positive strip k))).comp
            z (f := fun w : ℂ => c + mesh*w) (by fun_prop))
    have d : DifferentiableAt ℂ (fun w : ℂ => mesh*w - ↑(u-c)) z := by fun_prop
    exact ((((d.pow 2).div_const 2).neg.cexp.const_mul (phi 0 : ℂ)).mul
        (((d.mul ((h.sub_const (u:ℂ)).pow 2)).sub ((h.sub_const (u:ℂ)).const_mul 2)).add_const
            (b:ℂ))).const_mul (mesh:ℂ)

theorem envelope {t v : ℝ} (p : |v| ≤ 0.14) :
        phi (t-v) * (|t|+2) ≤ 10 * phi (t/2) := by
    have m : |t| + 2 ≤ 10 * Real.exp ((t-v)^2/2 - (t/2)^2/2) := by
        have a : v^2 ≤ 0.14^2 := sq_le_sq.mpr (p.trans (le_abs_self _))
        nlinarith only [Real.add_one_le_exp ((t-v)^2/2 - (t/2)^2/2),a,
            sq_nonneg (t-2*v),sq_nonneg (|t|-1),sq_abs t]
    refine (mul_le_mul_of_nonneg_left m (phi_pos _).le).trans_eq ?_
    rw [phi_exp (t-v), phi_exp (t/2), mul_left_comm _ 10, mul_assoc, ← Real.exp_add]
    ring_nf

def bound (x : ℝ) := mesh * 2e7 * phi (mesh*x/2)

theorem majorant {u b c : ℝ} (h : |u-c| ≤ 0.14) (j : |u| ≤ 38) (k : |b| ≤ 10)
        (y : ℝ) (p : |y| ≤ 11.52) (x : ℝ) :
        ‖line (extensionAt b u c) y x‖ ≤ bound x := by
    let z : ℂ := x + y * Complex.I
    let t : ℂ := mesh*z - ↑(u-c)
    let a : ℂ := c + mesh*z
    let v : ℂ := extReceiver a - u
    have hm : 0 < mesh := by norm_num [mesh]
    have q : |mesh*y| ≤ 0.03 := by
        rw [abs_mul, abs_of_pos hm]
        unfold mesh
        linarith
    have s : |a.im| ≤ 0.03 := by simpa [a,z] using q
    have r : |t.im| ≤ 0.03 := by simpa [t,z] using q
    have f : t.re = mesh*x - (u-c) := by simp [t,z]
    have g : ‖v‖ ≤ 800 := (norm_sub_le _ _).trans (by
        rw [Complex.norm_real, Real.norm_eq_abs]
        linarith only [ext_bound s,j])
    have w : ‖t‖ ≤ |mesh*x| + 1 := by
        refine (Complex.norm_le_abs_re_add_abs_im t).trans ?_
        rw [f]
        linarith only [r,abs_sub (mesh*x) (u-c),h]
    have e : ‖(t*v^2-2*v) + b‖ ≤ 1e6 * (|mesh*x|+2) := by
        refine (norm_add_le _ _).trans ((add_le_add (norm_sub_le _ _) le_rfl).trans ?_)
        rw [norm_mul, norm_pow, norm_mul, Complex.norm_ofNat, Complex.norm_real, Real.norm_eq_abs]
        have m := mul_le_mul w (pow_le_pow_left₀ (norm_nonneg _) g 2)
            (sq_nonneg _) (by positivity)
        linarith only [k,m,g,abs_nonneg (mesh*x)]
    have l : Real.exp (t.im^2/2) ≤ 2 := by
        have i : t.im^2/2 ≤ 0.5 := by
            nlinarith only [sq_le_sq.mpr (r.trans (le_abs_self _))]
        exact (Real.exp_le_exp.mpr i).trans (by exp_bound)
    change ‖(mesh:ℂ) * ((phi 0 * Complex.exp (-(t^2/2))) * ((t*v^2-2*v) + b))‖ ≤ _
    rw [norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hm, norm_mul,
        Frozen.size, f, bound, mul_assoc mesh]
    refine mul_le_mul_of_nonneg_left ?_ hm.le
    refine (mul_le_mul (mul_le_mul_of_nonneg_left l (phi_pos _).le) e (norm_nonneg _)
        (by have := phi_pos (mesh*x-(u-c)); positivity)).trans ?_
    linarith only [envelope (t := mesh*x) h]

theorem tube {u b c : ℝ} (h : |u-c| ≤ 0.14) (j : |u| ≤ 38) (k : |b| ≤ 10) :
        Tube (extensionAt b u c) bound 11.52 4e7 := by
    have p : 0 < mesh/2 := by norm_num [mesh]
    have eq : bound = fun x => mesh*2e7 * phi (mesh/2*x) := by
        ext x
        rw [bound,div_mul_eq_mul_div]
    refine ⟨by norm_num,by norm_num,differential _ _ _,majorant h j k,?_,?_,?_⟩
    · rw [eq]
      exact ((integrable_comp_mul_left_iff _ p.ne').mpr
          (show Integrable phi volume from integrable_gaussianPDFReal 0 1)).const_mul _
    · rw [eq, integral_const_mul, Measure.integral_comp_mul_left, abs_of_pos (inv_pos.mpr p),
          smul_eq_mul, show (∫ x, phi x) = 1 from integral_gaussianPDFReal_eq_one 0
              (one_ne_zero : (1:NNReal) ≠ 0)]
      norm_num [mesh]
    rw [eq]
    apply IsBigO.const_mul_left
    refine isBigO_iff.mpr ⟨2*phi 0/(mesh/2)^2,?_⟩
    filter_upwards [tendsto_norm_cocompact_atTop.eventually (eventually_ge_atTop (1:ℝ))]
        with x hx
    have a : 0 < |x| := lt_of_lt_of_le zero_lt_one hx
    simp only [Frozen.span, Real.norm_eq_abs, abs_of_pos (phi_pos _),
        Real.rpow_neg (abs_nonneg _), Real.rpow_two, abs_of_nonneg (by positivity : 0 ≤ (|x|^2)⁻¹)]
    rw [← div_eq_mul_inv, le_div_iff₀ (by positivity), le_div_iff₀ (by positivity)]
    rw [sq_abs]
    linarith only [quadratic (mesh/2*x)]

theorem receiver_bound (y : ℝ) : |receiver y| ≤ 38 := by
    rw [CoreStart.receiver, abs_div, abs_of_pos (CoreStart.total_pos _),
        div_le_iff₀ (CoreStart.total_pos _)]
    simp only [Panel.fixedTotal, if_true, Bool.false_eq_true, if_false, one_mul, neg_one_mul,
        mul_add, Finset.mul_sum]
    refine (abs_add_le _ _).trans (add_le_add (CoreStart.term_bound _ _)
        ((Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun i _ => ?_)))
    refine (abs_add_le _ _).trans (add_le_add (CoreStart.term_bound _ _) ?_)
    rw [abs_neg]
    exact CoreStart.term_bound _ _

theorem real_tail {u b c t : ℝ} (h : |u-c| ≤ 0.14) (j : |u| ≤ 38) (k : |b| ≤ 10)
        (l : 10.65 ≤ |t|) :
        |integrand b u c t| ≤ 2e5 * phi (|t|-0.25) := by
    let v := receiver (c+t)-u
    have a : |v| ≤ 76 := (abs_sub _ _).trans (by linarith only [j,receiver_bound (c+t)])
    have r : |test b u (t-(u-c)) (receiver (c+t))| ≤ 6000 * (|t|+1) := by
        unfold test
        refine (abs_add_le _ _).trans ((add_le_add (abs_sub _ _) k).trans ?_)
        rw [abs_mul, abs_pow, abs_mul, abs_of_pos (by norm_num : (0:ℝ)<2)]
        have q := mul_le_mul ((abs_sub t (u-c)).trans (add_le_add le_rfl h))
            (pow_le_pow_left₀ (abs_nonneg _) a 2) (sq_nonneg _) (by positivity)
        unfold v at a q
        linarith only [q,a,l]
    have e : 6000 * (|t|+1) ≤ 2e5 * Real.exp ((t-(u-c))^2/2-(|t|-0.25)^2/2) := by
        have p : |t| - 0.14 ≤ |t-(u-c)| := by linarith [abs_sub_abs_le_abs_sub t (u-c)]
        have q := pow_le_pow_left₀ (by linarith : 0 ≤ |t|-0.14) p 2
        rw [sq_abs (t-(u-c))] at q
        linarith only [l,q,Real.add_one_le_exp ((t-(u-c))^2/2-(|t|-0.25)^2/2)]
    rw [integrand, abs_mul, abs_of_pos (phi_pos _)]
    refine (mul_le_mul_of_nonneg_left (r.trans e) (phi_pos _).le).trans_eq ?_
    rw [phi_exp (t-(u-c)), phi_exp (|t|-0.25), mul_left_comm _ (2e5:ℝ), mul_assoc,
        ← Real.exp_add]
    ring_nf

theorem price {u b c : ℝ} (h : |u-c| ≤ 0.14) (j : |u| ≤ 38) (k : |b| ≤ 10)
        (n : ℕ) (m : ℤ) (e : |(m:ℝ)| = n + 4096 + 1) :
        ‖line (extensionAt b u c) 0 m‖ ≤ (0.98:ℝ)^n * 3e-21 := by
    have p : 0 < mesh := by norm_num [mesh]
    have t : |mesh*m| = mesh * (n + 4096 + 1) := by rw [abs_mul, abs_of_pos p, e]
    rw [real_line, Complex.norm_real, Real.norm_eq_abs, abs_mul, abs_of_pos p]
    refine (mul_le_mul_of_nonneg_left (real_tail h j k ?_) p.le).trans ?_
    · rw [t,mesh]
      linarith [(Nat.cast_nonneg (α := ℝ) n)]
    have m₀ : |(10.4:ℝ)+mesh*n| ≤ |(|mesh*m|-0.25)| := by
        rw [abs_of_nonneg (by positivity : (0:ℝ) ≤ 10.4+mesh*n)]
        refine le_trans ?_ (le_abs_self _)
        rw [t,mesh]
        linarith
    have g := (phi_mono m₀).trans (Frozen.geometric n)
    have r : Frozen.ratio mesh 10.4 ≤ 0.98 := by
        rw [Frozen.ratio, Real.exp_neg, inv_le_iff_one_le_mul₀ (Real.exp_pos _),mesh]
        linarith only [Real.add_one_le_exp (10.4*(1/384))]
    have d : phi 10.4 ≤ 4e-24 := by
        rw [phi_exp]
        exact (mul_le_of_le_one_left (Real.exp_pos _).le (phi_zero_lt.le.trans
            (by norm_num))).trans ((decays 54 (by norm_num)).trans (by norm_num))
    have w := g.trans (mul_le_mul (pow_le_pow_left₀ (Real.exp_pos _).le r n) d
        (phi_pos _).le (by positivity))
    unfold mesh at w ⊢
    linarith only [w,show (0:ℝ) ≤ 0.98^n by positivity]

def loc (i : ℕ) : ℝ := ((i:ℝ) - 4096) / 384

theorem grid_eq (b u c : ℝ) :
        centeredSum 4096 (fun m : ℤ => line (extensionAt b u c) 0 m) =
            ↑(mesh * ∑ i ∈ Finset.range 8193, integrand b u c (loc i)) := by
    let f := integrand b u c
    have a : (∑ i ∈ Finset.range 8193, f (loc i)) =
            f 0 + ∑ j : Fin 4096, (f (mesh*(j.val+1)) + f (-(mesh*(j.val+1)))) := by
        rw [show 8193 = 4096 + (4096+1) from rfl, Finset.sum_range_add,
            Finset.sum_range_succ' (fun j => f (loc (4096+j))) 4096,
            Finset.sum_add_distrib, ← Fin.sum_univ_eq_sum_range,
            ← Fin.sum_univ_eq_sum_range]
        have t := Equiv.sum_comp (Fin.revPerm (n := 4096)) (fun j => f (loc j.val))
        rw [← t]
        simp only [loc, Fin.revPerm_apply, Fin.val_rev, mesh, Nat.cast_add, Nat.cast_one,
            Nat.cast_ofNat, add_zero, sub_self, zero_div]
        have r (j : Fin 4096) :
                (((4096 - (j.val+1):ℕ):ℝ) - 4096)/384 = -(1/384*(j.val+1)) := by
            rw [Nat.cast_sub (by omega)]
            push_cast
            ring
        have s (j : Fin 4096) :
                ((4096:ℝ)+(j.val+1)-4096)/384 = 1/384*(j.val+1) := by ring
        simp only [r,s]
        ring
    rw [a, centeredSum]
    simp only [pairAt, real_line, Int.cast_zero, mul_zero, Int.cast_add, Int.cast_natCast,
        Int.cast_one, Int.cast_neg, mul_neg, Finset.mul_sum, mul_add, Complex.ofReal_add,
        Complex.ofReal_sum, f]

theorem grid_bound {u b c : ℝ} (h : |u-c| ≤ 0.14) (j : |u| ≤ 38) (k : |b| ≤ 10) :
        |2 * Panel.fixedGrad u + b - mesh *
            ∑ i ∈ Finset.range 8193, integrand b u c (loc i)| ≤ 4e-19 := by
    have d := tube h j k
    have l : (∫ x, line (extensionAt b u c) 0 x) = ↑(2 * Panel.fixedGrad u + b) := by
        rw [← value_eq b u c, ← scaled_integral (by norm_num [mesh] : 0 < mesh),
            ← integral_complex_ofReal]
        exact integral_congr_ae (.of_forall (real_line b u c))
    have p := d.poisson
    rw [l, norm_sub_rev] at p
    have t : aliasLoss 11.52 4e7 ≤ 1e-20 := by
        have r : aliasRatio 11.52 ≤ 1e-29 := by
            unfold aliasRatio
            rw [neg_mul, neg_mul]
            exact (decays 68 (by norm_num; linarith [Real.pi_gt_three])).trans (by norm_num)
        rw [aliasLoss, inv_mul_le_iff₀ (by linarith : 0 < 1-aliasRatio 11.52)]
        linarith
    have v : ‖(∑' n : ℤ, line (extensionAt b u c) 0 n) -
            centeredSum 4096 (fun n => line (extensionAt b u c) 0 n)‖ ≤ 3e-19 := by
        refine (truncate d.samples 4096 (by norm_num : (0:ℝ) ≤ 0.98) (by norm_num)
            (K := 6e-21) ?_).trans (by norm_num)
        intro n
        refine (norm_add_le _ _).trans ((add_le_add (price h j k n _ ?_)
            (price h j k n _ ?_)).trans_eq (by ring))
        · push_cast
          exact abs_of_nonneg (by positivity)
        push_cast
        rw [abs_neg,abs_of_nonneg (by positivity)]
    rw [grid_eq] at v
    have a := (norm_add_le _ _).trans (add_le_add (p.trans t) v)
    rw [sub_add_sub_cancel, ← Complex.ofReal_sub, Complex.norm_real, Real.norm_eq_abs] at a
    exact a.trans (by norm_num)

end
end Observation

namespace Source.Fixed

open Observation
open CoreStart (receiver)
open Real

noncomputable def origin (q : ℕ) := (q:ℝ)/384 - 11 + 4096/384

structure Accurate (q i : ℕ) (r : Row) : Prop where
    size : r.ok
    weight : |(r.w:ℝ)/B - exp (-(loc i ^ 2 / 2))| ≤ 2e-35
    mean : |(r.g:ℝ)/B - (60 + receiver (origin q + loc i))| ≤ 1e-24

theorem bp : (0:ℝ) < B := by norm_num [B]

theorem scaled_error (a : ℕ) {d : ℕ} (h : 0 < d) :
        |(↑(a*B/d : ℕ):ℝ)/B - (a:ℝ)/d| ≤ 1e-35 := by
    have t := div_le_div_of_nonneg_right (rounded (a*B) h) bp.le
    rw [← abs_of_pos bp, ← abs_div] at t
    rw [abs_of_pos bp,sub_div,Nat.cast_mul,mul_div_right_comm,mul_div_cancel_right₀ _ bp.ne'] at t
    exact t.trans (by norm_num [B])

theorem sample_error {xs : List Atom} (tab : xs = atomsOf (nodesOf bands))
        (goodData : Valid bands model) (q p : ℕ) {k : ℕ} (hk : k < 512) {d n : ℕ}
        (hd : d = read 384 (q+p) k 0 (total 384 (q+p) 0 xs))
        (hn : n = read 384 (q+p) k 1 (total 384 (q+p) 1 xs))
        (ok : 10^40 ≤ d ∧ (sampleAt (p+k) d n).ok) :
        Accurate q (p+k) (sampleAt (p+k) d n) := by
    refine ⟨ok.2,?_,?_⟩
    · have t := (decay_spec (diff (p+k) 4096 ^ 2) (by decide : 0 < 2*384^2)).2
      rw [Nat.cast_pow, diff_real, sq_abs] at t
      push_cast at t
      rw [show (((p:ℝ)+k-4096)^2/294912) = loc (p+k)^2/2 by
            unfold loc; push_cast; ring] at t
      exact (chain (scaled_error _ spos) t).trans (by norm_num)
    let y := origin q + loc (p+k)
    have cmp (l : ℕ) (hl : l ≤ 2) :
            |(read 384 (q+p) k l (total 384 (q+p) l xs):ℝ)/T - Source.moment model y l| ≤
                5e-67 := by
        have v : (((q+p:ℕ):ℝ)+k)/384-11 = y := by
            unfold y origin loc
            push_cast
            ring
        rw [tab]
        have b := read_error (le_refl 384) (q+p) hk _ (table_ok goodData)
            (table_size goodData) hl
        rw [Nat.cast_ofNat, v] at b
        exact (chain b (chain (table_error goodData y hl)
            (moment_error disc (by decide) y hl))).trans (by norm_num)
    have t := cmp 0 (by decide)
    have f := cmp 1 (by decide)
    rw [← hd] at t
    rw [← hn, balanced disc, ← receiver_eq] at f
    have g : |60 + receiver y| ≤ 100 := (abs_add_le _ _).trans (by
        norm_num
        linarith [receiver_bound y])
    have a : 10^40 ≤ (d:ℝ) := by exact_mod_cast ok.1
    have r : 0 < d := by have := ok.1; omega
    have h : (1e-40:ℝ) ≤ (d:ℝ)/T := by
        rw [le_div_iff₀ tr]
        norm_num [T]
        linarith
    have m : |(n:ℝ)/d - (60+receiver y)| ≤ 9e-25 := by
        rw [← div_div_div_cancel_right₀ (a := (n:ℝ)) (b := (d:ℝ)) tr.ne',
            div_sub' (by positivity : 0 < (d:ℝ)/T).ne', abs_div,
            abs_of_pos (by positivity : 0 < (d:ℝ)/T), div_le_iff₀ (by positivity)]
        have w := mul_le_mul g t (abs_nonneg _) (by norm_num)
        rw [← abs_mul, mul_sub] at w
        have l := chain f (show |(60+receiver y)*Source.moment model y 0 -
            (60+receiver y)*(d/T)| ≤ 100*5e-67 by
                rw [abs_sub_comm]; exact w)
        rw [mul_comm _ (60 + receiver y)]
        exact l.trans (by linarith only [h])
    exact (chain (scaled_error n r) m).trans (by norm_num)

def Sums.get (s : Sums) (l : ℕ) :=
    if l = 0 then s.mass else if l = 1 then s.first else s.second

def side (i : ℕ) := decide (i < 4096)

def Ledger.get (a : Ledger) (s : Bool) := if s then a.neg else a.pos

def contribution (i : ℕ) (s : Bool) (r : Row) (l : ℕ) :=
    if side i = s then (cell i r).get l else 0

def RepresentsRows (q p n : ℕ) (a : Ledger) :=
    a.bad = 0 → ∃ f : ℕ → Row, (∀ i < n, Accurate q (p+i) (f i)) ∧
        ∀ s l, (a.get s).get l = ∑ i ∈ Finset.range n, contribution (p+i) s (f i) l

theorem empty (q p : ℕ) : RepresentsRows q p 0 .zero := by
    intro _
    refine ⟨fun _ => ⟨0,0⟩, fun i hi => False.elim (by omega), fun s l => ?_⟩
    simp [Ledger.get,Ledger.zero,Sums.get,Sums.zero]

theorem join {q p n m : ℕ} {a b : Ledger}
        (u : RepresentsRows q p n a) (v : RepresentsRows q (p+n) m b) :
        RepresentsRows q p (n+m) (a.plus b) := by
    intro h
    obtain ⟨i,j⟩ := Nat.add_eq_zero_iff.mp h
    obtain ⟨f,c,d⟩ := u i
    obtain ⟨g,e,t⟩ := v j
    refine ⟨fun i => if i < n then f i else g (i-n), ?_, ?_⟩
    · intro i hi
      dsimp only
      split
      · exact c _ (by assumption)
      have w := e (i-n) (by omega)
      rwa [show p+n+(i-n) = p+i by omega] at w
    intro s l
    have w : ((a.plus b).get s).get l = (a.get s).get l + (b.get s).get l := by
        cases s <;> simp [Ledger.plus,Ledger.get,Sums.get,Sums.plus] <;> split_ifs <;> rfl
    rw [w,d,t,Finset.sum_range_add]
    congr 1
    · refine Finset.sum_congr rfl fun i h => ?_
      simp only [if_pos (Finset.mem_range.mp h)]
    refine Finset.sum_congr rfl fun i _ => ?_
    simp [Nat.not_lt.mpr (Nat.le_add_right n i), Nat.add_assoc]

theorem single {q p d n : ℕ} (h : 10^40 ≤ d ∧ (sampleAt p d n).ok →
        Accurate q p (sampleAt p d n)) : RepresentsRows q p 1 (record p d n) := by
    intro k
    have a : 10^40 ≤ d ∧ (sampleAt p d n).ok := by
        by_contra b
        unfold record at k
        simp only [if_neg b] at k
        split at k <;> exact Nat.one_ne_zero k
    refine ⟨fun _ => sampleAt p d n, fun i hi => ?_, fun s l => ?_⟩
    · rw [show i = 0 by omega, add_zero]
      exact h a
    by_cases v : p < 4096 <;> cases s <;>
        simp [record, Ledger.get, contribution, side,v,Sums.zero,Sums.get]

theorem scan_correct {q n : ℕ} {xs : List Atom} {a : Ledger}
        (tab : xs = atomsOf (nodesOf bands)) (data : Valid bands model) (h : Scan q xs n a) :
        RepresentsRows q 0 n a := by
    induction h with
    | start => exact empty _ _
    | @step p k a c b _ hk hb hc ih =>
        subst c
        subst b
        refine join ih ?_
        rw [zero_add]
        unfold slab
        induction k with
        | zero => exact empty _ _
        | succ k ih =>
            rw [rows]
            exact join (ih (by omega))
                (single (sample_error tab data q p (k := k) (by omega) rfl rfl))

private theorem powers_eq (j : ℕ) : powers j = pack 33 (fun k => j^k) := by
    by_cases h : j = 0
    · subst j
      rw [powers, if_pos rfl, pack_step]
      simp [pack]
    have m : 1 < radix*j := lt_of_lt_of_le (by norm_num [radix] : 1 < radix)
        (Nat.le_mul_of_pos_right _ (Nat.pos_of_ne_zero h))
    rw [powers, if_neg h, ← geom_sum_mul_of_one_le m.le, Nat.mul_div_cancel _
        (Nat.sub_pos_of_lt m), pack]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [mul_pow, mul_comm]

def term (i : ℕ) (r : Row) (l k : ℕ) := diff i 4096 ^ k * r.w * r.g ^ l

theorem contribution_eq (i : ℕ) (s : Bool) (r : Row) {l : ℕ} (h : l ≤ 2) :
        contribution i s r l = pack 33 (fun k => if side i = s then term i r l k else 0) := by
    by_cases v : side i = s
    · simp only [contribution, v, if_true, term, cell, powers_eq, Sums.get]
      interval_cases l <;> simp [pack_mul]
    simp [contribution,v,pack]

def raw (a : Ledger) (s : Bool) (l k : ℕ) := digit ((a.get s).get l) k

theorem raw_eq {q : ℕ} {a : Ledger} {f : ℕ → Row}
        (h : ∀ i < 8193, Accurate q i (f i))
        (e : ∀ s l, (a.get s).get l = ∑ i ∈ Finset.range 8193, contribution i s (f i) l)
        (s : Bool) {l k : ℕ} (hl : l ≤ 2) (hk : k ≤ 32) :
        raw a s l k = ∑ i ∈ Finset.range 8193,
            if side i = s then term i (f i) l k else 0 := by
    let F (i j : ℕ) := if side i = s then term i (f i) l j else 0
    have u : (a.get s).get l = pack 33 (fun j => ∑ i ∈ Finset.range 8193, F i j) := by
        rw [e]
        simp only [contribution_eq _ _ _ hl, pack, F, Finset.sum_mul]
        rw [Finset.sum_comm]
    rw [raw,u]
    refine pack_digit ?_ (by omega : k < 33)
    intro j hj
    have m : 8193 * (4096^32 * B * (120*B)^2) < radix := by decide +kernel
    refine lt_of_le_of_lt ?_ m
    refine (Finset.sum_le_sum (g := fun _ => 4096^32 * B * (120*B)^2) ?_).trans_eq (by simp)
    intro i hi
    have b := h i (Finset.mem_range.mp hi)
    unfold F
    split
    · unfold term
      have d : diff i 4096 ≤ 4096 := by
          unfold diff
          have := Finset.mem_range.mp hi
          omega
      exact Nat.mul_le_mul (Nat.mul_le_mul ((Nat.pow_le_pow_left d _).trans
          (Nat.pow_le_pow_right (by decide) (by omega : j ≤ 32))) b.size.1)
          ((Nat.pow_le_pow_left b.size.2 _).trans (Nat.pow_le_pow_right (by norm_num [B]) hl))
    exact Nat.zero_le _

def coeff (a : Ledger) (l k : ℕ) : ℤ :=
    raw a false l k + (-1:ℤ)^k * raw a true l k

noncomputable def W (r : Row) : ℝ := r.w / (B:ℝ)
noncomputable def G (r : Row) : ℝ := r.g / (B:ℝ)

noncomputable def M (a : Ledger) (l k : ℕ) : ℝ :=
    (coeff a l k : ℝ) / (384^k * B * (B:ℝ)^l)

theorem moments_eq {q : ℕ} {a : Ledger} {f : ℕ → Row}
        (h : ∀ i < 8193, Accurate q i (f i))
        (e : ∀ s l, (a.get s).get l = ∑ i ∈ Finset.range 8193, contribution i s (f i) l)
        {l k : ℕ} (hl : l ≤ 2) (hk : k ≤ 32) :
        M a l k = ∑ i ∈ Finset.range 8193, loc i ^ k * W (f i) * G (f i) ^ l := by
    rw [M,coeff,raw_eq h e _ hl hk,raw_eq h e _ hl hk]
    push_cast
    rw [Finset.mul_sum,← Finset.sum_add_distrib, Finset.sum_div]
    refine Finset.sum_congr rfl fun i _ => ?_
    have d := diff_real i 4096
    by_cases r : i < 4096
    · rw [abs_of_neg (sub_neg.mpr (by exact_mod_cast r))] at d
      simp only [side, decide_eq_true r, Bool.true_eq_false, if_false, if_true, term,
          W, G, loc, div_pow]
      push_cast
      push_cast at d
      rw [d, ← mul_assoc, ← mul_assoc, ← mul_pow, neg_mul, one_mul, neg_neg]
      ring
    rw [abs_of_nonneg (sub_nonneg.mpr (by exact_mod_cast le_of_not_gt r))] at d
    simp only [side,decide_eq_false r, Bool.false_eq_true, if_false, if_true, term, W,G,loc,div_pow]
    push_cast
    push_cast at d
    rw [d]
    ring

end Source.Fixed

namespace Observation

open Real
open CoreStart (receiver)

noncomputable section

/- After translating the observation by c, separate the Gaussian into
a common normalizer, a lattice weight and exp(t*(u-c)). Only the last
factor needs a polynomial approximation. -/
def seriesAt (x : ℝ) := ∑ k ∈ Finset.range 32, x^k / k.factorial

theorem approx {x : ℝ} (h : |x| ≤ 1.5) :
        |seriesAt x - exp x| ≤ 1e-28 ∧ |seriesAt x| ≤ 5 := by
    have u := Complex.exp_bound' (n := 32) (x := x) (by
        rw [Complex.norm_real,Real.norm_eq_abs]
        norm_num
        linarith)
    have p : |seriesAt x - exp x| ≤ 1e-28 := by
        rw [abs_sub_comm, ← Real.norm_eq_abs, ← Complex.norm_real,seriesAt]
        push_cast
        refine u.trans ?_
        rw [Complex.norm_real,Real.norm_eq_abs]
        exact (mul_le_mul_of_nonneg_right
            (div_le_div_of_nonneg_right (pow_le_pow_left₀ (abs_nonneg _) h 32) (by positivity))
            (by norm_num)).trans (by norm_num [Nat.factorial])
    have e := (Real.exp_le_exp.mpr ((le_abs_self _).trans h)).trans
        (show exp 1.5 ≤ 4.5 by exp_bound)
    exact ⟨p,by rw [abs_le] at p ⊢; constructor <;> linarith [exp_pos x]⟩

def approxTerm (b u c : ℝ) (i : ℕ) (r : Row) :=
    W r * seriesAt (loc i * (u-c)) * test b u (loc i - (u-c)) (G r - 60)

def normalizer (u c : ℝ) := phi 0 * exp (-((u-c)^2/2))

theorem norm_bound (u c : ℝ) : |normalizer u c| ≤ 0.4 := by
    rw [normalizer, abs_of_pos (mul_pos (phi_pos _) (exp_pos _))]
    exact (mul_le_of_le_one_right (phi_pos _).le
        (exp_le_one_iff.mpr (neg_nonpos.mpr (by positivity)))).trans
            (phi_zero_lt16.le.trans (by norm_num))

theorem approx_error {q i : ℕ} {r : Row} {b u : ℝ} (a : Accurate q i r)
        (hi : i < 8193) (h : |u-origin q| ≤ 0.14) (j : |u| ≤ 38) (k : |b| ≤ 10) :
        |integrand b u (origin q) (loc i) -
            normalizer u (origin q) * approxTerm b u (origin q) i r| ≤ 2e-20 := by
    let c := origin q
    let v := u-c
    let t := loc i
    let g := receiver (c+t)
    let z := t-v
    let d := G r - 60
    let E := exp (-(t^2/2))
    have l : |t| ≤ 10.7 := by
        have p : (i:ℝ) ≤ 8192 := by exact_mod_cast (by omega : i ≤ 8192)
        unfold t loc
        rw [abs_le]
        constructor <;> linarith [Nat.cast_nonneg (α := ℝ) i]
    have m : |t*v| ≤ 1.5 := by
        rw [abs_mul]
        exact (mul_le_mul l h (abs_nonneg _) (by norm_num)).trans (by norm_num)
    obtain ⟨e,f⟩ := approx m
    have t₁ : |z| ≤ 11 := (abs_sub _ _).trans (by unfold v c; linarith)
    have g₁ : |g-u| ≤ 76 := (abs_sub _ _).trans (by linarith [receiver_bound (c+t)])
    have d₁ : |d-g| ≤ 1e-24 := by
        rw [show d-g = G r - (60 + g) by unfold d; ring]
        exact a.mean
    have d₂ : |d-u| ≤ 77 := by
        linarith only [abs_sub_abs_le_abs_sub (d-u) (g-u),g₁,
            show |(d-u)-(g-u)| ≤ 1e-24 by rw [sub_sub_sub_cancel_right]; exact d₁]
    have e₁ : |test b u z g| ≤ 70000 := by
        refine (abs_add_le _ _).trans ((add_le_add (abs_sub _ _) k).trans ?_)
        rw [abs_mul,abs_pow,abs_mul,abs_of_pos (by norm_num : (0:ℝ)<2)]
        linarith only [mul_le_mul t₁ (pow_le_pow_left₀ (abs_nonneg _) g₁ 2)
            (sq_nonneg _) (by norm_num),g₁]
    have e₂ : |test b u z g - test b u z d| ≤ 2e-21 := by
        rw [show test b u z g - test b u z d = (d-g)*(2-z*((g-u)+(d-u))) by
            unfold test; ring, abs_mul]
        refine (mul_le_mul d₁ (abs_sub _ _) (abs_nonneg _) (by norm_num)).trans ?_
        rw [abs_mul,abs_of_pos (by norm_num : (0:ℝ)<2)]
        linarith only [mul_le_mul t₁ ((abs_add_le _ _).trans (add_le_add g₁ d₂))
            (abs_nonneg _) (by norm_num)]
    have w : |W r| ≤ 1 := by
        rw [W, abs_of_nonneg (div_nonneg (Nat.cast_nonneg _) bp.le), div_le_one bp]
        exact_mod_cast a.size.1
    have e₀ : |E| ≤ 1 := by rw [abs_exp, exp_le_one_iff]; exact neg_nonpos.mpr (by positivity)
    have we : |E * exp (t*v) - W r * seriesAt (t*v)| ≤ 2e-28 := by
        rw [show E * exp (t*v) - W r * seriesAt (t*v) =
            (E-W r) * seriesAt (t*v) + E * (exp (t*v)-seriesAt (t*v)) by ring]
        refine (abs_add_le _ _).trans ?_
        rw [abs_mul,abs_mul,abs_sub_comm E,abs_sub_comm (exp _)]
        exact (add_le_add (mul_le_mul a.weight f (abs_nonneg _) (by norm_num))
            (mul_le_mul e₀ e (abs_nonneg _) (by norm_num))).trans (by norm_num)
    have eq : phi z = normalizer u c * (E * exp (t*v)) := by
        unfold normalizer E z v
        rw [phi_exp, mul_assoc, ← exp_add, ← exp_add]
        ring_nf
    change |phi z * test b u z g - normalizer u c *
        (W r * seriesAt (t*v) * test b u z d)| ≤ _
    rw [eq, mul_assoc, ← mul_sub, abs_mul]
    have est : |E * exp (t*v) * test b u z g - W r * seriesAt (t*v) * test b u z d| ≤
            2e-20 := by
        rw [show E * exp (t*v) * test b u z g - W r * seriesAt (t*v) * test b u z d =
            (E * exp (t*v) - W r * seriesAt (t*v)) * test b u z g +
            W r * seriesAt (t*v) * (test b u z g - test b u z d) by ring]
        refine (abs_add_le _ _).trans ?_
        rw [abs_mul,abs_mul,abs_mul]
        exact (add_le_add (mul_le_mul we e₁ (abs_nonneg _) (by norm_num))
            (mul_le_mul (mul_le_mul w f (abs_nonneg _) (by norm_num)) e₂
                (abs_nonneg _) (by norm_num))).trans (by norm_num)
    exact (mul_le_mul (norm_bound _ _) est (abs_nonneg _) (by norm_num)).trans (by norm_num)

def second (a : Ledger) (A : ℝ) (k : ℕ) :=
    M a 2 k - 2 * A * M a 1 k + A^2 * M a 0 k

def component (a : Ledger) (b u c : ℝ) (k : ℕ) :=
    second a (60+u) (k+1) - (u-c)*second a (60+u) k -
        2 * (M a 1 k - (60+u)*M a 0 k) + b * M a 0 k

/-- Sum before multiplying by the lattice spacing and Gaussian normalizer. -/
def totalCost (a : Ledger) (b u c : ℝ) := ∑ k ∈ Finset.range 32,
    component a b u c k * (u-c)^k / k.factorial

theorem collect {q : ℕ} {a : Ledger} {f : ℕ → Row}
        (h : ∀ i < 8193, Accurate q i (f i))
        (e : ∀ s l, (a.get s).get l = ∑ i ∈ Finset.range 8193, contribution i s (f i) l)
        (b u c : ℝ) :
        totalCost a b u c = ∑ i ∈ Finset.range 8193, approxTerm b u c i (f i) := by
    simp only [approxTerm, seriesAt, Finset.mul_sum, Finset.sum_mul]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun k hk => ?_
    have r : k+1 ≤ 32 := Finset.mem_range.mp hk
    have t : k ≤ 32 := by omega
    simp only [component, second, moments_eq h e (by decide : 2 ≤ 2) r,
        moments_eq h e (by decide : 1 ≤ 2) r, moments_eq h e (by decide : 0 ≤ 2) r,
        moments_eq h e (by decide : 2 ≤ 2) t, moments_eq h e (by decide : 1 ≤ 2) t,
        moments_eq h e (by decide : 0 ≤ 2) t, Finset.mul_sum, ← Finset.sum_sub_distrib,
        ← Finset.sum_add_distrib, Finset.sum_mul, Finset.sum_div]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [pow_succ, mul_pow]
    unfold test
    ring

theorem transfer {q : ℕ} {a : Ledger} {xs : List Atom}
        (tab : xs = atomsOf (nodesOf bands)) (data : Valid bands model)
        (steps : Scan q xs 8193 a) (clean : a.bad = 0)
        {u b : ℝ} (h : |u-origin q| ≤ 0.14) (j : |u| ≤ 38) (k : |b| ≤ 10)
        (cert : |totalCost a b u (origin q)| ≤ 1.85e-11) :
        |2 * Panel.fixedGrad u + b| ≤ 2e-14 := by
    obtain ⟨f,hf,eq⟩ := scan_correct tab data steps clean
    simp only [zero_add] at hf eq
    let y := normalizer u (origin q)
    have p : |(∑ i ∈ Finset.range 8193, integrand b u (origin q) (loc i)) -
            y * totalCost a b u (origin q)| ≤ 8193 * 2e-20 := by
        rw [collect hf eq, Finset.mul_sum, ← Finset.sum_sub_distrib]
        refine (Finset.abs_sum_le_sum_abs _ _).trans
            ((Finset.sum_le_sum (fun i hi =>
                approx_error (hf _ (Finset.mem_range.mp hi)) (Finset.mem_range.mp hi) h j k))
            |>.trans_eq (by simp))
    have m := mul_le_mul (norm_bound u (origin q)) cert (abs_nonneg _) (by norm_num)
    rw [← abs_mul] at m
    have w := grid_bound h j k
    have hn : 0 < mesh := by norm_num [mesh]
    have t := mul_le_mul_of_nonneg_left p hn.le
    rw [← abs_of_pos hn, ← abs_mul, mul_sub] at t
    have r := mul_le_mul_of_nonneg_left m hn.le
    rw [← abs_of_pos hn, ← abs_mul] at r
    have s := (abs_add_le _ _).trans (add_le_add ((abs_add_le _ _).trans (add_le_add w t)) r)
    rw [sub_add_sub_cancel,sub_add_cancel] at s
    exact s.trans (by norm_num [mesh])

end
end Observation

namespace Fourier

/- A polynomial is evaluated twice. Its integer value at radix N encodes
all its coefficients. The second evaluation is at a point z of the unit
circle. The budget is an upper bound on the sum of absolute coefficients
before cancellation. This makes balanced digit recovery unambiguous. -/

def N : ℤ := 2^4096

inductive Poly (z : ℂ) : ℕ → ℤ → ℂ → Prop where
    | zero : Poly z 0 0 0
    | cons {b x y} (a : ℤ) : Poly z b x y →
        Poly z (a.natAbs + b) (a + N * x) (a + z * y)

variable {z : ℂ} {a b : ℕ} {p q : ℤ} {x y : ℂ}

theorem Poly.smaller (h : Poly z a p x) (k : Poly z b q y) :
        ∃ d ≤ a+b, Poly z d (p+q) (x+y) := by
    induction h generalizing b q y with
    | zero => exact ⟨b,by omega,by simpa⟩
    | @cons u r v c f ih =>
        cases k with
        | zero => exact ⟨_, le_rfl, by simpa using Poly.cons c f⟩
        | @cons t s w d g =>
            obtain ⟨l,e,i⟩ := ih g
            refine ⟨(c+d).natAbs+l,by omega,?_⟩
            rw [show c + N*r + (d + N*s) = (c+d)+N*(r+s) by ring,
                show (c:ℂ)+z*v+(d+z*w) = ↑(c+d:ℤ)+z*(v+w) by push_cast; ring]
            exact Poly.cons (c+d) i

theorem Poly.smul (h : Poly z a p x) (c : ℤ) : Poly z (c.natAbs*a) (c*p) (c*x) := by
    induction h with
    | zero => simp only [mul_zero]; exact .zero
    | @cons t r s d _ ih =>
        convert Poly.cons (c*d) ih using 1
        · rw [Int.natAbs_mul,mul_add]
        · ring
        push_cast
        ring

theorem Poly.product (h : Poly z a p x) (g : Poly z b q y) :
        ∃ d ≤ a*b, Poly z d (p*q) (x*y) := by
    induction h with
    | zero => exact ⟨0,by simp, by simp only [zero_mul]; exact .zero⟩
    | @cons t r s c _ ih =>
        obtain ⟨d,u,v⟩ := ih
        obtain ⟨e,m,w⟩ := (g.smul c).smaller (Poly.cons 0 v)
        refine ⟨e,by rw [add_mul]; simp only [Int.natAbs_zero,zero_add] at m; omega,?_⟩
        simpa only [Int.natAbs_zero, Int.cast_zero, zero_add, add_mul,mul_assoc] using w

theorem Poly.le (h : Poly z a p x) (hz : ‖z‖ = 1) : ‖x‖ ≤ a := by
    induction h with
    | zero => simp
    | cons c _ ih =>
        refine (norm_add_le _ _).trans ?_
        rw [norm_mul,hz,one_mul,Complex.norm_intCast, Nat.cast_add, Int.cast_natAbs,Int.cast_abs]
        exact add_le_add le_rfl ih

theorem Poly.bound (h : Poly z a p x) (hz : ‖z‖ = 1) (ha : 2*(a:ℤ) < N) :
        ‖x‖ ≤ (p.natAbs:ℝ) := by
    induction h with
    | zero => simp
    | @cons t r s c f ih =>
        by_cases e : r = 0
        · subst r
          have v := ih (by omega)
          simp only [Int.natAbs_zero,Nat.cast_zero,norm_le_zero_iff] at v
          simp [v, Complex.norm_intCast]
        refine (Poly.le (Poly.cons c f) hz).trans (Nat.cast_le.mpr ?_)
        have u : N ≤ |N*r| := by
            rw [abs_mul,abs_of_pos (by norm_num [N] : 0 < N)]
            exact le_mul_of_one_le_right (by norm_num [N])
                (by rw [← Int.natCast_natAbs]; omega)
        rw [← Int.natCast_natAbs] at u
        omega

theorem Poly.split (h : Poly z a p x) (ha : 2*(a:ℤ) < N) (k : ℕ) :
        ∃ u v : ℕ, ∃ l r : ℤ, ∃ s t : ℂ, u + v = a ∧ Poly z u l s ∧ Poly z v r t ∧
            p = l + N^k * r ∧ x = s + z^k * t ∧
            (k = 0 → l = 0) ∧ |l| ≤ (u:ℤ) * N^(k-1) := by
    have hn : 0 < N := by norm_num [N]
    induction k generalizing a p x with
    | zero => exact ⟨0,a,0,p,0,x,by simp,.zero,h,by simp,by simp,by simp,by simp⟩
    | succ k ih =>
        cases h with
        | zero => exact ⟨0,0,0,0,0,0,rfl,.zero,.zero,by simp,by simp,by simp,by simp⟩
        | @cons b r y c g =>
            obtain ⟨u,v,l,m,s,t,e,i,j,f,d,lz,w⟩ := ih g (by omega)
            refine ⟨c.natAbs+u,v,c+N*l,m,c+z*s,t,by omega,.cons c i,j,?_,?_,by simp,?_⟩
            · rw [f,pow_succ]; ring
            · rw [d,pow_succ]; ring
            rw [Nat.add_sub_cancel,Nat.cast_add,Int.natCast_natAbs,add_mul]
            refine (abs_add_le _ _).trans (add_le_add (le_mul_of_one_le_right
                (abs_nonneg _) (one_le_pow₀ (by omega))) ?_)
            rw [abs_mul,abs_of_pos hn]
            cases k with
            | zero =>
                simp [lz rfl]
            | succ k =>
                rw [Nat.add_sub_cancel] at w
                rw [pow_succ,← mul_assoc,mul_comm (↑u*N^k)]
                exact mul_le_mul_of_nonneg_left w hn.le

def normSum : ℕ → ℤ → ℕ
    | 0, v => v.natAbs
    | n+1, v =>
        let D := N^(2^n)
        let hi := (v + D/2) / D
        normSum n (v - D*hi) + normSum n hi

theorem Poly.extract (h : Poly z a p x) (hz : ‖z‖ = 1) (ha : 2*(a:ℤ) < N) (n : ℕ) :
        ‖x‖ ≤ (normSum n p:ℝ) := by
    induction n generalizing a p x with
    | zero => exact h.bound hz ha
    | succ n ih =>
        obtain ⟨u,v,l,r,s,t,e,i,j,f,d,_,w⟩ := h.split ha (2^n)
        have hn : 0 < N := by norm_num [N]
        let D := N^(2^n)
        have hp : 0 < D := pow_pos hn _
        have h₂ : 2*|l| < D := by
            have b := mul_lt_mul_of_pos_right (show 2*(u:ℤ) < N by omega)
                (pow_pos hn (2^n-1))
            rw [mul_assoc, ← pow_succ', Nat.sub_add_cancel (Nat.one_le_two_pow : 1 ≤ 2^n)] at b
            exact lt_of_le_of_lt (by linarith only [w]) b
        rw [← Int.natCast_natAbs] at h₂
        have eq : (p+D/2)/D = r := by
            rw [f, add_right_comm, Int.add_mul_ediv_left _ _ hp.ne',
                Int.ediv_eq_zero_of_lt (by omega) (by omega),zero_add]
        rw [normSum,eq,show p-D*r = l by rw [f]; exact add_sub_cancel_right _ _,d,Nat.cast_add]
        refine (norm_add_le _ _).trans ?_
        rw [norm_mul,norm_pow,hz,one_pow,one_mul]
        exact add_le_add (ih i (by omega)) (ih j (by omega))

structure Code where
    val : ℤ
    budget : ℕ

def num (c : ℤ) : Code := ⟨c,c.natAbs⟩
def mon (n : ℕ) : Code := ⟨N^n,1⟩
def plus (a b : Code) : Code := ⟨a.val+b.val,a.budget+b.budget⟩
def times (a b : Code) : Code := ⟨a.val*b.val,a.budget*b.budget⟩
def minus (a b : Code) := plus a (times (num (-1)) b)
def power (a : Code) (n : ℕ) : Code := ⟨a.val^n,a.budget^n⟩

def Carries (z : ℂ) (c : Code) (x : ℂ) := ∃ d ≤ c.budget, Poly z d c.val x

namespace Carries

variable {A B : Code}

theorem congr (h : Carries z A x) (e : x = y) : Carries z A y := e ▸ h

theorem const (c : ℤ) : Carries z (num c) (c:ℂ) := by
    exact ⟨_,le_rfl,by simpa [num] using Poly.cons (z := z) c .zero⟩

theorem shift (n : ℕ) : Carries z (mon n) (z^n) := by
    induction n with
    | zero => simpa [mon,num] using (const (z := z) 1)
    | succ n ih =>
        obtain ⟨d,h,e⟩ := ih
        exact ⟨d,h,by simpa [mon,pow_succ'] using Poly.cons 0 e⟩

theorem add (h : Carries z A x) (g : Carries z B y) : Carries z (plus A B) (x+y) := by
    obtain ⟨_,a,b⟩ := h
    obtain ⟨_,c,d⟩ := g
    obtain ⟨l,e,f⟩ := b.smaller d
    exact ⟨l,e.trans (Nat.add_le_add a c),f⟩

theorem mul (h : Carries z A x) (g : Carries z B y) : Carries z (times A B) (x*y) := by
    obtain ⟨_,a,b⟩ := h
    obtain ⟨_,c,d⟩ := g
    obtain ⟨l,e,f⟩ := b.product d
    exact ⟨l,e.trans (Nat.mul_le_mul a c),f⟩

theorem sub (h : Carries z A x) (g : Carries z B y) : Carries z (minus A B) (x-y) := by
    simpa [minus,sub_eq_add_neg] using h.add ((const (-1)).mul g)

theorem pow (h : Carries z A x) (n : ℕ) : Carries z (power A n) (x^n) := by
    induction n with
    | zero => simpa [num,power] using (const (z := z) 1)
    | succ n ih =>
        simpa only [power,pow_succ,times] using ih.mul h

end Carries

def sumCode (f : ℕ → Code) : ℕ → Code
    | 0 => num 0
    | n+1 => plus (sumCode f n) (f n)

theorem sum_spec {f : ℕ → Code} {g : ℕ → ℂ} (n : ℕ)
        (h : ∀ k < n, Carries z (f k) (g k)) :
        Carries z (sumCode f n) (∑ k ∈ Finset.range n, g k) := by
    induction n with
    | zero => simpa [sumCode] using (Carries.const (z := z) 0)
    | succ n ih =>
        rw [sumCode,Finset.sum_range_succ]
        exact (ih (fun k hk => h k (by omega))).add (h n (by omega))

def harmonic (j : ℕ) := plus (mon (15+j)) (mon (15-j))

theorem harmonic_spec {w : ℝ} (e : 2*(w:ℂ)*z = z^2+1) {n : ℕ} (h : n ≤ 15) :
        Carries z (harmonic n) (2*(Reference.mode w n:ℂ)*z^15) := by
    have eq (k : ℕ) : 2*(Reference.mode w k:ℂ)*z^k = z^(2*k)+1 := by
        induction k using Nat.twoStepInduction with
        | zero => simp [Reference.mode]; norm_num
        | one => simpa [Reference.mode] using e
        | more k a b =>
            rw [Reference.mode]
            push_cast
            rw [show 2*(k+2) = 2*k+4 by omega, pow_add z (2*k) 4, pow_succ z (k+1)]
            rw [show 2*(k+1) = 2*k+2 by omega, pow_add z (2*k) 2] at b
            rw [show 2*((2*(w:ℂ)*Reference.mode w (k+1)-Reference.mode w k))*(z^(k+1)*z) =
                2*(w:ℂ)*z*(2*(Reference.mode w (k+1):ℂ)*z^(k+1)) -
                z^2*(2*(Reference.mode w k:ℂ)*z^k) by ring]
            rw [e,a,b]
            ring
    have p : 2*(Reference.mode w n:ℂ)*z^15 = z^(15+n) + z^(15-n) := by
        calc
            _ = 2*(Reference.mode w n:ℂ)*z^n*z^(15-n) := by
                rw [mul_assoc _ (z^n), ← pow_add, show n + (15-n) = 15 by omega]
            _ = _ := by rw [eq, add_mul, one_mul, ← pow_add, show 2*n+(15-n) = 15+n by omega]
    rw [p]
    exact (Carries.shift _).add (Carries.shift _)

def D₀ : ℤ := 4*10^15*384
def scaleX := times (num D₀) (mon 15)
def H := times (num 25) scaleX

def encoder (i : Reference.Index) := times (num (2*384)) (sumCode
    (fun j => times (num (Panel.coefficient i (Fin.ofNat 16 j))) (harmonic j)) 16)

def position (i : Reference.Index) :=
    let s := CoreStart.start i
    let e := CoreStart.edge i
    plus (times (num (2*384*(s+e))) (mon 15))
        (times (num (384*(e-s))) (harmonic 1))

def shiftCode (i : Reference.Index) := times (num (4*10^15*(anchorSite i:ℤ))) (mon 15)

def action (i : Reference.Index) :=
    times (num 25) (plus (times (num 60) scaleX) (encoder i))
def delta (i : Reference.Index) :=
    times (num 25) (minus (encoder i) (shiftCode i))
def movement (i : Reference.Index) :=
    times (num 2) (minus (encoder i) (position i))

noncomputable def unitZ (z : ℂ) := (D₀:ℂ)*z^15
noncomputable def denom (z : ℂ) := 25 * unitZ z

theorem scale_spec : Carries z scaleX (unitZ z) :=
    (Carries.const _).mul (Carries.shift _)

theorem H_spec : Carries z H (denom z) := by
    simpa [H,denom] using (Carries.const 25).mul (scale_spec (z := z))

noncomputable def phase (i : Reference.Index) (x : ℝ) :=
    2 * (x-Reference.prev i 0)/(Reference.base i-Reference.prev i 0) - 1

theorem encoder_spec (i : Reference.Index) (x : ℝ)
        (hz : 2*(phase i x:ℂ)*z = z^2+1) :
        Carries z (encoder i) ((Reference.signal i 0 x:ℂ)*unitZ z) := by
    let f (j : ℕ) := Panel.coefficient i (Fin.ofNat 16 j)
    have p := sum_spec (z := z)
        (f := fun j => times (num (f j)) (harmonic j))
        (g := fun j => (f j:ℂ) * (2*(Reference.mode (phase i x) j:ℂ)*z^15))
        16 fun j hj => (Carries.const _).mul (harmonic_spec hz (by omega))
    refine ((Carries.const (2*384)).mul p : Carries z (encoder i) _ ) |>.congr ?_
    rw [Reference.signal,Reference.cut_zero,unitZ,D₀]
    simp only [phase, Panel.scaled, Complex.ofReal_sum, Complex.ofReal_mul,Finset.mul_sum,
        Finset.sum_mul]
    rw [← Fin.sum_univ_eq_sum_range]
    refine Finset.sum_congr rfl fun j _ => ?_
    have hj : Fin.ofNat 16 j.val = j := Fin.ext (Nat.mod_eq_of_lt j.isLt)
    simp only [f,hj]
    push_cast
    ring

theorem position_spec (i : Reference.Index) (x : ℝ) (hz : 2*(phase i x:ℂ)*z = z^2+1) :
        Carries z (position i) ((x:ℂ)*unitZ z) := by
    have e : 4*10^15*x = 2*((CoreStart.start i:ℝ) + CoreStart.edge i) +
            ((CoreStart.edge i:ℝ) - CoreStart.start i)*(2 * phase i x) := by
        have d := sub_pos.mpr (CoreStart.order i)
        unfold phase
        change 4*10^15*x = 2*((CoreStart.start i:ℝ) + CoreStart.edge i) +
            ((CoreStart.edge i:ℝ) - CoreStart.start i)*
                (2 * (2*(x-CoreStart.lower i)/(CoreStart.upper i-CoreStart.lower i)-1))
        obtain ⟨a,b⟩ := CoreStart.scaledEnds i
        rw [a,b] at d ⊢
        have t : 0 < (CoreStart.edge i:ℝ) - CoreStart.start i := by linarith
        field_simp
        ring
    have r := congrArg Complex.ofReal e
    push_cast at r
    unfold position
    refine (((Carries.const _).mul (Carries.shift _)).add
        ((Carries.const _).mul (harmonic_spec hz (by decide : 1 ≤ 15)))).congr ?_
    rw [Reference.mode,unitZ,D₀]
    push_cast
    linear_combination -384*z^15*r

theorem coord_spec (i : Reference.Index) (x : ℝ) (hz : 2*(phase i x:ℂ)*z = z^2+1) :
        let u := Reference.signal i 0 x
        let c := origin (anchorSite i + 128)
        Carries z (action i) (↑(60+u:ℝ)*denom z) ∧
        Carries z (delta i) (↑(u-c)*denom z) ∧
        Carries z (movement i) (↑(0.08*(u-x))*denom z) := by
    have a := encoder_spec i x hz
    have b := position_spec i x hz
    have d : Carries z (shiftCode i) (↑(origin (anchorSite i + 128))*unitZ z) := by
        refine ((Carries.const _).mul (Carries.shift _)).congr ?_
        unfold unitZ origin D₀
        push_cast
        ring
    refine ⟨((Carries.const 25).mul (((Carries.const 60).mul scale_spec).add a)).congr ?_,
        ((Carries.const 25).mul (a.sub d)).congr ?_, ((Carries.const 2).mul (a.sub b)).congr ?_⟩
    all_goals
        unfold denom
        norm_num only [show (0.08:ℝ) = 2/25 by norm_num]
        push_cast
        ring

open Observation

def L : ℤ := 384^32 * B^3
def momentCode (a : Ledger) (l k : ℕ) :=
    num (coeff a l k * 384^(32-k) * (B:ℤ)^(2-l))

theorem moment_spec (a : Ledger) {l k : ℕ} (hl : l ≤ 2) (hk : k ≤ 32) :
        Carries z (momentCode a l k) ((M a l k : ℂ) * L) := by
    unfold momentCode
    refine (Carries.const _).congr ?_
    have t : (B:ℂ) ≠ 0 := by exact_mod_cast (show B ≠ 0 by norm_num [B])
    rw [M,L]
    push_cast
    rw [div_mul_eq_mul_div, eq_div_iff (mul_ne_zero (mul_ne_zero
        (pow_ne_zero _ (by norm_num : (384:ℂ) ≠ 0)) t) (pow_ne_zero _ t))]
    calc
        _ = (coeff a l k:ℂ) * ((384:ℂ)^(32-k)*384^k) *
                (B * ((B:ℂ)^(2-l)*B^l)) := by ring
        _ = _ := by rw [← pow_add,← pow_add,Nat.sub_add_cancel hk,Nat.sub_add_cancel hl]; ring

def squareCode (a : Ledger) (i : Reference.Index) (k : ℕ) :=
    plus (minus (times (power H 2) (momentCode a 2 k))
        (times (times (num 2) (times (action i) H)) (momentCode a 1 k)))
        (times (power (action i) 2) (momentCode a 0 k))

def componentCode (a : Ledger) (i : Reference.Index) (k : ℕ) :=
    let s := minus (times H (squareCode a i (k+1))) (times (delta i) (squareCode a i k))
    let f := minus (times H (momentCode a 1 k)) (times (action i) (momentCode a 0 k))
    plus s (times (power H 2) (minus (times (movement i) (momentCode a 0 k)) (times (num 2) f)))

theorem square_spec (a : Ledger) (i : Reference.Index) {u : ℝ}
        (ha : Carries z (action i) (↑(60+u:ℝ)*denom z)) {k : ℕ} (hk : k ≤ 32) :
        Carries z (squareCode a i k) (↑(second a (60+u) k) * L * denom z ^ 2) := by
    have r := (H_spec (z := z)).pow 2
    refine (((r.mul (moment_spec a (le_refl 2) hk)).sub
        (((Carries.const 2).mul (ha.mul H_spec)).mul (moment_spec a (by decide : 1 ≤ 2) hk))).add
        ((ha.pow 2).mul (moment_spec a (by decide : 0 ≤ 2) hk))).congr ?_
    rw [second]
    push_cast
    ring

theorem component_spec (a : Ledger) (i : Reference.Index) {b u c : ℝ}
        (ha : Carries z (action i) (↑(60+u:ℝ)*denom z))
        (hd : Carries z (delta i) (↑(u-c)*denom z))
        (hb : Carries z (movement i) ((b:ℂ)*denom z)) {k : ℕ} (hk : k < 32) :
        Carries z (componentCode a i k) (↑(component a b u c k) * L * denom z ^ 3) := by
    have e := moment_spec (z := z) a (by decide : 0 ≤ 2) hk.le
    have f := (H_spec.mul (moment_spec a (by decide : 1 ≤ 2) hk.le)).sub (ha.mul e)
    have s := (H_spec.mul (square_spec a i ha (Nat.succ_le_of_lt hk))).sub
        (hd.mul (square_spec a i ha hk.le))
    refine (s.add ((H_spec.pow 2).mul ((hb.mul e).sub ((Carries.const 2).mul f)))).congr ?_
    rw [component]
    push_cast
    ring

def costCode (a : Ledger) (i : Reference.Index) :=
    sumCode (fun k => times (times (componentCode a i k) (power (delta i) k))
        (times (power H (31-k)) (num (↑(Nat.factorial 32 / k.factorial))))) 32

def multiplier : ℤ := L * (25 * D₀)^34 * (Nat.factorial 32:ℤ)

theorem cost_spec (a : Ledger) (i : Reference.Index) (x : ℝ)
        (hz : 2*(phase i x:ℂ)*z = z^2+1) :
        let u := Reference.signal i 0 x
        let c := origin (anchorSite i + 128)
        Carries z (costCode a i)
            ((totalCost a (0.08*(u-x)) u c:ℂ) * multiplier * (z^15)^34) := by
    let u := Reference.signal i 0 x
    let c := origin (anchorSite i + 128)
    let b := 0.08*(u-x)
    obtain ⟨ha,hd,hb⟩ := coord_spec i x hz
    change Carries z (costCode a i) ((totalCost a b u c:ℂ) * multiplier * (z^15)^34)
    rw [totalCost,Complex.ofReal_sum,Finset.sum_mul,Finset.sum_mul]
    refine sum_spec 32 fun k hk => ?_
    refine (((component_spec a i ha hd hb hk).mul (hd.pow k)).mul
        ((H_spec.pow (31-k)).mul (Carries.const _))).congr ?_
    have v : (↑(Nat.factorial 32 / k.factorial : ℕ):ℂ) = (Nat.factorial 32:ℂ)/k.factorial := by
        rw [Nat.cast_div (Nat.factorial_dvd_factorial hk.le)
            (Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero k))]
    have eq : (multiplier:ℂ) * (z^15)^34 =
            (L:ℂ) * denom z ^ 34 * (Nat.factorial 32:ℂ) := by
        unfold multiplier denom unitZ
        push_cast
        ring
    rw [show denom z ^ 34 = denom z ^ 3 * denom z ^ k * denom z ^ (31-k) by
        rw [← pow_add,← pow_add, show 3+k+(31-k) = 34 by omega]] at eq
    change ((component a b u c k:ℂ) * L * denom z ^ 3 * (↑(u-c)*denom z)^k) *
        (denom z^(31-k) * ↑(↑(Nat.factorial 32 / k.factorial):ℤ)) = _
    rw [mul_assoc _ (multiplier:ℂ), eq, Int.cast_natCast, v]
    push_cast
    rw [mul_pow]
    ring

/- The action and position use a common denominator and a factor of z^15.
Degree 31 in the exponential and degree 3 in the score give 34 factors.
The norm of z^15 is one, so only the integer scale survives. -/
def check (a : Ledger) (i : Reference.Index) : Bool :=
    let p := costCode a i
    decide (a.bad = 0 ∧ 2*(p.budget:ℤ) < N ∧
        (normSum 10 p.val:ℤ)*10^13 ≤ 185 * multiplier)

theorem sound {a : Ledger} {i : Reference.Index} (ok : check a i = true)
        (x : ℝ) (hx : x ∈ Icc (Reference.prev i 0) (Reference.base i)) :
        let u := Reference.signal i 0 x
        |totalCost a (0.08*(u-x)) u (origin (anchorSite i + 128))| ≤ 1.85e-11 := by
    simp only [check, decide_eq_true_eq] at ok
    have d : 0 < Reference.base i - Reference.prev i 0 := sub_pos.mpr (CoreStart.order i)
    have t : phase i x ∈ Icc (-1:ℝ) 1 := by
        rw [phase,mem_Icc,le_sub_iff_add_le,sub_le_iff_le_add,le_div_iff₀ d,div_le_iff₀ d]
        constructor <;> linarith [hx.1,hx.2]
    let w := phase i x
    let z := (w:ℂ) + ↑(Real.sqrt (1-w^2))*Complex.I
    have j : Real.sqrt (1-w^2) ^ 2 = 1 - w^2 := Real.sq_sqrt
        (sub_nonneg.mpr (by nlinarith only [show -1 ≤ w from t.1, show w ≤ 1 from t.2]))
    have e : 2*(w:ℂ)*z = z^2+1 := by
        unfold z
        simp only [sq] at j
        apply Complex.ext <;> simp [sq] <;> linarith only [j]
    have r : ‖z‖ = 1 := by
        rw [Complex.norm_def,Complex.normSq_apply]
        simp [z,← sq,j]
    obtain ⟨l,g,h⟩ := cost_spec a i x e
    have m := h.extract r (lt_of_le_of_lt (by exact_mod_cast Nat.mul_le_mul_left 2 g)
        ok.2.1) 10
    have p : 0 < multiplier := by decide +kernel
    have v : (0:ℝ) < multiplier := by exact_mod_cast p
    rw [norm_mul,norm_pow,norm_pow,r,one_pow,one_pow,mul_one,norm_mul,Complex.norm_real,
        Real.norm_eq_abs,Complex.norm_intCast,abs_of_pos v] at m
    have o : (normSum 10 (costCode a i).val:ℝ) * 10^13 ≤ 185 * (multiplier:ℝ) := by
        exact_mod_cast ok.2.2
    dsimp only
    apply le_of_mul_le_mul_right _ v
    exact m.trans (by linarith only [o])

end Fourier

theorem bounds (i : Reference.Index) (x : ℝ)
        (hx : x ∈ Icc (Reference.prev i 0) (Reference.base i)) :
        let u := Reference.signal i 0 x
        |u - origin (anchorSite i + 128)| ≤ 0.14 ∧ |u| ≤ 38 ∧ |0.08*(u-x)| ≤ 10 := by
    have t : |Panel.center i - origin (anchorSite i + 128)| ≤ 0.008 := by
        have c : ∀ j, |384*Panel.coefficient j 0 - (anchorSite j:ℤ)*10^15| ≤
                8*384*10^12 := by decide +kernel
        have d : |384*(Panel.coefficient i 0:ℝ) - (anchorSite i:ℝ)*10^15| ≤
                8*384*10^12 := by exact_mod_cast c i
        rw [Panel.center,Panel.scaled,origin]
        push_cast
        rw [abs_le] at d ⊢
        constructor <;> linarith only [d]
    have l := (Panel.range_signal i hx).trans (CoreStart.radius i).2.1
    have v := CoreStart.dev_bound i hx
    obtain ⟨_,_,r,s,_⟩ := CoreStart.radius i
    unfold CoreStart.dev at v
    have g : |Reference.signal i 0 x| ≤ 38 := by
        linarith only [v,r,s,abs_sub_abs_le_abs_sub (Reference.signal i 0 x)
            (Fix.val (CoreStart.band i).μ)]
    have f : ∀ j : Reference.Index, -41*10^15 ≤ CoreStart.start j ∧
            CoreStart.edge j ≤ 41*10^15 := by decide +kernel
    have d : (-41:ℝ)*10^15 ≤ CoreStart.start i ∧ (CoreStart.edge i:ℝ) ≤ 41*10^15 := by
        exact_mod_cast f i
    have w : |x| ≤ 41 := by
        change x ∈ Icc (CoreStart.lower i) (CoreStart.upper i) at hx
        rw [(CoreStart.scaledEnds i).1, (CoreStart.scaledEnds i).2] at hx
        rw [abs_le]
        constructor <;> linarith only [hx.1,hx.2,d]
    refine ⟨?_,g,?_⟩
    · rw [← sub_add_sub_cancel (Reference.signal i 0 x) (Panel.center i)]
      exact (abs_add_le _ _).trans ((add_le_add l t).trans (by norm_num))
    rw [abs_mul, abs_of_pos (by norm_num : (0:ℝ) < 0.08)]
    exact (mul_le_mul_of_nonneg_left ((abs_sub _ _).trans (add_le_add g w))
        (by norm_num)).trans (by norm_num)

theorem certified {i : Reference.Index} {a : Ledger} {xs : List Atom}
        (tab : xs = atomsOf (nodesOf bands)) (data : Valid bands model)
        (steps : Scan (anchorSite i + 128) xs 8193 a) (ok : Fourier.check a i = true)
        (x : ℝ) (hx : x ∈ Icc (Reference.prev i 0) (Reference.base i)) :
        |0.04 * (Reference.signal i 0 x - x) + Panel.fixedGrad (Reference.signal i 0 x)| ≤
            1e-14 := by
    obtain ⟨h,j,k⟩ := bounds i x hx
    have c : a.bad = 0 := (of_decide_eq_true ok).1
    have t := Observation.transfer tab data steps c h j k (Fourier.sound ok x hx)
    rw [abs_le] at t ⊢
    constructor <;> linarith only [t]

set_option maxRecDepth 24000 in
set_option maxHeartbeats 100000000 in
theorem data : Valid bands model := by
    exact ⟨represents, by decide +kernel, by decide⟩

def Checked (xs : List Atom) (i : Reference.Index) : Prop :=
    ∃ a, Scan (anchorSite i + 128) xs 8193 a ∧ Fourier.check a i = true

/- The elaborator supplies candidate integers. Each is checked on the
original definitions by a separate kernel proof. -/
section Certificates
set_option maxRecDepth 24000
set_option maxHeartbeats 500000000
set_option Elab.async false

open Lean Elab Command in
run_cmd
    let xs := atomsOf (nodesOf bands)
    let entries := xs.map fun a => mkApp2 (mkConst ``Atom.mk) (mkNatLit a.u) (mkNatLit a.w)
    let terms ← liftTermElabM <| Meta.mkListLit (mkConst ``Atom) entries
    let tab := mkIdent `atoms
    liftCoreM <| addDecl (.defnDecl {
        name := (← getCurrNamespace) ++ `atoms
        levelParams := []
        type := mkApp (mkConst ``List [.zero]) (mkConst ``Atom)
        value := terms
        hints := .regular 1
        safety := .safe })
    let spec := mkIdent `table_eq
    elabCommand (← `(theorem $spec : $tab = atomsOf (nodesOf bands) := by decide +kernel))
    let lit := fun (s : Sums) => do
        `(Sums.mk $(quote s.mass) $(quote s.first) $(quote s.second))
    let ledger := fun (a : Ledger) => do
        `(Ledger.mk $(← lit a.neg) $(← lit a.pos) $(quote a.bad))
    for i in [:6] do
        let q := anchorSite (Fin.ofNat 6 i) + 128
        let site := quote q
        let mut prev := mkIdent (.mkSimple s!"start{i}")
        elabCommand (← `(theorem $prev : Scan $site $tab 0 .zero := .start))
        let mut sum := Ledger.zero
        let mut p := 0
        for _ in [:17] do
            let k := min 512 (8193-p)
            let b := slab q p xs k
            sum := sum.plus b
            p := p+k
            let name := mkIdent (.mkSimple s!"scan{i}_{p}")
            elabCommand (← `(theorem $name : Scan $site $tab $(quote p) $(← ledger sum) := by
                exact Scan.step (k := $(quote k)) $(← ledger b) $prev
                    (by decide) (by decide +kernel) (by decide +kernel)))
            prev := name
        let thm := mkIdent (.mkSimple s!"band{i}")
        elabCommand (← `(theorem $thm : Checked $tab $(quote i) := by
            exact ⟨_, $prev, by decide +kernel⟩))

end Certificates

theorem base : ∀ i x, x ∈ Set.Icc (Reference.prev i 0) (Reference.base i) →
        |0.04 * (Reference.signal i 0 x - x) +
            Panel.fixedGrad (Reference.signal i 0 x)| ≤ 1e-14 := by
    intro i
    have h : Checked atoms i := by
        fin_cases i
        · exact band0
        · exact band1
        · exact band2
        · exact band3
        · exact band4
        · exact band5
    obtain ⟨_,s,k⟩ := h
    exact certified table_eq data s k

end Witsenhausen.Anchor.Discharge.CoreStartBase
