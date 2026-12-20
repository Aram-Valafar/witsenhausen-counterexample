import AnchorLocation

/-! The positive half and central polynomial of calibration-jump-six.json.
The exact integer coefficients are in phase Chebyshev order. For the left
side both input and phase are reflected, so the same coefficients apply. -/

open MeasureTheory ProbabilityTheory Function Set

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Reference

abbrev Index := Fin 6

def edges : Index → Fin 6 → ℤ :=
    ![
        ![3294624634891580, 5000000000000, 11373297, 0, 0, 0], 
        ![9963610339940388, 5121178027498, 34490459, -73, -2, -1], 
        ![16872317176783402, 5361641693535, 55977754, -633, -4, 0], 
        ![24168841312107332, 5704585972326, 73011075, -1460, -5, -1], 
        ![31972097277903936, 6125247245421, 85668303, -2153, -5, -3], 
        ![40375000000000000, 0, 0, 0, 0, 0]]

def curves : Index → Fin 16 → Fin 6 → ℤ :=
    ![
        ![
            ![0, 4951088867760, 0, 472, 0, -1], 
            ![116979305848535, 0, -15073, 0, 0, 0], 
            ![0, 310825071, 0, -2, 0, 0], 
            ![-20788516560, 0, 791, 0, 0, 0], 
            ![0, -375617, 0, 0, 0, 0], 
            ![27385451, 0, -2, 0, 0, 0], 
            ![0, 446, 0, 0, 0, 0], 
            ![-19668, 0, 0, 0, 0, 0], 
            ![0, 0, 0, 0, 0, 0], 
            ![21, 0, 0, 0, 0, 0], 
            ![0, 0, 0, 0, 0, 0], 
            ![0, 0, 0, 0, 0, 0], 
            ![0, 0, 0, 0, 0, 0], 
            ![0, 0, 0, 0, 0, 0], 
            ![0, 0, 0, 0, 0, 0], 
            ![0, 0, 0, 0, 0, 0]], 
        ![
            ![6568198979565881, 5019523433052, 25506199, 147, -1, -2], 
            ![117000741154560, 133469850, 94629, 22, 0, 0], 
            ![398239179637, 284966954, -8144, 0, 0, 0], 
            ![-18393734665, 3131062, 253, 0, 0, 0], 
            ![-442090233, -265182, 31, 0, 0, 0], 
            ![21630411, -7014, 0, 0, 0, 0], 
            ![483959, 245, 0, 0, 0, 0], 
            ![-13403, 6, 0, 0, 0, 0], 
            ![-472, 0, 0, 0, 0, 0], 
            ![18, 0, 0, 0, 0, 0], 
            ![0, 0, 0, 0, 0, 0], 
            ![0, 0, 0, 0, 0, 0], 
            ![0, 0, 0, 0, 0, 0], 
            ![0, 0, 0, 0, 0, 0], 
            ![0, 0, 0, 0, 0, 0], 
            ![0, 0, 0, 0, 0, 0]], 
        ![
            ![13312425453272012, 5214814539532, 47760875, -462, -3, 0], 
            ![117704303886646, 1068287495, 246455, 12, 0, 0], 
            ![747246058212, 247006024, -4467, 1, 0, 0], 
            ![-14266673715, 2551078, -381, 0, 0, 0], 
            ![-705233823, -159908, 3, 0, 0, 0], 
            ![13588699, -4273, 1, 0, 0, 0], 
            ![744292, 225, 0, 0, 0, 0], 
            ![-7949, 3, 0, 0, 0, 0], 
            ![-952, -1, 0, 0, 0, 0], 
            ![13, 0, 0, 0, 0, 0], 
            ![2, 0, 0, 0, 0, 0], 
            ![0, 0, 0, 0, 0, 0], 
            ![0, 0, 0, 0, 0, 0], 
            ![0, 0, 0, 0, 0, 0], 
            ![0, 0, 0, 0, 0, 0], 
            ![0, 0, 0, 0, 0, 0]], 
        ![
            ![20387387167912688, 5516737361035, 65813179, -1182, -5, -1], 
            ![120046705543744, 2501685220, 272582, -6, 0, 0], 
            ![1068019652092, 246637013, 4240, 1, 0, 0], 
            ![-12387273980, 302867, -381, 0, 0, 0], 
            ![-948175497, -234928, -28, 0, 0, 0], 
            ![9949096, -1979, 0, 0, 0, 0], 
            ![1229888, 543, 0, 0, 0, 0], 
            ![-1042, 10, 0, 0, 0, 0], 
            ![-2049, -1, 0, 0, 0, 0], 
            ![-20, 0, 0, 0, 0, 0], 
            ![4, 0, 0, 0, 0, 0], 
            ![0, 0, 0, 0, 0, 0], 
            ![0, 0, 0, 0, 0, 0], 
            ![0, 0, 0, 0, 0, 0], 
            ![0, 0, 0, 0, 0, 0], 
            ![0, 0, 0, 0, 0, 0]], 
        ![
            ![27919069122849260, 5902959713356, 79798237, -1864, -5, -2], 
            ![124234707060959, 3780846438, 205749, -12, 0, 0], 
            ![1416183461433, 285500145, 9726, 0, 0, 0], 
            ![-13024160557, -1035177, -123, 0, 0, 0], 
            ![-1373116378, -420154, -41, 0, 0, 0], 
            ![6334774, -4166, -1, 0, 0, 0], 
            ![2247450, 1031, 0, 0, 0, 0], 
            ![23629, 30, 0, 0, 0, 0], 
            ![-4131, -2, 0, 0, 0, 0], 
            ![-122, 0, 0, 0, 0, 0], 
            ![7, 0, 0, 0, 0, 0], 
            ![0, 0, 0, 0, 0, 0], 
            ![0, 0, 0, 0, 0, 0], 
            ![0, 0, 0, 0, 0, 0], 
            ![0, 0, 0, 0, 0, 0], 
            ![0, 0, 0, 0, 0, 0]], 
        ![
            ![36005799939954988, 6249763512653, 91859335, -2297, -3, -1], 
            ![129918874026860, -103125263138, 1413953, 206, 0, 0], 
            ![1831813839536, -2454534968, 269982, 55, 0, 0], 
            ![-14582505808, 46332681, -25916, 5, 0, 0], 
            ![-2086912442, 5872063, -2809, 0, 0, 0], 
            ![-2719077, -39480, 82, 0, 0, -1], 
            ![4099496, -18398, 16, 0, 0, 0], 
            ![89812, -310, 0, 0, 0, 0], 
            ![-8121, 53, 0, 0, 0, 0], 
            ![-417, 3, 0, 0, 0, 0], 
            ![12, 0, 0, 0, 0, 0], 
            ![2, 0, 0, 0, 0, 0], 
            ![0, 0, 0, 0, 0, 0], 
            ![0, 0, 0, 0, 0, 0], 
            ![0, 0, 0, 0, 0, 0], 
            ![0, 0, 0, 0, 0, 0]]]

def phasePoly (c : Fin 6 → ℤ) (z : ℝ) : ℝ :=
    (c 0 + (c 1 : ℝ)*z + c ⟨2, by decide⟩*(2*z^2 - 1) + c ⟨3, by decide⟩*(4*z^3 - 3*z) +
        c ⟨4, by decide⟩*(8*z^4 - 8*z^2 + 1) + c ⟨5, by decide⟩*(16*z^5 - 20*z^3 + 5*z)) / 10^15

def mode (x : ℝ) : ℕ → ℝ
    | 0 => 1
    | 1 => x
    | n+2 => 2*x*mode x (n+1) - mode x n

def phase (q : Six) (l : Bool) :=
    if l then -midpoint q.toFirst else midpoint q.toFirst

def cut (i : Index) (z : ℝ) := phasePoly (edges i) z

def prev (i : Index) (z : ℝ) :=
    if i = 0 then -cut 0 (-z) else cut (i-1) z

def signal (i : Index) (z x : ℝ) :=
    let w := 2 * (x - prev i z) / (cut i z - prev i z) - 1
    ∑ j : Fin 16, phasePoly (curves i j) z * mode w j

def base : Index → ℝ :=
    ![3.294624623518283, 9.963610305449927, 16.872317120805644,
        24.168841239096252, 31.972097192235628, 40.375]

def allowance : Index → ℝ :=
    ![9.881e-9, 3.341e-8, 2.084e-7, 0.000004037, 0.000437043, 0.0627]

def initial : Index → ℝ :=
    ![2.34e-6, 2.42e-6, 2.71e-6, 6.70e-6, 0.00044, 0.0627]

def uniform : Index → ℝ :=
    ![0.000003180, 0.000005726, 0.000019697, 0.000145068, 0.002697, 0.160657]

def limits : Index → ℝ × ℝ :=
    ![(3.29462228, 3.29462696), (9.96360789, 9.96361273), (16.87231441, 16.87231983),
        (24.16883454, 24.16884794), (31.97165730, 31.97253709), (40.3123, 40.4314)]

theorem cut_zero (i : Index) : cut i 0 = base i := by
    fin_cases i <;> norm_num [cut, phasePoly, edges, base, Matrix.cons_val]

theorem outer (z : ℝ) : cut 5 z = 40.375 := by
    change phasePoly ![40375000000000000, 0, 0, 0, 0, 0] z = _
    norm_num [phasePoly]

theorem cut_motion (i : Index) {z : ℝ} (hz : |z| ≤ 0.0004652) :
        |cut i z - base i| + allowance i ≤ initial i := by
    have pw (n : ℕ) : |z^(n+1)| ≤ 0.0004652 := by
        rw [abs_pow, pow_succ]
        exact (mul_le_of_le_one_left (abs_nonneg z)
            (pow_le_one₀ (abs_nonneg z) (hz.trans (by norm_num)))).trans hz
    obtain ⟨a,b⟩ := abs_le.mp hz
    obtain ⟨c,d⟩ := abs_le.mp (pw 1)
    obtain ⟨e,f⟩ := abs_le.mp (pw 2)
    obtain ⟨g,h⟩ := abs_le.mp (pw 3)
    obtain ⟨j,k⟩ := abs_le.mp (pw 4)
    rw [← le_sub_iff_add_le, abs_le]
    fin_cases i <;>
        norm_num [cut, phasePoly, edges, base, allowance, initial, Matrix.cons_val] <;>
        constructor <;> linarith

end Reference

open Reference

def Six.atCut (q : Six) (l : Bool) : Index → ℝ :=
    ![q.t l, q.v l, q.u l, q.w l, q.y l, q.h l]

def Six.atPrev (q : Six) (l : Bool) (i : Index) :=
    if i = 0 then -q.t (!l) else q.atCut l (i-1)

def trace (p : Policy) (l : Bool) (u v x : ℝ) :=
    if x = u then after p l u else if x = v then before p l v else enc p l x

def rank (a b x : ℝ) :=
    (survival a - survival x) / (survival a - survival b)

def Matched (p : Policy) (q : Six) (l : Bool) (i : Index) : Prop :=
    let z := 200 * phase q l
    let a := q.atPrev l i
    let b := q.atCut l i
    ∀ x ∈ Icc a b, ∀ y ∈ Icc (prev i z) (cut i z),
        rank a b x = rank (prev i z) (cut i z) y →
        |trace p l a b x - signal i z y| < uniform i

end

end Witsenhausen.Anchor
