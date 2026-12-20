import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z35D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526650114942⟩
def d1 : SN := ⟨false,221128271031⟩
def BA : BandData :=
    ⟨⟨true,3887529112294⟩, 130267618256,
    ![⟨⟨false,1096063033167⟩,⟨false,1096533732190⟩⟩,
      ⟨⟨true,62908896788⟩,⟨true,62743362723⟩⟩, ⟨⟨false,6402041360⟩,⟨false,6422099595⟩⟩,
      ⟨⟨true,533293825⟩,⟨true,530610175⟩⟩, ⟨⟨false,57532011⟩,⟨false,57847402⟩⟩,
      ⟨⟨true,5302302⟩,⟨true,5262102⟩⟩, ⟨⟨false,589045⟩,⟨false,593835⟩⟩,
      ⟨⟨true,57086⟩,⟨true,56386⟩⟩, ⟨⟨false,6395⟩,⟨false,6586⟩⟩, ⟨⟨true,706⟩,⟨true,569⟩⟩,
      ⟨⟨false,24⟩,⟨false,153⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩],
    ![⟨⟨false,1099279054725⟩,⟨false,1099744250032⟩⟩,
      ⟨⟨true,63175850499⟩,⟨true,63009683357⟩⟩, ⟨⟨false,6430914368⟩,⟨false,6451064331⟩⟩,
      ⟨⟨true,535948835⟩,⟨true,533251568⟩⟩, ⟨⟨false,57827691⟩,⟨false,58144779⟩⟩,
      ⟨⟨true,5330865⟩,⟨true,5290436⟩⟩, ⟨⟨false,592280⟩,⟨false,597097⟩⟩,
      ⟨⟨true,57410⟩,⟨true,56705⟩⟩, ⟨⟨false,6431⟩,⟨false,6623⟩⟩, ⟨⟨true,709⟩,⟨true,574⟩⟩,
      ⟨⟨false,24⟩,⟨false,154⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩, ⟨⟨true,43⟩,⟨false,85⟩⟩,
      ⟨⟨true,64⟩,⟨false,64⟩⟩, ⟨⟨true,43⟩,⟨false,85⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3887529112294⟩, 133180939287,
    ![⟨⟨false,1094978404767⟩,⟨false,1095789152548⟩⟩,
      ⟨⟨true,85105288446⟩,⟨true,84908963184⟩⟩, ⟨⟨false,8221290206⟩,⟨false,8249281313⟩⟩,
      ⟨⟨true,796246445⟩,⟨true,792480796⟩⟩, ⟨⟨false,82066052⟩,⟨false,82549564⟩⟩,
      ⟨⟨true,8480283⟩,⟨true,8418714⟩⟩, ⟨⟨false,901956⟩,⟨false,909692⟩⟩,
      ⟨⟨true,96494⟩,⟨true,95474⟩⟩, ⟨⟨false,10421⟩,⟨false,10602⟩⟩,
      ⟨⟨true,1175⟩,⟨true,1094⟩⟩, ⟨⟨false,99⟩,⟨false,169⟩⟩, ⟨⟨true,46⟩,⟨false,22⟩⟩],
    ![⟨⟨false,1099108785387⟩,⟨false,1099914617814⟩⟩,
      ⟨⟨true,85503989711⟩,⟨true,85306740541⟩⟩, ⟨⟨false,8262483919⟩,⟨false,8290622116⟩⟩,
      ⟨⟨true,800493748⟩,⟨true,796707011⟩⟩, ⟨⟨false,82518866⟩,⟨false,83005204⟩⟩,
      ⟨⟨true,8528601⟩,⟨true,8466661⟩⟩, ⟨⟨false,907203⟩,⟨false,914986⟩⟩,
      ⟨⟨true,97067⟩,⟨true,96041⟩⟩, ⟨⟨false,10483⟩,⟨false,10666⟩⟩,
      ⟨⟨true,1182⟩,⟨true,1101⟩⟩, ⟨⟨false,100⟩,⟨false,170⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩,
      ⟨⟨true,22⟩,⟨false,46⟩⟩, ⟨⟨true,34⟩,⟨false,34⟩⟩, ⟨⟨true,23⟩,⟨false,45⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,66593488596067⟩,⟨false,66711323034089⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z35D
