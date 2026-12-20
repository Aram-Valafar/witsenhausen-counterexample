import AnchorWide

/-! Geometry available before testing a terminal insertion. In particular the
crossing is allowed to be continuous until the replacement-cost test. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Excess

variable {s g : ℝ → ℝ} {T a b ξ V R x : ℝ}

structure Start (s g : ℝ → ℝ) (T a b : ℝ) : Prop extends Edge s g T a b where
    start : 39 < T
    upper : b-T ≤ 0.06*T+3.75
    ready : (facing.past T).Ready a b
    contact : ∃ ξ, (facing.past T).Contact b (mean T) ξ ∧ T+3.15 ≤ ξ

structure Walk (s g : ℝ → ℝ) (T a b R : ℝ) : Prop extends Start s g T a b where
    shift : 2.922 < b-T
    entry : risk g b < 0.1*(b-T)+0.04
    lower : max (0.005*T) 3.96 < R-T
    limit : R ≤ b+0.06*T+4.2
    width : leftLim s R ≤ b+span T
    convex : ∀ u ∈ Icc b (leftLim s R), 0.48 < curvature g u / 2

namespace Walk

variable (j : Walk s g T a b R)
include j

theorem positive : 0 < T := by linarith only [j.start]
theorem ordered : T < R := by have h := (max_lt_iff.mp j.lower).2; linarith
theorem length : R-T ≤ 0.12*T+7.95 := by linarith only [j.upper,j.limit]

theorem ruling : Ruling s g T R (1/13) := by
    refine ⟨j.facing.response,j.facing.moderate,j.ordered,by norm_num,?_⟩
    rw [← j.right]
    exact fun u hu => by linarith only [j.convex u hu]

theorem smooth (h : x ∈ Ioo T R) :
        ∃ d ∈ Ioo (0:ℝ) (1/13), HasDerivAt s d x := by
    have m := j.facing.response.monotone
    have k := j.convex (s x) ⟨j.right ▸ m.rightLim_le h.1,m.le_leftLim h.2⟩
    have y : 13 < 1+25*(curvature g (s x)/2) := by linarith only [k]
    have p : 0 < 1+25*(curvature g (s x)/2) := by linarith
    exact ⟨_,⟨inv_pos.mpr p,(inv_lt_iff_one_lt_mul₀ p).mpr (by linarith)⟩,
        HasDerivAt.of_local_left_inverse (j.ruling.continuous h)
            (inverse_deriv j.facing.moderate _) p.ne'
            (Eventually.of_forall fun y => (j.facing.response y).inverse j.facing.moderate)⟩

theorem travel : leftLim s R-b ≤ (R-T)/13 := by
    rw [j.right,div_eq_mul_inv,mul_comm,← one_div]
    exact j.ruling.width

theorem front : leftLim s R < b+span T := by
    unfold span
    linarith only [j.travel,j.length,j.positive]

theorem old_le : b ≤ leftLim s R := by
    rw [j.right]
    exact j.facing.response.monotone.rightLim_le_leftLim j.ordered

theorem action (h : x ∈ Ioo T R) : s x-b ∈ Icc (0:ℝ) ((x-T)/13) := by
    have n := j.facing.response.monotone
    have l := j.next h.1
    exact ⟨sub_nonneg.mpr l,inverse_compare j.facing.moderate j.toEdge.best
        (j.facing.response _) l (fun _ e => (j.convex _
            ⟨e.1,e.2.trans (n.le_leftLim h.2)⟩).le)⟩

end Walk

def testAt (T b V : ℝ) := min V (b+0.06*T+4.2)

theorem Start.walk (j : Start s g T a b) (c : ConcentrationCells) (f : WideCells) :
        ∃ V, Walk s g T a b (testAt T b V) ∧ b+span T ≤ rightLim s V ∧
            center s T ∈ Icc b (b+0.055) ∧ stdev s T < 0.203 := by
    obtain ⟨ξ,h,k⟩ := j.contact
    have q : Current s g T a b ξ := ⟨j.toEdge,j.start,j.ready,h,k⟩
    have e := q.concentrated c
    obtain ⟨V,ord,l,u⟩ := e.crossing
    have y := e.mean_gap f.near
    have p := e.shift f.near
    have a := j.start
    have v : center s T+1 ≤ rightLim s V := by unfold span at u; linarith
    have w := e.long c f ord.le ((center_ge j.toEdge).trans (by linarith))
        (j.facing.response.right j.facing.moderate V) v
    have upper : leftLim s (testAt T b V) ≤ b+span T :=
        (j.facing.response.monotone.leftLim (min_le_left _ _)).trans l
    refine ⟨V,⟨j,p,e.entry f.near c.atom,?_,min_le_right _ _,upper,
        fun _ h => e.convex_full c f h.1 (h.2.trans upper)⟩,u,
        ⟨center_ge j.toEdge,by linarith⟩,e.sigma⟩
    unfold span at u
    rw [lt_sub_iff_add_lt,testAt,lt_min_iff]
    constructor <;> rw [← lt_sub_iff_add_lt,max_lt_iff] <;>
        constructor <;> linarith only [w.1,w.2,mean_ge T,p,a,u,y]

end Excess

end

end Witsenhausen.Anchor
