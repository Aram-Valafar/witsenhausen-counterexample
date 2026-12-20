import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z26D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526625534001⟩
def d1 : SN := ⟨false,221067405145⟩
def BA : BandData :=
    ⟨⟨true,3886455759348⟩, 130258230885,
    ![⟨⟨false,1096067396784⟩,⟨false,1096537145769⟩⟩,
      ⟨⟨true,62783373105⟩,⟨true,62618133454⟩⟩, ⟨⟨false,6394316896⟩,⟨false,6414317701⟩⟩,
      ⟨⟨true,532033466⟩,⟨true,529357291⟩⟩, ⟨⟨false,57435856⟩,⟨false,57750188⟩⟩,
      ⟨⟨true,5288483⟩,⟨true,5248414⟩⟩, ⟨⟨false,587895⟩,⟨false,592665⟩⟩,
      ⟨⟨true,56927⟩,⟨true,56228⟩⟩, ⟨⟨false,6380⟩,⟨false,6569⟩⟩, ⟨⟨true,703⟩,⟨true,568⟩⟩,
      ⟨⟨false,23⟩,⟨false,153⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩],
    ![⟨⟨false,1099279521899⟩,⟨false,1099743782660⟩⟩,
      ⟨⟨true,63049695877⟩,⟨true,62883824963⟩⟩, ⟨⟨false,6423141583⟩,⟨false,6443233784⟩⟩,
      ⟨⟨true,534681560⟩,⟨true,531991805⟩⟩, ⟨⟨false,57730957⟩,⟨false,58046980⟩⟩,
      ⟨⟨true,5316966⟩,⟨true,5276667⟩⟩, ⟨⟨false,591125⟩,⟨false,595923⟩⟩,
      ⟨⟨true,57248⟩,⟨true,56546⟩⟩, ⟨⟨false,6418⟩,⟨false,6608⟩⟩, ⟨⟨true,707⟩,⟨true,571⟩⟩,
      ⟨⟨false,24⟩,⟨false,154⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩,
      ⟨⟨true,64⟩,⟨false,64⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3886455759348⟩, 133162079029,
    ![⟨⟨false,1094984212949⟩,⟨false,1095793340988⟩⟩,
      ⟨⟨true,85011507230⟩,⟨true,84814236534⟩⟩, ⟨⟨false,8211256576⟩,⟨false,8239393333⟩⟩,
      ⟨⟨true,794906964⟩,⟨true,791121681⟩⟩, ⟨⟨false,81918985⟩,⟨false,82404956⟩⟩,
      ⟨⟨true,8462468⟩,⟨true,8400596⟩⟩, ⟨⟨false,899960⟩,⟨false,907732⟩⟩,
      ⟨⟨true,96257⟩,⟨true,95233⟩⟩, ⟨⟨false,10393⟩,⟨false,10576⟩⟩,
      ⟨⟨true,1172⟩,⟨true,1091⟩⟩, ⟨⟨false,99⟩,⟨false,169⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩],
    ![⟨⟨false,1099109644649⟩,⟨false,1099913757923⟩⟩,
      ⟨⟨true,85409527603⟩,⟨true,85211340957⟩⟩, ⟨⟨false,8252377362⟩,⟨false,8280660727⟩⟩,
      ⟨⟨true,799145244⟩,⟨true,795338894⟩⟩, ⟨⟨false,82370805⟩,⟨false,82859604⟩⟩,
      ⟨⟨true,8510668⟩,⟨true,8448425⟩⟩, ⟨⟨false,905192⟩,⟨false,913010⟩⟩,
      ⟨⟨true,96829⟩,⟨true,95797⟩⟩, ⟨⟨false,10456⟩,⟨false,10639⟩⟩,
      ⟨⟨true,1179⟩,⟨true,1098⟩⟩, ⟨⟨false,100⟩,⟨false,169⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩,
      ⟨⟨true,22⟩,⟨false,46⟩⟩, ⟨⟨true,34⟩,⟨false,34⟩⟩, ⟨⟨true,23⟩,⟨false,45⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,65953051840194⟩,⟨false,66069640967198⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z26D
