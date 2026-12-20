import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z90D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553576711991⟩
def d1 : SN := ⟨false,233622172693⟩
def BA : BandData :=
    ⟨⟨true,4141124351423⟩, 133278449789,
    ![⟨⟨false,1095077515085⟩,⟨false,1095634853165⟩⟩,
      ⟨⟨true,85600435509⟩,⟨true,85435635130⟩⟩, ⟨⟨false,8278447704⟩,⟨false,8301780199⟩⟩,
      ⟨⟨true,803385046⟩,⟨true,800247732⟩⟩, ⟨⟨false,82924145⟩,⟨false,83321633⟩⟩,
      ⟨⟨true,8575470⟩,⟨true,8525245⟩⟩, ⟨⟨false,913921⟩,⟨false,920206⟩⟩,
      ⟨⟨true,97788⟩,⟨true,96902⟩⟩, ⟨⟨false,10559⟩,⟨false,10781⟩⟩,
      ⟨⟨true,1223⟩,⟨true,1080⟩⟩, ⟨⟨false,78⟩,⟨false,212⟩⟩, ⟨⟨true,78⟩,⟨false,55⟩⟩],
    ![⟨⟨false,1099236214929⟩,⟨false,1099787109628⟩⟩,
      ⟨⟨true,86002760340⟩,⟨true,85837267163⟩⟩, ⟨⟨false,8320067678⟩,⟨false,8343512662⟩⟩,
      ⟨⟨true,807680550⟩,⟨true,804526952⟩⟩, ⟨⟨false,83382924⟩,⟨false,83782582⟩⟩,
      ⟨⟨true,8624429⟩,⟨true,8573919⟩⟩, ⟨⟨false,919250⟩,⟨false,925571⟩⟩,
      ⟨⟨true,98369⟩,⟨true,97478⟩⟩, ⟨⟨false,10623⟩,⟨false,10844⟩⟩,
      ⟨⟨true,1230⟩,⟨true,1087⟩⟩, ⟨⟨false,78⟩,⟨false,213⟩⟩, ⟨⟨true,78⟩,⟨false,55⟩⟩,
      ⟨⟨true,44⟩,⟨false,88⟩⟩, ⟨⟨true,66⟩,⟨false,66⟩⟩, ⟨⟨true,44⟩,⟨false,88⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4141124351423⟩, 129212629635,
    ![⟨⟨false,1093970122389⟩,⟨false,1096113809365⟩⟩,
      ⟨⟨true,93926313506⟩,⟨true,93566222121⟩⟩, ⟨⟨false,8894241499⟩,⟨false,8942506514⟩⟩,
      ⟨⟨true,873304607⟩,⟨true,867193363⟩⟩, ⟨⟨false,87288625⟩,⟨false,88038382⟩⟩,
      ⟨⟨true,8983504⟩,⟨true,8892917⟩⟩, ⟨⟨false,921968⟩,⟨false,932833⟩⟩,
      ⟨⟨true,97546⟩,⟨true,96205⟩⟩, ⟨⟨false,10137⟩,⟨false,10349⟩⟩,
      ⟨⟨true,1125⟩,⟨true,1044⟩⟩, ⟨⟨false,92⟩,⟨false,157⟩⟩, ⟨⟨true,43⟩,⟨false,21⟩⟩],
    ![⟨⟨false,1098442666482⟩,⟨false,1100581629341⟩⟩,
      ⟨⟨true,94363405459⟩,⟨true,94001615037⟩⟩, ⟨⟨false,8938068776⟩,⟨false,8986574645⟩⟩,
      ⟨⟨true,877801686⟩,⟨true,871658710⟩⟩, ⟨⟨false,87751596⟩,⟨false,88505368⟩⟩,
      ⟨⟨true,9032326⟩,⟨true,8941242⟩⟩, ⟨⟨false,927072⟩,⟨false,937997⟩⟩,
      ⟨⟨true,98094⟩,⟨true,96746⟩⟩, ⟨⟨false,10195⟩,⟨false,10407⟩⟩,
      ⟨⟨true,1131⟩,⟨true,1051⟩⟩, ⟨⟨false,92⟩,⟨false,158⟩⟩, ⟨⟨true,43⟩,⟨false,21⟩⟩,
      ⟨⟨true,21⟩,⟨false,43⟩⟩, ⟨⟨true,32⟩,⟨false,31⟩⟩, ⟨⟨true,21⟩,⟨false,42⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,631331875480758⟩,⟨false,633484478868519⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z90D
