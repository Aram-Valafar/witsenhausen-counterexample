import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z95D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526545146283⟩
def d1 : SN := ⟨false,221533165938⟩
def BA : BandData :=
    ⟨⟨true,3894727527186⟩, 130333714718,
    ![⟨⟨false,1096032854017⟩,⟨false,1096511700943⟩⟩,
      ⟨⟨true,63743826364⟩,⟨true,63571448213⟩⟩, ⟨⟨false,6453554987⟩,⟨false,6474667276⟩⟩,
      ⟨⟨true,541740646⟩,⟨true,538921564⟩⟩, ⟨⟨false,58173693⟩,⟨false,58506742⟩⟩,
      ⟨⟨true,5395369⟩,⟨true,5353028⟩⟩, ⟨⟨false,596716⟩,⟨false,601771⟩⟩,
      ⟨⟨true,58163⟩,⟨true,57432⟩⟩, ⟨⟨false,6489⟩,⟨false,6680⟩⟩, ⟨⟨true,718⟩,⟨true,583⟩⟩,
      ⟨⟨false,26⟩,⟨false,153⟩⟩, ⟨⟨true,69⟩,⟨false,58⟩⟩],
    ![⟨⟨false,1099275190558⟩,⟨false,1099748115848⟩⟩,
      ⟨⟨true,64014980238⟩,⟨true,63841970408⟩⟩, ⟨⟨false,6482753051⟩,⟨false,6503959378⟩⟩,
      ⟨⟨true,544442000⟩,⟨true,541608873⟩⟩, ⟨⟨false,58473258⟩,⟨false,58808067⟩⟩,
      ⟨⟨true,5424470⟩,⟨true,5381890⟩⟩, ⟨⟨false,600001⟩,⟨false,605084⟩⟩,
      ⟨⟨true,58493⟩,⟨true,57757⟩⟩, ⟨⟨false,6525⟩,⟨false,6717⟩⟩, ⟨⟨true,721⟩,⟨true,585⟩⟩,
      ⟨⟨false,26⟩,⟨false,154⟩⟩, ⟨⟨true,69⟩,⟨false,58⟩⟩, ⟨⟨true,42⟩,⟨false,84⟩⟩,
      ⟨⟨true,63⟩,⟨false,63⟩⟩, ⟨⟨true,42⟩,⟨false,84⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3894727527186⟩, 133311279663,
    ![⟨⟨false,1094938165568⟩,⟨false,1095762557182⟩⟩,
      ⟨⟨true,85730609840⟩,⟨true,85533782328⟩⟩, ⟨⟨false,8287840969⟩,⟨false,8315946618⟩⟩,
      ⟨⟨true,805272602⟩,⟨true,801487714⟩⟩, ⟨⟨false,83043188⟩,⟨false,83529901⟩⟩,
      ⟨⟨true,8601044⟩,⟨true,8539007⟩⟩, ⟨⟨false,915243⟩,⟨false,923047⟩⟩,
      ⟨⟨true,98103⟩,⟨true,97075⟩⟩, ⟨⟨false,10600⟩,⟨false,10781⟩⟩,
      ⟨⟨true,1196⟩,⟨true,1116⟩⟩, ⟨⟨false,102⟩,⟨false,171⟩⟩, ⟨⟨true,46⟩,⟨false,21⟩⟩],
    ![⟨⟨false,1099101888173⟩,⟨false,1099921520128⟩⟩,
      ⟨⟨true,86133849613⟩,⟨true,85936068508⟩⟩, ⟨⟨false,8329524065⟩,⟨false,8357780173⟩⟩,
      ⟨⟨true,809580574⟩,⟨true,805774197⟩⟩, ⟨⟨false,83502658⟩,⟨false,83992248⟩⟩,
      ⟨⟨true,8650172⟩,⟨true,8587758⟩⟩, ⟨⟨false,920578⟩,⟨false,928430⟩⟩,
      ⟨⟨true,98686⟩,⟨true,97652⟩⟩, ⟨⟨false,10663⟩,⟨false,10847⟩⟩,
      ⟨⟨true,1203⟩,⟨true,1124⟩⟩, ⟨⟨false,103⟩,⟨false,171⟩⟩, ⟨⟨true,46⟩,⟨false,21⟩⟩,
      ⟨⟨true,22⟩,⟨false,45⟩⟩, ⟨⟨true,33⟩,⟨false,33⟩⟩, ⟨⟨true,22⟩,⟨false,44⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,71041864514459⟩,⟨false,71168719387441⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z95D
