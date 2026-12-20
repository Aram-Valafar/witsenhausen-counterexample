import AnchorCalFrame
import AnchorCalibration

/-! Per-cut energy bounds after spending part of the outermost
internal coefficient on each side. A side uses the shared central
coordinate once. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cal

variable {m : ℕ}

structure CutWeights (m : ℕ) where
    rate : Vec (m+1)
    spent : ℝ
    limit : Vec (m+1)

namespace CutWeights

variable (w : CutWeights m) (x : Bool → Vec (m+1))

def net (i : Fin (m+1)) := 0.169*w.rate i - if i = Fin.last m then w.spent else 0

def last (l : Bool) := w.spent * x l (Fin.last m)^2

def balance (q : ℝ) := 0.169*q - (w.last x false + w.last x true)

structure Stiff (q : ℝ) : Prop where
    face : ∀ l, energy w.rate (x l) + w.rate (Fin.last m) * x (!l) (Fin.last m)^2 ≤ q

structure Limits (gap : ℝ) : Prop where
    positive : ∀ i, 0 < w.net i
    width : ∀ i, 0 < w.limit i
    charge : ∀ i, gap ≤ w.net i * w.limit i^2

variable {w x} {gap q : ℝ}

theorem Stiff.net_energy (h : w.Stiff x q) (k : w.Limits gap) (l : Bool) :
        energy w.net (x l) ≤ w.balance x q := by
    have j : energy w.net (x l) = 0.169*energy w.rate (x l) - w.last x l := by
        unfold energy net last
        simp only [sub_mul,Finset.sum_sub_distrib,mul_assoc,ite_mul,zero_mul,
            ← Finset.mul_sum,Finset.sum_ite_eq',Finset.mem_univ,if_true]
    have t : w.spent * x (!l) (Fin.last m)^2 ≤
            0.169*w.rate (Fin.last m) * x (!l) (Fin.last m)^2 := by
        have e := k.positive (Fin.last m)
        rw [net,if_pos rfl] at e
        exact mul_le_mul_of_nonneg_right (sub_pos.mp e).le (sq_nonneg _)
    have o : w.last x false + w.last x true = w.last x l + w.last x (!l) := by
        cases l <;> simp [add_comm]
    rw [balance,o,j]
    unfold last
    linarith only [t,h.face l]

theorem Stiff.paid (h : w.Stiff x q) (k : w.Limits gap) (l : Bool) (i : Fin (m+1)) :
        w.net i * x l i^2 ≤ w.balance x q := by
    apply le_trans _ (h.net_energy k l)
    exact Finset.single_le_sum (f := fun i => w.net i*x l i^2)
        (fun j _ => mul_nonneg (k.positive j).le (sq_nonneg _)) (Finset.mem_univ i)

theorem Stiff.nonneg (h : w.Stiff x q) (k : w.Limits gap) : 0 ≤ w.balance x q :=
    (mul_nonneg (k.positive 0).le (sq_nonneg _)).trans (h.paid k false 0)

theorem Stiff.bounds (h : w.Stiff x q) (k : w.Limits gap) (e : w.balance x q < gap)
        (l : Bool) (i : Fin (m+1)) : |x l i| < w.limit i := by
    have t := (mul_lt_mul_iff_right₀ (k.positive i)).mp
        (((h.paid k l i).trans_lt e).trans_le (k.charge i))
    exact abs_lt.mpr (abs_lt_of_sq_lt_sq' t (k.width i).le)

end CutWeights

def earlyWeights : CutWeights 3 :=
    ⟨![0.0325222526,0.00260740413,5.98515709e-5,8.40902686e-8],1e-8,
        ![0.000014917,0.000052682,0.000347695,0.017071]⟩

def fixedWeights : CutWeights 4 :=
    ⟨![0.0325438048,0.00284694986,7.31743949e-5,1.85742697e-7,1.31284329e-11],0,
        ![0.000000739,0.000002497,0.000015571,0.00030904,0.036758931]⟩

def finalWeights : CutWeights 4 :=
    ⟨![0.0325438702,0.00284712522,7.32239705e-5,1.95020376e-7,2.84682149e-11],2e-12,
        fun i => Reference.allowance i.castSucc⟩

def provisional : ℝ := 0.166922310095540647956366
def earlyFloor : ℝ := 0.16692230994390825
def earlySide : ℝ := 7.52048126659e-11
def fixedFloor : ℝ := 0.16692231009553765
def finalBase : ℝ := 0.1669223100955401731642575 - 3e-20
def interactionFloor : ℝ := 3.7978161976e-18
def finalSide : ℝ := 2.35106808171e-16

def earlyGap := provisional - (earlyFloor + 2*earlySide)
def fixedGap := provisional - fixedFloor
def finalGap := trialCap - (finalBase + interactionFloor + 2*finalSide)

theorem early_limits : earlyWeights.Limits earlyGap := by
    constructor <;> intro i <;> fin_cases i <;>
        norm_num [CutWeights.net,earlyWeights,earlyGap,provisional,earlyFloor,earlySide,
            Matrix.cons_val,Fin.last,Fin.ext_iff]

theorem fixed_limits : fixedWeights.Limits fixedGap := by
    constructor <;> intro i <;> fin_cases i <;>
        norm_num [CutWeights.net,fixedWeights,fixedGap,provisional,fixedFloor,
            Matrix.cons_val,Fin.last,Fin.ext_iff]

theorem final_limits : finalWeights.Limits finalGap := by
    constructor <;> intro i <;> fin_cases i <;>
        norm_num [CutWeights.net,finalWeights,finalGap,trialCap,finalBase,interactionFloor,
            finalSide,Reference.allowance,Matrix.cons_val,Fin.last,Fin.ext_iff]

end Cal

end

end Witsenhausen.Anchor
