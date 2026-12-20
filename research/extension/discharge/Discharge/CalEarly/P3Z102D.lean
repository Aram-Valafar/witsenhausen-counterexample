import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z102D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553507256870⟩
def d1 : SN := ⟨false,233718212686⟩
def BA : BandData :=
    ⟨⟨true,4142391277441⟩, 133303791762,
    ![⟨⟨false,1095070535214⟩,⟨false,1095629387087⟩⟩,
      ⟨⟨true,85717058163⟩,⟨true,85550371026⟩⟩, ⟨⟨false,8290688419⟩,⟨false,8314340502⟩⟩,
      ⟨⟨true,805085623⟩,⟨true,801903135⟩⟩, ⟨⟨false,83103833⟩,⟨false,83507377⟩⟩,
      ⟨⟨true,8598358⟩,⟨true,8547355⟩⟩, ⟨⟨false,916363⟩,⟨false,922748⟩⟩,
      ⟨⟨true,98095⟩,⟨true,97197⟩⟩, ⟨⟨false,10592⟩,⟨false,10815⟩⟩,
      ⟨⟨true,1227⟩,⟨true,1083⟩⟩, ⟨⟨false,78⟩,⟨false,212⟩⟩, ⟨⟨true,77⟩,⟨false,55⟩⟩],
    ![⟨⟨false,1099235528302⟩,⟨false,1099787796599⟩⟩,
      ⟨⟨true,86120223011⟩,⟨true,85952846629⟩⟩, ⟨⟨false,8332399850⟩,⟨false,8356164844⟩⟩,
      ⟨⟨true,809392471⟩,⟨true,806193582⟩⟩, ⟨⟨false,83563852⟩,⟨false,83969589⟩⟩,
      ⟨⟨true,8647470⟩,⟨true,8596178⟩⟩, ⟨⟨false,921711⟩,⟨false,928129⟩⟩,
      ⟨⟨true,98677⟩,⟨true,97774⟩⟩, ⟨⟨false,10656⟩,⟨false,10879⟩⟩,
      ⟨⟨true,1234⟩,⟨true,1091⟩⟩, ⟨⟨false,79⟩,⟨false,213⟩⟩, ⟨⟨true,78⟩,⟨false,54⟩⟩,
      ⟨⟨true,44⟩,⟨false,88⟩⟩, ⟨⟨true,66⟩,⟨false,66⟩⟩, ⟨⟨true,44⟩,⟨false,88⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4142391277441⟩, 128334988017,
    ![⟨⟨false,1094039952358⟩,⟨false,1096180532941⟩⟩,
      ⟨⟨true,93152794555⟩,⟨true,92794359755⟩⟩, ⟨⟨false,8758583390⟩,⟨false,8806326823⟩⟩,
      ⟨⟨true,853806131⟩,⟨true,847799927⟩⟩, ⟨⟨false,84749920⟩,⟨false,85481899⟩⟩,
      ⟨⟨true,8661729⟩,⟨true,8573876⟩⟩, ⟨⟨false,882850⟩,⟨false,893319⟩⟩,
      ⟨⟨true,92772⟩,⟨true,91486⟩⟩, ⟨⟨false,9573⟩,⟨false,9779⟩⟩, ⟨⟨true,1057⟩,⟨true,977⟩⟩,
      ⟨⟨false,83⟩,⟨false,150⟩⟩, ⟨⟨true,43⟩,⟨false,22⟩⟩],
    ![⟨⟨false,1098444245192⟩,⟨false,1100580047559⟩⟩,
      ⟨⟨true,93580106713⟩,⟨true,93220006242⟩⟩, ⟨⟨false,8801134979⟩,⟨false,8849113202⟩⟩,
      ⟨⟨true,858141917⟩,⟨true,852104972⟩⟩, ⟨⟨false,85193238⟩,⟨false,85929081⟩⟩,
      ⟨⟨true,8708158⟩,⟨true,8619830⟩⟩, ⟨⟨false,887672⟩,⟨false,898197⟩⟩,
      ⟨⟨true,93287⟩,⟨true,91993⟩⟩, ⟨⟨false,9627⟩,⟨false,9833⟩⟩, ⟨⟨true,1063⟩,⟨true,983⟩⟩,
      ⟨⟨false,84⟩,⟨false,150⟩⟩, ⟨⟨true,43⟩,⟨false,22⟩⟩, ⟨⟨true,21⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,21⟩,⟨false,42⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,640788932774815⟩,⟨false,642975222677118⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z102D
