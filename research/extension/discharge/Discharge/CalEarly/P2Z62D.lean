import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z62D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526660650975⟩
def d1 : SN := ⟨false,221310664436⟩
def BA : BandData :=
    ⟨⟨true,3890759222265⟩, 130296609924,
    ![⟨⟨false,1096049678448⟩,⟨false,1096523662210⟩⟩,
      ⟨⟨true,63285049554⟩,⟨true,63117454323⟩⟩, ⟨⟨false,6425218555⟩,⟨false,6445610581⟩⟩,
      ⟨⟨true,537085731⟩,⟨true,534359093⟩⟩, ⟨⟨false,57820624⟩,⟨false,58141733⟩⟩,
      ⟨⟨true,5343982⟩,⟨true,5303090⟩⟩, ⟨⟨false,592495⟩,⟨false,597370⟩⟩,
      ⟨⟨true,57568⟩,⟨true,56857⟩⟩, ⟨⟨false,6436⟩,⟨false,6626⟩⟩, ⟨⟨true,709⟩,⟨true,576⟩⟩,
      ⟨⟨false,25⟩,⟨false,153⟩⟩, ⟨⟨true,69⟩,⟨false,59⟩⟩],
    ![⟨⟨false,1099277470650⟩,⟨false,1099745834780⟩⟩,
      ⟨⟨true,63553894548⟩,⟨true,63385664089⟩⟩, ⟨⟨false,6454237205⟩,⟨false,6474721989⟩⟩,
      ⟨⟨true,539761547⟩,⟨true,537021126⟩⟩, ⟨⟨false,58118041⟩,⟨false,58440878⟩⟩,
      ⟨⟨true,5372785⟩,⟨true,5331661⟩⟩, ⟨⟨false,595753⟩,⟨false,600656⟩⟩,
      ⟨⟨true,57891⟩,⟨true,57179⟩⟩, ⟨⟨false,6473⟩,⟨false,6666⟩⟩, ⟨⟨true,713⟩,⟨true,579⟩⟩,
      ⟨⟨false,25⟩,⟨false,154⟩⟩, ⟨⟨true,69⟩,⟨false,59⟩⟩, ⟨⟨true,43⟩,⟨false,85⟩⟩,
      ⟨⟨true,64⟩,⟨false,64⟩⟩, ⟨⟨true,43⟩,⟨false,85⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3890759222265⟩, 133238637818,
    ![⟨⟨false,1094960622432⟩,⟨false,1095776912027⟩⟩,
      ⟨⟨true,85386664318⟩,⟨true,85191533635⟩⟩, ⟨⟨false,8251305938⟩,⟨false,8279121317⟩⟩,
      ⟨⟨true,800287564⟩,⟨true,796544744⟩⟩, ⟨⟨false,82506384⟩,⟨false,82987217⟩⟩,
      ⟨⟨true,8534195⟩,⟨true,8472939⟩⟩, ⟨⟨false,907941⟩,⟨false,915642⟩⟩,
      ⟨⟨true,97211⟩,⟨true,96195⟩⟩, ⟨⟨false,10500⟩,⟨false,10683⟩⟩,
      ⟨⟨true,1184⟩,⟨true,1104⟩⟩, ⟨⟨false,101⟩,⟨false,170⟩⟩, ⟨⟨true,46⟩,⟨false,21⟩⟩],
    ![⟨⟨false,1099105922658⟩,⟨false,1099917482649⟩⟩,
      ⟨⟨true,85787408060⟩,⟨true,85591335203⟩⟩, ⟨⟨false,8292719181⟩,⟨false,8320683137⟩⟩,
      ⟨⟨true,804562059⟩,⟨true,800798024⟩⟩, ⟨⟨false,82962187⟩,⟨false,83445855⟩⟩,
      ⟨⟨true,8582876⟩,⟨true,8521246⟩⟩, ⟨⟨false,913227⟩,⟨false,920975⟩⟩,
      ⟨⟨true,97788⟩,⟨true,96765⟩⟩, ⟨⟨false,10564⟩,⟨false,10747⟩⟩,
      ⟨⟨true,1191⟩,⟨true,1111⟩⟩, ⟨⟨false,101⟩,⟨false,171⟩⟩, ⟨⟨true,46⟩,⟨false,21⟩⟩,
      ⟨⟨true,22⟩,⟨false,46⟩⟩, ⟨⟨true,34⟩,⟨false,33⟩⟩, ⟨⟨true,23⟩,⟨false,45⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,68556182291850⟩,⟨false,68677918931565⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z62D
