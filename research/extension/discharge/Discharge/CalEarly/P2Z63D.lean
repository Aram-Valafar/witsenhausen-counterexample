import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z63D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526659223224⟩
def d1 : SN := ⟨false,221317413805⟩
def BA : BandData :=
    ⟨⟨true,3890879144886⟩, 130297725455,
    ![⟨⟨false,1096049170400⟩,⟨false,1096523300712⟩⟩,
      ⟨⟨true,63298985490⟩,⟨true,63131245348⟩⟩, ⟨⟨false,6426074572⟩,⟨false,6446488368⟩⟩,
      ⟨⟨true,537226771⟩,⟨true,534497344⟩⟩, ⟨⟨false,57831276⟩,⟨false,58152749⟩⟩,
      ⟨⟨true,5345538⟩,⟨true,5304601⟩⟩, ⟨⟨false,592623⟩,⟨false,597504⟩⟩,
      ⟨⟨true,57586⟩,⟨true,56875⟩⟩, ⟨⟨false,6438⟩,⟨false,6628⟩⟩, ⟨⟨true,710⟩,⟨true,576⟩⟩,
      ⟨⟨false,25⟩,⟨false,153⟩⟩, ⟨⟨true,69⟩,⟨false,59⟩⟩],
    ![⟨⟨false,1099277401972⟩,⟨false,1099745903487⟩⟩,
      ⟨⟨true,63567900443⟩,⟨true,63399525181⟩⟩, ⟨⟨false,6455098634⟩,⟨false,6475605225⟩⟩,
      ⟨⟨true,539903363⟩,⟨true,537160142⟩⟩, ⟨⟨false,58128762⟩,⟨false,58451957⟩⟩,
      ⟨⟨true,5374350⟩,⟨true,5333180⟩⟩, ⟨⟨false,595880⟩,⟨false,600791⟩⟩,
      ⟨⟨true,57910⟩,⟨true,57197⟩⟩, ⟨⟨false,6475⟩,⟨false,6666⟩⟩, ⟨⟨true,714⟩,⟨true,580⟩⟩,
      ⟨⟨false,25⟩,⟨false,154⟩⟩, ⟨⟨true,69⟩,⟨false,59⟩⟩, ⟨⟨true,43⟩,⟨false,85⟩⟩,
      ⟨⟨true,64⟩,⟨false,64⟩⟩, ⟨⟨true,43⟩,⟨false,85⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3890879144886⟩, 133240829070,
    ![⟨⟨false,1094959943275⟩,⟨false,1095776477181⟩⟩,
      ⟨⟨true,85397111971⟩,⟨true,85201930127⟩⟩, ⟨⟨false,8252411514⟩,⟨false,8280235640⟩⟩,
      ⟨⟨true,800438455⟩,⟨true,796694367⟩⟩, ⟨⟨false,82522600⟩,⟨false,83003611⟩⟩,
      ⟨⟨true,8536215⟩,⟨true,8474934⟩⟩, ⟨⟨false,908160⟩,⟨false,915865⟩⟩,
      ⟨⟨true,97238⟩,⟨true,96222⟩⟩, ⟨⟨false,10504⟩,⟨false,10686⟩⟩,
      ⟨⟨true,1185⟩,⟨true,1104⟩⟩, ⟨⟨false,100⟩,⟨false,170⟩⟩, ⟨⟨true,46⟩,⟨false,21⟩⟩],
    ![⟨⟨false,1099105801040⟩,⟨false,1099917604357⟩⟩,
      ⟨⟨true,85797931266⟩,⟨true,85601806902⟩⟩, ⟨⟨false,8293832909⟩,⟨false,8321805671⟩⟩,
      ⟨⟨true,804713959⟩,⟨true,800948652⟩⟩, ⟨⟨false,82978513⟩,⟨false,83462362⟩⟩,
      ⟨⟨true,8584909⟩,⟨true,8523256⟩⟩, ⟨⟨false,913449⟩,⟨false,921200⟩⟩,
      ⟨⟨true,97815⟩,⟨true,96792⟩⟩, ⟨⟨false,10567⟩,⟨false,10750⟩⟩,
      ⟨⟨true,1192⟩,⟨true,1111⟩⟩, ⟨⟨false,101⟩,⟨false,171⟩⟩, ⟨⟨true,46⟩,⟨false,21⟩⟩,
      ⟨⟨true,22⟩,⟨false,46⟩⟩, ⟨⟨true,34⟩,⟨false,33⟩⟩, ⟨⟨true,23⟩,⟨false,45⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,68630084551242⟩,⟨false,68751972955550⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z63D
