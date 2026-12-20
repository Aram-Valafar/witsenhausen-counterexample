import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z90D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526571703119⟩
def d1 : SN := ⟨false,221499483987⟩
def BA : BandData :=
    ⟨⟨true,3894124831575⟩, 130328053866,
    ![⟨⟨false,1096035410887⟩,⟨false,1096513517358⟩⟩,
      ⟨⟨true,63674461650⟩,⟨true,63502808507⟩⟩, ⟨⟨false,6449249971⟩,⟨false,6470252859⟩⟩,
      ⟨⟨true,541035275⟩,⟨true,538230251⟩⟩, ⟨⟨false,58120004⟩,⟨false,58451235⟩⟩,
      ⟨⟨true,5387571⟩,⟨true,5345452⟩⟩, ⟨⟨false,596074⟩,⟨false,601102⟩⟩,
      ⟨⟨true,58072⟩,⟨true,57345⟩⟩, ⟨⟨false,6481⟩,⟨false,6673⟩⟩, ⟨⟨true,715⟩,⟨true,582⟩⟩,
      ⟨⟨false,26⟩,⟨false,153⟩⟩, ⟨⟨true,69⟩,⟨false,58⟩⟩],
    ![⟨⟨false,1099275537792⟩,⟨false,1099747768465⟩⟩,
      ⟨⟨true,63945265664⟩,⟨true,63772980304⟩⟩, ⟨⟨false,6478420748⟩,⟨false,6499517481⟩⟩,
      ⟨⟨true,543732753⟩,⟨true,540913727⟩⟩, ⟨⟨false,58419237⟩,⟨false,58752229⟩⟩,
      ⟨⟨true,5416626⟩,⟨true,5374271⟩⟩, ⟨⟨false,599353⟩,⟨false,604408⟩⟩,
      ⟨⟨true,58400⟩,⟨true,57668⟩⟩, ⟨⟨false,6518⟩,⟨false,6710⟩⟩, ⟨⟨true,720⟩,⟨true,585⟩⟩,
      ⟨⟨false,26⟩,⟨false,153⟩⟩, ⟨⟨true,69⟩,⟨false,58⟩⟩, ⟨⟨true,42⟩,⟨false,84⟩⟩,
      ⟨⟨true,63⟩,⟨false,63⟩⟩, ⟨⟨true,42⟩,⟨false,84⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3894124831575⟩, 133300229293,
    ![⟨⟨false,1094941574265⟩,⟨false,1095764732884⟩⟩,
      ⟨⟨true,85678606079⟩,⟨true,85482037320⟩⟩, ⟨⟨false,8282298663⟩,⟨false,8310360039⟩⟩,
      ⟨⟨true,804516539⟩,⟨true,800738069⟩⟩, ⟨⟨false,82961638⟩,⟨false,83447451⟩⟩,
      ⟨⟨true,8590890⟩,⟨true,8528971⟩⟩, ⟨⟨false,914132⟩,⟨false,921921⟩⟩,
      ⟨⟨true,97967⟩,⟨true,96941⟩⟩, ⟨⟨false,10584⟩,⟨false,10766⟩⟩,
      ⟨⟨true,1194⟩,⟨true,1115⟩⟩, ⟨⟨false,102⟩,⟨false,170⟩⟩, ⟨⟨true,46⟩,⟨false,21⟩⟩],
    ![⟨⟨false,1099102502157⟩,⟨false,1099920905686⟩⟩,
      ⟨⟨true,86081467295⟩,⟨true,85883946673⟩⟩, ⟨⟨false,8323940760⟩,⟨false,8352152310⟩⟩,
      ⟨⟨true,808819424⟩,⟨true,805019507⟩⟩, ⟨⟨false,83420551⟩,⟨false,83909234⟩⟩,
      ⟨⟨true,8639949⟩,⟨true,8577654⟩⟩, ⟨⟨false,919460⟩,⟨false,927296⟩⟩,
      ⟨⟨true,98550⟩,⟨true,97517⟩⟩, ⟨⟨false,10649⟩,⟨false,10831⟩⟩,
      ⟨⟨true,1202⟩,⟨true,1121⟩⟩, ⟨⟨false,103⟩,⟨false,171⟩⟩, ⟨⟨true,46⟩,⟨false,21⟩⟩,
      ⟨⟨true,22⟩,⟨false,45⟩⟩, ⟨⟨true,33⟩,⟨false,33⟩⟩, ⟨⟨true,22⟩,⟨false,44⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,70658954691911⟩,⟨false,70785019250773⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z90D
