import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z96D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526539447374⟩
def d1 : SN := ⟨false,221539901014⟩
def BA : BandData :=
    ⟨⟨true,3894848127783⟩, 130334848557,
    ![⟨⟨false,1096032342322⟩,⟨false,1096511337450⟩⟩,
      ⟨⟨true,63757693013⟩,⟨true,63585169850⟩⟩, ⟨⟨false,6454416487⟩,⟨false,6475550668⟩⟩,
      ⟨⟨true,541881722⟩,⟨true,539059829⟩⟩, ⟨⟨false,58184441⟩,⟨false,58517851⟩⟩,
      ⟨⟨true,5396927⟩,⟨true,5354544⟩⟩, ⟨⟨false,596845⟩,⟨false,601906⟩⟩,
      ⟨⟨true,58182⟩,⟨true,57451⟩⟩, ⟨⟨false,6491⟩,⟨false,6682⟩⟩, ⟨⟨true,718⟩,⟨true,583⟩⟩,
      ⟨⟨false,26⟩,⟨false,153⟩⟩, ⟨⟨true,69⟩,⟨false,58⟩⟩],
    ![⟨⟨false,1099275121046⟩,⟨false,1099748185390⟩⟩,
      ⟨⟨true,64028916859⟩,⟨true,63855762123⟩⟩, ⟨⟨false,6483620011⟩,⟨false,6504848271⟩⟩,
      ⟨⟨true,544583852⟩,⟨true,541747903⟩⟩, ⟨⟨false,58484068⟩,⟨false,58819246⟩⟩,
      ⟨⟨true,5426035⟩,⟨true,5383417⟩⟩, ⟨⟨false,600129⟩,⟨false,605217⟩⟩,
      ⟨⟨true,58510⟩,⟨true,57774⟩⟩, ⟨⟨false,6528⟩,⟨false,6720⟩⟩, ⟨⟨true,721⟩,⟨true,585⟩⟩,
      ⟨⟨false,26⟩,⟨false,154⟩⟩, ⟨⟨true,69⟩,⟨false,58⟩⟩, ⟨⟨true,42⟩,⟨false,84⟩⟩,
      ⟨⟨true,63⟩,⟨false,63⟩⟩, ⟨⟨true,42⟩,⟨false,84⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3894848127783⟩, 133313491612,
    ![⟨⟨false,1094937483579⟩,⟨false,1095762122014⟩⟩,
      ⟨⟨true,85741005912⟩,⟨true,85544126594⟩⟩, ⟨⟨false,8288949719⟩,⟨false,8317064231⟩⟩,
      ⟨⟨true,805423849⟩,⟨true,801637673⟩⟩, ⟨⟨false,83059509⟩,⟨false,83546400⟩⟩,
      ⟨⟨true,8603076⟩,⟨true,8541016⟩⟩, ⟨⟨false,915465⟩,⟨false,923272⟩⟩,
      ⟨⟨true,98130⟩,⟨true,97101⟩⟩, ⟨⟨false,10603⟩,⟨false,10784⟩⟩,
      ⟨⟨true,1196⟩,⟨true,1117⟩⟩, ⟨⟨false,102⟩,⟨false,171⟩⟩, ⟨⟨true,46⟩,⟨false,21⟩⟩],
    ![⟨⟨false,1099101765256⟩,⟨false,1099921643136⟩⟩,
      ⟨⟨true,86144321413⟩,⟨true,85946488155⟩⟩, ⟨⟨false,8330641016⟩,⟨false,8358906049⟩⟩,
      ⟨⟨true,809732838⟩,⟨true,805925166⟩⟩, ⟨⟨false,83519091⟩,⟨false,84008859⟩⟩,
      ⟨⟨true,8652218⟩,⟨true,8589780⟩⟩, ⟨⟨false,920802⟩,⟨false,928658⟩⟩,
      ⟨⟨true,98714⟩,⟨true,97678⟩⟩, ⟨⟨false,10666⟩,⟨false,10849⟩⟩,
      ⟨⟨true,1203⟩,⟨true,1124⟩⟩, ⟨⟨false,103⟩,⟨false,171⟩⟩, ⟨⟨true,46⟩,⟨false,21⟩⟩,
      ⟨⟨true,22⟩,⟨false,45⟩⟩, ⟨⟨true,33⟩,⟨false,33⟩⟩, ⟨⟨true,22⟩,⟨false,44⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,71118720077047⟩,⟨false,71245733637092⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z96D
