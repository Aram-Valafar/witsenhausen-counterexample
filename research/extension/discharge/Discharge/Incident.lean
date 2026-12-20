import Discharge.Crest
import Discharge.Tail

/-! `CenterCells.incident.initial` with k = 2 for every d: crest 2 ≥ 0.3093
(4-node minorant from `gen_crest.py`), sin(2d) ≥ (8d/3)·sin(3/4) by concavity,
and sin(3/4) = 2 sin(3/8) cos(3/8) ≥ 0.678 by Taylor bounds. -/

namespace Witsenhausen.Anchor.Discharge

set_option maxHeartbeats 4000000 in
theorem crest_two : (3093/10000:ℝ) ≤ crest 2 := by
    have h := crest_ge (k := (2:ℝ)) (p := [(44683768178352097598690000/134139836878258682156290947:ℝ), (0:ℝ), (-747597566559224502557500000/6841131680791192789970838297:ℝ), (0:ℝ), (11177226795182105200000000000/348897715720350832288512753147:ℝ), (0:ℝ), (-7379064057794449562500000000/1046693147161052496865538259441:ℝ), (0:ℝ), (1046461034292500000000000000/1046693147161052496865538259441:ℝ), (0:ℝ), (-28771020625000000000000000/348897715720350832288512753147:ℝ), (0:ℝ), (3687500000000000000000000/1046693147161052496865538259441:ℝ), (0:ℝ), (-62500000000000000000000/1046693147161052496865538259441:ℝ)]) (by norm_num)
        (minorant (A := (2:ℝ)^2 - 1) (Wa := (1046693147161052496865538259441/62500000000000000000000:ℝ)) (W := fun z => (z^2 - (291/1000:ℝ))^2 * (z^2 - (1339/500:ℝ))^2 * (z^2 - (3927/500:ℝ))^2 * (z^2 - (17177/1000:ℝ))^2)
            (by norm_num) (by norm_num) (fun z => by positivity)
            (fun z => by simp only [pe]; ring))
    have v : (38673/125000:ℝ) ≤ (4 * ((2:ℝ)^2 - 1) * momL [(44683768178352097598690000/134139836878258682156290947:ℝ), (0:ℝ), (-747597566559224502557500000/6841131680791192789970838297:ℝ), (0:ℝ), (11177226795182105200000000000/348897715720350832288512753147:ℝ), (0:ℝ), (-7379064057794449562500000000/1046693147161052496865538259441:ℝ), (0:ℝ), (1046461034292500000000000000/1046693147161052496865538259441:ℝ), (0:ℝ), (-28771020625000000000000000/348897715720350832288512753147:ℝ), (0:ℝ), (3687500000000000000000000/1046693147161052496865538259441:ℝ), (0:ℝ), (-62500000000000000000000/1046693147161052496865538259441:ℝ)] 0 - 2) / (2:ℝ)^2 := by norm_num [momL, gm]
    norm_num at h v ⊢
    linarith

theorem sin_three_quarters : (678/1000:ℝ) ≤ Real.sin (3/4) := by
    have hx : |(3/8:ℝ)| ≤ 1 := by rw [abs_of_pos (by norm_num)]; norm_num
    have s := (abs_le.1 (Real.sin_bound hx)).1
    have c := (abs_le.1 (Real.cos_bound hx)).1
    rw [abs_of_pos (by norm_num : (0:ℝ) < 3/8)] at s c
    have s1 : (36518/100000:ℝ) ≤ Real.sin (3/8) := by norm_num at s; linarith
    have c1 : (928657/1000000:ℝ) ≤ Real.cos (3/8) := by norm_num at c; linarith
    have e : Real.sin (3/4) = 2 * Real.sin (3/8) * Real.cos (3/8) := by
        rw [← Real.sin_two_mul]; norm_num
    have := mul_le_mul s1 c1 (by norm_num) (by linarith)
    rw [e]
    linarith

theorem incident_initial : ∀ d : ℝ, 0 < d → d ≤ 3/8 →
        ∃ k : ℝ, 1 < k ∧ k*d ≤ Real.pi/2 ∧
        0.08*(22*d/3) < (crest k-0.145)*k*Real.sin (k*d) := by
    intro d hd h38
    refine ⟨2, by norm_num, by linarith [Real.pi_gt_three], ?_⟩
    have conc := strictConcaveOn_sin_Icc.concaveOn.2
        (show (0:ℝ) ∈ Set.Icc 0 Real.pi from ⟨le_rfl, Real.pi_pos.le⟩)
        (show (3/4:ℝ) ∈ Set.Icc 0 Real.pi from ⟨by norm_num, by linarith [Real.pi_gt_three]⟩)
        (show (0:ℝ) ≤ 1 - 8*d/3 by linarith) (show (0:ℝ) ≤ 8*d/3 by positivity) (by ring)
    simp only [smul_eq_mul, mul_zero, zero_add, Real.sin_zero] at conc
    rw [show 8*d/3*(3/4:ℝ) = 2*d by ring] at conc
    have c := crest_two
    have q1 : 8*d/3 * (678/1000) ≤ Real.sin (2*d) :=
        le_trans (mul_le_mul_of_nonneg_left sin_three_quarters (by positivity)) conc
    have S : 0 ≤ Real.sin (2*d) := le_trans (by positivity) q1
    nlinarith [mul_nonneg (show (0:ℝ) ≤ crest 2 - 0.145 - 1643/10000 by norm_num at c ⊢; linarith) S]

/-! `CenterCells.incident.backward` with k = 37/20 for every d ∈ [0, 9/16]:
crest k ≥ 0.330972 (6-node minorant), Taylor upper bounds for cos and sin,
then a Bernstein certificate (minimum coefficient 0.003430) for the polynomial. -/

theorem nonneg_of_deriv {f f' : ℝ → ℝ} (hf : ∀ x, HasDerivAt f (f' x) x) (h0 : f 0 = 0)
        (h' : ∀ x, 0 ≤ x → 0 ≤ f' x) {x : ℝ} (hx : 0 ≤ x) : 0 ≤ f x := by
    have m : MonotoneOn f (Set.Ici 0) := monotoneOn_of_hasDerivWithinAt_nonneg (convex_Ici 0)
        (fun y _ => (hf y).continuousAt.continuousWithinAt) (fun y _ => (hf y).hasDerivWithinAt)
        (fun y hy => h' y (interior_subset hy))
    simpa [h0] using m Set.left_mem_Ici hx hx

theorem sin_ge_cubic {x : ℝ} (hx : 0 ≤ x) : pe [0, 1, 0, -1/6] x ≤ Real.sin x := by
    have := nonneg_of_deriv (f := fun x => Real.sin x - pe [0, 1, 0, -1/6] x)
        (fun x => (Real.hasDerivAt_sin x).sub (hasDerivAt_pe _ x)) (by simp [pe])
        (fun x _ => by
            have := Real.one_sub_sq_div_two_le_cos (x := x)
            simp only [pe, pd, padd]; nlinarith) hx
    simpa using this

theorem cos_le_quartic {x : ℝ} (hx : 0 ≤ x) : Real.cos x ≤ pe [1, 0, -1/2, 0, 1/24] x := by
    have := nonneg_of_deriv (f := fun x => pe [1, 0, -1/2, 0, 1/24] x - Real.cos x)
        (fun x => (hasDerivAt_pe _ x).sub (Real.hasDerivAt_cos x)) (by simp [pe])
        (fun x hx => by
            have := sin_ge_cubic hx
            simp only [pe, pd, padd] at this ⊢; nlinarith) hx
    simpa using this

theorem sin_le_quintic {x : ℝ} (hx : 0 ≤ x) : Real.sin x ≤ pe [0, 1, 0, -1/6, 0, 1/120] x := by
    have := nonneg_of_deriv (f := fun x => pe [0, 1, 0, -1/6, 0, 1/120] x - Real.sin x)
        (fun x => (hasDerivAt_pe _ x).sub (Real.hasDerivAt_sin x)) (by simp [pe])
        (fun x hx => by
            have := cos_le_quartic hx
            simp only [pe, pd, padd] at this ⊢; nlinarith) hx
    simpa using this

set_option maxHeartbeats 4000000 in
theorem crest_backward : (82743/250000:ℝ) ≤ crest (37/20) := by
    have h := crest_ge (k := (37/20:ℝ)) (p := [(1019033165129701435098745818418266432938362000/2469119680800186392017778588370419667551602937:ℝ), (0:ℝ), (-63971256061194911926017112610203755924398240000/377775311162428517978720124020674209135395249361:ℝ), (0:ℝ), (74743441658441309499456687925175872232128000000/1133325933487285553936160372062022627406185748083:ℝ), (0:ℝ), (-74251405560792951600447461578186632217600000000/3399977800461856661808481116186067882218557244249:ℝ), (0:ℝ), (18585467717270743445064811620420659200000000000/3399977800461856661808481116186067882218557244249:ℝ), (0:ℝ), (-112772977627757819758850664550400000000000000/117240613809029540062361417799519582145467491181:ℝ), (0:ℝ), (390537130263523675113191219200000000000000000/3399977800461856661808481116186067882218557244249:ℝ), (0:ℝ), (-30967376687580645861376000000000000000000000/3399977800461856661808481116186067882218557244249:ℝ), (0:ℝ), (1587696430397938892800000000000000000000000/3399977800461856661808481116186067882218557244249:ℝ), (0:ℝ), (-50144148535705600000000000000000000000000/3399977800461856661808481116186067882218557244249:ℝ), (0:ℝ), (880938188800000000000000000000000000000/3399977800461856661808481116186067882218557244249:ℝ), (0:ℝ), (-6553600000000000000000000000000000000/3399977800461856661808481116186067882218557244249:ℝ)]) (by norm_num)
        (minorant (A := (37/20:ℝ)^2 - 1) (Wa := (3399977800461856661808481116186067882218557244249/6553600000000000000000000000000000000:ℝ)) (W := fun z => (z^2 - (197/1000:ℝ))^2 * (z^2 - (1797/1000:ℝ))^2 * (z^2 - (1021/200:ℝ))^2 * (z^2 - (1299/125:ℝ))^2 * (z^2 - (2281/125:ℝ))^2 * (z^2 - (1513/50:ℝ))^2)
            (by norm_num) (by norm_num) (fun z => by positivity)
            (fun z => by simp only [pe]; ring))
    have v : (82743/250000:ℝ) ≤ (4 * ((37/20:ℝ)^2 - 1) * momL [(1019033165129701435098745818418266432938362000/2469119680800186392017778588370419667551602937:ℝ), (0:ℝ), (-63971256061194911926017112610203755924398240000/377775311162428517978720124020674209135395249361:ℝ), (0:ℝ), (74743441658441309499456687925175872232128000000/1133325933487285553936160372062022627406185748083:ℝ), (0:ℝ), (-74251405560792951600447461578186632217600000000/3399977800461856661808481116186067882218557244249:ℝ), (0:ℝ), (18585467717270743445064811620420659200000000000/3399977800461856661808481116186067882218557244249:ℝ), (0:ℝ), (-112772977627757819758850664550400000000000000/117240613809029540062361417799519582145467491181:ℝ), (0:ℝ), (390537130263523675113191219200000000000000000/3399977800461856661808481116186067882218557244249:ℝ), (0:ℝ), (-30967376687580645861376000000000000000000000/3399977800461856661808481116186067882218557244249:ℝ), (0:ℝ), (1587696430397938892800000000000000000000000/3399977800461856661808481116186067882218557244249:ℝ), (0:ℝ), (-50144148535705600000000000000000000000000/3399977800461856661808481116186067882218557244249:ℝ), (0:ℝ), (880938188800000000000000000000000000000/3399977800461856661808481116186067882218557244249:ℝ), (0:ℝ), (-6553600000000000000000000000000000000/3399977800461856661808481116186067882218557244249:ℝ)] 0 - 2) / (37/20:ℝ)^2 := by norm_num [momL, gm]
    linarith

theorem backward_poly {d : ℝ} (hd : 0 ≤ d) (h1 : d ≤ 9/16) :
        (3429/1000000:ℝ) ≤ (82743/250000:ℝ) + (27/100 - (82743/250000:ℝ)) * (1 - (37/20*d)^2/2 + (37/20*d)^4/24) - 8/100 * (37/8 - d) * ((37/20*d) - (37/20*d)^3/6 + (37/20*d)^5/120) * (20/37) - 145/1000 := by
    have hu : (0:ℝ) ≤ 9/16 - d := by linarith
    have e : (82743/250000:ℝ) + (27/100 - (82743/250000:ℝ)) * (1 - (37/20*d)^2/2 + (37/20*d)^4/24) - 8/100 * (37/8 - d) * ((37/20*d) - (37/20*d)^3/6 + (37/20*d)^5/120) * (20/37) - 145/1000 - (3429/1000000:ℝ) =
            (2266233682012087/590490000000000:ℝ) * d^0 * (9/16 - d)^6 + (4858835446036261/295245000000000:ℝ) * d^1 * (9/16 - d)^5 + (3136424194242341/118098000000000:ℝ) * d^2 * (9/16 - d)^4 + (578833783818167/29524500000000:ℝ) * d^3 * (9/16 - d)^3 + (3679806266940593/590490000000000:ℝ) * d^4 * (9/16 - d)^2 + (82300803214537/147622500000000:ℝ) * d^5 * (9/16 - d)^1 + (0:ℝ) * d^6 * (9/16 - d)^0 + (126125251217/167772160000000000:ℝ) := by ring
    nlinarith [mul_nonneg (mul_nonneg (by norm_num : (0:ℝ) ≤ (2266233682012087/590490000000000:ℝ)) (pow_nonneg hd 0)) (pow_nonneg hu 6),
            mul_nonneg (mul_nonneg (by norm_num : (0:ℝ) ≤ (4858835446036261/295245000000000:ℝ)) (pow_nonneg hd 1)) (pow_nonneg hu 5),
            mul_nonneg (mul_nonneg (by norm_num : (0:ℝ) ≤ (3136424194242341/118098000000000:ℝ)) (pow_nonneg hd 2)) (pow_nonneg hu 4),
            mul_nonneg (mul_nonneg (by norm_num : (0:ℝ) ≤ (578833783818167/29524500000000:ℝ)) (pow_nonneg hd 3)) (pow_nonneg hu 3),
            mul_nonneg (mul_nonneg (by norm_num : (0:ℝ) ≤ (3679806266940593/590490000000000:ℝ)) (pow_nonneg hd 4)) (pow_nonneg hu 2),
            mul_nonneg (mul_nonneg (by norm_num : (0:ℝ) ≤ (82300803214537/147622500000000:ℝ)) (pow_nonneg hd 5)) (pow_nonneg hu 1),
            mul_nonneg (mul_nonneg (by norm_num : (0:ℝ) ≤ (0:ℝ)) (pow_nonneg hd 6)) (pow_nonneg hu 0)]

theorem incident_backward : ∀ d : ℝ, 0 ≤ d → d ≤ 9/16 →
        ∃ k : ℝ, 1 < k ∧ k*d ≤ Real.pi ∧ 0 ≤ Real.cos (k*d) ∧
        0.145 < crest k + (0.27-crest k)*Real.cos (k*d) -
            0.08*(37/8-d)*Real.sin (k*d)/k := by
    intro d hd h1
    have x0 : 0 ≤ 37/20*d := by positivity
    have xs : 37/20*d ≤ 21/20 := by linarith
    have hpi := Real.pi_gt_three
    refine ⟨37/20, by norm_num, by linarith, Real.cos_nonneg_of_neg_pi_div_two_le_of_le
        (by linarith) (by linarith), ?_⟩
    have cb := cos_le_quartic x0
    have sb := sin_le_quintic x0
    simp only [pe] at cb sb
    have c := crest_backward
    have one := Real.cos_le_one (37/20*d)
    have p := backward_poly hd h1
    have w : 0 ≤ 8/100 * (37/8 - d) * (20/37) := by nlinarith
    have q : 0.08*(37/8-d)*Real.sin (37/20*d)/(37/20) = 8/100 * (37/8 - d) * (20/37) * Real.sin (37/20*d) := by ring
    rw [q]
    nlinarith [mul_le_mul_of_nonneg_right c (by linarith : (0:ℝ) ≤ 1 - Real.cos (37/20*d)),
        mul_le_mul_of_nonneg_left sb w,
        mul_le_mul_of_nonneg_left cb (by linarith : (0:ℝ) ≤ (82743/250000:ℝ) - 27/100)]

end Witsenhausen.Anchor.Discharge
