import Discharge.CoreStepsCert.NominalBase

namespace Witsenhausen.Anchor.Discharge.CoreStepsCert.Envelope.Numeric.Nominal.Nominal5

set_option maxRecDepth 30000
set_option maxHeartbeats 500000000
set_option Elab.async false

namespace S0
run_cmd issue 1536 32
end S0

namespace S1
run_cmd issue 1568 32
end S1

namespace S2
run_cmd issue 1600 32
end S2

namespace S3
run_cmd issue 1632 32
end S3

namespace S4
run_cmd issue 1664 32
end S4

namespace S5
run_cmd issue 1696 32
end S5

def f1536_1600 := Nominal.append 32 S0.sheet.atCell S1.sheet.atCell
theorem c1536_1600 : Covers f1536_1600 1536 64 := S0.checked.append S1.checked

def f1600_1664 := Nominal.append 32 S2.sheet.atCell S3.sheet.atCell
theorem c1600_1664 : Covers f1600_1664 1600 64 := S2.checked.append S3.checked

def f1664_1728 := Nominal.append 32 S4.sheet.atCell S5.sheet.atCell
theorem c1664_1728 : Covers f1664_1728 1664 64 := S4.checked.append S5.checked

def f1536_1664 := Nominal.append 64 f1536_1600 f1600_1664
theorem c1536_1664 : Covers f1536_1664 1536 128 := c1536_1600.append c1600_1664

def cells := Nominal.append 128 f1536_1664 f1664_1728
theorem checked : Covers cells 1536 192 := c1536_1664.append c1664_1728

end Witsenhausen.Anchor.Discharge.CoreStepsCert.Envelope.Numeric.Nominal.Nominal5
