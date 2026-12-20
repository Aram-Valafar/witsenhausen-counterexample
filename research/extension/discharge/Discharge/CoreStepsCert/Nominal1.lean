import Discharge.CoreStepsCert.NominalBase

namespace Witsenhausen.Anchor.Discharge.CoreStepsCert.Envelope.Numeric.Nominal.Nominal1

set_option maxRecDepth 30000
set_option maxHeartbeats 500000000
set_option Elab.async false

namespace S0
run_cmd issue 384 64
end S0

namespace S1
run_cmd issue 448 64
end S1

namespace S2
run_cmd issue 512 64
end S2

namespace S3
run_cmd issue 576 64
end S3

namespace S4
run_cmd issue 640 64
end S4

namespace S5
run_cmd issue 704 64
end S5

def f384_512 := Nominal.append 64 S0.sheet.atCell S1.sheet.atCell
theorem c384_512 : Covers f384_512 384 128 := S0.checked.append S1.checked

def f512_640 := Nominal.append 64 S2.sheet.atCell S3.sheet.atCell
theorem c512_640 : Covers f512_640 512 128 := S2.checked.append S3.checked

def f640_768 := Nominal.append 64 S4.sheet.atCell S5.sheet.atCell
theorem c640_768 : Covers f640_768 640 128 := S4.checked.append S5.checked

def f384_640 := Nominal.append 128 f384_512 f512_640
theorem c384_640 : Covers f384_640 384 256 := c384_512.append c512_640

def cells := Nominal.append 256 f384_640 f640_768
theorem checked : Covers cells 384 384 := c384_640.append c640_768

end Witsenhausen.Anchor.Discharge.CoreStepsCert.Envelope.Numeric.Nominal.Nominal1
