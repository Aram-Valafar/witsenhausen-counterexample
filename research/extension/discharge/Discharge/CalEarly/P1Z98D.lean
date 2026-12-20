import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z98D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929376500625⟩
def d1 : SN := ⟨false,211215072910⟩
def BA : BandData :=
    ⟨⟨true,3711722135875⟩, 129101424528,
    ![⟨⟨false,1096820951537⟩,⟨false,1096998587714⟩⟩,
      ⟨⟨true,35087956723⟩,⟨true,35028730078⟩⟩, ⟨⟨false,5189268486⟩,⟨false,5196574128⟩⟩,
      ⟨⟨true,282708423⟩,⟨true,281618721⟩⟩, ⟨⟨false,43046919⟩,⟨false,43182214⟩⟩,
      ⟨⟨true,2723983⟩,⟨true,2704564⟩⟩, ⟨⟨false,421451⟩,⟨false,423925⟩⟩,
      ⟨⟨true,28679⟩,⟨true,28275⟩⟩, ⟨⟨false,4441⟩,⟨false,4561⟩⟩, ⟨⟨true,362⟩,⟨true,268⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,43⟩⟩],
    ![⟨⟨false,1099423563135⟩,⟨false,1099599699471⟩⟩,
      ⟨⟨true,35229535550⟩,⟨true,35169994530⟩⟩, ⟨⟨false,5210856794⟩,⟨false,5218206235⟩⟩,
      ⟨⟨true,284072855⟩,⟨true,282975690⟩⟩, ⟨⟨false,43258333⟩,⟨false,43394610⟩⟩,
      ⟨⟨true,2738328⟩,⟨true,2718768⟩⟩, ⟨⟨false,423698⟩,⟨false,426188⟩⟩,
      ⟨⟨true,28838⟩,⟨true,28432⟩⟩, ⟨⟨false,4466⟩,⟨false,4588⟩⟩, ⟨⟨true,364⟩,⟨true,270⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,43⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3711722135875⟩, 130298695241,
    ![⟨⟨false,1095983537709⟩,⟨false,1096555979212⟩⟩,
      ⟨⟨true,63808942659⟩,⟨true,63712345329⟩⟩, ⟨⟨false,6462363901⟩,⟨false,6476094278⟩⟩,
      ⟨⟨true,542077279⟩,⟨true,540200255⟩⟩, ⟨⟨false,58253351⟩,⟨false,58503863⟩⟩,
      ⟨⟨true,5396398⟩,⟨true,5362928⟩⟩, ⟨⟨false,597106⟩,⟨false,601521⟩⟩,
      ⟨⟨true,58123⟩,⟨true,57500⟩⟩, ⟨⟨false,6509⟩,⟨false,6640⟩⟩, ⟨⟨true,686⟩,⟨true,616⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099224199023⟩,⟨false,1099799131687⟩⟩,
      ⟨⟨true,64080526153⟩,⟨true,63983247879⟩⟩, ⟨⟨false,6491578868⟩,⟨false,6505408010⟩⟩,
      ⟨⟨true,544781262⟩,⟨true,542890412⟩⟩, ⟨⟨false,58552899⟩,⟨false,58805274⟩⟩,
      ⟨⟨true,5425511⟩,⟨true,5391790⟩⟩, ⟨⟨false,600385⟩,⟨false,604830⟩⟩,
      ⟨⟨true,58451⟩,⟨true,57825⟩⟩, ⟨⟨false,6547⟩,⟨false,6678⟩⟩, ⟨⟨true,689⟩,⟨true,619⟩⟩,
      ⟨⟨false,50⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩, ⟨⟨true,21⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,21⟩,⟨false,42⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11727086010268⟩,⟨false,11735892275837⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z98D
