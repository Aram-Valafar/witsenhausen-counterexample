import Discharge.CoreStepsCert.NominalBase

namespace Witsenhausen.Anchor.Discharge.CoreStepsCert.Envelope.Numeric.Nominal.Nominal7

set_option maxRecDepth 30000
set_option maxHeartbeats 500000000
set_option Elab.async false

namespace S0
run_cmd issue 2048 64
end S0

namespace S1
run_cmd issue 2112 64
end S1

namespace S2
run_cmd issue 2176 64
end S2

namespace S3
run_cmd issue 2240 32
end S3

def f2048_2176 := Nominal.append 64 S0.sheet.atCell S1.sheet.atCell
theorem c2048_2176 : Covers f2048_2176 2048 128 := S0.checked.append S1.checked

def f2176_2272 := Nominal.append 64 S2.sheet.atCell S3.sheet.atCell
theorem c2176_2272 : Covers f2176_2272 2176 96 := S2.checked.append S3.checked

def cells := Nominal.append 128 f2048_2176 f2176_2272
theorem checked : Covers cells 2048 224 := c2048_2176.append c2176_2272

theorem anchor : AnchorPoint := by
    have h : (cells 16).Valid 2064 := checked 16 (by decide)
    exact anchor_of_cell h (by decide +kernel) (by decide +kernel)

end Witsenhausen.Anchor.Discharge.CoreStepsCert.Envelope.Numeric.Nominal.Nominal7
