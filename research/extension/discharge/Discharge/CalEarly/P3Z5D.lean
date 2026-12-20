import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z5D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553478199193⟩
def d1 : SN := ⟨false,232938200325⟩
def BA : BandData :=
    ⟨⟨true,4132206808188⟩, 133104453992,
    ![⟨⟨false,1095125380089⟩,⟨false,1095674806475⟩⟩,
      ⟨⟨true,84772118426⟩,⟨true,84613916456⟩⟩, ⟨⟨false,8191544831⟩,⟨false,8213707357⟩⟩,
      ⟨⟨true,791452388⟩,⟨true,788482584⟩⟩, ⟨⟨false,81652519⟩,⟨false,82027130⟩⟩,
      ⟨⟨true,8415932⟩,⟨true,8368671⟩⟩, ⟨⟨false,896671⟩,⟨false,902578⟩⟩,
      ⟨⟨true,95663⟩,⟨true,94823⟩⟩, ⟨⟨false,10325⟩,⟨false,10545⟩⟩,
      ⟨⟨true,1197⟩,⟨true,1049⟩⟩, ⟨⟨false,72⟩,⟨false,212⟩⟩, ⟨⟨true,80⟩,⟨false,58⟩⟩],
    ![⟨⟨false,1099239940700⟩,⟨false,1099783382002⟩⟩,
      ⟨⟨true,85168499891⟩,⟨true,85009603955⟩⟩, ⟨⟨false,8232522556⟩,⟨false,8254794703⟩⟩,
      ⟨⟨true,795668305⟩,⟨true,792682816⟩⟩, ⟨⟨false,82102600⟩,⟨false,82479283⟩⟩,
      ⟨⟨true,8463829⟩,⟨true,8416299⟩⟩, ⟨⟨false,901883⟩,⟨false,907825⟩⟩,
      ⟨⟨true,96231⟩,⟨true,95384⟩⟩, ⟨⟨false,10387⟩,⟨false,10607⟩⟩,
      ⟨⟨true,1204⟩,⟨true,1057⟩⟩, ⟨⟨false,74⟩,⟨false,212⟩⟩, ⟨⟨true,80⟩,⟨false,58⟩⟩,
      ⟨⟨true,46⟩,⟨false,91⟩⟩, ⟨⟨true,69⟩,⟨false,68⟩⟩, ⟨⟨true,46⟩,⟨false,91⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4132206808188⟩, 135445278146,
    ![⟨⟨false,1093455825199⟩,⟨false,1095628239194⟩⟩,
      ⟨⟨true,99411346785⟩,⟨true,99030682246⟩⟩, ⟨⟨false,9886496739⟩,⟨false,9940079214⟩⟩,
      ⟨⟨true,1020373078⟩,⟨true,1013257122⟩⟩, ⟨⟨false,106971341⟩,⟨false,107887117⟩⟩,
      ⟨⟨true,11554319⟩,⟨true,11438333⟩⟩, ⟨⟨false,1243085⟩,⟨false,1257646⟩⟩,
      ⟨⟨true,137927⟩,⟨true,136070⟩⟩, ⟨⟨false,15038⟩,⟨false,15316⟩⟩,
      ⟨⟨true,1728⟩,⟨true,1645⟩⟩, ⟨⟨false,166⟩,⟨false,227⟩⟩, ⟨⟨true,49⟩,⟨false,9⟩⟩],
    ![⟨⟨false,1098428437312⟩,⟨false,1100595886404⟩⟩,
      ⟨⟨true,99922149880⟩,⟨true,99539570043⟩⟩, ⟨⟨false,9940223886⟩,⟨false,9994093975⟩⟩,
      ⟨⟨true,1026158332⟩,⟨true,1019002442⟩⟩, ⟨⟨false,107595763⟩,⟨false,108516852⟩⟩,
      ⟨⟨true,11623375⟩,⟨true,11506699⟩⟩, ⟨⟨false,1250650⟩,⟨false,1265300⟩⟩,
      ⟨⟨true,138780⟩,⟨true,136911⟩⟩, ⟨⟨false,15132⟩,⟨false,15412⟩⟩,
      ⟨⟨true,1739⟩,⟨true,1655⟩⟩, ⟨⟨false,167⟩,⟨false,228⟩⟩, ⟨⟨true,49⟩,⟨false,9⟩⟩,
      ⟨⟨true,18⟩,⟨false,40⟩⟩, ⟨⟨true,29⟩,⟨false,28⟩⟩, ⟨⟨true,19⟩,⟨false,38⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,568542725315159⟩,⟨false,570477509182498⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z5D
