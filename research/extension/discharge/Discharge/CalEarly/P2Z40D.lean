import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z40D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526659214961⟩
def d1 : SN := ⟨false,221162070790⟩
def BA : BandData :=
    ⟨⟨true,3888126144254⟩, 130272852633,
    ![⟨⟨false,1096060605334⟩,⟨false,1096531833286⟩⟩,
      ⟨⟨true,62978558594⟩,⟨true,62812860997⟩⟩, ⟨⟨false,6406338680⟩,⟨false,6426428839⟩⟩,
      ⟨⟨true,533994048⟩,⟨true,531306239⟩⟩, ⟨⟨false,57585530⟩,⟨false,57901513⟩⟩,
      ⟨⟨true,5309985⟩,⟨true,5269710⟩⟩, ⟨⟨false,589685⟩,⟨false,594484⟩⟩,
      ⟨⟨true,57176⟩,⟨true,56473⟩⟩, ⟨⟨false,6401⟩,⟨false,6592⟩⟩, ⟨⟨true,706⟩,⟨true,571⟩⟩,
      ⟨⟨false,24⟩,⟨false,153⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩],
    ![⟨⟨false,1099278794568⟩,⟨false,1099744510299⟩⟩,
      ⟨⟨true,63245862840⟩,⟨true,63079531152⟩⟩, ⟨⟨false,6435238582⟩,⟨false,6455420654⟩⟩,
      ⟨⟨true,536652904⟩,⟨true,533951454⟩⟩, ⟨⟨false,57881529⟩,⟨false,58199213⟩⟩,
      ⟨⟨true,5338591⟩,⟨true,5298090⟩⟩, ⟨⟨false,592922⟩,⟨false,597751⟩⟩,
      ⟨⟨true,57498⟩,⟨true,56792⟩⟩, ⟨⟨false,6439⟩,⟨false,6630⟩⟩, ⟨⟨true,710⟩,⟨true,574⟩⟩,
      ⟨⟨false,24⟩,⟨false,154⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩, ⟨⟨true,43⟩,⟨false,85⟩⟩,
      ⟨⟨true,64⟩,⟨false,64⟩⟩, ⟨⟨true,43⟩,⟨false,85⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3888126144254⟩, 133191439216,
    ![⟨⟨false,1094975175337⟩,⟨false,1095786824736⟩⟩,
      ⟨⟨true,85157333833⟩,⟨true,84961533429⟩⟩, ⟨⟨false,8226867983⟩,⟨false,8254778102⟩⟩,
      ⟨⟨true,796990955⟩,⟨true,793236233⟩⟩, ⟨⟨false,82147870⟩,⟨false,82630010⟩⟩,
      ⟨⟨true,8490191⟩,⟨true,8428791⟩⟩, ⟨⟨false,903069⟩,⟨false,910783⟩⟩,
      ⟨⟨true,96625⟩,⟨true,95608⟩⟩, ⟨⟨false,10435⟩,⟨false,10618⟩⟩,
      ⟨⟨true,1177⟩,⟨true,1096⟩⟩, ⟨⟨false,99⟩,⟨false,169⟩⟩, ⟨⟨true,46⟩,⟨false,22⟩⟩],
    ![⟨⟨false,1099108307120⟩,⟨false,1099915096432⟩⟩,
      ⟨⟨true,85556413560⟩,⟨true,85359684815⟩⟩, ⟨⟨false,8268102265⟩,⟨false,8296159746⟩⟩,
      ⟨⟨true,801243277⟩,⟨true,797467456⟩⟩, ⟨⟨false,82601235⟩,⟨false,83086202⟩⟩,
      ⟨⟨true,8538579⟩,⟨true,8476807⟩⟩, ⟨⟨false,908322⟩,⟨false,916085⟩⟩,
      ⟨⟨true,97199⟩,⟨true,96175⟩⟩, ⟨⟨false,10498⟩,⟨false,10680⟩⟩,
      ⟨⟨true,1184⟩,⟨true,1103⟩⟩, ⟨⟨false,100⟩,⟨false,170⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩,
      ⟨⟨true,22⟩,⟨false,46⟩⟩, ⟨⟨true,34⟩,⟨false,34⟩⟩, ⟨⟨true,23⟩,⟨false,45⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,66952241732509⟩,⟨false,67070774287727⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z40D
