import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z10D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526555768251⟩
def d1 : SN := ⟨false,220959116244⟩
def BA : BandData :=
    ⟨⟨true,3884551725009⟩, 130241651738,
    ![⟨⟨false,1096075133943⟩,⟨false,1096543200627⟩⟩,
      ⟨⟨true,62559799622⟩,⟨true,62395083240⟩⟩, ⟨⟨false,6380618569⟩,⟨false,6400517425⟩⟩,
      ⟨⟨true,529792944⟩,⟨true,527130020⟩⟩, ⟨⟨false,57265485⟩,⟨false,57577931⟩⟩,
      ⟨⟨true,5263952⟩,⟨true,5224104⟩⟩, ⟨⟨false,585858⟩,⟨false,590600⟩⟩,
      ⟨⟨true,56645⟩,⟨true,55946⟩⟩, ⟨⟨false,6355⟩,⟨false,6546⟩⟩, ⟨⟨true,701⟩,⟨true,564⟩⟩,
      ⟨⟨false,23⟩,⟨false,153⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩],
    ![⟨⟨false,1099280349177⟩,⟨false,1099742955034⟩⟩,
      ⟨⟨true,62825000775⟩,⟨true,62659656358⟩⟩, ⟨⟨false,6409357643⟩,⟨false,6429347297⟩⟩,
      ⟨⟨true,532428750⟩,⟨true,529752332⟩⟩, ⟨⟨false,57559563⟩,⟨false,57873694⟩⟩,
      ⟨⟨true,5292293⟩,⟨true,5252220⟩⟩, ⟨⟨false,589075⟩,⟨false,593845⟩⟩,
      ⟨⟨true,56965⟩,⟨true,56265⟩⟩, ⟨⟨false,6393⟩,⟨false,6583⟩⟩, ⟨⟨true,705⟩,⟨true,567⟩⟩,
      ⟨⟨false,23⟩,⟨false,154⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩,
      ⟨⟨true,65⟩,⟨false,65⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3884551725009⟩, 133128675995,
    ![⟨⟨false,1094994523250⟩,⟨false,1095800782222⟩⟩,
      ⟨⟨true,84844468980⟩,⟨true,84645514501⟩⟩, ⟨⟨false,8193439244⟩,⟨false,8221834664⟩⟩,
      ⟨⟨true,792527686⟩,⟨true,788707587⟩⟩, ⟨⟨false,81658167⟩,⟨false,82148502⟩⟩,
      ⟨⟨true,8430871⟩,⟨true,8368462⟩⟩, ⟨⟨false,896420⟩,⟨false,904257⟩⟩,
      ⟨⟨true,95840⟩,⟨true,94806⟩⟩, ⟨⟨false,10345⟩,⟨false,10530⟩⟩,
      ⟨⟨true,1167⟩,⟨true,1085⟩⟩, ⟨⟨false,98⟩,⟨false,169⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩],
    ![⟨⟨false,1099111166803⟩,⟨false,1099912234657⟩⟩,
      ⟨⟨true,85241279935⟩,⟨true,85041423631⟩⟩, ⟨⟨false,8234430697⟩,⟨false,8262971865⟩⟩,
      ⟨⟨true,796749961⟩,⟨true,792908830⟩⟩, ⟨⟨false,82108226⟩,⟨false,82601390⟩⟩,
      ⟨⟨true,8478859⟩,⟨true,8416079⟩⟩, ⟨⟨false,901628⟩,⟨false,909513⟩⟩,
      ⟨⟨true,96407⟩,⟨true,95367⟩⟩, ⟨⟨false,10407⟩,⟨false,10593⟩⟩,
      ⟨⟨true,1174⟩,⟨true,1091⟩⟩, ⟨⟨false,99⟩,⟨false,170⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩,
      ⟨⟨true,23⟩,⟨false,47⟩⟩, ⟨⟨true,35⟩,⟨false,34⟩⟩, ⟨⟨true,23⟩,⟨false,46⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,64831167961352⟩,⟨false,64945578678300⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z10D
