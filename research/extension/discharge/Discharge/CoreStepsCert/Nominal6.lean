import Discharge.CoreStepsCert.NominalBase

namespace Witsenhausen.Anchor.Discharge.CoreStepsCert.Envelope.Numeric.Nominal.Nominal6

set_option maxRecDepth 30000
set_option maxHeartbeats 500000000
set_option Elab.async false

namespace S0
run_cmd issue 1728 64
end S0

namespace S1
run_cmd issue 1792 64
end S1

namespace S2
run_cmd issue 1856 64
end S2

namespace S3
run_cmd issue 1920 64
end S3

namespace S4
run_cmd issue 1984 64
end S4

def f1728_1856 := Nominal.append 64 S0.sheet.atCell S1.sheet.atCell
theorem c1728_1856 : Covers f1728_1856 1728 128 := S0.checked.append S1.checked

def f1856_1984 := Nominal.append 64 S2.sheet.atCell S3.sheet.atCell
theorem c1856_1984 : Covers f1856_1984 1856 128 := S2.checked.append S3.checked

def f1728_1984 := Nominal.append 128 f1728_1856 f1856_1984
theorem c1728_1984 : Covers f1728_1984 1728 256 := c1728_1856.append c1856_1984

def cells := Nominal.append 256 f1728_1984 S4.sheet.atCell
theorem checked : Covers cells 1728 320 := c1728_1984.append S4.checked

end Witsenhausen.Anchor.Discharge.CoreStepsCert.Envelope.Numeric.Nominal.Nominal6
