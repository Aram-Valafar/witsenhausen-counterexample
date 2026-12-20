import Discharge.CoreStepsCert.NominalBase

namespace Witsenhausen.Anchor.Discharge.CoreStepsCert.Envelope.Numeric.Nominal.Nominal3

set_option maxRecDepth 30000
set_option maxHeartbeats 500000000
set_option Elab.async false

namespace S0
run_cmd issue 1152 32
end S0

namespace S1
run_cmd issue 1184 32
end S1

namespace S2
run_cmd issue 1216 32
end S2

namespace S3
run_cmd issue 1248 32
end S3

namespace S4
run_cmd issue 1280 32
end S4

namespace S5
run_cmd issue 1312 32
end S5

def f1152_1216 := Nominal.append 32 S0.sheet.atCell S1.sheet.atCell
theorem c1152_1216 : Covers f1152_1216 1152 64 := S0.checked.append S1.checked

def f1216_1280 := Nominal.append 32 S2.sheet.atCell S3.sheet.atCell
theorem c1216_1280 : Covers f1216_1280 1216 64 := S2.checked.append S3.checked

def f1280_1344 := Nominal.append 32 S4.sheet.atCell S5.sheet.atCell
theorem c1280_1344 : Covers f1280_1344 1280 64 := S4.checked.append S5.checked

def f1152_1280 := Nominal.append 64 f1152_1216 f1216_1280
theorem c1152_1280 : Covers f1152_1280 1152 128 := c1152_1216.append c1216_1280

def cells := Nominal.append 128 f1152_1280 f1280_1344
theorem checked : Covers cells 1152 192 := c1152_1280.append c1280_1344

end Witsenhausen.Anchor.Discharge.CoreStepsCert.Envelope.Numeric.Nominal.Nominal3
