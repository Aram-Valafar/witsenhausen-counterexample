import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z16D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553549612365⟩
def d1 : SN := ⟨false,233027067966⟩
def BA : BandData :=
    ⟨⟨true,4133355189067⟩, 133126463546,
    ![⟨⟨false,1095119327617⟩,⟨false,1095669531291⟩⟩,
      ⟨⟨true,84879567186⟩,⟨true,84721109609⟩⟩, ⟨⟨false,8202803664⟩,⟨false,8225021442⟩⟩,
      ⟨⟨true,792986237⟩,⟨true,790008116⟩⟩, ⟨⟨false,81816844⟩,⟨false,82192664⟩⟩,
      ⟨⟨true,8436338⟩,⟨true,8388915⟩⟩, ⟨⟨false,898897⟩,⟨false,904826⟩⟩,
      ⟨⟨true,95934⟩,⟨true,95090⟩⟩, ⟨⟨false,10355⟩,⟨false,10574⟩⟩,
      ⟨⟨true,1200⟩,⟨true,1053⟩⟩, ⟨⟨false,74⟩,⟨false,212⟩⟩, ⟨⟨true,79⟩,⟨false,57⟩⟩],
    ![⟨⟨false,1099239559435⟩,⟨false,1099783763455⟩⟩,
      ⟨⟨true,85276717017⟩,⟨true,85117563523⟩⟩, ⟨⟨false,8243863956⟩,⟨false,8266191711⟩⟩,
      ⟨⟨true,797212375⟩,⟨true,794218516⟩⟩, ⟨⟨false,82268041⟩,⟨false,82645943⟩⟩,
      ⟨⟨true,8484370⟩,⟨true,8436676⟩⟩, ⟨⟨false,904123⟩,⟨false,910084⟩⟩,
      ⟨⟨true,96501⟩,⟨true,95656⟩⟩, ⟨⟨false,10418⟩,⟨false,10637⟩⟩,
      ⟨⟨true,1207⟩,⟨true,1060⟩⟩, ⟨⟨false,74⟩,⟨false,213⟩⟩, ⟨⟨true,79⟩,⟨false,57⟩⟩,
      ⟨⟨true,46⟩,⟨false,91⟩⟩, ⟨⟨true,68⟩,⟨false,68⟩⟩, ⟨⟨true,46⟩,⟨false,91⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4133355189067⟩, 134637171335,
    ![⟨⟨false,1093524286225⟩,⟨false,1095692385382⟩⟩,
      ⟨⟨true,98701024011⟩,⟨true,98323809872⟩⟩, ⟨⟨false,9754990533⟩,⟨false,9807731463⟩⟩,
      ⟨⟨true,1000440082⟩,⟨true,993480032⟩⟩, ⟨⟨false,104250154⟩,⟨false,105140300⟩⟩,
      ⟨⟨true,11191271⟩,⟨true,11079217⟩⟩, ⟨⟨false,1196872⟩,⟨false,1210857⟩⟩,
      ⟨⟨true,131995⟩,⟨true,130220⟩⟩, ⟨⟨false,14305⟩,⟨false,14572⟩⟩,
      ⟨⟨true,1636⟩,⟨true,1553⟩⟩, ⟨⟨false,154⟩,⟨false,216⟩⟩, ⟨⟨true,48⟩,⟨false,11⟩⟩],
    ![⟨⟨false,1098430544146⟩,⟨false,1100593775417⟩⟩,
      ⟨⟨true,99201841373⟩,⟨true,98822737966⟩⟩, ⟨⟨false,9807348079⟩,⟨false,9860370185⟩⟩,
      ⟨⟨true,1006043465⟩,⟨true,999044668⟩⟩, ⟨⟨false,104851329⟩,⟨false,105746595⟩⟩,
      ⟨⟨true,11257355⟩,⟨true,11144640⟩⟩, ⟨⟨false,1204069⟩,⟨false,1218140⟩⟩,
      ⟨⟨true,132801⟩,⟨true,131015⟩⟩, ⟨⟨false,14394⟩,⟨false,14662⟩⟩,
      ⟨⟨true,1646⟩,⟨true,1563⟩⟩, ⟨⟨false,155⟩,⟨false,217⟩⟩, ⟨⟨true,48⟩,⟨false,11⟩⟩,
      ⟨⟨true,18⟩,⟨false,40⟩⟩, ⟨⟨true,29⟩,⟨false,29⟩⟩, ⟨⟨true,19⟩,⟨false,38⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,576270753839562⟩,⟨false,578231848284902⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z16D
