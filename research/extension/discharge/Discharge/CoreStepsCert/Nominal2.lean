import Discharge.CoreStepsCert.NominalBase

namespace Witsenhausen.Anchor.Discharge.CoreStepsCert.Envelope.Numeric.Nominal.Nominal2

set_option maxRecDepth 30000
set_option maxHeartbeats 500000000
set_option Elab.async false

namespace S0
run_cmd issue 768 64
end S0

namespace S1
run_cmd issue 832 64
end S1

namespace S2
run_cmd issue 896 64
end S2

namespace S3
run_cmd issue 960 64
end S3

namespace S4
run_cmd issue 1024 64
end S4

namespace S5
run_cmd issue 1088 64
end S5

def f768_896 := Nominal.append 64 S0.sheet.atCell S1.sheet.atCell
theorem c768_896 : Covers f768_896 768 128 := S0.checked.append S1.checked

def f896_1024 := Nominal.append 64 S2.sheet.atCell S3.sheet.atCell
theorem c896_1024 : Covers f896_1024 896 128 := S2.checked.append S3.checked

def f1024_1152 := Nominal.append 64 S4.sheet.atCell S5.sheet.atCell
theorem c1024_1152 : Covers f1024_1152 1024 128 := S4.checked.append S5.checked

def f768_1024 := Nominal.append 128 f768_896 f896_1024
theorem c768_1024 : Covers f768_1024 768 256 := c768_896.append c896_1024

def cells := Nominal.append 256 f768_1024 f1024_1152
theorem checked : Covers cells 768 384 := c768_1024.append c1024_1152

end Witsenhausen.Anchor.Discharge.CoreStepsCert.Envelope.Numeric.Nominal.Nominal2
