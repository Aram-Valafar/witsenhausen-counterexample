import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z41D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526660644685⟩
def d1 : SN := ⟨false,221168829483⟩
def BA : BandData :=
    ⟨⟨true,3888245612715⟩, 130273901157,
    ![⟨⟨false,1096060119460⟩,⟨false,1096531453323⟩⟩,
      ⟨⟨true,62992484653⟩,⟨true,62826754342⟩⟩, ⟨⟨false,6407198654⟩,⟨false,6427295199⟩⟩,
      ⟨⟨true,534134093⟩,⟨true,531445455⟩⟩, ⟨⟨false,57596242⟩,⟨false,57912341⟩⟩,
      ⟨⟨true,5311522⟩,⟨true,5271233⟩⟩, ⟨⟨false,589810⟩,⟨false,594612⟩⟩,
      ⟨⟨true,57192⟩,⟨true,56490⟩⟩, ⟨⟨false,6403⟩,⟨false,6594⟩⟩, ⟨⟨true,707⟩,⟨true,571⟩⟩,
      ⟨⟨false,24⟩,⟨false,153⟩⟩, ⟨⟨true,70⟩,⟨false,59⟩⟩],
    ![⟨⟨false,1099278742480⟩,⟨false,1099744562409⟩⟩,
      ⟨⟨true,63259859002⟩,⟨true,63093494407⟩⟩, ⟨⟨false,6436103936⟩,⟨false,6456292433⟩⟩,
      ⟨⟨true,536793721⟩,⟨true,534091434⟩⟩, ⟨⟨false,57892306⟩,⟨false,58210110⟩⟩,
      ⟨⟨true,5340135⟩,⟨true,5299620⟩⟩, ⟨⟨false,593053⟩,⟨false,597881⟩⟩,
      ⟨⟨true,57516⟩,⟨true,56809⟩⟩, ⟨⟨false,6440⟩,⟨false,6632⟩⟩, ⟨⟨true,710⟩,⟨true,575⟩⟩,
      ⟨⟨false,24⟩,⟨false,154⟩⟩, ⟨⟨true,70⟩,⟨false,59⟩⟩, ⟨⟨true,43⟩,⟨false,85⟩⟩,
      ⟨⟨true,64⟩,⟨false,64⟩⟩, ⟨⟨true,43⟩,⟨false,85⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3888245612715⟩, 133193541087,
    ![⟨⟨false,1094974529269⟩,⟨false,1095786359110⟩⟩,
      ⟨⟨true,85167738171⟩,⟨true,84972042709⟩⟩, ⟨⟨false,8227983839⟩,⟨false,8255877757⟩⟩,
      ⟨⟨true,797139888⟩,⟨true,793387352⟩⟩, ⟨⟨false,82164243⟩,⟨false,82646108⟩⟩,
      ⟨⟨true,8492175⟩,⟨true,8430808⟩⟩, ⟨⟨false,903291⟩,⟨false,911002⟩⟩,
      ⟨⟨true,96652⟩,⟨true,95634⟩⟩, ⟨⟨false,10439⟩,⟨false,10620⟩⟩,
      ⟨⟨true,1177⟩,⟨true,1097⟩⟩, ⟨⟨false,100⟩,⟨false,169⟩⟩, ⟨⟨true,46⟩,⟨false,22⟩⟩],
    ![⟨⟨false,1099108211389⟩,⟨false,1099915192233⟩⟩,
      ⟨⟨true,85566893606⟩,⟨true,85370268917⟩⟩, ⟨⟨false,8269226240⟩,⟨false,8297267572⟩⟩,
      ⟨⟨true,801393214⟩,⟨true,797619577⟩⟩, ⟨⟨false,82617720⟩,⟨false,83102410⟩⟩,
      ⟨⟨true,8540575⟩,⟨true,8478836⟩⟩, ⟨⟨false,908545⟩,⟨false,916305⟩⟩,
      ⟨⟨true,97225⟩,⟨true,96202⟩⟩, ⟨⟨false,10501⟩,⟨false,10683⟩⟩,
      ⟨⟨true,1184⟩,⟨true,1103⟩⟩, ⟨⟨false,100⟩,⟨false,170⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩,
      ⟨⟨true,22⟩,⟨false,46⟩⟩, ⟨⟨true,34⟩,⟨false,34⟩⟩, ⟨⟨true,23⟩,⟨false,45⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,67024247285055⟩,⟨false,67142919977641⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z41D
