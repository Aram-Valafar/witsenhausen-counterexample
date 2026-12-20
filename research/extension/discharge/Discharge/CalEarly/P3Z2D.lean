import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z2D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553455677273⟩
def d1 : SN := ⟨false,232913945986⟩
def BA : BandData :=
    ⟨⟨true,4131893908908⟩, 133098462725,
    ![⟨⟨false,1095127029694⟩,⟨false,1095676244316⟩⟩,
      ⟨⟨true,84742785357⟩,⟨true,84584653163⟩⟩, ⟨⟨false,8188476074⟩,⟨false,8210623531⟩⟩,
      ⟨⟨true,791034253⟩,⟨true,788066717⟩⟩, ⟨⟨false,81607762⟩,⟨false,81982042⟩⟩,
      ⟨⟨true,8410373⟩,⟨true,8363157⟩⟩, ⟨⟨false,896065⟩,⟨false,901968⟩⟩,
      ⟨⟨true,95589⟩,⟨true,94750⟩⟩, ⟨⟨false,10317⟩,⟨false,10537⟩⟩,
      ⟨⟨true,1196⟩,⟨true,1049⟩⟩, ⟨⟨false,72⟩,⟨false,212⟩⟩, ⟨⟨true,80⟩,⟨false,58⟩⟩],
    ![⟨⟨false,1099240044538⟩,⟨false,1099783278112⟩⟩,
      ⟨⟨true,85138957366⟩,⟨true,84980131735⟩⟩, ⟨⟨false,8229431314⟩,⟨false,8251688287⟩⟩,
      ⟨⟨true,795247386⟩,⟨true,792264177⟩⟩, ⟨⟨false,82057536⟩,⟨false,82433887⟩⟩,
      ⟨⟨true,8458236⟩,⟨true,8410747⟩⟩, ⟨⟨false,901274⟩,⟨false,907208⟩⟩,
      ⟨⟨true,96156⟩,⟨true,95311⟩⟩, ⟨⟨false,10379⟩,⟨false,10599⟩⟩,
      ⟨⟨true,1203⟩,⟨true,1056⟩⟩, ⟨⟨false,73⟩,⟨false,212⟩⟩, ⟨⟨true,80⟩,⟨false,58⟩⟩,
      ⟨⟨true,46⟩,⟨false,91⟩⟩, ⟨⟨true,69⟩,⟨false,68⟩⟩, ⟨⟨true,46⟩,⟨false,91⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4131893908908⟩, 135665730337,
    ![⟨⟨false,1093437072708⟩,⟨false,1095610660010⟩⟩,
      ⟨⟨true,99605074762⟩,⟨true,99223468222⟩⟩, ⟨⟨false,9922525147⟩,⟨false,9976338423⟩⟩,
      ⟨⟨true,1025856241⟩,⟨true,1018697343⟩⟩, ⟨⟨false,107722857⟩,⟨false,108645719⟩⟩,
      ⟨⟨true,11654975⟩,⟨true,11537900⟩⟩, ⟨⟨false,1255946⟩,⟨false,1270669⟩⟩,
      ⟨⟨true,139585⟩,⟨true,137705⟩⟩, ⟨⟨false,15244⟩,⟨false,15525⟩⟩,
      ⟨⟨true,1755⟩,⟨true,1671⟩⟩, ⟨⟨false,169⟩,⟨false,230⟩⟩, ⟨⟨true,49⟩,⟨false,9⟩⟩],
    ![⟨⟨false,1098427864541⟩,⟨false,1100596460305⟩⟩,
      ⟨⟨true,100118624801⟩,⟨true,99735095829⟩⟩, ⟨⟨false,9976630555⟩,⟨false,10030733220⟩⟩,
      ⟨⟨true,1031691920⟩,⟨true,1024492761⟩⟩, ⟨⟨false,108353748⟩,⟨false,109281979⟩⟩,
      ⟨⟨true,11724860⟩,⟨true,11607087⟩⟩, ⟨⟨false,1263616⟩,⟨false,1278427⟩⟩,
      ⟨⟨true,140450⟩,⟨true,138559⟩⟩, ⟨⟨false,15339⟩,⟨false,15622⟩⟩,
      ⟨⟨true,1765⟩,⟨true,1681⟩⟩, ⟨⟨false,171⟩,⟨false,231⟩⟩, ⟨⟨true,49⟩,⟨false,8⟩⟩,
      ⟨⟨true,18⟩,⟨false,39⟩⟩, ⟨⟨true,28⟩,⟨false,28⟩⟩, ⟨⟨true,19⟩,⟨false,38⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,566454751510448⟩,⟨false,568382427608694⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z2D
