import AnchorReceipts

/-! Two independent square completions. The orthogonal complement of
the rank partition keeps its own curvature 1.01, for arbitrary movement
cost on the whole interval. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Shape

variable {ι : Type} [Fintype ι] [Nonempty ι]

def residualRate : ℝ := 0.04 - 0.0016/1.01

theorem orthogonal_square (s x : ℝ) :
        residualRate*x^2 ≤ 0.04*(s-x)^2+0.97*s^2 := by
    unfold residualRate
    linarith only [sq_nonneg (101*s-4*x)]

omit [Nonempty ι] in
theorem Mesh.orthogonal (P : Mesh ι) {s x : ℝ → ℝ} {l r a b : ℝ}
        (h : Profile s l r) (k : Profile x a b) :
        residualRate * P.residual x ≤ 0.04*P.residual (fun t => s t - x t)+0.97*P.residual s := by
    rw [P.residual_eq k,P.residual_eq (h.sub k),P.residual_eq h,
        Finset.mul_sum,Finset.mul_sum,Finset.mul_sum,← Finset.sum_add_distrib]
    apply Finset.sum_le_sum
    intro i _
    let T := uniform.restrict (P.bin i)
    let A := P.avg s i
    let X := P.avg x i
    have u : Integrable (fun t => (x t-X)^2) T :=
        (k.comp (g := fun z => (z-X)^2) (by fun_prop)).restrict
    have v : Integrable (fun t => (s t-A)^2) T :=
        (h.comp (g := fun z => (z-A)^2) (by fun_prop)).restrict
    have f : Integrable (fun t => (s t-x t-(A-X))^2) T :=
        ((h.sub k).comp (g := fun z => (z-(A-X))^2) (by fun_prop)).restrict
    rw [P.avg_sub h.int k.int,Pi.sub_apply,← integral_const_mul,← integral_const_mul,
        ← integral_const_mul,← integral_add (f.const_mul _) (v.const_mul _)]
    apply integral_mono (u.const_mul _) ((f.const_mul _).add (v.const_mul _))
    intro t
    simp only [Pi.add_apply]
    rw [show s t-x t-(A-X) = s t-A-(x t-X) by ring]
    exact orthogonal_square _ _

structure Side (ι : Type) where
    mean : ℝ
    k : ℝ
    e : ι → ℝ

def Bid.incoming (e : Bid ι) : Side ι := ⟨-e.impulse,0.125,e.right⟩

def Bid.outgoing (e : Bid ι) : Side ι := ⟨e.impulse,0.125,e.left⟩

def terminal (ι : Type) : Side ι := ⟨0,0.494046,fun _ => 0⟩

def Side.pay (z : Side ι) (m : Weights ι) (x : ι → ℝ) (M : ℝ) :=
    z.mean*m.mean x + M*∑ i, m.w i*(z.k*m.center x i^2 + z.e i*m.center x i)

omit [Nonempty ι] in
theorem terminal_pay (m : Weights ι) (x : ι → ℝ) (M : ℝ) :
        (terminal ι).pay m x M = M * (0.494046*m.scatter x) := by
    simp only [terminal,Side.pay,Weights.scatter,zero_mul,zero_add,add_zero,Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i _
    ring

theorem bid_pay {B : Book ι} {m : Weights ι} {e : Bid ι} {l r u v a b price : ℝ}
        {x y : ι → ℝ} {g : ℝ → ℝ}
        (h : Offer B m e l r u v a b price) (k : KernelCells) (c : B.Checked)
        (z : m.total = 1) (o : e.capped)
        (i : ∀ t, x t ∈ Icc l r) (j : ∀ t, y t ∈ Icc u v)
        (p : 5.125 ≤ u-r) (q : v-l ≤ 10) (f : Moderate g) :
        price + e.outgoing.pay m x a + e.incoming.pay m y b ≤ a*m.gross x g+b*m.gross y g := by
    have t := h.bound k c z o i j p q f
    change price + (e.impulse*m.mean x+a*m.fee x e.left) +
        (-e.impulse*m.mean y+b*m.fee y e.right) ≤ _
    linarith only [t]

def centeredCost (m : Weights ι) (L R : Side ι) (X : ι → ℝ) :=
    let k := 0.04+L.k+R.k
    ∑ i, m.w i * (0.04 * m.center X i^2 -
        (0.08 * m.center X i - (L.e i+R.e i))^2 / (4*k))

def unary (P : Mesh ι) (L R : Side ι) (a b : ℝ) :=
    let m := mass a b
    let X := P.avg (Q a b)
    let p := L.mean+R.mean
    p*P.m.mean X - 25*p^2/(4*m) + m*(centeredCost P.m L R X +
        residualRate * P.residual (Q a b))

theorem mean_square {m : ℝ} (p x s : ℝ) (h : 0 < m) :
        p*x-25*p^2/(4*m) ≤ 0.04*m*(s-x)^2 + p*s := by
    field_simp
    linarith only [sq_nonneg (2*m*(s-x)+25*p)]

theorem centered_square {k j : ℝ} (x s e f : ℝ) (h : 0 < 0.04+k+j) :
        0.04*x^2-(0.08*x-(e+f))^2/(4*(0.04+k+j)) ≤
        0.04*(s-x)^2 + (k*s^2+e*s)+(j*s^2+f*s) := by
    field_simp
    linarith only [sq_nonneg (2*(0.04+k+j)*s-(0.08*x-(e+f)))]

omit [Nonempty ι] in
theorem projected_square (m : Weights ι) (L R : Side ι) (x s : ι → ℝ)
        (h : 0 < 0.04+L.k+R.k) :
        centeredCost m L R x ≤ 0.04*m.scatter (s-x) +
            (∑ i, m.w i*(L.k*m.center s i^2+L.e i*m.center s i)) +
            (∑ i, m.w i*(R.k*m.center s i^2+R.e i*m.center s i)) := by
    rw [Weights.scatter,Weights.center_sub,Finset.mul_sum,← Finset.sum_add_distrib,
        ← Finset.sum_add_distrib]
    apply Finset.sum_le_sum
    intro i _
    rw [Pi.sub_apply,mul_left_comm (0.04:ℝ),← mul_add,← mul_add]
    exact mul_le_mul_of_nonneg_left (centered_square _ _ _ _ h) (m.pos i).le

def travel (s : ℝ → ℝ) (a b : ℝ) :=
    mass a b * (0.04 * ∫ t, (s t - Q a b t)^2 ∂uniform)

theorem unary_bound {s : ℝ → ℝ} {l r a b : ℝ} (P : Mesh ι) (L R : Side ι)
        (h : Profile s l r) (e : a < b) (k : 0 < 0.04+L.k+R.k) :
        unary P L R a b ≤ travel s a b + mass a b*(0.97*P.residual s) +
            L.pay P.m (P.avg s) (mass a b) + R.pay P.m (P.avg s) (mass a b) := by
    let M := mass a b
    let X := P.avg (Q a b)
    let S := P.avg s
    let z (t : ℝ) := s t - Q a b t
    have i := Q_profile e
    have t : P.m.scatter (S-X) + P.residual z =
            (∫ t, z t^2 ∂uniform) - (P.m.mean S - P.m.mean X)^2 := by
        have u := P.scatter_loss (h.sub i)
        rw [P.avg_sub h.int i.int,integral_sub h.int i.int,
            ← P.mean h.int,← P.mean i.int] at u
        exact u
    have o : 0 < M := source_Ioo e
    have d := mean_square (L.mean+R.mean) (P.m.mean X) (P.m.mean S) o
    have c := mul_le_mul_of_nonneg_left (projected_square P.m L R X S k) o.le
    have w := mul_le_mul_of_nonneg_left (P.orthogonal h i) o.le
    have f := congrArg (M * ·) t
    unfold unary travel Side.pay
    dsimp only at *
    unfold M S X z at *
    linarith only [d,c,w,f]

end Shape

end

end Witsenhausen.Anchor
