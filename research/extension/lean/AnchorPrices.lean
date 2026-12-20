import AnchorHats

/-! Local price tests and the long-gap price. Each lower offer is either
nonnegativity, a scalar oscillator evaluation or a scalar binary integral. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

open Mesh

variable {s g : ℝ → ℝ} {a b c x u h d t z : ℝ}

def Offer (d h z : ℝ) : Prop :=
    z ≤ 0 ∨
    (∃ k : ℝ, 1 < k ∧ k*d ≤ Real.pi ∧ z ≤ crest k + (h-crest k)*Real.cos (k*d)) ∨
    (∃ w : ℝ, 0 ≤ w ∧ z + w*h ≤ min (cross d 1 w) (cross d w 1))

theorem Offer.sound (m : Moderate g) (e : velocity g c = 0)
        (o : Offer |u-c| (risk g c) z) : z ≤ risk g u := by
    rcases o with l|⟨k,hk,t,v⟩|⟨w,hw,v⟩
    · exact l.trans (risk_nonneg _ _)
    · exact v.trans (stationary_oscillator m hk e t)
    · rcases le_total c u with y|y
      · rw [abs_of_nonneg (sub_nonneg.mpr y)] at v
        linarith [(le_min_iff.mp v).2,full_price m y hw zero_le_one]
      · rw [abs_sub_comm, abs_of_nonneg (sub_nonneg.mpr y)] at v
        linarith [(le_min_iff.mp v).1,full_price m y zero_le_one hw]

structure Tariff where
    lo : ℝ
    hi : ℝ
    q : ℝ
    reach : ℝ
    branch : ℝ

namespace Tariff

def radius (r : Tariff) := r.reach - 1/32
def near (r : Tariff) (h t : ℝ) := min 0.48 (h + r.q*t^2)
def ray (r : Tariff) (h t : ℝ) :=
    min (r.near h t) (0.305 + (max (r.radius-t) 0)^2/25)

structure Valid (r : Tariff) : Prop where
    lo : 0 ≤ r.lo
    hi : r.hi ≤ 0.305
    lt : r.lo < r.hi
    positive : 0 < r.q
    cap : r.q ≤ 0.04
    range : r.reach ∈ Icc (3+1/32 : ℝ) 6
    start : 0.305 ≤ r.lo + r.q*r.radius^2
    slope : (0.04-r.q)*2.1 ≤ 2*r.q*r.radius
    minorant : ∀ h ∈ Icc r.lo r.hi, ∀ d ∈ Icc 0 r.reach, ∀ y : ℝ, 0 ≤ y →
        Offer d h (r.near h y - (y-d)^2/25)
    strong : ∀ h ∈ Icc r.lo r.hi, ∀ d ∈ Icc (0:ℝ) 0.56, ∀ y : ℝ, 0 ≤ y →
        Offer d h (h + r.branch*y^2 - (y-d)^2/25)
    branch_pos : 0 < r.branch

variable {r v : Tariff}

theorem dist_square (u c x : ℝ) : (|x-c| - |u-c|)^2 ≤ (u-x)^2 := by
    have e := abs_abs_sub_abs_le_abs_sub (x-c) (u-c)
    rw [sub_sub_sub_cancel_right] at e
    have y := pow_le_pow_left₀ (abs_nonneg _) e 2
    rw [sq_abs, sq_abs] at y
    exact y.trans_eq (by ring)

theorem Valid.local_lower (v : Valid r) (m : Moderate g) (w : Well g c)
        (e : risk g c ∈ Icc r.lo r.hi) (u1 : |u-c| ≤ r.reach) (x : ℝ) :
        r.near (risk g c) (x-c) ≤ conditional g x u := by
    have k := (v.minorant _ e _ ⟨abs_nonneg _,u1⟩ _ (abs_nonneg (x-c))).sound m w.flat
    unfold near at k ⊢
    rw [sq_abs] at k
    unfold conditional
    linarith [dist_square u c x]

theorem Valid.strong_lower (v : Valid r) (m : Moderate g) (w : Well g c)
        (e : risk g c ∈ Icc r.lo r.hi) (u1 : |u-c| ≤ 0.56) (x : ℝ) :
        risk g c + r.branch*(x-c)^2 ≤ conditional g x u := by
    have k := (v.strong _ e _ ⟨abs_nonneg _,u1⟩ _ (abs_nonneg (x-c))).sound m w.flat
    rw [sq_abs] at k
    unfold conditional
    linarith [dist_square u c x]

theorem Valid.radius_ge (v : Valid r) : 3 ≤ r.radius := by
    unfold radius
    linarith [v.range.1]

theorem Valid.ramp (v : Valid r) (e : h ∈ Icc r.lo r.hi) {y : ℝ}
        (pos : 0 ≤ y) (l : r.radius+y ≤ t) :
        min 0.48 (0.305+y^2/25) ≤ r.near h t := by
    let w := min y 2.1
    have z : 0 ≤ w := le_min pos (by norm_num)
    have s : r.radius+w ≤ t := by linarith [show w ≤ y from min_le_left _ _]
    have y1 : w ≤ 2.1 := min_le_right _ _
    have eq : min 0.48 (0.305+y^2/25) ≤ 0.305+w^2/25 := by
        rcases le_total y 2.1 with a|a
        · rw [show w = y from min_eq_left a]
          exact min_le_right _ _
        · rw [show w = 2.1 from min_eq_right a]
          exact (min_le_left _ _).trans (by norm_num)
    refine le_min (min_le_left _ _) (eq.trans ?_)
    have p : 0 ≤ r.radius+w := by linarith [v.radius_ge]
    have b := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ p s 2) v.positive.le
    have a := mul_le_mul_of_nonneg_right v.slope z
    have u := mul_nonneg (sub_nonneg.mpr v.cap) (mul_nonneg (sub_nonneg.mpr y1) z)
    linarith [v.start,e.1]

theorem Valid.plateau (v : Valid r) (e : h ∈ Icc r.lo r.hi) (l : r.radius ≤ t) :
        r.ray h t = 0.305 := by
    have a := v.ramp e (le_refl 0) (by simpa : r.radius+0 ≤ t)
    norm_num at a
    rw [ray,max_eq_right (sub_nonpos.mpr l)]
    norm_num
    exact a


theorem ray_le (r : Tariff) (h t : ℝ) : r.ray h t ≤ r.near h t := min_le_left _ _

theorem ray_cap (r : Tariff) (h t : ℝ) : r.ray h t ≤ 0.48 :=
    (r.ray_le _ _).trans (min_le_left _ _)

theorem ray_move (r : Tariff) (h t : ℝ) (pos : r.radius ≤ u) :
        r.ray h t ≤ 0.305 + (u-t)^2/25 := by
    have a : max (r.radius-t) 0 ≤ |u-t| :=
        max_le ((sub_le_sub_right pos t).trans (le_abs_self _)) (abs_nonneg _)
    have b := pow_le_pow_left₀ (le_max_right _ _) a 2
    rw [sq_abs] at b
    exact (min_le_right _ _).trans (by linarith)

theorem Valid.long_le (p : Valid r) (n : Valid v) {k : ℝ}
        (e : h ∈ Icc r.lo r.hi) (f : k ∈ Icc v.lo v.hi)
        (l : r.radius + v.radius ≤ t+z) :
        r.ray h t + v.ray k z - 0.305 ≤ r.near h t := by
    rcases le_total v.radius z with o|o
    · rw [n.plateau f o, add_sub_cancel_right]
      exact ray_le _ _ _
    rw [p.plateau e (by linarith), add_comm, add_sub_cancel_right]
    exact (le_min (ray_cap _ _ _) (ray_move _ _ _ le_rfl)).trans
        (p.ramp e (sub_nonneg.mpr o) (by linarith))

theorem Valid.long_high (p : Valid r) (n : Valid v) {k : ℝ}
        (e : h ∈ Icc r.lo r.hi) (f : k ∈ Icc v.lo v.hi)
        (l : r.radius ≤ u-a) (y : v.radius ≤ b-u) :
        r.ray h (x-a) + v.ray k (b-x) - 0.305 ≤ 0.305 + (u-x)^2/25 := by
    rcases le_total r.radius (x-a) with t|t
    · rw [p.plateau e t,add_comm,add_sub_cancel_right]
      exact (ray_move _ _ _ y).trans (by apply le_of_eq; ring)
    · rw [n.plateau f (by linarith : v.radius ≤ b-x),add_sub_cancel_right]
      exact (ray_move _ _ _ l).trans (by apply le_of_eq; ring)

theorem Valid.sliver (p : Valid r) (m : Moderate g) (w : Well g c)
        (e : risk g c ∈ Icc r.lo r.hi) (hu : Best g x u) (d : |x-c| ≤ 1/64) :
        r.near (risk g c) (x-c) ≤ conditional g x u := by
    apply p.local_lower m w e
    have le := hu c
    unfold conditional at le
    have b : (x-c)^2 ≤ (1/64:ℝ)^2 := by simpa using pow_le_pow_left₀ (abs_nonneg _) d 2
    have k : |u-x| ≤ 2.9 := by
        rw [abs_le]
        constructor <;> nlinarith [w.height,risk_nonneg g u]
    have z := abs_sub_le u x c
    linarith [p.range.1]

def between (r v : Tariff) (short : Bool) (h k a b x : ℝ) :=
    if short then min (r.near h (x-a)) (v.near k (b-x))
    else r.ray h (x-a) + v.ray k (b-x) - 0.305

structure Fits (r v : Tariff) (short : Bool) (a b : ℝ) : Prop where
    small : short = true → b-a ≤ r.reach + v.reach
    large : short = false → r.radius + v.radius ≤ b-a

theorem Fits.left {k : ℝ} {short : Bool} (y : Fits r v short a b)
        (p : Valid r) (n : Valid v) (e : h ∈ Icc r.lo r.hi) (f : k ∈ Icc v.lo v.hi) :
        r.between v short h k a b x ≤ r.near h (x-a) := by
    cases short
    · exact p.long_le n e f (by linarith [y.large rfl])
    · exact min_le_left _ _

theorem Fits.right {k : ℝ} {short : Bool} (y : Fits r v short a b)
        (p : Valid r) (n : Valid v) (e : h ∈ Icc r.lo r.hi) (f : k ∈ Icc v.lo v.hi) :
        r.between v short h k a b x ≤ v.near k (x-b) := by
    rw [show v.near k (x-b) = v.near k (b-x) by unfold near; rw [sub_sq_comm]]
    cases short
    · rw [between, if_neg (by decide), add_comm]
      exact n.long_le p f e (by linarith [y.large rfl])
    · exact min_le_right _ _

theorem gap_floor (p : Valid r) (n : Valid v) {short : Bool} (y : Fits r v short a b)
        (f : FloorCells) (m : Moderate g) (wa : Well g a) (wb : Well g b)
        (e : risk g a ∈ Icc r.lo r.hi) (j : risk g b ∈ Icc v.lo v.hi)
        (empty : ∀ t ∈ Ioo a b, ¬Well g t) (hu : Best g x u)
        (xl : a-1/64 ≤ x) (xr : x ≤ b+1/64) :
        r.between v short (risk g a) (risk g b) a b x ≤ conditional g x u := by
    have l := y.left (x := x) p n e j
    have t := y.right (x := x) p n e j
    rcases le_or_gt x a with h|h
    · exact l.trans (p.sliver m wa e hu (abs_le.mpr ⟨by linarith, by linarith⟩))
    rcases le_or_gt b x with k|k
    · exact t.trans (n.sliver m wb j hu (abs_le.mpr ⟨by linarith, by linarith⟩))
    have ua := (wa.best f m).order hu h
    have ub := hu.order (wb.best f m) k
    rcases le_or_gt |u-a| r.reach with ra|ra
    · exact l.trans (p.local_lower m wa e ra _)
    rcases le_or_gt |u-b| v.reach with rb|rb
    · exact t.trans (n.local_lower m wb j rb _)
    rw [abs_of_nonneg (sub_nonneg.mpr ua)] at ra
    rw [abs_of_nonpos (sub_nonpos.mpr ub)] at rb
    have z : 0.305 < risk g u := by
        by_contra! low
        obtain ⟨w,cw,dist,_⟩ := low_well f m low
        exact empty w ⟨by linarith [p.range.1,(abs_lt.mp dist).1],
            by linarith [n.range.1,(abs_lt.mp dist).2]⟩ cw
    cases short
    · apply (p.long_high n e j (by unfold radius; linarith : r.radius ≤ u-a)
          (by unfold radius; linarith : v.radius ≤ b-u)).trans
      unfold conditional
      linarith
    · linarith [y.small rfl]

def Retained (g : ℝ → ℝ) (a : ℝ) := Well g a ∧ a ∈ Icc (-26:ℝ) 26

theorem local_or_high (f : FloorCells) (m : Moderate g) (xl : x ∈ Ioo (-21:ℝ) 21)
        (low : conditional g x u < 0.48) (k : risk g u ≤ 0.305) :
        ∃ t, Retained g t ∧ |t-u| < 11/8 := by
    obtain ⟨t,w,l,_⟩ := low_well f m k
    have e : |u-x| < 3.5 := by
        unfold conditional at low
        rw [abs_lt]
        constructor <;> nlinarith [risk_nonneg g u]
    have b := abs_sub_le t u x
    refine ⟨t,⟨w, ?_⟩, l⟩
    constructor <;> linarith [xl.1,xl.2,le_abs_self (t-x),neg_le_abs (t-x)]

theorem right_floor (p : Valid r) (f : FloorCells) (m : Moderate g)
        (wa : Well g a) (e : risk g a ∈ Icc r.lo r.hi)
        (last : ∀ t, Retained g t → t ≤ a) (hu : Best g x u)
        (inside : x ∈ Ioo (-21:ℝ) 21) (xl : a-1/64 ≤ x) :
        r.ray (risk g a) (x-a) ≤ conditional g x u := by
    rcases le_or_gt x a with i|i
    · exact (ray_le _ _ _).trans
          (p.sliver m wa e hu (abs_le.mpr ⟨by linarith, by linarith⟩))
    rcases le_or_gt |u-a| r.reach with y|y
    · exact (ray_le _ _ _).trans (p.local_lower m wa e y _)
    rw [abs_of_nonneg (sub_nonneg.mpr ((wa.best f m).order hu i))] at y
    rcases le_or_gt 0.48 (conditional g x u) with k|k
    · exact (ray_cap _ _ _).trans k
    have z : 0.305 < risk g u := by
        by_contra! low
        obtain ⟨t,ht,l⟩ := local_or_high f m inside k low
        linarith [(abs_lt.mp l).1, last t ht, p.range.1]
    apply (ray_move _ _ _ (by unfold radius; linarith : r.radius ≤ u-a)).trans
    unfold conditional
    linarith

theorem left_floor (p : Valid r) (f : FloorCells) (m : Moderate g)
        (wa : Well g a) (e : risk g a ∈ Icc r.lo r.hi)
        (first : ∀ t, Retained g t → a ≤ t) (hu : Best g x u)
        (inside : x ∈ Ioo (-21:ℝ) 21) (xr : x ≤ a+1/64) :
        r.ray (risk g a) (a-x) ≤ conditional g x u := by
    have nearEq : r.near (risk g a) (a-x) = r.near (risk g a) (x-a) := by
        unfold near
        rw [sub_sq_comm]
    rcases le_or_gt a x with i|i
    · exact (ray_le _ _ _).trans (nearEq.le.trans
          (p.sliver m wa e hu (abs_le.mpr ⟨by linarith, by linarith⟩)))
    rcases le_or_gt |u-a| r.reach with y|y
    · exact (ray_le _ _ _).trans (nearEq.le.trans (p.local_lower m wa e y _))
    rw [abs_of_nonpos (sub_nonpos.mpr (hu.order (wa.best f m) i))] at y
    rcases le_or_gt 0.48 (conditional g x u) with k|k
    · exact (ray_cap _ _ _).trans k
    have z : 0.305 < risk g u := by
        by_contra! low
        obtain ⟨t,ht,l⟩ := local_or_high f m inside k low
        linarith [(abs_lt.mp l).2, first t ht, p.range.1]
    apply (ray_move _ _ _ (by unfold radius; linarith : r.radius ≤ a-u)).trans
    unfold conditional
    linarith

theorem empty_floor (f : FloorCells) (m : Moderate g)
        (empty : ∀ t, ¬Retained g t) (inside : x ∈ Ioo (-21:ℝ) 21) (u : ℝ) :
        0.305 ≤ conditional g x u := by
    by_contra! h
    have l : risk g u ≤ 0.305 := by
        unfold conditional at h
        nlinarith [sq_nonneg (u-x)]
    obtain ⟨t,ht,_⟩ := local_or_high f m inside (by linarith) l
    exact empty t ht

end Tariff

end

end Witsenhausen.Anchor
