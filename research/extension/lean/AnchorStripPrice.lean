import AnchorStripCells

/-! Conservative cell prices for both orientations of the moving outer
endpoint. The upper end is used for revenue and the lower for the debits. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace StripPrice

open Cal

def swing (i : Index) :=
    max |dq 40.375 (left i)| |dq 40.375 (right i)|

def shift (i : Index) :=
    max |left i-40.375| |right i-40.375|

def endpoint (i : Index) :=
    toll 40.375 (left i) 36.13753387 0.101118813 -
        (5e11*swing i^2 + 0.0045*shift i*swing i) - 2e-8*swing i

def offer (i : Index) (v : ℝ) : Quote where
    value := survival (right i)*v
    cut := survival (left i)*1.4
    center := survival (left i)*0.4
    error := survival (left i)*1e-8
    drift := survival (left i)*2.3

def price (i : Index) (v : ℝ) : Price where
    constant := endpoint i + (offer i v).value - (offer i v).error -
        squareDebit Terms.final.cut (offer i v).cut -
        squareDebit Terms.final.sensitivity (offer i v).center
    drift := (offer i v).drift + 0.625*swing i

variable {i : Index} {H v θ : ℝ}

theorem between_abs {a b x : ℝ} (p : a ≤ x) (q : x ≤ b) : |x| ≤ max |a| |b| := by
    rw [abs_le]
    exact ⟨le_trans (neg_le_neg (le_max_left _ _)) ((neg_abs_le _).trans p),
        q.trans ((le_abs_self _).trans (le_max_right _ _))⟩

theorem swing_le (h : H ∈ Ico (left i) (right i)) : |dq 40.375 H| ≤ swing i :=
    between_abs (sub_le_sub_right (Shape.F_strict.monotone h.1) _)
        (sub_le_sub_right (Shape.F_strict.monotone h.2.le) _)

theorem toll_mono {x b r : ℝ} (p : 0 ≤ r) (h : left i ≤ H) :
        toll x (left i) b r ≤ toll x H b r := by
    have v : 0 ≤ toll (left i) H b r := by
        rw [toll_integral,intervalIntegral.integral_of_le h]
        exact integral_nonneg (fun t =>
            mul_nonneg (by positivity) (sourcePDF_pos t).le)
    rw [toll_tail] at v
    rw [toll_tail,toll_tail]
    exact sub_le_sub_left (sub_nonneg.mp v) _

theorem endpoint_le (h : H ∈ Ico (left i) (right i)) :
        endpoint i ≤ Endpoint.final.charge 0 H := by
    have a : |H-40.375| ≤ shift i :=
        between_abs (sub_le_sub_right h.1 _) (sub_le_sub_right h.2.le _)
    have b := swing_le h
    have c := pow_le_pow_left₀ (abs_nonneg _) b 2
    rw [sq_abs] at c
    have d := mul_le_mul a b (abs_nonneg _) ((abs_nonneg _).trans a)
    have t := toll_mono (x := 40.375) (b := 36.13753387)
        (show (0:ℝ) ≤ 0.101118813 by norm_num) h.1
    simp only [endpoint,Endpoint.charge,Endpoint.penalty,Endpoint.rate,Endpoint.final,
        abs_zero,mul_zero,add_zero]
    linarith only [t,c,d,b]

theorem offer_le (h : H ∈ Ico (left i) (right i)) (v θ : ℝ) :
        (price i v).amount Terms.final θ ≤
            ((offer i v).price Endpoint.final Terms.final H).amount Terms.final θ := by
    have a := endpoint_le h
    have b := mul_le_mul_of_nonneg_right (swing_le h) (abs_nonneg θ)
    simp only [Price.amount,price,Quote.price,Endpoint.final] at a ⊢
    linarith only [a,b]

def center := finalBase+interactionFloor
def radius : ℝ := 0.00000232505

structure Cell (i : Index) (v p k : ℝ) : Prop where
    support : Support i v p k
    payment : (price i v).Test Terms.final center trialCap radius
    retained : center + (price i v).minimum Terms.final + finalSide < trialCap →
        660477/16384 ≤ left i ∧ right i ≤ 662428/16384

structure Inputs : Prop where
    mass : Ratios
    binary : Contractions
    cells : ∀ i, ∃ v p k, Cell i v p k

end StripPrice

end

end Witsenhausen.Anchor
