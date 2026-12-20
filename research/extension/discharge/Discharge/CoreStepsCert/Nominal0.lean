import Discharge.CoreStepsCert.NominalBase

namespace Witsenhausen.Anchor.Discharge.CoreStepsCert.Envelope.Numeric.Nominal.Nominal0

set_option maxRecDepth 30000
set_option maxHeartbeats 500000000
set_option Elab.async false

namespace S0
run_cmd issue 0 64
end S0

namespace S1
run_cmd issue 64 64
end S1

namespace S2
run_cmd issue 128 64
end S2

namespace S3
run_cmd issue 192 64
end S3

namespace S4
run_cmd issue 256 64
end S4

namespace S5
run_cmd issue 320 64
end S5

def f0_128 := Nominal.append 64 S0.sheet.atCell S1.sheet.atCell
theorem c0_128 : Covers f0_128 0 128 := S0.checked.append S1.checked

def f128_256 := Nominal.append 64 S2.sheet.atCell S3.sheet.atCell
theorem c128_256 : Covers f128_256 128 128 := S2.checked.append S3.checked

def f256_384 := Nominal.append 64 S4.sheet.atCell S5.sheet.atCell
theorem c256_384 : Covers f256_384 256 128 := S4.checked.append S5.checked

def f0_256 := Nominal.append 128 f0_128 f128_256
theorem c0_256 : Covers f0_256 0 256 := c0_128.append c128_256

def cells := Nominal.append 256 f0_256 f256_384
theorem checked : Covers cells 0 384 := c0_256.append c256_384

end Witsenhausen.Anchor.Discharge.CoreStepsCert.Envelope.Numeric.Nominal.Nominal0
