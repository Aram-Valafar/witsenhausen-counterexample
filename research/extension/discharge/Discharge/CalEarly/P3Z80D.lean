import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z80D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553618924266⟩
def d1 : SN := ⟨false,233542038337⟩
def BA : BandData :=
    ⟨⟨true,4140070069699⟩, 133257390282,
    ![⟨⟨false,1095083325304⟩,⟨false,1095639405180⟩⟩,
      ⟨⟨true,85503101051⟩,⟨true,85339872838⟩⟩, ⟨⟨false,8268256174⟩,⟨false,8291322765⟩⟩,
      ⟨⟨true,801968942⟩,⟨true,798869182⟩⟩, ⟨⟨false,82774695⟩,⟨false,83167153⟩⟩,
      ⟨⟨true,8556435⟩,⟨true,8506853⟩⟩, ⟨⟨false,911892⟩,⟨false,918096⟩⟩,
      ⟨⟨true,97533⟩,⟨true,96657⟩⟩, ⟨⟨false,10532⟩,⟨false,10751⟩⟩,
      ⟨⟨true,1221⟩,⟨true,1077⟩⟩, ⟨⟨false,77⟩,⟨false,212⟩⟩, ⟨⟨true,78⟩,⟨false,56⟩⟩],
    ![⟨⟨false,1099236785517⟩,⟨false,1099786538754⟩⟩,
      ⟨⟨true,85904726362⟩,⟨true,85740802403⟩⟩, ⟨⟨false,8309800086⟩,⟨false,8332978814⟩⟩,
      ⟨⟨true,806255006⟩,⟨true,803139064⟩⟩, ⟨⟨false,83232446⟩,⟨false,83627052⟩⟩,
      ⟨⟨true,8605267⟩,⟨true,8555407⟩⟩, ⟨⟨false,917205⟩,⟨false,923445⟩⟩,
      ⟨⟨true,98112⟩,⟨true,97232⟩⟩, ⟨⟨false,10594⟩,⟨false,10816⟩⟩,
      ⟨⟨true,1228⟩,⟨true,1083⟩⟩, ⟨⟨false,78⟩,⟨false,213⟩⟩, ⟨⟨true,78⟩,⟨false,55⟩⟩,
      ⟨⟨true,44⟩,⟨false,89⟩⟩, ⟨⟨true,67⟩,⟨false,66⟩⟩, ⟨⟨true,44⟩,⟨false,88⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4140070069699⟩, 129944322205,
    ![⟨⟨false,1093911508034⟩,⟨false,1096057760151⟩⟩,
      ⟨⟨true,94570965295⟩,⟨true,94209489347⟩⟩, ⟨⟨false,9008146597⟩,⟨false,9056848663⟩⟩,
      ⟨⟨true,889785317⟩,⟨true,883585586⟩⟩, ⟨⟨false,89448525⟩,⟨false,90213344⟩⟩,
      ⟨⟨true,9259017⟩,⟨true,9166101⟩⟩, ⟨⟨false,955676⟩,⟨false,966880⟩⟩,
      ⟨⟨true,101685⟩,⟨true,100298⟩⟩, ⟨⟨false,10629⟩,⟨false,10847⟩⟩,
      ⟨⟨true,1184⟩,⟨true,1103⟩⟩, ⟨⟨false,99⟩,⟨false,164⟩⟩, ⟨⟨true,43⟩,⟨false,20⟩⟩],
    ![⟨⟨false,1098441362164⟩,⟨false,1100582936200⟩⟩,
      ⟨⟨true,95016323921⟩,⟨true,94653120798⟩⟩, ⟨⟨false,9053059259⟩,⟨false,9102007324⟩⟩,
      ⟨⟨true,894420508⟩,⟨true,888188201⟩⟩, ⟨⟨false,89928433⟩,⟨false,90697396⟩⟩,
      ⟨⟨true,9309915⟩,⟨true,9216483⟩⟩, ⟨⟨false,961027⟩,⟨false,972294⟩⟩,
      ⟨⟨true,102263⟩,⟨true,100869⟩⟩, ⟨⟨false,10690⟩,⟨false,10909⟩⟩,
      ⟨⟨true,1191⟩,⟨true,1110⟩⟩, ⟨⟨false,100⟩,⟨false,164⟩⟩, ⟨⟨true,43⟩,⟨false,19⟩⟩,
      ⟨⟨true,20⟩,⟨false,42⟩⟩, ⟨⟨true,31⟩,⟨false,31⟩⟩, ⟨⟨true,21⟩,⟨false,41⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,623567175052456⟩,⟨false,625692140747597⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z80D
