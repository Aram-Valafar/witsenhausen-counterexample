import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z27D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526628786185⟩
def d1 : SN := ⟨false,221074169687⟩
def BA : BandData :=
    ⟨⟨true,3886574937894⟩, 130259271736,
    ![⟨⟨false,1096066912335⟩,⟨false,1096536766784⟩⟩,
      ⟨⟨true,62797328592⟩,⟨true,62632056216⟩⟩, ⟨⟨false,6395174491⟩,⟨false,6415181674⟩⟩,
      ⟨⟨true,532173502⟩,⟨true,529496498⟩⟩, ⟨⟨false,57446528⟩,⟨false,57760978⟩⟩,
      ⟨⟨true,5290015⟩,⟨true,5249934⟩⟩, ⟨⟨false,588024⟩,⟨false,592795⟩⟩,
      ⟨⟨true,56946⟩,⟨true,56245⟩⟩, ⟨⟨false,6382⟩,⟨false,6572⟩⟩, ⟨⟨true,704⟩,⟨true,568⟩⟩,
      ⟨⟨false,23⟩,⟨false,153⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩],
    ![⟨⟨false,1099279470047⟩,⟨false,1099743834534⟩⟩,
      ⟨⟨true,63063721462⟩,⟨true,62897817632⟩⟩, ⟨⟨false,6424004541⟩,⟨false,6444103154⟩⟩,
      ⟨⟨true,534822366⟩,⟨true,532131778⟩⟩, ⟨⟨false,57741693⟩,⟨false,58057835⟩⟩,
      ⟨⟨true,5318509⟩,⟨true,5278197⟩⟩, ⟨⟨false,591254⟩,⟨false,596056⟩⟩,
      ⟨⟨true,57266⟩,⟨true,56563⟩⟩, ⟨⟨false,6419⟩,⟨false,6610⟩⟩, ⟨⟨true,708⟩,⟨true,572⟩⟩,
      ⟨⟨false,24⟩,⟨false,154⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩,
      ⟨⟨true,64⟩,⟨false,64⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3886574937894⟩, 133164172094,
    ![⟨⟨false,1094983567907⟩,⟨false,1095792875706⟩⟩,
      ⟨⟨true,85021933690⟩,⟨true,84824768083⟩⟩, ⟨⟨false,8212371019⟩,⟨false,8240491599⟩⟩,
      ⟨⟨true,795055754⟩,⟨true,791272652⟩⟩, ⟨⟨false,81935313⟩,⟨false,82421011⟩⟩,
      ⟨⟨true,8464445⟩,⟨true,8402608⟩⟩, ⟨⟨false,900181⟩,⟨false,907950⟩⟩,
      ⟨⟨true,96284⟩,⟨true,95259⟩⟩, ⟨⟨false,10397⟩,⟨false,10579⟩⟩,
      ⟨⟨true,1172⟩,⟨true,1091⟩⟩, ⟨⟨false,99⟩,⟨false,169⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩],
    ![⟨⟨false,1099109549275⟩,⟨false,1099913853366⟩⟩,
      ⟨⟨true,85420029696⟩,⟨true,85221947258⟩⟩, ⟨⟨false,8253499901⟩,⟨false,8281767144⟩⟩,
      ⟨⟨true,799295036⟩,⟨true,795490863⟩⟩, ⟨⟨false,82387242⟩,⟨false,82875771⟩⟩,
      ⟨⟨true,8512660⟩,⟨true,8450450⟩⟩, ⟨⟨false,905415⟩,⟨false,913229⟩⟩,
      ⟨⟨true,96855⟩,⟨true,95824⟩⟩, ⟨⟨false,10459⟩,⟨false,10642⟩⟩,
      ⟨⟨true,1179⟩,⟨true,1098⟩⟩, ⟨⟨false,100⟩,⟨false,169⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩,
      ⟨⟨true,22⟩,⟨false,46⟩⟩, ⟨⟨true,34⟩,⟨false,34⟩⟩, ⟨⟨true,23⟩,⟨false,45⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,66023875649247⟩,⟨false,66140602439707⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z27D
