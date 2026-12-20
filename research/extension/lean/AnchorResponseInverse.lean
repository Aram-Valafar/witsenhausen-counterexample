import AnchorResponseMatrix

/-! An explicit finite inverse test. Every unknown on the left of
these identities is a matrix entry. The phase row acts only on
the difference of the two residual columns. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Panel

open Reference CentralNorm

variable {p q : Policy} {a c : Chart} {K : Model} {R : Prices}
    {t z : ℝ} {i : Index} {r l : Bool} {k : Degree}

namespace Inverse

variable {D : Edges} {M : Moments} {j : Fin 5}

abbrev Slot := (Index × Degree) ⊕ Fin 5

def cutScale (j : Fin 5) := sourcePDF (base j.castSucc) / diag (.seam j)

def entry (K : Model) : Feature → (Feature → ℝ)
  | (l,.inl (i,k)) =>
        ∑ j, (momentMatrix i false k j + momentMatrix i true k j) • K.gram (l,.inl (i,j))
  | (l,.inr j) => cutScale j • K.gram (l,.inr j)

def transition (K : Model) : Matrix Feature Feature ℝ :=
    Matrix.of fun f => Pi.single f 1 - entry K f

theorem transition_row (K : Model) (f : Feature) :
        transition K f = Pi.single f 1 - entry K f := rfl

def antisymmetric (K : Model) : Matrix Slot Feature ℝ :=
    Matrix.of fun j => (1/2:ℝ) • (transition K (false,j) - transition K (true,j))

def cutEntry (l : Bool) (j : Fin 5) : Feature → ℝ :=
    Pi.single (l,.inr j) (sourcePDF (base j.castSucc))⁻¹

def centerEntry := (1/2:ℝ) • (cutEntry false 0 - cutEntry true 0)

def axisRow (K : Model) : Feature → (Feature → ℝ)
  | (l,.inl (i,k)) => K.gram (l,.inl (i,k)) - orient l (K.direction i k) • centerEntry
  | (l,.inr j) => cutEntry l j - orient l (K.tiltCuts j) • centerEntry

structure Weights where
    phase : Slot → ℝ
    row : Feature → Feature → ℝ

structure Identities (K : Model) (W : Weights) : Prop where
    phase : Matrix.vecMul W.phase (antisymmetric K) = centerEntry
    row : ∀ f, Matrix.vecMul (W.row f) (transition K) = axisRow K f

def residuals (K : Model) (D : Edges) (M : Moments) :=
    (transition K).mulVec (columns D M)

theorem read_cut (D : Edges) (M : Moments) (l : Bool) (j : Fin 5) :
        cutEntry l j ⬝ᵥ columns D M = D l j.castSucc := by
    rw [cutEntry,single_dotProduct,columns,inv_mul_cancel_left₀ (sourcePDF_pos _).ne']

theorem read_center (D : Edges) (M : Moments) :
        centerEntry ⬝ᵥ columns D M = mid D := by
    rw [centerEntry,smul_dotProduct,sub_dotProduct,read_cut,read_cut,smul_eq_mul,mid]
    change (1/2:ℝ)*(D false 0-D true 0) = _
    ring

theorem read_gram (K : Model) (D : Edges) (M : Moments) (f : Feature) :
        K.gram f ⬝ᵥ columns D M = K.field D M f := rfl

theorem read_band (K : Model) (D : Edges) (M : Moments) (l : Bool) (i : Index)
        (k : Degree) :
        residuals K D M (l,.inl (i,k)) =
            discrepancy K D M l i false k + discrepancy K D M l i true k := by
    change transition K (l,.inl (i,k)) ⬝ᵥ columns D M = _
    rw [transition_row,sub_dotProduct,single_dotProduct,one_mul,
        columns,entry,sum_dotProduct]
    simp only [smul_dotProduct,smul_eq_mul,read_gram,add_mul,Finset.sum_add_distrib,discrepancy]
    ring

theorem cut_equation (h : K.Checked) (D : Edges) (M : Moments) (l : Bool) (j : Fin 5) :
        residuals K D M (l,.inr j) =
            cutScale j*K.applied D M l (.seam j) (D l j.castSucc) := by
    change transition K (l,.inr j) ⬝ᵥ columns D M = _
    rw [transition_row,sub_dotProduct,single_dotProduct,one_mul,
        columns,entry,smul_dotProduct,smul_eq_mul,read_gram,Model.applied,Model.response]
    have k := (h.positive (.seam j) trivial).ne'
    rw [mul_sub,← mul_assoc,cutScale,div_mul_cancel₀ _ k]

def projected (K : Model) (D : Edges) (M : Moments) (j : Slot) :=
    (residuals K D M (false,j)-residuals K D M (true,j))/2

theorem antisymmetric_apply (K : Model) (D : Edges) (M : Moments) :
        (antisymmetric K).mulVec (columns D M) = projected K D M := by
    funext j
    change ((1/2:ℝ) • (transition K (false,j) - transition K (true,j))) ⬝ᵥ columns D M =
        (transition K (false,j) ⬝ᵥ columns D M - transition K (true,j) ⬝ᵥ columns D M)/2
    rw [smul_dotProduct,sub_dotProduct,smul_eq_mul]
    ring

theorem orient_mul (l : Bool) (x y : ℝ) : orient l x * y = orient l y * x := by
    cases l <;> simp only [orient,Bool.false_eq_true,if_false,if_true] <;> ring

variable {W : Weights} (b : Identities K W)
include b

theorem Identities.angle (D : Edges) (M : Moments) :
        W.phase ⬝ᵥ projected K D M = mid D := by
    rw [← antisymmetric_apply,Matrix.dotProduct_mulVec,b.phase,read_center]

theorem Identities.cuts (D : Edges) (M : Moments) (l : Bool) (j : Fin 5) :
        W.row (l,.inr j) ⬝ᵥ residuals K D M =
            D l j.castSucc - phaseAt D l*K.tiltCuts j := by
    rw [residuals,Matrix.dotProduct_mulVec,b.row,axisRow,sub_dotProduct,read_cut,
        smul_dotProduct,read_center,smul_eq_mul,orient_mul,phaseAt]

theorem Identities.bands (D : Edges) (M : Moments) (l : Bool) (i : Index) (k : Degree) :
        W.row (l,.inl (i,k)) ⬝ᵥ residuals K D M =
            K.field D M (l,.inl (i,k)) - phaseAt D l*K.direction i k := by
    rw [residuals,Matrix.dotProduct_mulVec,b.row,axisRow,sub_dotProduct,read_gram,
        smul_dotProduct,read_center,smul_eq_mul,orient_mul,phaseAt]

end Inverse

end Panel

namespace Panel

open Reference CentralNorm

variable {p q : Policy} {a c : Chart} {K : Model} {R : Prices}
    {t z : ℝ} {i : Index} {r l : Bool} {k : Degree}

namespace Inverse

variable {D : Edges} {M : Moments} {j : Fin 5}

/-! Price each residual column, keeping the phase radii separate
from the ordinary radii in the projected scalar equation. -/

def fee (w : Inner → ℝ) : Slot → ℝ
  | .inl (i,k) => capacity i false k * w (segment i false) +
        capacity i true k * w (segment i true)
  | .inr j => cutScale j * w (cutRow j)

def charge {ι : Type} [Fintype ι] (v e : ι → ℝ) := ∑ i, |v i| * e i

def radius (W : Weights) (R : Prices) (f : Feature) :=
    charge (W.row f) (fun j => fee R.ordinary j.2)

def phasePrice (W : Weights) (R : Prices) := charge W.phase (fee R.phase)

theorem bill {ι : Type} [Fintype ι] (v w e : ι → ℝ) (h : ∀ i, |w i| ≤ e i) :
        |v ⬝ᵥ w| ≤ charge v e := by
    apply (Finset.abs_sum_le_sum_abs _ _).trans
    exact Finset.sum_le_sum fun i _ => by
        rw [abs_mul]
        exact mul_le_mul_of_nonneg_left (h _) (abs_nonneg _)

variable (h : K.Checked) (m : FiniteRows K R D M)

include h m

theorem ordinary (f : Feature) : |residuals K D M f| ≤ fee R.ordinary f.2 := by
    rcases f with ⟨l,⟨i,k⟩|j⟩
    · rw [read_band]
      exact (abs_add_le _ _).trans
          (add_le_add ((m.bands i false k).1 l) ((m.bands i true k).1 l))
    have p : 0 ≤ cutScale j := div_nonneg (sourcePDF_pos _).le
        (h.positive (.seam j) trivial).le
    rw [cut_equation h,abs_mul,abs_of_nonneg p]
    exact mul_le_mul_of_nonneg_left ((m.ties j).1 l) p

theorem signed (s : Slot) : |projected K D M s| ≤ fee R.phase s := by
    rcases s with ⟨i,k⟩|j
    · rw [projected,read_band,read_band,add_sub_add_comm,add_div]
      exact (abs_add_le _ _).trans
          (add_le_add (m.bands i false k).2 (m.bands i true k).2)
    have p : 0 ≤ cutScale j := div_nonneg (sourcePDF_pos _).le
        (h.positive (.seam j) trivial).le
    rw [projected,cut_equation h,cut_equation h,← mul_sub,mul_div_assoc,abs_mul,abs_of_nonneg p]
    exact mul_le_mul_of_nonneg_left (m.ties j).2 p

variable {W : Weights} (e : Identities K W)

include e

theorem phase_bound : |mid D| ≤ phasePrice W R := by
    rw [← e.angle D M]
    exact bill _ _ _ (signed h m)

theorem cut_bound (l : Bool) (j : Fin 5) :
        |D l j.castSucc - phaseAt D l*K.tiltCuts j| ≤ radius W R (l,.inr j) := by
    rw [← e.cuts D M]
    exact bill _ _ _ (ordinary h m)

theorem field_bound (l : Bool) (i : Index) (k : Degree) :
        |K.field D M (l,.inl (i,k)) - phaseAt D l*K.direction i k| ≤
            radius W R (l,.inl (i,k)) := by
    rw [← e.bands D M]
    exact bill _ _ _ (ordinary h m)

end Inverse

end Panel

namespace Panel

open Reference CentralNorm

variable {p q : Policy} {a c : Chart} {K : Model} {R : Prices}
    {t z : ℝ} {i : Index} {r l : Bool} {k : Degree}

namespace Inverse

variable {D : Edges} {M : Moments} {j : Fin 5}

variable {W : Weights} {d : ℝ}

/-! Interpolate offset radii in the physical coordinate. This keeps
the near endpoint fixed until the last nominal unit and uses the
two distinct outer displacements. -/

def adjusted (K : Model) (D : Edges) : Edges := fun l i =>
    D l i - phaseAt D l*K.tangentCut false i

def chargeAt (W : Weights) (R : Prices) (d : ℝ) : Edges := fun l i =>
    Fin.lastCases d (fun j => radius W R (l,.inr j)) i

def shiftAt (W : Weights) (R : Prices) (d : ℝ) (l : Bool) (i : Index) (r : Bool) (z : ℝ) :=
    let a := if i = 0 then chargeAt W R d (!l) 0 else chargeAt W R d l (i-1)
    let b := chargeAt W R d l i
    let k := if i = 0 then (a+b)/2 else a
    if r then mix k b z else mix a k z

theorem low_adjust (K : Model) (D : Edges) (l : Bool) (i : Index) :
        low (adjusted K D) l i = low D l i - phaseAt D l*low K.tangentCut false i := by
    by_cases u : i = 0
    · cases l <;> simp [low,adjusted,u,phaseAt,Model.tangentCut,orient] <;> ring
    simp only [low,u,if_false,adjusted]

theorem move_adjust (K : Model) (D : Edges) (l : Bool) (i : Index) (r : Bool) (z : ℝ) :
        move (adjusted K D) l i r z =
            move D l i r z - phaseAt D l*move K.tangentCut false i r z := by
    simp only [move,low_adjust]
    by_cases u : i = 0 <;> cases r <;>
        simp only [adjusted,u,if_true,if_false,Bool.false_eq_true,mix] <;> ring

theorem mix_abs {a b x y : ℝ} (p : |x| ≤ a) (q : |y| ≤ b) (j : z ∈ Icc (0:ℝ) 1) :
        |mix x y z| ≤ mix a b z := by
    have e (x y : ℝ) : mix x y z = (1-z)*x+z*y := by unfold mix; ring
    rw [e,e a]
    refine (abs_add_le _ _).trans ?_
    rw [abs_mul,abs_mul,abs_of_nonneg (sub_nonneg.mpr j.2),abs_of_nonneg j.1]
    exact add_le_add (mul_le_mul_of_nonneg_left p (sub_nonneg.mpr j.2))
        (mul_le_mul_of_nonneg_left q j.1)

variable (h : K.Checked) (b : Identities K W) (m : FiniteRows K R D M)
    (a₀ : ∀ l, |D l 5| ≤ d)
include h b m a₀

theorem cut_price (l : Bool) (i : Index) : |adjusted K D l i| ≤ chargeAt W R d l i := by
    refine Fin.lastCases ?_ (fun j => ?_) i
    · change |D l 5 - phaseAt D l*0| ≤ d
      simpa only [mul_zero,sub_zero] using a₀ l
    simpa [adjusted,Model.tangentCut,orient,chargeAt] using cut_bound h m b l j

theorem shift_price (l : Bool) (i : Index) (r : Bool) (q : z ∈ Icc (0:ℝ) 1) :
        |move (adjusted K D) l i r z| ≤ shiftAt W R d l i r z := by
    let u := low (adjusted K D) l i
    let v := adjusted K D l i
    let a := if i = 0 then chargeAt W R d (!l) 0 else chargeAt W R d l (i-1)
    let c := chargeAt W R d l i
    have f : |u| ≤ a := by
        unfold u a low
        split
        · rw [abs_neg]
          exact cut_price h b m a₀ _ _
        exact cut_price h b m a₀ _ _
    have g : |v| ≤ c := cut_price h b m a₀ _ _
    have k : |if i = 0 then (u+v)/2 else u| ≤ if i = 0 then (a+c)/2 else a := by
        split
        · rw [abs_div,abs_of_pos (by norm_num : (0:ℝ) < 2)]
          exact div_le_div_of_nonneg_right ((abs_add_le _ _).trans (add_le_add f g))
              (by norm_num)
        exact f
    cases r
    · exact mix_abs f k q
    exact mix_abs k g q

end Inverse

end Panel

namespace Panel

open Reference CentralNorm

variable {p q : Policy} {a c : Chart} {K : Model} {R : Prices}
    {t z : ℝ} {i : Index} {r l : Bool} {k : Degree}

namespace Inverse

variable {D : Edges} {M : Moments} {j : Fin 5}

variable {W : Weights} {d : ℝ} {L : Return}

/-! Only ordinary and signed prices, finite inverse identities and
one-dimensional reference tests are needed for the return radii. -/

def bound (W : Weights) (R : Prices) (d : ℝ) (l : Bool) (i : Index) (r : Bool) (z : ℝ) :=
    (∑ k, |basis i (coord i r z) k| * radius W R (l,.inl (i,k))) +
        0.04*shiftAt W R d l i r z

structure PricesTest (W : Weights) (R : Prices) (d : ℝ) (L : Return) : Prop where
    phase : phasePrice W R ≤ L.angle
    cut : ∀ l j, radius W R (l,.inr j) ≤ L.rad (cutRow j)
    profile : ∀ l i r z, z ∈ Icc (0:ℝ) 1 →
        let s := Site.face i r z
        bound W R d l i r z + R.ordinary s.row ≤ diag s * L.rad s.row

theorem load_basis (h : K.Checked) (D : Edges) (M : Moments) (l : Bool) (i : Index)
        (r : Bool) (e : z ∈ Icc (0:ℝ) 1) :
        load K D M l (.face i r z) =
        (∑ k, basis i (coord i r z) k *
            (K.field D M (l,.inl (i,k)) - phaseAt D l*K.direction i k)) +
            0.04*move (adjusted K D) l i r z := by
    have p := (h.positive (.face i r z) e).ne'
    have s : slope i (coord i r z) ≠ 0 := by
        intro k
        rw [diag,k,div_zero] at p
        exact p rfl
    have a : diag (.face i r z)*slope i (coord i r z) = 0.04 :=
        div_mul_cancel₀ _ s
    have u : (∑ k, basis i (coord i r z) k *
            (K.field D M (l,.inl (i,k)) - phaseAt D l*K.direction i k)) =
        K.response D M l (.face i r z) -
            phaseAt D l*(∑ k, basis i (coord i r z) k*K.direction i k) := by
        simp only [Model.response,mul_sub,Finset.sum_sub_distrib,Finset.mul_sum]
        congr 1
        exact Finset.sum_congr rfl fun _ _ => by ring
    rw [u,load,conversion,Model.axis,move_adjust]
    have g := mul_div_cancel₀ (∑ k, basis i (coord i r z) k*K.direction i k) p
    linarith only [congrArg (· * move D l i r z) a,
        congrArg (· * (phaseAt D l * move K.tangentCut false i r z)) a,
        congrArg (phaseAt D l * ·) g]

theorem matrix (h : K.Checked) (b : Identities K W) (u : PricesTest W R d L) :
        MatrixTest K R d L := by
    refine ⟨fun _ _ _ m => (phase_bound h m b).trans u.phase,
        fun _ _ _ m l j => (cut_bound h m b l j).trans (u.cut l j),?_⟩
    intro D M e m l i r z k
    refine le_trans (add_le_add_right ?_ _) (u.profile l i r z k)
    dsimp only
    rw [load_basis h D M l i r k,bound]
    refine (abs_add_le _ _).trans (add_le_add ?_ ?_)
    · apply (Finset.abs_sum_le_sum_abs _ _).trans
      exact Finset.sum_le_sum fun j _ => by
          rw [abs_mul]
          exact mul_le_mul_of_nonneg_left (field_bound h m b l i j) (abs_nonneg _)
    rw [abs_mul,abs_of_pos (by norm_num : (0:ℝ) < 0.04)]
    exact mul_le_mul_of_nonneg_left (shift_price h b m e l i r k) (by norm_num)

end Inverse

end Panel

end

end Witsenhausen.Anchor
