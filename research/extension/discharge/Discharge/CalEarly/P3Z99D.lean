import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z99D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553526540551⟩
def d1 : SN := ⟨false,233694215171⟩
def BA : BandData :=
    ⟨⟨true,4142074363663⟩, 133297449000,
    ![⟨⟨false,1095072280967⟩,⟨false,1095630753948⟩⟩,
      ⟨⟨true,85687920714⟩,⟨true,85521705384⟩⟩, ⟨⟨false,8287627140⟩,⟨false,8311199259⟩⟩,
      ⟨⟨true,804660349⟩,⟨true,801489168⟩⟩, ⟨⟨false,83058874⟩,⟨false,83460905⟩⟩,
      ⟨⟨true,8592632⟩,⟨true,8541823⟩⟩, ⟨⟨false,915754⟩,⟨false,922113⟩⟩,
      ⟨⟨true,98018⟩,⟨true,97123⟩⟩, ⟨⟨false,10583⟩,⟨false,10806⟩⟩,
      ⟨⟨true,1226⟩,⟨true,1083⟩⟩, ⟨⟨false,78⟩,⟨false,212⟩⟩, ⟨⟨true,78⟩,⟨false,55⟩⟩],
    ![⟨⟨false,1099235700179⟩,⟨false,1099787624636⟩⟩,
      ⟨⟨true,86090875499⟩,⟨true,85923970033⟩⟩, ⟨⟨false,8329315692⟩,⟨false,8353000613⟩⟩,
      ⟨⟨true,808964359⟩,⟨true,805776807⟩⟩, ⟨⟨false,83518584⟩,⟨false,83922798⟩⟩,
      ⟨⟨true,8641706⟩,⟨true,8590609⟩⟩, ⟨⟨false,921095⟩,⟨false,927488⟩⟩,
      ⟨⟨true,98600⟩,⟨true,97700⟩⟩, ⟨⟨false,10649⟩,⟨false,10870⟩⟩,
      ⟨⟨true,1234⟩,⟨true,1091⟩⟩, ⟨⟨false,79⟩,⟨false,213⟩⟩, ⟨⟨true,78⟩,⟨false,55⟩⟩,
      ⟨⟨true,44⟩,⟨false,88⟩⟩, ⟨⟨true,66⟩,⟨false,66⟩⟩, ⟨⟨true,44⟩,⟨false,88⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4142074363663⟩, 128554358349,
    ![⟨⟨false,1094022546854⟩,⟨false,1096163906752⟩⟩,
      ⟨⟨true,93346167347⟩,⟨true,92987319158⟩⟩, ⟨⟨false,8792392801⟩,⟨false,8840266294⟩⟩,
      ⟨⟨true,858652399⟩,⟨true,852620057⟩⟩, ⟨⟨false,85379203⟩,⟨false,86115595⟩⟩,
      ⟨⟨true,8741279⟩,⟨true,8652749⟩⟩, ⟨⟨false,892496⟩,⟨false,903062⟩⟩,
      ⟨⟨true,93946⟩,⟨true,92646⟩⟩, ⟨⟨false,9711⟩,⟨false,9918⟩⟩, ⟨⟨true,1074⟩,⟨true,993⟩⟩,
      ⟨⟨false,86⟩,⟨false,151⟩⟩, ⟨⟨true,43⟩,⟨false,22⟩⟩],
    ![⟨⟨false,1098443849235⟩,⟨false,1100580444286⟩⟩,
      ⟨⟨true,93775910179⟩,⟨true,93415388017⟩⟩, ⟨⟨false,8835260598⟩,⟨false,8883370383⟩⟩,
      ⟨⟨true,863028060⟩,⟨true,856964731⟩⟩, ⟨⟨false,85827367⟩,⟨false,86567659⟩⟩,
      ⟨⟨true,8788297⟩,⟨true,8699286⟩⟩, ⟨⟨false,897387⟩,⟨false,908011⟩⟩,
      ⟨⟨true,94469⟩,⟨true,93162⟩⟩, ⟨⟨false,9766⟩,⟨false,9974⟩⟩, ⟨⟨true,1080⟩,⟨true,999⟩⟩,
      ⟨⟨false,86⟩,⟨false,152⟩⟩, ⟨⟨true,43⟩,⟨false,22⟩⟩, ⟨⟨true,21⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,21⟩,⟨false,42⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,638410277977409⟩,⟨false,640588092431450⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z99D
