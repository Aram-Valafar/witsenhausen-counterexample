import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z41D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553646826347⟩
def d1 : SN := ⟨false,233228655444⟩
def BA : BandData :=
    ⟨⟨true,4135971442806⟩, 133176728674,
    ![⟨⟨false,1095105549146⟩,⟨false,1095657525795⟩⟩,
      ⟨⟨true,85123152482⟩,⟨true,84964113664⟩⟩, ⟨⟨false,8228430923⟩,⟨false,8250774452⟩⟩,
      ⟨⟨true,796476289⟩,⟨true,793479221⟩⟩, ⟨⟨false,82191524⟩,⟨false,82570105⟩⟩,
      ⟨⟨true,8482853⟩,⟨true,8435066⟩⟩, ⟨⟨false,903976⟩,⟨false,909952⟩⟩,
      ⟨⟨true,96552⟩,⟨true,95704⟩⟩, ⟨⟨false,10423⟩,⟨false,10643⟩⟩,
      ⟨⟨true,1208⟩,⟨true,1062⟩⟩, ⟨⟨false,75⟩,⟨false,213⟩⟩, ⟨⟨true,79⟩,⟨false,57⟩⟩],
    ![⟨⟨false,1099238689761⟩,⟨false,1099784633561⟩⟩,
      ⟨⟨true,85522050617⟩,⟨true,85362311457⟩⟩, ⟨⟨false,8269679474⟩,⟨false,8292133804⟩⟩,
      ⟨⟨true,800725733⟩,⟨true,797712801⟩⟩, ⟨⟨false,82645275⟩,⟨false,83025954⟩⟩,
      ⟨⟨true,8531197⟩,⟨true,8483135⟩⟩, ⟨⟨false,909236⟩,⟨false,915248⟩⟩,
      ⟨⟨true,97124⟩,⟨true,96272⟩⟩, ⟨⟨false,10487⟩,⟨false,10705⟩⟩,
      ⟨⟨true,1215⟩,⟨true,1069⟩⟩, ⟨⟨false,76⟩,⟨false,213⟩⟩, ⟨⟨true,79⟩,⟨false,57⟩⟩,
      ⟨⟨true,45⟩,⟨false,90⟩⟩, ⟨⟨true,68⟩,⟨false,67⟩⟩, ⟨⟨true,45⟩,⟨false,90⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4135971442806⟩, 132801848939,
    ![⟨⟨false,1093678135851⟩,⟨false,1095836357087⟩⟩,
      ⟨⟨true,97086754143⟩,⟨true,96717355883⟩⟩, ⟨⟨false,9459607369⟩,⟨false,9510464045⟩⟩,
      ⟨⟨true,956134301⟩,⟨true,949519537⟩⟩, ⟨⟨false,98263275⟩,⟨false,99097250⟩⟩,
      ⟨⟨true,10400563⟩,⟨true,10297038⟩⟩, ⟨⟨false,1097214⟩,⟨false,1109961⟩⟩,
      ⟨⟨true,119329⟩,⟨true,117727⟩⟩, ⟨⟨false,12755⟩,⟨false,12999⟩⟩,
      ⟨⟨true,1443⟩,⟨true,1362⟩⟩, ⟨⟨false,130⟩,⟨false,193⟩⟩, ⟨⟨true,46⟩,⟨false,15⟩⟩],
    ![⟨⟨false,1098435369807⟩,⟨false,1100588940273⟩⟩,
      ⟨⟨true,97565377281⟩,⟨true,97194148193⟩⟩, ⟨⟨false,9508952004⟩,⟨false,9560075625⟩⟩,
      ⟨⟨true,961341593⟩,⟨true,954690675⟩⟩, ⟨⟨false,98814326⟩,⟨false,99653002⟩⟩,
      ⟨⟨true,10460303⟩,⟨true,10356178⟩⟩, ⟨⟨false,1103632⟩,⟨false,1116454⟩⟩,
      ⟨⟨true,120038⟩,⟨true,118427⟩⟩, ⟨⟨false,12832⟩,⟨false,13078⟩⟩,
      ⟨⟨true,1452⟩,⟨true,1370⟩⟩, ⟨⟨false,131⟩,⟨false,194⟩⟩, ⟨⟨true,46⟩,⟨false,15⟩⟩,
      ⟨⟨true,19⟩,⟨false,41⟩⟩, ⟨⟨true,30⟩,⟨false,30⟩⟩, ⟨⟨true,20⟩,⟨false,39⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,594263959574765⟩,⟨false,596286333692749⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z41D
