import AnchorCalSum

/-! Linear forms on the shared phase-cell coordinates. The exterior
endpoint is recorded separately, so a signed sum can cancel inside a
square while the exterior contribution is charged by Young's inequality. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cal

variable {d : ℕ}

structure Form (d : ℕ) where
    row : Vec d
    ext : ℝ

namespace Form

def bias (r : ℝ) : Form d := ⟨0,r⟩
def single (i : Fin d) (r : ℝ) : Form d := ⟨fun j => if i=j then r else 0,0⟩

def plus (p q : Form d) : Form d := ⟨p.row+q.row,p.ext+q.ext⟩
def sub (p q : Form d) : Form d := ⟨p.row-q.row,p.ext-q.ext⟩
def scale (r : ℝ) (p : Form d) : Form d := ⟨fun j => r*p.row j,r*p.ext⟩
def mag (p : Form d) : Form d := ⟨magnitude p.row,|p.ext|⟩
def atVec (p : Form d) (x : Vec d) := dot p.row x + p.ext

variable (p q : Form d) (r : ℝ) (x : Vec d)

theorem at_bias : (bias r).atVec x = r := by simp [bias,atVec,dot]
theorem at_single (i : Fin d) : (single i r).atVec x = r*x i := by
    simp [single,atVec,dot,ite_mul]
theorem at_plus : (p.plus q).atVec x = p.atVec x + q.atVec x := by
    simp only [plus,atVec,dot,Pi.add_apply,add_mul,Finset.sum_add_distrib]
    ring
theorem at_sub : (p.sub q).atVec x = p.atVec x - q.atVec x := by
    simp only [sub,atVec,dot,Pi.sub_apply,sub_mul,Finset.sum_sub_distrib]
    ring
theorem at_scale : (p.scale r).atVec x = r*p.atVec x := by
    simp only [scale,atVec,dot,mul_assoc,Finset.mul_sum,mul_add]

theorem at_mag : |p.atVec x| ≤ p.mag.atVec (magnitude x) := by
    unfold atVec mag
    refine (abs_add_le _ _).trans (add_le_add ?_ le_rfl)
    unfold dot
    simpa only [abs_mul,magnitude] using
        (Finset.abs_sum_le_sum_abs (s := Finset.univ) (f := fun i => p.row i*x i))

end Form

structure Penalty where
    inner : ℝ
    outer : ℝ
    pos : 1 ≤ inner
    large : 1 ≤ outer
    young : 1 ≤ (inner-1)*(outer-1)

namespace Penalty

def last : Penalty := ⟨1.08,13.5,by norm_num,by norm_num,by norm_num⟩
def previous : Penalty := ⟨1.05,21,by norm_num,by norm_num,by norm_num⟩
def mean : Penalty := ⟨1.35,3.86,by norm_num,by norm_num,by norm_num⟩
def shape : Penalty := ⟨2.25,1.8,by norm_num,by norm_num,by norm_num⟩

end Penalty

def Form.charge (p : Form d) (w : ℝ) (z : Option Penalty) : Row d :=
    match z with
    | none => ⟨p.row,w,p.ext,1,1⟩
    | some k => ⟨p.row,w,p.ext,k.inner,k.outer⟩

theorem Form.valid {p : Form d} {w : ℝ} {z : Option Penalty}
        (h : 0 ≤ w) (j : z = none → p.ext = 0) : (p.charge w z).Valid := by
    cases z with
    | none => exact ⟨h,le_rfl,le_rfl,.inl (j rfl)⟩
    | some k => exact ⟨h,k.pos,k.large,.inr k.young⟩

theorem Form.budget (p : Form d) (w : ℝ) (z : Option Penalty) (x : Vec d) :
        (p.charge w z).budget x = w * (p.atVec x)^2 := by cases z <;> rfl

structure Axis (d : ℕ) where
    index : Fin d
    factor : ℝ
    scale : ℝ
    physical : Bool
    density : ℝ

def byAxis {n : ℕ} (a : Fin n → Axis d) (f : Vec n) : Vec d :=
    fun i => ∑ j, if (a j).index = i then f j else 0

theorem regroup {n : ℕ} (a : Fin n → Axis d) (f : Vec n) (x : Vec d) :
        ∑ j, f j*x (a j).index = ∑ i, byAxis a f i * x i := by
    simp only [byAxis,Finset.sum_mul]
    rw [Finset.sum_comm (f := fun i j =>
        (if (a j).index = i then f j else 0)*x i)]
    simp [ite_mul]

theorem regroup_sq {n : ℕ} (a : Fin n → Axis d) (x : Vec d) :
        ∑ j, (a j).scale * (x (a j).index)^2 = energy (byAxis a (fun j => (a j).scale)) x :=
    regroup a (fun j => (a j).scale) (fun i => x i^2)

end Cal

end

end Witsenhausen.Anchor
