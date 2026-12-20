import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z22D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526611222157⟩
def d1 : SN := ⟨false,221040342831⟩
def BA : BandData :=
    ⟨⟨true,3885979252550⟩, 130254072951,
    ![⟨⟨false,1096069333546⟩,⟨false,1096538661136⟩⟩,
      ⟨⟨true,62727530150⟩,⟨true,62562421366⟩⟩, ⟨⟨false,6390888228⟩,⟨false,6410863517⟩⟩,
      ⟨⟨true,531473321⟩,⟨true,528800465⟩⟩, ⟨⟨false,57393193⟩,⟨false,57707054⟩⟩,
      ⟨⟨true,5282347⟩,⟨true,5242331⟩⟩, ⟨⟨false,587386⟩,⟨false,592150⟩⟩,
      ⟨⟨true,56857⟩,⟨true,56159⟩⟩, ⟨⟨false,6375⟩,⟨false,6565⟩⟩, ⟨⟨true,703⟩,⟨true,567⟩⟩,
      ⟨⟨false,23⟩,⟨false,153⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩],
    ![⟨⟨false,1099279729136⟩,⟨false,1099743575336⟩⟩,
      ⟨⟨true,62993572507⟩,⟨true,62827833278⟩⟩, ⟨⟨false,6419691477⟩,⟨false,6439758014⟩⟩,
      ⟨⟨true,534118339⟩,⟨true,531431926⟩⟩, ⟨⟨false,57688040⟩,⟨false,58003590⟩⟩,
      ⟨⟨true,5310794⟩,⟨true,5270553⟩⟩, ⟨⟨false,590610⟩,⟨false,595402⟩⟩,
      ⟨⟨true,57177⟩,⟨true,56474⟩⟩, ⟨⟨false,6411⟩,⟨false,6602⟩⟩, ⟨⟨true,708⟩,⟨true,570⟩⟩,
      ⟨⟨false,23⟩,⟨false,154⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩,
      ⟨⟨true,64⟩,⟨false,64⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3885979252550⟩, 133153713057,
    ![⟨⟨false,1094986792392⟩,⟨false,1095795201885⟩⟩,
      ⟨⟨true,84969785579⟩,⟨true,84772094389⟩⟩, ⟨⟨false,8206799816⟩,⟨false,8235001258⟩⟩,
      ⟨⟨true,794311901⟩,⟨true,790517907⟩⟩, ⟨⟨false,81853703⟩,⟨false,82340769⟩⟩,
      ⟨⟨true,8454560⟩,⟨true,8392553⟩⟩, ⟨⟨false,899074⟩,⟨false,906861⟩⟩,
      ⟨⟨true,96153⟩,⟨true,95126⟩⟩, ⟨⟨false,10381⟩,⟨false,10564⟩⟩,
      ⟨⟨true,1170⟩,⟨true,1089⟩⟩, ⟨⟨false,98⟩,⟨false,169⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩],
    ![⟨⟨false,1099110025849⟩,⟨false,1099913376444⟩⟩,
      ⟨⟨true,85367503468⟩,⟨true,85168899870⟩⟩, ⟨⟨false,8247888231⟩,⟨false,8276236064⟩⟩,
      ⟨⟨true,798546175⟩,⟨true,794731120⟩⟩, ⟨⟨false,82305082⟩,⟨false,82794974⟩⟩,
      ⟨⟨true,8502708⟩,⟨true,8440328⟩⟩, ⟨⟨false,904299⟩,⟨false,912135⟩⟩,
      ⟨⟨true,96723⟩,⟨true,95690⟩⟩, ⟨⟨false,10444⟩,⟨false,10627⟩⟩,
      ⟨⟨true,1178⟩,⟨true,1096⟩⟩, ⟨⟨false,99⟩,⟨false,170⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩,
      ⟨⟨true,22⟩,⟨false,46⟩⟩, ⟨⟨true,34⟩,⟨false,34⟩⟩, ⟨⟨true,23⟩,⟨false,45⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,65670591545129⟩,⟨false,65786631842441⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z22D
