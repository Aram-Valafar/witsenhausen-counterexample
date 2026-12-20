import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z44D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526664153588⟩
def d1 : SN := ⟨false,221189103039⟩
def BA : BandData :=
    ⟨⟨true,3888604142172⟩, 130277050015,
    ![⟨⟨false,1096058661283⟩,⟨false,1096530312964⟩⟩,
      ⟨⟨true,63034250213⟩,⟨true,62868421782⟩⟩, ⟨⟨false,6409779588⟩,⟨false,6429895296⟩⟩,
      ⟨⟨true,534554235⟩,⟨true,531863101⟩⟩, ⟨⟨false,57628396⟩,⟨false,57944848⟩⟩,
      ⟨⟨true,5316132⟩,⟨true,5275801⟩⟩, ⟨⟨false,590197⟩,⟨false,595004⟩⟩,
      ⟨⟨true,57247⟩,⟨true,56542⟩⟩, ⟨⟨false,6409⟩,⟨false,6599⟩⟩, ⟨⟨true,707⟩,⟨true,571⟩⟩,
      ⟨⟨false,24⟩,⟨false,153⟩⟩, ⟨⟨true,70⟩,⟨false,59⟩⟩],
    ![⟨⟨false,1099278586185⟩,⟨false,1099744718771⟩⟩,
      ⟨⟨true,63301834883⟩,⟨true,63135371572⟩⟩, ⟨⟨false,6438701030⟩,⟨false,6458908801⟩⟩,
      ⟨⟨true,537216171⟩,⟨true,534511375⟩⟩, ⟨⟨false,57924653⟩,⟨false,58242813⟩⟩,
      ⟨⟨true,5344772⟩,⟨true,5304216⟩⟩, ⟨⟨false,593440⟩,⟨false,598274⟩⟩,
      ⟨⟨true,57570⟩,⟨true,56862⟩⟩, ⟨⟨false,6445⟩,⟨false,6636⟩⟩, ⟨⟨true,710⟩,⟨true,576⟩⟩,
      ⟨⟨false,24⟩,⟨false,153⟩⟩, ⟨⟨true,70⟩,⟨false,59⟩⟩, ⟨⟨true,43⟩,⟨false,85⟩⟩,
      ⟨⟨true,64⟩,⟨false,64⟩⟩, ⟨⟨true,43⟩,⟨false,85⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3888604142172⟩, 133199850469,
    ![⟨⟨false,1094972590475⟩,⟨false,1095784962057⟩⟩,
      ⟨⟨true,85198941737⟩,⟨true,85003561022⟩⟩, ⟨⟨false,8231332017⟩,⟨false,8259177310⟩⟩,
      ⟨⟨true,797586744⟩,⟨true,793840773⟩⟩, ⟨⟨false,82213380⟩,⟨false,82694422⟩⟩,
      ⟨⟨true,8498125⟩,⟨true,8436860⟩⟩, ⟨⟨false,903959⟩,⟨false,911658⟩⟩,
      ⟨⟨true,96731⟩,⟨true,95715⟩⟩, ⟨⟨false,10448⟩,⟨false,10629⟩⟩,
      ⟨⟨true,1178⟩,⟨true,1097⟩⟩, ⟨⟨false,100⟩,⟨false,169⟩⟩, ⟨⟨true,46⟩,⟨false,22⟩⟩],
    ![⟨⟨false,1099107924024⟩,⟨false,1099915479809⟩⟩,
      ⟨⟨true,85598324327⟩,⟨true,85402011722⟩⟩, ⟨⟨false,8272598782⟩,⟨false,8300591654⟩⟩,
      ⟨⟨true,801843085⟩,⟨true,798076005⟩⟩, ⟨⟨false,82667189⟩,⟨false,83151057⟩⟩,
      ⟨⟨true,8546565⟩,⟨true,8484928⟩⟩, ⟨⟨false,909218⟩,⟨false,916965⟩⟩,
      ⟨⟨true,97305⟩,⟨true,96282⟩⟩, ⟨⟨false,10510⟩,⟨false,10693⟩⟩,
      ⟨⟨true,1185⟩,⟨true,1104⟩⟩, ⟨⟨false,100⟩,⟨false,170⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩,
      ⟨⟨true,22⟩,⟨false,46⟩⟩, ⟨⟨true,34⟩,⟨false,34⟩⟩, ⟨⟨true,23⟩,⟨false,45⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,67240775694826⟩,⟨false,67359869981334⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z44D
