import Discharge.CalLinksBandsMid

open MeasureTheory ProbabilityTheory Function Filter Set Real
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor.Discharge.CalFixed.P0D

open Parameters Cal Shape CalLinksCore CalLinksKernel CalLinksEval CalLinksCheck CalLinksDriver CalLinksBands CalLinksBandsMid

def d0 : SN := ⟨false, 3610905575790⟩
def d1 : SN := ⟨false, 5481402080⟩
def BA : BandData := ⟨⟨true, 3610905575790⟩, 128634906653, ![⟨⟨false, 1096550822038⟩, ⟨false, 1097750874745⟩⟩, ⟨⟨true, 55470563⟩, ⟨false, 55470563⟩⟩, ⟨⟨false, 4705024732⟩, ⟨false, 4719891173⟩⟩, ⟨⟨true, 734113⟩, ⟨false, 734113⟩⟩, ⟨⟨false, 37569236⟩, ⟨false, 37769271⟩⟩, ⟨⟨true, 11159⟩, ⟨false, 11159⟩⟩, ⟨⟨false, 360969⟩, ⟨false, 364017⟩⟩, ⟨⟨true, 213⟩, ⟨false, 213⟩⟩, ⟨⟨false, 3757⟩, ⟨false, 3893⟩⟩, ⟨⟨true, 53⟩, ⟨false, 53⟩⟩, ⟨⟨false, 3⟩, ⟨false, 108⟩⟩, ⟨⟨true, 52⟩, ⟨false, 52⟩⟩], ![⟨⟨false, 1098912334249⟩, ⟨false, 1100111248129⟩⟩, ⟨⟨true, 55408025⟩, ⟨false, 55408025⟩⟩, ⟨⟨false, 4723879235⟩, ⟨false, 4738796641⟩⟩, ⟨⟨true, 737278⟩, ⟨false, 737278⟩⟩, ⟨⟨false, 37750461⟩, ⟨false, 37951490⟩⟩, ⟨⟨true, 11219⟩, ⟨false, 11219⟩⟩, ⟨⟨false, 362873⟩, ⟨false, 365939⟩⟩, ⟨⟨true, 216⟩, ⟨false, 216⟩⟩, ⟨⟨false, 3777⟩, ⟨false, 3914⟩⟩, ⟨⟨true, 53⟩, ⟨false, 53⟩⟩, ⟨⟨false, 3⟩, ⟨false, 108⟩⟩, ⟨⟨true, 52⟩, ⟨false, 52⟩⟩, ⟨⟨true, 35⟩, ⟨false, 69⟩⟩, ⟨⟨true, 52⟩, ⟨false, 52⟩⟩, ⟨⟨true, 35⟩, ⟨false, 69⟩⟩]⟩
def BB : BandData := ⟨⟨false, 3610905575790⟩, 129098109243, ![⟨⟨false, 1096263231224⟩, ⟨false, 1097582269303⟩⟩, ⟨⟨true, 34224761881⟩, ⟨true, 34078564902⟩⟩, ⟨⟨false, 5158411081⟩, ⟨false, 5176454848⟩⟩, ⟨⟨true, 275607724⟩, ⟨true, 273645549⟩⟩, ⟨⟨false, 42698170⟩, ⟨false, 42946527⟩⟩, ⟨⟨true, 2655213⟩, ⟨true, 2625772⟩⟩, ⟨⟨false, 417526⟩, ⟨false, 421325⟩⟩, ⟨⟨true, 27958⟩, ⟨true, 27430⟩⟩, ⟨⟨false, 4395⟩, ⟨false, 4531⟩⟩, ⟨⟨true, 352⟩, ⟨true, 258⟩⟩, ⟨⟨false, 13⟩, ⟨false, 106⟩⟩, ⟨⟨true, 49⟩, ⟨false, 44⟩⟩], ![⟨⟨false, 1098852483134⟩, ⟨false, 1100171167805⟩⟩, ⟨⟨true, 34362572721⟩, ⟨true, 34216041522⟩⟩, ⟨⟨false, 5179842987⟩, ⟨false, 5197950260⟩⟩, ⟨⟨true, 276935947⟩, ⟨true, 274964748⟩⟩, ⟨⟨false, 42907783⟩, ⟨false, 43157457⟩⟩, ⟨⟨true, 2669182⟩, ⟨true, 2639575⟩⟩, ⟨⟨false, 419751⟩, ⟨false, 423575⟩⟩, ⟨⟨true, 28114⟩, ⟨true, 27584⟩⟩, ⟨⟨false, 4419⟩, ⟨false, 4558⟩⟩, ⟨⟨true, 355⟩, ⟨true, 260⟩⟩, ⟨⟨false, 13⟩, ⟨false, 106⟩⟩, ⟨⟨true, 49⟩, ⟨false, 44⟩⟩, ⟨⟨true, 31⟩, ⟨false, 62⟩⟩, ⟨⟨true, 46⟩, ⟨false, 46⟩⟩, ⟨⟨true, 31⟩, ⟨false, 62⟩⟩]⟩
def M_iv : Iv := ⟨⟨false, 2320420699048⟩, ⟨false, 2328199160417⟩⟩

end Witsenhausen.Anchor.Discharge.CalFixed.P0D
