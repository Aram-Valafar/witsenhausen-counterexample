import Discharge.ShapeCert.Trials.Slice0
import Discharge.ShapeCert.Trials.Slice1024
import Discharge.ShapeCert.Trials.Slice2048
import Discharge.ShapeCert.Trials.Slice3072
import Discharge.ShapeCert.Trials.Slice4096
import Discharge.ShapeCert.Trials.Slice5120
import Discharge.ShapeCert.Trials.Slice6144
import Discharge.ShapeCert.Trials.Slice7168
import Discharge.ShapeCert.Trials.Slice8192
import Discharge.ShapeCert.Trials.Slice9216
import Discharge.ShapeCert.Trials.Slice10240
import Discharge.ShapeCert.Trials.Slice11264
import Discharge.ShapeCert.Trials.Slice12288
import Discharge.ShapeCert.Trials.Slice13312
import Discharge.ShapeCert.Trials.Slice14336
import Discharge.ShapeCert.Trials.Slice15360

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed

private def allFactors : Segment 0 16384 :=
    ((((Slice0.concat Slice1024).concat (Slice2048.concat Slice3072)).concat
        ((Slice4096.concat Slice5120).concat (Slice6144.concat Slice7168))).concat
        (((Slice8192.concat Slice9216).concat (Slice10240.concat Slice11264)).concat
        ((Slice12288.concat Slice13312).concat (Slice14336.concat Slice15360))))

def factors : Columns := allFactors.columns (by decide)

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed
