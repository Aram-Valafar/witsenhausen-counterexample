import Discharge.CoreStepsCert.NominalBase

namespace Witsenhausen.Anchor.Discharge.CoreStepsCert.Envelope.Numeric.Nominal.Nominal4

set_option maxRecDepth 30000
set_option maxHeartbeats 500000000
set_option Elab.async false

namespace S0
run_cmd issue 1344 32
end S0

namespace S1
run_cmd issue 1376 32
end S1

namespace S2
run_cmd issue 1408 32
end S2

namespace S3
run_cmd issue 1440 32
end S3

namespace S4
run_cmd issue 1472 32
end S4

namespace S5
run_cmd issue 1504 32
end S5

def f1344_1408 := Nominal.append 32 S0.sheet.atCell S1.sheet.atCell
theorem c1344_1408 : Covers f1344_1408 1344 64 := S0.checked.append S1.checked

def f1408_1472 := Nominal.append 32 S2.sheet.atCell S3.sheet.atCell
theorem c1408_1472 : Covers f1408_1472 1408 64 := S2.checked.append S3.checked

def f1472_1536 := Nominal.append 32 S4.sheet.atCell S5.sheet.atCell
theorem c1472_1536 : Covers f1472_1536 1472 64 := S4.checked.append S5.checked

def f1344_1472 := Nominal.append 64 f1344_1408 f1408_1472
theorem c1344_1472 : Covers f1344_1472 1344 128 := c1344_1408.append c1408_1472

def cells := Nominal.append 128 f1344_1472 f1472_1536
theorem checked : Covers cells 1344 192 := c1344_1472.append c1472_1536

end Witsenhausen.Anchor.Discharge.CoreStepsCert.Envelope.Numeric.Nominal.Nominal4
