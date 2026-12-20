import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z20D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,3610891628765⟩
def d1 : SN := ⟨false,205599484821⟩
def BA : BandData :=
    ⟨⟨true,3611757141040⟩, 128657323548,
    ![⟨⟨false,1096706766936⟩,⟨false,1097594645364⟩⟩, ⟨⟨true,673964863⟩,⟨true,513640098⟩⟩,
      ⟨⟨false,4706841160⟩,⟨false,4718338144⟩⟩, ⟨⟨true,5712036⟩,⟨true,3704047⟩⟩,
      ⟨⟨false,37588950⟩,⟨false,37752510⟩⟩, ⟨⟨true,59398⟩,⟨true,30478⟩⟩,
      ⟨⟨false,361204⟩,⟨false,363812⟩⟩, ⟨⟨true,726⟩,⟨true,213⟩⟩,
      ⟨⟨false,3758⟩,⟨false,3891⟩⟩, ⟨⟨true,59⟩,⟨false,49⟩⟩, ⟨⟨false,2⟩,⟨false,107⟩⟩,
      ⟨⟨true,52⟩,⟨false,52⟩⟩],
    ![⟨⟨false,1099068352535⟩,⟨false,1099955081798⟩⟩, ⟨⟨true,676463866⟩,⟨true,515860233⟩⟩,
      ⟨⟨false,4725700422⟩,⟨false,4737240338⟩⟩, ⟨⟨true,5739915⟩,⟨true,3721223⟩⟩,
      ⟨⟨false,37770244⟩,⟨false,37934679⟩⟩, ⟨⟨true,59719⟩,⟨true,30626⟩⟩,
      ⟨⟨false,363112⟩,⟨false,365735⟩⟩, ⟨⟨true,731⟩,⟨true,213⟩⟩,
      ⟨⟨false,3779⟩,⟨false,3911⟩⟩, ⟨⟨true,58⟩,⟨false,49⟩⟩, ⟨⟨false,3⟩,⟨false,108⟩⟩,
      ⟨⟨true,52⟩,⟨false,52⟩⟩, ⟨⟨true,35⟩,⟨false,69⟩⟩, ⟨⟨true,52⟩,⟨false,52⟩⟩,
      ⟨⟨true,35⟩,⟨false,69⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3611757141040⟩, 129123846596,
    ![⟨⟨false,1096426698905⟩,⟨false,1097403593274⟩⟩,
      ⟨⟨true,34757144980⟩,⟨true,34628009403⟩⟩, ⟨⟨false,5174385209⟩,⟨false,5190696700⟩⟩,
      ⟨⟨true,280121998⟩,⟨true,278118042⟩⟩, ⟨⟨false,42873988⟩,⟨false,43117037⟩⟩,
      ⟨⟨true,2700286⟩,⟨true,2668638⟩⟩, ⟨⟨false,419432⟩,⟨false,423284⟩⟩,
      ⟨⟨true,28445⟩,⟨true,27875⟩⟩, ⟨⟨false,4416⟩,⟨false,4556⟩⟩, ⟨⟨true,361⟩,⟨true,262⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099023921839⟩,⟨false,1099999550139⟩⟩,
      ⟨⟨true,34897292161⟩,⟨true,34767654909⟩⟩, ⟨⟨false,5195898827⟩,⟨false,5212284129⟩⟩,
      ⟨⟨true,281473426⟩,⟨true,279458126⟩⟩, ⟨⟨false,43084498⟩,⟨false,43329003⟩⟩,
      ⟨⟨true,2714506⟩,⟨true,2682659⟩⟩, ⟨⟨false,421667⟩,⟨false,425544⟩⟩,
      ⟨⟨true,28602⟩,⟨true,28030⟩⟩, ⟨⟨false,4441⟩,⟨false,4582⟩⟩, ⟨⟨true,362⟩,⟨true,264⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,2379741192736⟩,⟨false,2388761541525⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z20D
