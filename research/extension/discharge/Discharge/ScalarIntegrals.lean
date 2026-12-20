import Discharge.Normal
import Discharge.Series
import Discharge.Fix

open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace Witsenhausen.Anchor.Discharge.ScalarIntegrals

open Frozen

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

theorem move_rule (d : Disc P) :
        |approx P i move -
            ∫ x in part P.cuts P.R i, move x (P.curve i x) ∂source| ≤ 5e-68 := by
    refine band_rule i d (F := fun x t => (t-x)^2/25) ?_ ?_ ?_
    · intro x t
      simp [move]
    · intro X T h k
      fun_prop
    intro x t hx ht _
    rw [norm_div, norm_pow, Complex.norm_ofNat]
    exact (div_le_div_of_nonneg_right (pow_le_pow_left₀ (norm_nonneg _)
        ((norm_sub_le _ _).trans (add_le_add ht hx)) 2) (by norm_num)).trans (by norm_num)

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

private def smallData (i : Slot 6) : Fin 16 → ℤ := Trial.curves ⟨6+i.val, by omega⟩

set_option maxRecDepth 4096 in
set_option maxHeartbeats 4000000 in
theorem large_disc : Disc large := by
    refine disc_test (D := 10^28) (c := coefficients) large_ordered ?_ le_rfl ?_
        ?_ (by norm_num) (fun _ _ => by rw [Int.cast_pow, Int.cast_ofNat]; rfl) ?_
    · change -(32946246235182816645415760748:ℤ)/(10:ℝ)^28 ≤ 0
      norm_num
    · change (57.55:ℝ) ≤ 60
      norm_num
    · intro j
      cases j using Fin.cases with
      | zero => norm_num [right, left, start, stop, large, Fin.snoc, knots]
      | succ j =>
          simp only [left, start, Fin.cons_succ]
          fin_cases j <;> norm_num [right, stop, Fin.snoc, large, knots, Fin.castLT,
              Matrix.cons_val]
    · change ∀ i : Slot 7, (∑ k : Fin 26, |coefficients i k| * 9^k.val) ≤ 60 * 10^28 ∧
          (∑ k : Fin 26, if k.val = 0 then 0 else |coefficients i k| * 9^k.val) ≤ 2 * 10^28
      simp only [Fin.sum_univ_succ, Finset.univ_eq_empty, Finset.sum_empty]
      decide +kernel

set_option maxRecDepth 4096 in
set_option maxHeartbeats 4000000 in
theorem small_disc : Disc small := by
    refine disc_test (D := 10^15) (c := smallData) small_ordered ?_ ?_ ?_
        ?_ (by norm_num) (fun _ _ => by rw [Int.cast_pow, Int.cast_ofNat]; rfl) ?_
    · change (-3294624623518282:ℤ)/(10:ℝ)^15 ≤ 0
      norm_num
    · change (47.55:ℝ) ≤ (49000000000000000:ℤ)/(10:ℝ)^15
      norm_num
    · change (47.55:ℝ) ≤ 60
      norm_num
    · intro j
      cases j using Fin.cases with
      | zero => norm_num [right, left, start, stop, small, Fin.snoc, Trial.edge,
            Trial.edges, Matrix.cons_val]
      | succ j =>
          simp only [left, start, Fin.cons_succ]
          fin_cases j <;> norm_num [right, stop, Fin.snoc, small, Trial.edge, Trial.edges,
              Matrix.cons_val]
    · change ∀ i : Slot 6, (∑ k : Fin 16, |smallData i k| * 9^k.val) ≤ 60 * 10^15 ∧
          (∑ k : Fin 16, if k.val = 0 then 0 else |smallData i k| * 9^k.val) ≤ 2 * 10^15
      simp only [Fin.sum_univ_succ, Finset.univ_eq_empty, Finset.sum_empty]
      decide +kernel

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

private theorem signal_cap (d : Disc P) {x : ℝ} (hx : x ∈ part P.cuts P.R i) :
        |P.curve i x| ≤ 60 := by
    have lr : left P i < right P i := d.order i
    have v : 0 < span P i := half_pos (sub_pos.mpr lr)
    let z := (x - center P i) / span P i
    have h : |z| ≤ 1 := by
        unfold z
        rw [abs_div, abs_of_pos v, div_le_one v, abs_le]
        change left P i < x ∧ x < right P i at hx
        unfold center span
        constructor <;> linarith only [hx.1,hx.2]
    have c := (signal_size i d (z := z)
        (by rw [Complex.norm_real, Real.norm_eq_abs]; linarith only [h])).1
    rw [signal_real, sampleX, show span P i * z = x - center P i from
        mul_div_cancel₀ _ v.ne', add_sub_cancel, Complex.norm_real, Real.norm_eq_abs] at c
    exact c

private theorem forecast_cap (d : Disc P) (y : ℝ) : |forecast P y| ≤ 60 := by
    unfold forecast
    rw [abs_div, abs_of_pos (Model.den_pos d.order _), div_le_iff₀ (Model.den_pos d.order _)]
    unfold Model.num Model.den Model.referenceSum
    rw [Finset.mul_sum]
    refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun i _ => ?_)
    rw [← integral_const_mul]
    refine (abs_integral_le_integral_abs).trans
        (setIntegral_mono_on (residual_int (P.cont i).measurable y 0).abs.integrableOn
            ((both_int (P.cont i).measurable y).const_mul _).integrableOn measurableSet_Ioo ?_)
    intro x hx
    have u := signal_cap i d hx
    simp only [Frozen.residual, Panel.term, sub_zero, sub_neg_eq_add, both, mul_add]
    refine (abs_add_le _ _).trans ?_
    rw [abs_mul, abs_mul, abs_neg, abs_of_pos (phi_pos _), abs_of_pos (phi_pos _)]
    exact add_le_add (mul_le_mul_of_nonneg_right u (phi_pos _).le)
        (mul_le_mul_of_nonneg_right u (phi_pos _).le)

private def paidAt (y u t : ℝ) := square y u t + square (-y) (-u) t

private theorem paidAt_int (P : Model n m) (i : Slot n) (y u : ℝ) :
        IntegrableOn (fun x => paidAt y u (P.curve i x)) (part P.cuts P.R i) source := by
    have h := P.cont i
    apply local_int
    unfold paidAt square
    fun_prop

private def exactRow (P : Model n m) (y : ℝ) :=
    moment P y 2 - (60 + forecast P y) * moment P y 1

private theorem paid_row (d : Disc P) (y : ℝ) :
        (P.referenceSum fun i x => paidAt y (forecast P y) (P.curve i x)) = exactRow P y := by
    let u := 60 + forecast P y
    have a : exactRow P y = moment P y 2 - 2*u*moment P y 1 + u^2*moment P y 0 := by
        rw [exactRow, balanced d]
        unfold u
        ring
    rw [a]
    unfold moment Model.referenceSum
    rw [Finset.mul_sum, Finset.mul_sum, ← Finset.sum_sub_distrib, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun i _ => ?_
    have q (k : ℕ) : Integrable (fun x => kernel y k x (P.curve i x))
            (source.restrict (part P.cuts P.R i)) := by
        have h := P.cont i
        apply local_int
        unfold kernel
        fun_prop
    rw [← integral_const_mul, ← integral_const_mul, ← integral_sub (q 2) ((q 1).const_mul _),
        ← integral_add (f := fun x => kernel y 2 x (P.curve i x) -
            2*u*kernel y 1 x (P.curve i x)) ((q 2).sub ((q 1).const_mul (2*u)))
                ((q 0).const_mul (u^2))]
    refine integral_congr_ae (.of_forall fun x => ?_)
    unfold paidAt square kernel u
    dsimp only
    rw [show -y - P.curve i x = -(y + P.curve i x) by ring, phi_even]
    ring

private theorem zero_row (d : Disc P) :
        2 * (P.referenceSum fun i x => square 0 0 (P.curve i x)) = exactRow P 0 := by
    have e : P.num 0 = 0 := by
        unfold Model.num Model.referenceSum
        refine Finset.sum_eq_zero fun i _ => ?_
        simp [Frozen.residual, Panel.term, phi_even]
    have a : forecast P 0 = 0 := by rw [forecast, e, zero_div]
    rw [← paid_row d, a]
    unfold Model.referenceSum
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    simp only [paidAt, neg_zero, ← two_mul, integral_const_mul]

private def assemble (P : Model n m) (a : ℝ) (r : ℝ → ℝ) :=
    2*a + P.h * (r 0 + 2 * ∑ j, r (P.siteAt j))

private theorem bill_eq (d : Disc P) :
        P.base = assemble P (P.referenceSum fun i x => move x (P.curve i x)) (exactRow P) := by
    have a (j : Fin m) :
            exactRow P (P.siteAt j) = P.referenceSum fun i x =>
                paidAt (P.siteAt j) (P.g j) (P.curve i x) := (paid_row d _).symm
    rw [assemble, ← zero_row d]
    simp only [a, Model.base, Model.referenceSum]
    rw [Finset.sum_comm (s := Finset.univ) (t := (Finset.univ : Finset (Slot n))),
        ← mul_add, ← Finset.sum_add_distrib, mul_left_comm P.h, ← mul_add,
        Finset.mul_sum (a := P.h),
        ← Finset.sum_add_distrib]
    apply congrArg (2 * ·)
    refine Finset.sum_congr rfl fun i _ => ?_
    have h := P.cont i
    have q (j : Fin m) (_ : j ∈ Finset.univ) :
            Integrable (fun x => paidAt (P.siteAt j) (P.g j) (P.curve i x))
                (source.restrict (part P.cuts P.R i)) := paidAt_int _ _ _ _
    have z : Integrable (fun x => square 0 0 (P.curve i x))
            (source.restrict (part P.cuts P.R i)) := by
        apply local_int
        unfold square
        fun_prop
    have t : Integrable (fun x => move x (P.curve i x))
            (source.restrict (part P.cuts P.R i)) := by
        apply local_int
        unfold move
        fun_prop
    rw [← integral_finset_sum _ q, ← integral_add z (integrable_finset_sum _ q),
        ← integral_const_mul, ← integral_add t (g := fun x => P.h * (square 0 0 (P.curve i x) +
            ∑ j, paidAt (P.siteAt j) (P.g j) (P.curve i x)))
            ((z.add (integrable_finset_sum _ q)).const_mul _)]
    rfl

/- A small positive offset keeps the finite quotient defined far out on the
grid. Estimate its cost by the residual times a bounded prediction. This avoids
an inverse-density factor in the final error estimate. -/

private theorem stable {p q w a b c x : ℝ} (hp : 0 < p) (hx : |x| ≤ 120)
        (e : q = x*p) (u : |a-p| ≤ 5e-67) (v : |b-q| ≤ 5e-67) (z : |c-w| ≤ 5e-67) :
        0 < a + 1e-64 ∧ |b/(a + 1e-64) - x| ≤ 1.3e-62/(a + 1e-64) ∧
        |c - b^2/(a + 1e-64) - (w - x*q)| ≤ 2e-60 := by
    let D := a + 1e-64
    have r := abs_le.mp u
    have t : p + 9e-65 ≤ D := by unfold D; linarith only [r]
    have hd : 0 < D := by linarith only [t,hp]
    have h : |b - D*x| ≤ 1.3e-62 := by
        have k : |D-p| ≤ 1.01e-64 := by unfold D; rw [abs_le]; constructor <;> linarith only [r]
        rw [show b-D*x = b-q - (D-p)*x by rw [e]; ring]
        refine (abs_sub _ _).trans ((add_le_add v ?_).trans
            (by norm_num : (5e-67:ℝ) + 1.01e-64 * 120 ≤ 1.3e-62))
        rw [abs_mul]
        exact mul_le_mul k hx (abs_nonneg _) (by norm_num)
    have cap : |b / D| ≤ 120 := by
        rw [abs_div, abs_of_pos hd, div_le_iff₀ hd]
        have k : |q| ≤ 120*p := by
            rw [e, abs_mul, abs_of_pos hp]
            exact mul_le_mul_of_nonneg_right hx hp.le
        linarith only [k,t,(abs_sub_abs_le_abs_sub b q).trans v]
    refine ⟨hd, ?_, ?_⟩
    · change |b / D - x| ≤ 1.3e-62 / D
      rw [div_sub' hd.ne', abs_div, abs_of_pos hd]
      exact div_le_div_of_nonneg_right h hd.le
    have j := mul_le_mul cap h (abs_nonneg _) (by norm_num)
    have k := mul_le_mul hx v (abs_nonneg _) (by norm_num)
    rw [← abs_mul] at j k
    have eq : c - b^2/D - (w-x*q) = c-w - b/D*(b-D*x) - x*(b-q) := by
        field_simp
        ring
    change |c - b^2/D - (w-x*q)| ≤ _
    rw [eq]
    exact (abs_sub _ _).trans ((add_le_add ((abs_sub _ _).trans
        (add_le_add z j)) k).trans (by norm_num))


/- For the full trial the rightmost polynomial continues to 49. The retained
13-band bound instead stops at 47.55. These two models share the original
Chebyshev coordinates. -/
def uncut : Model 6 (60*512) := { small with R := 49, h := 1/512 }

private theorem uncut_order : valid uncut.cuts uncut.R := by
    intro j
    have u := small_ordered j
    change start small.cuts j < stop small.cuts 49 j
    cases j using Fin.lastCases with
    | last =>
        rw [stop, Fin.snoc_last] at u ⊢
        exact u.trans (by change (47.55:ℝ) < 49; norm_num)
    | cast j => simpa only [stop, Fin.snoc_castSucc] using u

theorem uncut_disc : Disc uncut := by
    refine ⟨uncut_order, ?_, small_disc.size, small_disc.variation⟩
    intro j
    obtain ⟨l,r,v,h⟩ := small_disc.box j
    refine ⟨l, ?_⟩
    cases j using Fin.lastCases with
    | last =>
        have a : left uncut (Fin.last 6) = 40.371663097874120 := sixth_knot
        have b : right uncut (Fin.last 6) = 49 := by
            rw [right, stop, Fin.snoc_last]; rfl
        rw [center, a, b, stop, Fin.snoc_last]
        have z : uncut.last = 49 := by
            change (49000000000000000:ℤ)/(10:ℝ)^15 = 49
            norm_num
        norm_num [z]
    | cast j =>
        simpa only [center, left, right, stop, Fin.snoc_castSucc, uncut] using
            And.intro r (And.intro v h)

open Trial in
private theorem edge_strict : StrictMono Trial.edge := by
    have h : ∀ i : Fin 13, edges i.castSucc < edges i.succ := by decide +kernel
    apply Fin.strictMono_iff_lt_succ.mpr
    intro i
    exact div_lt_div_of_pos_right (by exact_mod_cast h i) (by norm_num : (0:ℝ) < 10^15)

open Trial in
private theorem band_reflect (i : Fin 13) (x : ℝ) : band i.rev (-x) = -band i x := by
    have a : ∀ i : Fin 13, edges i.rev.castSucc = -edges i.succ ∧
            edges i.rev.succ = -edges i.castSucc := by decide +kernel
    have b : ∀ i : Fin 13, ∀ j : Fin 16,
            curves i.rev j * (-1:ℤ)^j.val = -curves i j := by decide +kernel
    have l : Trial.edge i.rev.castSucc = -Trial.edge i.succ := by
        simp [Trial.edge, neg_div, (a i).1]
    have r : Trial.edge i.rev.succ = -Trial.edge i.castSucc := by
        simp [Trial.edge, neg_div, (a i).2]
    have q : 2*(-x-Trial.edge i.rev.castSucc)/(Trial.edge i.rev.succ-Trial.edge i.rev.castSucc)-1 =
            -(2*(x-Trial.edge i.castSucc)/(Trial.edge i.succ-Trial.edge i.castSucc)-1) := by
        rw [l, r, neg_sub_neg (Trial.edge i.castSucc)]
        have := sub_ne_zero.mpr (edge_strict (Fin.castSucc_lt_succ i)).ne'
        field_simp
        ring
    simp only [band, q, Cal.mode_sign, ← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun j _ => ?_
    have h : (curves i.rev j : ℝ) * (-1:ℝ)^j.val = -(curves i j : ℝ) := by
        exact_mod_cast b i j
    rw [show (curves i j : ℝ) = -((curves i.rev j : ℝ) * (-1:ℝ)^j.val) by rw [h, neg_neg]]
    ring

open Trial in
private theorem band_eq {i : Fin 13} {x : ℝ}
        (h : x ∈ Ioo (Trial.edge i.castSucc) (Trial.edge i.succ)) : fixed x = band i x := by
    have l := (edge_strict.monotone (Fin.zero_le i.castSucc)).trans h.1.le
    have r := h.2.trans_le (edge_strict.monotone (Fin.le_last i.succ))
    rw [show Trial.edge 0 = -49 by norm_num [Trial.edge,edges]] at l
    have top : edges (Fin.last 13) = 49000000000000000 := by decide +kernel
    rw [show Trial.edge (Fin.last 13) = 49 by norm_num [Trial.edge,top]] at r
    rw [fixed, if_neg l.not_gt, if_neg r.not_ge, Finset.sum_eq_single i,
        indicator_of_mem (show x ∈ Ico (Trial.edge i.castSucc) (Trial.edge i.succ) from
            ⟨h.1.le, h.2⟩)]
    · intro j _ e
      apply indicator_of_notMem
      intro p
      rcases lt_or_gt_of_ne e with g|g
      · exact h.1.not_ge (p.2.le.trans (edge_strict.monotone (Fin.succ_le_castSucc_iff.mpr g)))
      exact h.2.not_ge ((edge_strict.monotone (Fin.succ_le_castSucc_iff.mpr g)).trans p.1)
    simp

private def trialIndex (i : Slot 6) : Fin 13 := ⟨6+i.val, by omega⟩

open Trial in
private theorem curve_eq (i : Slot 6) (x : ℝ) :
        uncut.curve i x = band (trialIndex i) x := by
    have a : Fin.cons (α := fun _ => ℝ) uncut.first uncut.cuts i =
            Trial.edge (trialIndex i).castSucc := by
        cases i using Fin.cases with
        | zero => rfl
        | succ j =>
            rw [Fin.cons_succ]
            change Trial.edge ⟨7+j.val, by omega⟩ = _
            congr 1
            ext
            simp [trialIndex, Nat.add_comm, Nat.add_assoc]
    have b : stop uncut.cuts uncut.last i = Trial.edge (trialIndex i).succ := by
        cases i using Fin.lastCases with
        | last => rw [stop, Fin.snoc_last]; rfl
        | cast j =>
            rw [stop, Fin.snoc_castSucc]
            change Trial.edge ⟨7+j.val, by omega⟩ = _
            congr 1
            ext
            simp [trialIndex, Nat.add_comm, Nat.add_left_comm]
    simp only [Model.curve, Model.arg, a, b]
    rfl

open Trial in
private theorem trial_half {x : ℝ} (hx : 0 < x) (he : x ≠ 49)
        (hc : ∀ j, x ≠ uncut.cuts j) :
        fixed x = uncut.half x ∧ fixed (-x) = -uncut.half x := by
    rcases lt_or_gt_of_ne he with h|h
    · obtain ⟨j,hj⟩ := cover_parts hx h hc
      let k := trialIndex j
      have a : x ∈ Ioo (Trial.edge k.castSucc) (Trial.edge k.succ) := by
          have t : Trial.edge k.castSucc ≤ start uncut.cuts j := by
              unfold k
              fin_cases j <;> first | exact le_rfl | change (-3294624623518282:ℤ)/(10:ℝ)^15 ≤ 0
              norm_num
          have v : stop uncut.cuts 49 j = Trial.edge k.succ := by
              unfold k
              cases j using Fin.lastCases with
              | last =>
                  rw [stop, Fin.snoc_last]
                  change (49:ℝ) = (49000000000000000:ℤ)/(10:ℝ)^15
                  norm_num
              | cast i =>
                  rw [stop, Fin.snoc_castSucc]
                  change Trial.edge ⟨7+i.val, by omega⟩ = _
                  congr 1
                  ext
                  simp [trialIndex, Nat.add_comm, Nat.add_left_comm]
          exact ⟨t.trans_lt hj.1, hj.2.trans_eq v⟩
      have e : ∀ i : Fin 13, edges i.rev.castSucc = -edges i.succ ∧
              edges i.rev.succ = -edges i.castSucc := by decide +kernel
      have r : -x ∈ Ioo (Trial.edge k.rev.castSucc) (Trial.edge k.rev.succ) := by
          have l : Trial.edge k.rev.castSucc = -Trial.edge k.succ := by
              simp [Trial.edge, neg_div, (e k).1]
          have u : Trial.edge k.rev.succ = -Trial.edge k.castSucc := by
              simp [Trial.edge, neg_div, (e k).2]
          rw [l,u]
          exact ⟨neg_lt_neg a.2,neg_lt_neg a.1⟩
      rw [Model.band uncut_order hj, curve_eq, band_eq a, band_eq r, band_reflect]
      exact ⟨rfl,rfl⟩
    have l : uncut.R < x := h
    have t : uncut.finalPoint = band 12 49 := curve_eq (Fin.last 6) 49
    rw [Model.half, if_pos l, t, fixed, if_neg (by linarith : ¬ x < -49), if_pos h.le,
        fixed, if_pos (by linarith : -x < -49)]
    exact ⟨rfl, band_reflect 12 49⟩

private theorem trial_eq : Trial.fixed =ᵐ[source] uncut.extension := by
    haveI := no_atoms
    have k (a : ℝ) : ∀ᵐ x ∂source, x ≠ a := by rw [ae_iff]; simp
    filter_upwards [avoid uncut.cuts, k 49, k (-49)] with x e r l
    rw [Model.extension]
    rcases lt_or_gt_of_ne e.1 with h|h
    · rw [if_pos h]
      have neq : -x ≠ 49 := by intro a; apply l; linarith
      simpa only [neg_neg] using (trial_half (neg_pos.mpr h) neq e.2.2).2
    rw [if_neg h.not_gt]
    exact (trial_half h r e.2.1).1

private theorem trial_grid : GridTest (60*512) (1/512) 46 0.03 1e-35 := by
    have e : Width 46 0.03 := test13.strip
    refine ⟨by norm_num, e, by norm_num [reach], ?_⟩
    refine (Frozen.envelope (by norm_num : (0:ℝ) < 1/512) (by norm_num)
        (g := reach (60*512) (1/512) 46) (by norm_num [reach]) (by norm_num [reach])
        (e.factor_pos (by norm_num)) (constant_bound (by norm_num) e
            (by norm_num) (by norm_num) (by norm_num))
        (t := 3e-42) ?_ (by norm_num)).trans (by norm_num)
    unfold aliasRatio
    rw [neg_mul,neg_mul]
    refine (decays 96 ?_).trans (by norm_num)
    norm_num
    linarith [Real.pi_gt_d2]

private theorem trial_cap (x : ℝ) : |uncut.extension x| ≤ 46 := by
    apply Model.cap uncut_order (by norm_num)
    intro i v hv
    have l : uncut.first ≤ 0 := by
        change (-3294624623518282:ℤ)/(10:ℝ)^15 ≤ 0
        norm_num
    have r : uncut.last = uncut.R := by
        change (49000000000000000:ℤ)/(10:ℝ)^15 = 49
        norm_num
    have k : ∀ j : Slot 6, (∑ l, |smallData j l|) ≤ 46 * 10^15 := by
        simp only [Fin.sum_univ_succ, Finset.univ_eq_empty, Finset.sum_empty]
        decide +kernel
    apply (absolute_sum (Frozen.abscissa uncut_order l r hv)).trans
    change (∑ j : Fin 16, |(smallData i j : ℝ)/10^15|) ≤ (46:ℝ)
    simp only [abs_div, abs_of_pos (by norm_num : (0:ℝ) < 10^15)]
    rw [← Finset.sum_div, div_le_iff₀ (by norm_num : (0:ℝ) < 10^15)]
    exact_mod_cast k i

private theorem trial_square : Integrable (fun x => uncut.extension x^2) source := by
    apply (integrable_const (46^2:ℝ)).mono' (uncut.meas.pow_const 2).aestronglyMeasurable
    filter_upwards with x
    rw [Real.norm_eq_abs, abs_of_nonneg (sq_nonneg _)]
    exact sq_le_sq.mpr ((trial_cap x).trans (le_abs_self _))

private theorem trial_raw (y : ℝ) (k : ℕ) :
        Trial.moment k y = (full uncut.meas).raw (fun t => t^k) y := by
    rw [Trial.moment, full, Cloud.raw, population_integral uncut.meas all_live
        (f := fun t => t^k * phi (y-t)) (by fun_prop), Measure.restrict_univ]
    refine integral_congr_ae (trial_eq.mono fun x hx => ?_)
    dsimp only
    rw [hx, mul_comm]

private theorem trial_value (y : ℝ) :
        Trial.moment 2 y - Trial.moment 1 y ^ 2 / Trial.moment 0 y =
            valueAt (full uncut.meas) y := by
    rw [trial_raw, trial_raw, trial_raw]
    simp only [valueAt, Cloud.raw, Cloud.den, Cloud.num, pow_zero, one_mul, pow_one]

private theorem move_split (d : Disc P) (p : 0 < P.R)
        (k : Integrable (fun x => P.extension x^2) source) :
        Frozen.expense P.extension univ =
            2 * P.referenceSum (fun i x => move x (P.curve i x)) +
            2 * Cal.tailPrice P.finalPoint 0 P.R := by
    have t := move_int P.meas k
    have f : (∫ x in Ioi P.R, move x P.finalPoint ∂source) =
            Cal.tailPrice P.finalPoint 0 P.R :=
        continuation _ (move_int (s := fun _ => P.finalPoint) measurable_const
            (integrable_const _)) (fun x => by simp [move]) _
    have o := Mirrors.whole P.meas (Model.odd d.order p)
    rw [Frozen.expense, o.half (f := move) (by unfold Function.uncurry move; fun_prop) t
            (by intro x v; rw [move, move, neg_sub_neg, sub_sq_comm]),
        Panel.ray_add t p.le, cut_up p d.order t, mul_add, ← f]
    congr 1
    · apply congrArg (2 * ·)
      refine Finset.sum_congr rfl fun i _ =>
          setIntegral_congr_fun measurableSet_Ioo fun x hx => ?_
      have h := (bounds d.order i).1.trans_lt hx.1
      rw [Model.extension, if_neg h.not_gt, Model.band d.order hx]
    apply congrArg (2 * ·)
    refine setIntegral_congr_fun measurableSet_Ioi fun x hx => ?_
    rw [Model.extension, if_neg (p.trans hx).not_gt, Model.half, if_pos (mem_Ioi.mp hx)]

private theorem trial_charge :
        (∫ y, valueAt (full uncut.meas) y) ≤
            assemble uncut 0 (exactRow uncut) + 2*uncut.lastRisk*survival 49 + 1e-35 := by
    have b : Bounded (full uncut.meas) 46 :=
        retained uncut.meas all_live (by norm_num) (.of_forall trial_cap)
    have h : 0 < uncut.h := trial_grid.pitch
    have p : 0 < uncut.R := by change (0:ℝ) < 49; norm_num
    have o := Mirrors.whole uncut.meas (Model.odd uncut_order p)
    have j := o.half_cost all_live trial_square h uncut.g
    dsimp only at j
    change 2*(∫ x in Ioi 0, price uncut.h uncut.g x (uncut.extension x) ∂source) =
        Frozen.expense uncut.extension univ + grid (60*512) uncut.h (valueAt (full uncut.meas)) +
        2*∑ i, gain (full uncut.meas) uncut.h uncut.g i ^ 2 at j
    rw [uncut.full_bill uncut_order p trial_square, bill_eq uncut_disc,
        move_split uncut_disc p trial_square, Cal.tailPrice, Cal.tailPrice, assemble] at j
    have k := (abs_le.mp (trial_grid.exact_bound b)).2
    have u : 0 ≤ ∑ i, gain (full uncut.meas) uncut.h uncut.g i ^ 2 :=
        Finset.sum_nonneg fun _ _ => sq_nonneg _
    change (∫ y, valueAt (full uncut.meas) y) - grid (60*512) uncut.h (valueAt (full uncut.meas))
        ≤ 1e-35 at k
    rw [assemble, show (49:ℝ) = uncut.R from rfl]
    linarith only [j,k,u]


end

/- Preserve the cancellation between the Mills and density terms. Bounding the
two terms separately would cost over two digits at this endpoint. -/

private theorem endpoint :
        large.finalPoint = 54.2412407854721904982159699601 := by
    have arg : large.arg (Fin.last 7) large.R = 1 := by
        have h := large_ordered (Fin.last 7)
        simp only [start, stop, Fin.snoc_last] at h
        change 2 * (large.R - large.cuts 6) / (large.R - large.cuts 6) - 1 = 1
        have d : large.cuts 6 < large.R := h
        rw [mul_div_cancel_right₀ _ (sub_ne_zero.mpr d.ne')]
        norm_num
    have act (j : ℕ) : Reference.mode 1 j = 1 := by
        induction j using Nat.twoStepInduction with
        | zero => rfl
        | one => rfl
        | more i a b => rw [Reference.mode, a, b]; norm_num
    have tot : ∑ j, coefficients (Fin.last 7) j = 542412407854721904982159699601 := by
        simp only [Fin.sum_univ_succ, Finset.univ_eq_empty, Finset.sum_empty]
        decide +kernel
    unfold Model.finalPoint Model.curve
    simp only [arg, act, mul_one]
    change (∑ j : Fin 26, (coefficients (Fin.last 7) j : ℝ) / 10^28) = _
    rw [← Finset.sum_div, ← Int.cast_sum, tot]
    norm_num

private theorem fourth {x u v : ℝ} (h : Real.exp (x / 4) ≤ u) (a : u^4 ≤ v) :
        Real.exp x ≤ v := by
    refine le_trans ?_ a
    have p := pow_le_pow_left₀ (Real.exp_pos _).le h 4
    rw [← Real.exp_nat_mul] at p
    convert p using 2
    push_cast
    ring

private theorem density_end : phi 11.51 ≤ 6.8111723501596411e-30 := by
    have h : Real.exp (-(11.51^2/2 : ℝ)) ≤ 1.7073077196295037e-29 := by
        apply fourth (u := 6.42803082925752412e-8) _ (by norm_num)
        apply fourth (u := 0.015922801745678488364) _ (by norm_num)
        apply fourth (u := 0.355226103404449811201) _ (by norm_num)
        apply fourth (u := 0.772015852136583114879) _ (by norm_num)
        apply fourth (u := 0.937360296950175783618) _ (by norm_num)
        simp only [neg_div]
        rw [Real.exp_neg, inv_le_iff_one_le_mul₀ (Real.exp_pos _)]
        refine le_trans ?_ (mul_le_mul_of_nonneg_left
            (taylorLower_le_exp (by norm_num)) (by norm_num))
        norm_num [taylorLower]
    rw [phi_exp]
    exact (mul_le_mul phi_zero_lt16.le h (Real.exp_pos _).le (by norm_num)).trans (by norm_num)

set_option maxHeartbeats 1800000 in
theorem exterior_of_risk (h : large.lastRisk ≤ 0.1052973531399404) :
        2*Cal.tailPrice large.finalPoint large.lastRisk large.R ≤
            7.88377440218226e-31 + 3.29e-46 := by
    obtain ⟨d,n⟩ := cf_aux
        (N := [46080,0,187425,0,114765,0,23814,0,2070,0,77,0,1])
        (D := [0,135135,0,270270,0,135135,0,25740,0,2145,0,78,0,1])
        (R := [0,89055,0,82845,0,20370,0,1926,0,75,0,1])
        (show (0:ℝ) < 11.51 by norm_num) (by norm_num) (by norm_num) (by norm_num)
        (by norm_num [pe]) (by intro x; simp only [pe]; ring)
    have b := Q_le_ratio (c := 6227020800) (by norm_num) d n
        (by intro x; simp only [pd, padd, pe]; ring) (by norm_num)
    have hs := (Witsenhausen.Anchor.source_Ioi 57.55).le
    rw [Cal.tailPrice, endpoint, show large.R = 57.55 from rfl]
    refine le_trans (b := 2*((1 + 54.2412407854721904982159699601^2/25 +
        0.1052973531399404)*survival 57.55 +
        (57.55 - 2*54.2412407854721904982159699601)*sourcePDF 57.55)) ?_ ?_
    · gcongr
    rw [survival_eq, sourcePDF, source_pdf, ← div_eq_inv_mul,
        show (57.55:ℝ)/5 = 11.51 by norm_num]
    norm_num [pe] at b
    linarith only [b, density_end]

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
    a.w * decay ((diff ((p + 60*r)*U) (a.u*r))^2) (2*(r*U)^2) / U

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
            a.mass * exp (-(((p:ℝ)/r + 60 - a.action)^2/2))| ≤ 2e-134 := by
    have u : 0 < U := by norm_num [U]
    let z := (diff ((p + 60*r)*U) (a.u*r))^2
    let b := 2*(r*U)^2
    obtain ⟨m,l⟩ := decay_spec z (show 0 < b by unfold b; positivity)
    have e : (z:ℝ)/b = ((p:ℝ)/r + 60 - a.action)^2/2 := by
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
    decay (168*r^2 + 2*p*k + k^2 - 120*k*r) (2*r^2)

private theorem adjust_spec (hr : 384 ≤ r) (p : ℕ) (hk : k < 512) :
        adjust r p k ≤ scale ∧ |value (adjust r p k) -
            exp (-(84 + (p/(r:ℝ)-60)*(k/(r:ℝ)) + (k/(r:ℝ))^2/2))| ≤ 1e-134 := by
    have u : 120*k*r ≤ 168*r^2 + 2*p*k + k^2 := by
        rw [sq, ← mul_assoc 168]
        have h : 120*k ≤ 168*r := by omega
        exact (Nat.mul_le_mul_right r h).trans (by omega)
    have hp : 0 < r := by omega
    unfold adjust
    have m := decay_spec (168*r^2 + 2*p*k + k^2 - 120*k*r) (show 0 < 2*r^2 by positivity)
    have t : (↑(168*r^2 + 2*p*k + k^2 - 120*k*r:ℕ) : ℝ) / ↑(2*r^2:ℕ) =
            84 + (p/(r:ℝ)-60)*(k/(r:ℝ)) + (k/(r:ℝ))^2/2 := by
        rw [Nat.cast_sub u]
        push_cast
        field_simp
        ring
    rwa [t] at m

def shift := decay 84 1

private theorem shift_floor : (1e-37:ℝ) ≤ value shift := by
    have h : 10^37 * shift ≥ scale := by decide +kernel
    rw [value, le_div_iff₀ sreal]
    have u : (scale:ℝ) ≤ 10^37 * (shift:ℝ) := by exact_mod_cast h
    linarith only [u]

private theorem shift_pos : 0 < shift := by
    by_contra! h
    have u := shift_floor
    rw [Nat.eq_zero_of_le_zero h, value, Nat.cast_zero, zero_div] at u
    norm_num at u

private theorem entry_error (hr : 384 ≤ r) (p : ℕ) (hk : k < 512) (h : a.ok) :
        |value (entry r p a k) * value (adjust r p k) / value shift -
            a.mass * exp (-((((p:ℝ)+k)/r + 60-a.action)^2/2))| ≤ 2e-94 := by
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
    have v : |a.mass * exp (-(((p:ℝ)/r + 60 - a.action)^2/2) +
            k * -((120-a.action)/r))| ≤ 1 := by
        rw [abs_mul, abs_of_nonneg u.1, Real.abs_exp]
        refine (mul_le_of_le_one_left (exp_pos _).le u.2.1).trans ?_
        rw [exp_le_one_iff]
        exact add_nonpos (neg_nonpos.mpr (by positivity))
            (mul_nonpos_of_nonneg_of_nonpos (by positivity)
                (neg_nonpos.mpr (div_nonneg (sub_nonneg.mpr u.2.2.2) (by positivity))))
    have a1 := mul_error (val_le hd) v ed q
    rw [mul_comm (value (adjust r p k)), mul_left_comm (exp _), ← exp_add] at a1
    let t := -((((p:ℝ)+k)/r + 60-a.action)^2/2)
    have e : -(84 + ((p:ℝ)/r-60)*(k/(r:ℝ)) + (k/(r:ℝ))^2/2) +
            (-(((p:ℝ)/r + 60 - a.action)^2/2) + k * -((120-a.action)/r)) = t + -84 := by
        unfold t
        ring
    rw [e, exp_add, ← mul_assoc] at a1
    have a2 : |exp (-84) - value shift| ≤ 1e-134 := by
        rw [abs_sub_comm]
        simpa only [shift, Nat.cast_ofNat, Nat.cast_one, div_one] using
            (decay_spec 84 (by decide : 0 < 1)).2
    have v2 : |a.mass * exp t| ≤ 1 := by
        rw [abs_mul, abs_of_nonneg u.1, Real.abs_exp]
        exact (mul_le_of_le_one_left (exp_pos _).le u.2.1).trans
            (exp_le_one_iff.mpr (neg_nonpos.mpr (by positivity)))
    have s : 0 < value shift := lt_of_lt_of_le (by norm_num) shift_floor
    rw [div_sub' s.ne', abs_div, abs_of_pos s, div_le_iff₀ s, mul_comm (value shift)]
    have a3 : |a.mass * exp t * exp (-84) - a.mass * exp t * value shift| ≤ 1e-134 := by
        rw [← mul_sub, abs_mul]
        exact (mul_le_of_le_one_left (abs_nonneg _) v2).trans a2
    refine (chain a1 a3).trans ?_
    linarith only [shift_floor]

private theorem atom_error (hr : 384 ≤ r) (p : ℕ) (hk : k < 512) (h : a.ok)
        {l : ℕ} (hl : l ≤ 2) :
        |(↑(entry r p a k * a.u^l : ℕ) : ℝ) * adjust r p k /
            ((scale:ℝ) * shift * U^l) - atomPrice a ((p+k:ℝ)/r) l| ≤ 3e-90 := by
    have j := atom_bounds h
    have s : (0:ℝ) < shift := Nat.cast_pos.mpr shift_pos
    have v : |a.action^l| ≤ 120^2 := by
        rw [abs_pow, abs_of_nonneg j.2.2.1]
        exact (pow_le_pow_left₀ j.2.2.1 j.2.2.2 _).trans (pow_le_pow_right₀ (by norm_num) hl)
    have q := mul_le_mul (entry_error hr p hk h) v (abs_nonneg _) (by norm_num)
    rw [← abs_mul, sub_mul] at q
    unfold atomPrice
    apply le_trans _ (show (2e-94:ℝ)*120^2 ≤ 3e-90 by norm_num)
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
            (as.map fun a => atomPrice a ((p+k:ℝ)/r) l).sum| ≤ 2e-80 := by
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
    let y := ((p+k:ℝ)/r)
    have v (xs : List Atom) (hx : ∀ a ∈ xs, a.ok) :
            |((xs.map (f k)).sum : ℝ) * adjust r p k / d -
                (xs.map fun a => atomPrice a y l).sum| ≤ xs.length * 3e-90 := by
        induction xs with
        | nil => simp
        | cons a xs ih =>
            simp only [List.map_cons, List.sum_cons, Nat.cast_add, List.length_cons, Nat.cast_one]
            rw [add_mul, add_div, add_sub_add_comm, add_mul, one_mul, add_comm _ (3e-90:ℝ)]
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
the coefficients use units of 10⁻²⁸. The original interval has left endpoint
A and right endpoint B, while l and r delimit the actual integral. -/

def D : ℤ := 10^28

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
def Node.fee (z : Node) := z.q * diff z.u (60*U+z.x)^2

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

private theorem fee_error (h : Represents b P i) (g : good b j) :
        |((node b j).fee:ℝ) / (25*(U:ℝ)^3) - densityAt P i j *
            move (sampleX P i (abscissa j)) (P.curve i (sampleX P i (abscissa j)))| ≤
            1e-84 := by
    let z := node b j
    let x := sampleX P i (abscissa j)
    let t := P.curve i x
    have a : |(z.x:ℝ)/U-x| ≤ 1e-90 := by
        have d := ratio g.1 zd
        rw [x_eq h j] at d
        exact d
    let v := z.pos.action - (60 + (z.x:ℝ)/U)
    have d : |v - (t-x)| ≤ 2e-90 := by
        rw [show v - (t-x) = z.pos.action-(60+t) - (z.x/(U:ℝ)-x) by unfold v; ring1]
        exact (abs_sub _ _).trans ((add_le_add (action_error h g) a).trans (by norm_num))
    have c : |v| ≤ 120 := by
        have j := atom_bounds g.2.2.2.2.2.2
        have u : (z.x:ℝ)/U ≤ 60 := (div_le_iff₀ ur).mpr (by exact_mod_cast g.2.2.2.2.1)
        have l : 0 ≤ (z.x:ℝ)/U := by positivity
        unfold v
        unfold z at u l ⊢
        rw [abs_le]
        constructor <;> linarith only [u,l,j.2.2]
    have e : |t-x| ≤ 121 := by
        have r := abs_sub_abs_le_abs_sub (t-x) v
        rw [abs_sub_comm (t-x)] at r
        linarith only [r,c,d]
    have p := mul_error c e d d
    have s : |(t-x)*(t-x)| ≤ 121*121 := by
        rw [abs_mul]
        exact mul_self_le_mul_self (abs_nonneg _) e
    have k := mul_error (q_cap g) s (q_error h g) p
    have r : (z.fee:ℝ)/(25*(U:ℝ)^3) = z.q/(U:ℝ)*(v*v)/25 := by
        unfold Node.fee v Atom.action Node.pos
        dsimp only
        rw [Nat.cast_mul, Nat.cast_pow, diff_real, sq_abs, Nat.cast_add, Nat.cast_mul,
            Nat.cast_ofNat]
        have := ur
        field_simp
    change |(z.fee:ℝ)/(25*(U:ℝ)^3) - densityAt P i j * move x t| ≤ _
    rw [r, move, pow_two, ← mul_div_assoc, ← sub_div, abs_div, abs_of_pos (by norm_num : (0:ℝ)<25)]
    exact (div_le_div_of_nonneg_right k (by norm_num)).trans (by norm_num)

def bands15 (i : Slot 7) : Band :=
    let e := 5755 * (10:ℤ)^26
    ⟨Fin.cons (α := fun _ => ℤ) (-(knots 0)) knots i,
        Fin.snoc (α := fun _ => ℤ) knots e i,
        Fin.cons (α := fun _ => ℤ) 0 knots i,
        Fin.snoc (α := fun _ => ℤ) knots e i,
        List.ofFn (coefficients i)⟩

def bands13 (e : ℤ) (i : Slot 6) : Band :=
    let knots (j : Fin 6) := Trial.edges ⟨7+j.val, by omega⟩ * 10^13
    ⟨Trial.edges ⟨6+i.val, by omega⟩ * 10^13,
        Trial.edges ⟨7+i.val, by omega⟩ * 10^13,
        Fin.cons (α := fun _ => ℤ) 0 knots i,
        Fin.snoc (α := fun _ => ℤ) knots e i,
        List.ofFn fun j : Fin 16 => Trial.curves ⟨6+i.val, by omega⟩ j * 10^13⟩

def nodesOf (bs : Slot n → Band) :=
    (List.ofFn fun i => List.ofFn (node (bs i))).flatten

def atomsOf (zs : List Node) :=
    zs.flatMap (fun z => [z.pos,z.neg])

def feeOf (zs : List Node) := (zs.map Node.fee).sum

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

private theorem table_fee (h : Valid bs P) :
        |(feeOf (nodesOf bs):ℝ)/(25*(U:ℝ)^3) - ∑ i, approx P i move| ≤ 2e-81 := by
    have a : ∀ zs : List Node, (feeOf zs:ℝ)/(25*(U:ℝ)^3) =
            (zs.map fun z => (z.fee:ℝ)/(25*(U:ℝ)^3)).sum := by
        intro zs
        induction zs with
        | nil => simp [feeOf]
        | cons z zs ih => simp only [feeOf, List.map_cons, List.sum_cons, Nat.cast_add,
              add_div] at ih ⊢; rw [ih]
    rw [a]
    exact quad_error h move _ fun i j => (fee_error (h.bands i) (h.check i j)).trans
        (by norm_num)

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

def cut13 := bands13 (4755 * 10^26)
def full13 := bands13 (49 * 10^28)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 4000000 in
private theorem matches15 (i : Slot 7) : Represents (bands15 i) large i := by
    refine ⟨?_,?_,?_,?_,⟨coefficients i,rfl,?_⟩,?_⟩
    · cases i using Fin.cases <;> norm_num [bands15, large, D]
    · cases i using Fin.lastCases <;> norm_num [bands15, large, stop, D]
    · cases i using Fin.cases <;> norm_num [bands15, large, D, left, Frozen.start]
    · cases i using Fin.lastCases <;> norm_num [bands15, large, right, stop, D]
    · intro k
      rw [D,Int.cast_pow,Int.cast_ofNat]
      rfl
    · revert i
      decide +kernel

set_option maxRecDepth 4096 in
set_option maxHeartbeats 4000000 in
private theorem matches13 (i : Slot 6) : Represents (cut13 i) small i := by
    refine ⟨?_,?_,?_,?_,⟨fun j => smallData i j * 10^13,rfl,?_⟩,?_⟩
    · cases i using Fin.cases with
      | zero =>
          change (((Trial.edges 6 * 10^13:ℤ):ℝ) / ↑D) = (Trial.edges 6:ℝ)/10^15
          unfold D
          push_cast
          ring1
      | succ i =>
          have a : (⟨6+i.succ.val, by omega⟩ : Fin 14) = ⟨7+i.val, by omega⟩ :=
              Fin.ext (by simp; omega)
          rw [Fin.cons_succ]
          change (((Trial.edges ⟨6+i.succ.val, by omega⟩ * 10^13:ℤ):ℝ) / ↑D) =
              (Trial.edges ⟨7+i.val, by omega⟩:ℝ)/10^15
          rw [a]
          unfold D
          push_cast
          ring1
    · cases i using Fin.lastCases with
      | last =>
          rw [stop, Fin.snoc_last]
          change (((Trial.edges 13 * 10^13:ℤ):ℝ) / ↑D) = (Trial.edges 13:ℝ)/10^15
          unfold D
          push_cast
          ring1
      | cast i =>
          rw [stop, Fin.snoc_castSucc]
          change (((Trial.edges ⟨7+i.val,by omega⟩ * 10^13:ℤ):ℝ) / ↑D) =
              (Trial.edges ⟨7+i.val,by omega⟩:ℝ)/10^15
          unfold D
          push_cast
          ring1
    · cases i using Fin.cases <;>
          norm_num [cut13, bands13, small, Trial.edge, D, left, Frozen.start]
      ring1
    · cases i using Fin.lastCases <;> norm_num [cut13, bands13, small, Trial.edge, D, right, stop]
      ring1
    · intro k
      change (((smallData i k * 10^13:ℤ):ℝ) / ↑D) = (smallData i k:ℝ)/10^15
      unfold D
      push_cast
      ring1
    · revert i
      decide +kernel

private theorem matchesFull (i : Slot 6) : Represents (full13 i) uncut i := by
    have e := matches13 i
    refine ⟨e.origL,e.origR,e.lower,?_,e.coeff,e.ordered⟩
    cases i using Fin.lastCases with
    | last => norm_num [full13, bands13, uncut, D, right, stop]
    | cast i =>
        have u := (matches13 i.castSucc).upper
        simpa only [full13, cut13, bands13, right, uncut, stop, Fin.snoc_castSucc] using u

/- Each block gives three natural-number sums. Keep the positive and
negative parts of the quadratic minimum separate until the final subtraction. -/

structure Score where
    second : ℕ
    refund : ℕ
    risk : ℕ
    deriving DecidableEq

def Score.plus (x y : Score) : Score :=
    ⟨x.second+y.second,x.refund+y.refund,x.risk+y.risk⟩

def Score.zero : Score := ⟨0,0,0⟩

def gap (r i v : ℕ) := diff ((i+60*r)*T) (r*v)

def charge (r i v d b : ℕ) :=
    let e := decay (gap r i v ^ 2) (2*(r*T)^2)
    let w := diff (b*T) (v*d) + (13*10^17)*T
    (Pi.constant+1) * (e+10^22) * w^2 / (U*scale*T*d^2) + 1

def one (r i v a b c : ℕ) : Score :=
    let d := a+10^16
    let s := b*b/d
    if i = 0 then ⟨c,s,0⟩ else ⟨2*c,2*s,charge r i v d b⟩

def foldRows (r p v u w z : ℕ) : ℕ → Score
    | 0 => .zero
    | k+1 => (foldRows r p v u w z k).plus (one r (p+k) v
        (read r p k 0 u) (read r p k 1 w) (read r p k 2 z))

def block (r p v : ℕ) (as : List Atom) :=
    foldRows r p v (total r p 0 as) (total r p 1 as) (total r p 2 as)

noncomputable def Score.loss (z : Score) := ((z.second:ℝ)-z.refund)/T
noncomputable def Score.cost (z : Score) := (z.risk:ℝ)/T

private theorem credit_error (a b c : ℕ) :
        |((c:ℝ) - (↑(b*b/(a+10^16):ℕ):ℝ))/T -
            (c/(T:ℝ) - (b/(T:ℝ))^2 / (a/(T:ℝ) + 1e-64))| ≤ 1e-80 := by
    have u : (0:ℝ) < (a:ℝ)+10^16 := by positivity
    have t := tr
    have d : a/(T:ℝ) + 1e-64 = ((a:ℝ)+10^16)/T := by
        rw [add_div]
        norm_num [T]
    rw [d, sub_div, sub_sub_sub_cancel_left, abs_sub_comm,
        show (b/(T:ℝ))^2 / (((a:ℝ)+10^16)/T) =
            ((↑(b*b:ℕ):ℝ)/↑(a+10^16:ℕ))/T by push_cast; field_simp; norm_num]
    rw [← sub_div, abs_div, abs_of_pos t]
    exact (div_le_div_of_nonneg_right (rounded _ (by positivity)) t.le).trans
        (by norm_num [T])

private theorem phi_ceiling (r i v : ℕ) (hr : 0 < r) :
        phi (i/(r:ℝ) - (v/(T:ℝ)-60)) ≤
            ((Pi.constant+1 : ℕ):ℝ)/U *
                ((decay (gap r i v ^ 2) (2*(r*T)^2)+10^22:ℕ):ℝ)/scale := by
    have pr : (0:ℝ) < r := Nat.cast_pos.mpr hr
    have t := tr
    have tn : 0 < T := Nat.cast_pos.mp tr
    have s := (decay_spec (gap r i v ^ 2) (show 0 < 2*(r*T)^2 by positivity)).2
    have e : ((↑(gap r i v ^ 2:ℕ):ℝ)/↑(2*(r*T)^2:ℕ)) =
            (i/(r:ℝ)-(v/(T:ℝ)-60))^2/2 := by
        rw [Nat.cast_pow, gap, diff_real, sq_abs]
        push_cast
        field_simp
        ring
    rw [e] at s
    have h : phi 0 ≤ ((Pi.constant+1:ℕ):ℝ)/U := by
        have h := abs_le.mp Pi.density
        norm_num [U] at h ⊢
        linarith only [h]
    rw [phi_exp, mul_div_assoc]
    refine mul_le_mul h ?_ (Real.exp_pos _).le ((phi_pos 0).le.trans h)
    rw [Nat.cast_add, add_div]
    have c : (1e-134:ℝ) ≤ ((10^22:ℕ):ℝ)/scale := by norm_num [scale]
    unfold value at s
    linarith only [abs_le.mp s,c]

private theorem charge_bound (r i v b d : ℕ) (hr : 0 < r) (hd : 0 < d) (x : ℝ)
        (hx : |(b:ℝ)/d - (60+x)| ≤ 1.3e-62/(d/(T:ℝ))) :
        square (i/(r:ℝ)) x (v/(T:ℝ)-60) ≤ (charge r i v d b:ℝ)/T := by
    let e := decay (gap r i v ^ 2) (2*(r*T)^2)
    let w := diff (b*T) (v*d) + (13*10^17)*T
    let N := (Pi.constant+1)*(e+10^22)*w^2
    let M := U*scale*T*d^2
    have t := tr
    have u := ur
    have z := sreal
    have f : (0:ℝ) < d := Nat.cast_pos.mpr hd
    have a : |x - (v/(T:ℝ)-60)| ≤ (w:ℝ)/(T*d:ℝ) := by
        have k := abs_sub_le (60+x) ((b:ℝ)/d) (v/(T:ℝ))
        rw [abs_sub_comm (60+x) ((b:ℝ)/d)] at k
        rw [show x - ((v:ℝ)/T-60) = (60+x) - v/(T:ℝ) by ring]
        refine k.trans ((add_le_add hx le_rfl).trans_eq ?_)
        unfold w
        rw [Nat.cast_add, diff_real, Nat.cast_mul, Nat.cast_mul, Nat.cast_mul,
            add_div, add_comm, div_sub_div _ _ f.ne' t.ne', abs_div, abs_of_pos (mul_pos f t),
            mul_comm (d:ℝ) (T:ℝ)]
        congr 1 <;> norm_num [T] <;> field_simp
        ring
    have m : 0 < M := Nat.mul_pos (Nat.mul_pos (Nat.mul_pos un spos) (Nat.cast_pos.mp t))
        (pow_pos hd _)
    have q : (N:ℝ)/M ≤ (↑(N/M:ℕ):ℝ)+1 := by linarith only [abs_le.mp (rounded N m)]
    have p := phi_ceiling r i v hr
    unfold square
    refine (mul_le_mul p (sq_le_sq.mpr (a.trans (le_abs_self _))) (sq_nonneg _)
        ((phi_pos _).le.trans p)).trans ?_
    change _ ≤ (↑(N/M+1:ℕ):ℝ)/T
    rw [Nat.cast_add (N/M),Nat.cast_one]
    refine le_trans ?_ (div_le_div_of_nonneg_right q t.le)
    unfold M N e
    push_cast
    exact le_of_eq (by field_simp)

noncomputable def target (v : ℕ) := (v:ℝ)/T - 60

noncomputable def bill (P : Model n m) (r i : ℕ) :=
    if i = 0 then exactRow P 0 else 2 * exactRow P (i/(r:ℝ))

noncomputable def ask (P : Model n m) (r v i : ℕ) :=
    let y := i/(r:ℝ)
    let x := forecast P y
    let a := target v
    if i = 0 then square 0 0 a else square y x a + square y x (-a)

private theorem far_square {x y a : ℝ} (h : 44 ≤ |y-a|) (u : |x-a| ≤ 120) :
        square y x a ≤ 1e-100 := by
    have v : exp (-((y-a)^2/2)) ≤ 1e-130 :=
        (decays 312 (by nlinarith [sq_abs (y-a)])).trans (by norm_num)
    have f : phi (y-a) ≤ 1e-130 := by
        rw [phi_exp]
        exact (mul_le_mul phi_zero_lt16.le v (exp_pos _).le (by norm_num)).trans (by norm_num)
    exact (mul_le_mul f (sq_le_sq.mpr (u.trans (le_abs_self _))) (sq_nonneg _)
        (by norm_num)).trans (by norm_num)

variable {v : ℕ} {as : List Atom}

structure Grid (P : Model n m) (r v : ℕ) (as : List Atom) : Prop where
    disc : Disc P
    data : ∃ bs, Valid bs P ∧ as = atomsOf (nodesOf bs)
    rate : 384 ≤ r
    step : P.h = 1 / (r:ℝ)
    height : 44 ≤ target v ∧ target v ≤ 60

private theorem one_error (d : Disc P) (hr : 0 < r) (hv : 44 ≤ target v ∧ target v ≤ 60)
        (i a b c : ℕ) (u : |(a:ℝ)/T - moment P (i/(r:ℝ)) 0| ≤ 5e-67)
        (w : |(b:ℝ)/T - moment P (i/(r:ℝ)) 1| ≤ 5e-67)
        (z : |(c:ℝ)/T - moment P (i/(r:ℝ)) 2| ≤ 5e-67) :
        |(one r i v a b c).loss - bill P r i| ≤ 5e-60 ∧
        ask P r v i ≤ (one r i v a b c).cost + 1e-100 := by
    let y := i/(r:ℝ)
    have f := forecast_cap d y
    have s : |60 + forecast P y| ≤ 120 := (abs_add_le _ _).trans
        ((add_le_add le_rfl f).trans (by norm_num))
    have p : 0 < moment P y 0 := by rw [mass_eq]; exact Model.den_pos d.order y
    obtain ⟨_,b1,b2⟩ := stable p s (balanced d y) u w z
    have e : |((c:ℝ) - (↑(b*b/(a+10^16):ℕ):ℝ))/T - exactRow P y| ≤ 2.1e-60 :=
        (chain (credit_error a b c) b2).trans (by norm_num)
    by_cases h : i = 0
    · subst i
      simp only [one, if_true, bill, ask, Score.loss, Score.cost, Nat.cast_zero, zero_div,
          zero_add, y] at e ⊢
      refine ⟨e.trans (by norm_num), far_square ?_ ?_⟩ <;>
          rw [zero_sub, abs_neg, abs_of_nonneg (by linarith only [hv] : 0 ≤ target v)] <;>
          linarith only [hv]
    simp only [one, if_neg h, bill, ask, Score.loss, Score.cost, Nat.cast_mul, Nat.cast_ofNat]
    constructor
    · rw [← mul_sub, mul_div_assoc, ← mul_sub, abs_mul, abs_of_pos (by norm_num : (0:ℝ)<2)]
      exact (mul_le_mul_of_nonneg_left e (by norm_num)).trans (by norm_num)
    have j : 0 < a + 10^16 := by positivity
    have t := tr
    have g : a/(T:ℝ)+1e-64 = (↑(a+10^16:ℕ):ℝ)/T := by
        rw [Nat.cast_add, add_div]
        norm_num [T]
    rw [g, div_div_div_cancel_right₀ t.ne'] at b1
    refine add_le_add (charge_bound r i v b _ hr j _ b1) (far_square ?_ ?_)
    · have k : 0 ≤ (i:ℝ)/r := by positivity
      rw [sub_neg_eq_add]
      exact le_trans (by linarith only [k,hv]) (le_abs_self _)
    rw [sub_neg_eq_add]
    exact (abs_add_le _ _).trans ((add_le_add f (show |target v| ≤ 60 from
        abs_le.mpr ⟨by linarith only [hv],hv.2⟩)).trans (by norm_num))


def row (r p k v : ℕ) (as : List Atom) :=
    one r (p+k) v (read r p k 0 (total r p 0 as))
        (read r p k 1 (total r p 1 as)) (read r p k 2 (total r p 2 as))

private theorem row_error (g : Grid P r v as) (p k : ℕ) (hk : k < 512) :
        |(row r p k v as).loss - bill P r (p+k)| ≤ 5e-60 ∧
        ask P r v (p+k) ≤ (row r p k v as).cost + 1e-100 := by
    obtain ⟨bs,h,rfl⟩ := g.data
    have q (l : ℕ) (hl : l ≤ 2) :
            |(read r p k l (total r p l (atomsOf (nodesOf bs))):ℝ)/T -
                moment P (↑(p+k:ℕ)/(r:ℝ)) l| ≤ 5e-67 := by
        rw [Nat.cast_add]
        have a := read_error g.rate p hk _ (table_ok h) (table_size h) hl
        exact (chain (chain a (table_error h _ hl)) (moment_error g.disc h.size _ hl)).trans
            (by norm_num)
    exact one_error g.disc (lt_of_lt_of_le (by decide) g.rate) g.height (p+k) _ _ _
        (q 0 (by decide)) (q 1 (by decide)) (q 2 le_rfl)

inductive Sheet (r v : ℕ) (as : List Atom) : ℕ → Score → Prop where
    | start : Sheet r v as 0 .zero
    | step {p k a c} (b : Score) : Sheet r v as p a → k ≤ 512 →
        block r p v as k = b → a.plus b = c → Sheet r v as (p+k) c

private theorem plus_loss (a b : Score) : (a.plus b).loss = a.loss + b.loss := by
    simp only [Score.plus, Score.loss, Nat.cast_add]
    ring

private theorem plus_cost (a b : Score) : (a.plus b).cost = a.cost + b.cost := by
    simp only [Score.plus, Score.cost, Nat.cast_add, add_div]

open Finset in
private theorem block_error (g : Grid P r v as) (p k : ℕ) (hk : k ≤ 512) :
        |(block r p v as k).loss - ∑ j ∈ range k, bill P r (p+j)| ≤ k*5e-60 ∧
        ∑ j ∈ range k, ask P r v (p+j) ≤ (block r p v as k).cost + k*1e-100 := by
    induction k with
    | zero => simp [block, foldRows, Score.zero, Score.loss, Score.cost]
    | succ k ih =>
        have a := ih (by omega)
        have b := row_error g p k hk
        rw [show block r p v as (k+1) = (block r p v as k).plus (row r p k v as) from rfl,
            plus_loss, plus_cost, sum_range_succ, sum_range_succ, add_sub_add_comm, Nat.cast_succ]
        constructor
        · exact (abs_add_le _ _).trans ((add_le_add a.1 b.1).trans_eq (by ring))
        linarith only [a.2,b.2]

open Finset in
private theorem sheet_error (g : Grid P r v as) {q : ℕ} {s : Score} (h : Sheet r v as q s) :
        |s.loss - ∑ j ∈ range q, bill P r j| ≤ q*5e-60 ∧
        ∑ j ∈ range q, ask P r v j ≤ s.cost + q*1e-100 := by
    induction h with
    | start => simp [Score.zero, Score.loss, Score.cost]
    | @step p k a c b _ hk e d ih =>
        have t := block_error g p k hk
        rw [e] at t
        rw [← d, plus_loss, plus_cost, sum_range_add, sum_range_add,
            add_sub_add_comm, Nat.cast_add, add_mul, add_mul]
        exact ⟨(abs_add_le _ _).trans (add_le_add ih.1 t.1), by linarith only [ih.2,t.2]⟩

private theorem site_eq (g : Grid P r v as) (j : Fin m) :
        ((j.val:ℝ)+1)/r = P.siteAt j := by
    rw [Model.siteAt, site, g.step]
    ring

variable {s : Score}

private theorem grid_loss (g : Grid P r v as) (h : Sheet r v as (m+1) s)
        (w : P.h * (m+1) ≤ 80) :
        |P.h * s.loss - P.h * (exactRow P 0 + 2 * ∑ j, exactRow P (P.siteAt j))| ≤ 4e-58 := by
    have a := (sheet_error g h).1
    rw [Finset.sum_range_succ', ← Fin.sum_univ_eq_sum_range] at a
    simp only [bill, Nat.succ_ne_zero, if_false, if_true, site_eq g, ← Finset.mul_sum,
        Nat.cast_succ] at a
    rw [add_comm _ (exactRow P 0)] at a
    have t : 0 ≤ P.h := by rw [g.step]; positivity
    rw [← mul_sub, abs_mul, abs_of_nonneg t]
    exact (mul_le_mul_of_nonneg_left a t).trans (by linarith only [w])

private theorem grid_risk (g : Grid P r v as) (h : Sheet r v as (m+1) s)
        (w : P.h * (m+1) ≤ 80) (e : target v = P.finalPoint) :
        P.lastRisk ≤ P.h * s.cost + 1e-97 := by
    have a := (sheet_error g h).2
    rw [Finset.sum_range_succ', ← Fin.sum_univ_eq_sum_range] at a
    simp only [ask, Nat.succ_ne_zero, if_false, if_true, site_eq g, Nat.cast_succ, e] at a
    have t : 0 ≤ P.h := by rw [g.step]; positivity
    have eq (x v a : ℝ) : square (-x) (-v) a = square x v (-a) := by
        rw [square, square, show -x-a = -(x - -a) by ring, phi_even,
            show -v-a = -(v - -a) by ring, neg_sq]
    unfold Model.lastRisk price
    simp only [move, sub_self, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow,
        zero_div, zero_add, eq, Model.g]
    simp only [forecast, Model.siteAt] at a
    simp only [Model.siteAt]
    linarith only [mul_le_mul_of_nonneg_left a t, w]

noncomputable def estimate (r fee : ℕ) (s : Score) :=
    2 * ((fee:ℝ)/(25*(U:ℝ)^3)) + 1/(r:ℝ) * s.loss

private theorem grid_base (g : Grid P r v as) (h : Sheet r v as (m+1) s)
        (w : P.h * (m+1) ≤ 80) (z : Valid bs P) :
        |estimate r (feeOf (nodesOf bs)) s - P.base| ≤ 5e-58 := by
    have k : |(∑ i, approx P i move) - P.referenceSum
            (fun i x => move x (P.curve i x))| ≤ 4e-67 := by
        have u : (n:ℝ)+1 ≤ 8 := by exact_mod_cast Nat.succ_le_succ z.size
        exact (sum_error fun i => move_rule i g.disc).trans (by push_cast; linarith)
    have d := chain (table_fee z) k
    rw [estimate, ← g.step, bill_eq g.disc, assemble, add_sub_add_comm, ← mul_sub]
    refine (abs_add_le _ _).trans ?_
    rw [abs_mul, abs_of_pos (by norm_num : (0:ℝ)<2)]
    exact (add_le_add (mul_le_mul_of_nonneg_left d (by norm_num))
        (grid_loss g h w)).trans (by norm_num)

def v15 := 1142412407854721904982159699601 * 10^52
def v13 := 104850513204929239 * 10^65

private theorem uncut_end : target v13 = uncut.finalPoint := by
    have arg : uncut.arg (Fin.last 6) uncut.R = 1 := by
        have h := uncut_order (Fin.last 6)
        simp only [Frozen.start, stop, Fin.snoc_last] at h
        have t : uncut.last = uncut.R := by
            change (49000000000000000:ℤ)/(10:ℝ)^15 = 49
            norm_num
        rw [Model.arg, t]
        simp only [stop, Fin.snoc_last]
        change 2 * (uncut.R - uncut.cuts 5) / (uncut.R - uncut.cuts 5) - 1 = 1
        have d : uncut.cuts 5 < uncut.R := h
        rw [mul_div_cancel_right₀ _ (sub_ne_zero.mpr d.ne')]
        norm_num
    have act (j : ℕ) : Reference.mode 1 j = 1 := by
        induction j using Nat.twoStepInduction with
        | zero => rfl
        | one => rfl
        | more i a b => rw [Reference.mode, a, b]; norm_num
    have tot : ∑ j, Trial.curves 12 j = 44850513204929239 := by
        simp only [Fin.sum_univ_succ, Finset.univ_eq_empty, Finset.sum_empty]
        decide +kernel
    unfold Model.finalPoint Model.curve
    simp only [arg, act, mul_one]
    change _ = ∑ j : Fin 16, (Trial.curves 12 j : ℝ) / 10^15
    rw [← Finset.sum_div, ← Int.cast_sum, tot]
    norm_num [target, v13, T]

set_option maxHeartbeats 1800000 in
private theorem survival_upper : survival 49 ≤ 5.629283e-23 := by
    obtain ⟨d,n⟩ := cf_aux
        (N := [46080,0,187425,0,114765,0,23814,0,2070,0,77,0,1])
        (D := [0,135135,0,270270,0,135135,0,25740,0,2145,0,78,0,1])
        (R := [0,89055,0,82845,0,20370,0,1926,0,75,0,1])
        (show (0:ℝ) < 9.8 by norm_num) (by norm_num) (by norm_num) (by norm_num)
        (by norm_num [pe]) (by intro x; simp only [pe]; ring)
    have b := Q_le_ratio (c := 6227020800) (by norm_num) d n
        (by intro x; simp only [pd, padd, pe]; ring) (by norm_num)
    have u : exp (-((9.8:ℝ)^2/2)) ≤ 1.396944e-21 := by
        have t := abs_le.mp (decay_spec 2401 (by decide : 0 < 50)).2
        have e : value (decay 2401 50) ≤ 1.39694399e-21 := by
            rw [value, div_le_iff₀ sreal]
            have z : (10:ℝ)^30 * decay 2401 50 ≤ 1396943990 * (scale:ℝ) := by
                exact_mod_cast (by decide +kernel :
                    10^30 * decay 2401 50 ≤ 1396943990 * scale)
            linarith only [z]
        norm_num at t ⊢
        linarith only [t,e]
    have f : phi 9.8 ≤ 0.398942280401433 * 1.396944e-21 := by
        rw [phi_exp]
        exact mul_le_mul (phi_zero_lt16.le.trans (by norm_num)) u (exp_pos _).le (by norm_num)
    rw [survival_eq, show (49:ℝ)/5 = 9.8 by norm_num]
    norm_num [pe] at b
    linarith only [b,f]

private theorem bounds15 {fee : ℕ}
        (sp : (∀ i j, good (bands15 i) j) ∧ as = atomsOf (nodesOf bands15) ∧
            fee = feeOf (nodesOf bands15))
        (h : Sheet 608 v15 as (72*608+1) s)
        (p : |estimate 608 fee s - reference15| ≤ 1.99e-52)
        (q : 1/608 * s.cost + 1e-97 ≤ 0.1052973531399404) :
        (large.base ≤ reference15 + 2e-52 ∧ reference15 - 2e-52 ≤ large.base) ∧
        large.lastRisk ≤ 0.1052973531399404 := by
    have a : Valid bands15 large := ⟨matches15,sp.1,le_rfl⟩
    have g : Grid large 608 v15 as := ⟨large_disc,⟨_,a,sp.2.1⟩,by decide,by
        change (1:ℝ)/608 = 1/↑(608:ℕ)
        norm_num, by norm_num [target,v15,T]⟩
    have w : large.h * (↑(72*608:ℕ)+1) ≤ 80 := by
        change (1:ℝ)/608 * (↑(72*608:ℕ)+1) ≤ 80
        norm_num
    rw [sp.2.2] at p
    have c := grid_base g h w a
    have u : target v15 = large.finalPoint := by rw [endpoint]; norm_num [target,v15,T]
    exact ⟨by constructor <;> linarith only [abs_le.mp c,abs_le.mp p],
        (grid_risk g h w u).trans q⟩

private theorem bound13 {fee : ℕ}
        (sp : (∀ i j, good (cut13 i) j) ∧ as = atomsOf (nodesOf cut13) ∧
            fee = feeOf (nodesOf cut13))
        (h : Sheet 384 (105*T) as (60*384+1) s)
        (p : reference13 + 5e-58 ≤ estimate 384 fee s) : reference13 ≤ small.base := by
    have a : Valid cut13 small := ⟨matches13,sp.1,by decide⟩
    have g : Grid small 384 (105*T) as := ⟨small_disc,⟨_,a,sp.2.1⟩,le_rfl,by
        change (1:ℝ)/384 = 1/↑(384:ℕ)
        norm_num, by norm_num [target,T]⟩
    have w : small.h * (↑(60*384:ℕ)+1) ≤ 80 := by
        change (1:ℝ)/384 * (↑(60*384:ℕ)+1) ≤ 80
        norm_num
    rw [sp.2.2] at p
    linarith only [abs_le.mp (grid_base g h w a), p]

private theorem boundTrial {fee : ℕ}
        (sp : (∀ i j, good (full13 i) j) ∧ as = atomsOf (nodesOf full13) ∧
            fee = feeOf (nodesOf full13))
        (h : Sheet 512 v13 as (60*512+1) s)
        (p : 1/512 * s.loss + 4e-58 + 2 * (1/512 * s.cost + 1e-97) * 5.629283e-23 +
            1e-35 ≤ 0.032086899745765511986717410) :
        (∫⁻ y, ENNReal.ofReal (Trial.moment 2 y - Trial.moment 1 y ^ 2 / Trial.moment 0 y)) ≤
            ENNReal.ofReal 0.032086899745765511986717410 := by
    have a : Valid full13 uncut := ⟨matchesFull,sp.1,by decide⟩
    have g : Grid uncut 512 v13 as := ⟨uncut_disc,⟨_,a,sp.2.1⟩,by decide,by
        change (1:ℝ)/512 = 1/↑(512:ℕ)
        norm_num, by norm_num [target,v13,T]⟩
    have w : uncut.h * (↑(60*512:ℕ)+1) ≤ 80 := by
        change (1:ℝ)/512 * (↑(60*512:ℕ)+1) ≤ 80
        norm_num
    have b : Bounded (full uncut.meas) 46 :=
        retained uncut.meas all_live (by norm_num) (.of_forall trial_cap)
    simp_rw [trial_value]
    rw [← ofReal_integral_eq_lintegral_ofReal b.value_int (.of_forall (nonneg _))]
    apply ENNReal.ofReal_le_ofReal
    have L := abs_le.mp (grid_loss g h w)
    have R := grid_risk g h w uncut_end
    have J := trial_charge
    have B : 0 ≤ uncut.h * s.cost + 1e-97 := by
        have t := trial_grid.pitch
        unfold Score.cost
        positivity
    have E := mul_le_mul R survival_upper (Witsenhausen.Anchor.source_Ioi 49).le B
    unfold assemble at J
    change uncut.h * s.loss + 4e-58 + 2 * (uncut.h * s.cost + 1e-97) * 5.629283e-23 +
        1e-35 ≤ _ at p
    linarith only [J,L,E,p]

/- The elaborator proposes the integer table and the sums for each block.
Every table entry and every block is checked by reduction in the kernel.
The generated proofs only use Sheet.start, Sheet.step and decidable equality. -/

open Lean Elab Command in
private def emitGrid (label repr : Name) (zs : List Node)
        (r v count : ℕ) : CommandElabM Unit := do
    let as := atomsOf zs
    let table := label ++ `atoms
    let ty := mkApp (mkConst ``List [.zero]) (mkConst ``Atom)
    let entries := as.map fun a => mkApp2 (mkConst ``Atom.mk) (mkNatLit a.u) (mkNatLit a.w)
    let terms ← liftTermElabM <| Meta.mkListLit (mkConst ``Atom) entries
    liftCoreM <| addDecl (.defnDecl {
        name := (← getCurrNamespace) ++ table
        levelParams := []
        type := ty
        value := terms
        hints := .regular 1
        safety := .safe })
    let tab := mkIdent table
    let bs := mkIdent repr
    let fee := mkIdent (label ++ `fee)
    let spec := mkIdent (label ++ `spec)
    elabCommand (← `(def $fee : ℕ := $(quote (feeOf zs))))
    elabCommand (← `(theorem $spec :
        (∀ i j, good ($bs i) j) ∧ $tab = atomsOf (nodesOf $bs) ∧ $fee = feeOf (nodesOf $bs) := by
            decide +kernel))
    let rate := quote r
    let endpoint := quote v
    let mut prev := mkIdent (label ++ `initial)
    elabCommand (← `(theorem $prev : Sheet $rate $endpoint $tab 0 .zero := .start))
    let mut s := Score.zero
    let mut p := 0
    for _ in [:((count+511)/512)] do
        let k := min 512 (count-p)
        let b := block r p v as k
        s := s.plus b
        p := p+k
        let name := mkIdent (label ++ Name.mkSimple s!"through{p}")
        let len := quote k
        elabCommand (← `(theorem $name : Sheet $rate $endpoint $tab $(quote p)
                ⟨$(quote s.second),$(quote s.refund),$(quote s.risk)⟩ := by
            exact Sheet.step (k := $len)
                ⟨$(quote b.second),$(quote b.refund),$(quote b.risk)⟩ $prev
                (by decide) (by decide +kernel) (by decide +kernel)))
        prev := name
    let summary := mkIdent (label ++ `summary)
    let complete := mkIdent (label ++ `complete)
    elabCommand (← `(def $summary : Score :=
        ⟨$(quote s.second),$(quote s.refund),$(quote s.risk)⟩))
    elabCommand (← `(theorem $complete : Sheet $rate $endpoint $tab $(quote p) $summary := $prev))

section

set_option maxRecDepth 30000
set_option maxHeartbeats 500000000
set_option Elab.async false

run_cmd emitGrid `Fifteen `bands15 (nodesOf bands15) 608 v15 (72*608+1)
run_cmd emitGrid `Thirteen `cut13 (nodesOf cut13) 384 (105*T) (60*384+1)
run_cmd emitGrid `Full `full13 (nodesOf full13) 512 v13 (60*512+1)

end

private theorem fifteen :
        (large.base ≤ reference15 + 2e-52 ∧ reference15 - 2e-52 ≤ large.base) ∧
        large.lastRisk ≤ 0.1052973531399404 := by
    refine bounds15 Fifteen.spec Fifteen.complete ?_ ?_
    · norm_num [estimate, Fifteen.fee, Fifteen.summary, Score.loss, U, T, reference15]
    norm_num [Score.cost, Fifteen.summary, T]

end Fixed

theorem witness_exterior :
        2*Cal.tailPrice large.finalPoint large.lastRisk large.R ≤
            7.88377440218226e-31 + 3.29e-46 :=
    exterior_of_risk Fixed.fifteen.2

theorem witness_base : large.base ≤ reference15 + 2e-52 :=
    Fixed.fifteen.1.1

theorem first_reference : reference13 ≤ small.base := by
    apply Fixed.bound13 Fixed.Thirteen.spec Fixed.Thirteen.complete
    norm_num [Fixed.estimate, Fixed.Thirteen.fee, Fixed.Thirteen.summary, Fixed.Score.loss,
        Fixed.U, Fixed.T, reference13]

theorem second_reference : reference15 - 2e-52 ≤ large.base :=
    Fixed.fifteen.1.2

theorem trial_moments :
        (∫⁻ y, ENNReal.ofReal (Trial.moment 2 y - Trial.moment 1 y ^ 2 / Trial.moment 0 y)) ≤
            ENNReal.ofReal 0.032086899745765511986717410 := by
    apply Fixed.boundTrial Fixed.Full.spec Fixed.Full.complete
    norm_num [Fixed.Full.summary, Fixed.Score.loss, Fixed.Score.cost, Fixed.T]

end Witsenhausen.Anchor.Discharge.ScalarIntegrals
