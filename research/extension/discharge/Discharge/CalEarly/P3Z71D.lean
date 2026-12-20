import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z71D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553644708494⟩
def d1 : SN := ⟨false,233469839753⟩
def BA : BandData :=
    ⟨⟨true,4139122380218⟩, 133238482225,
    ![⟨⟨false,1095088549859⟩,⟨false,1095643499337⟩⟩,
      ⟨⟨true,85415383753⟩,⟨true,85253571028⟩⟩, ⟨⟨false,8259090925⟩,⟨false,8281918424⟩⟩,
      ⟨⟨true,800695249⟩,⟨true,797629231⟩⟩, ⟨⟨false,82640420⟩,⟨false,83028357⟩⟩,
      ⟨⟨true,8539329⟩,⟨true,8490330⟩⟩, ⟨⟨false,910067⟩,⟨false,916198⟩⟩,
      ⟨⟨true,97304⟩,⟨true,96438⟩⟩, ⟨⟨false,10506⟩,⟨false,10726⟩⟩,
      ⟨⟨true,1217⟩,⟨true,1073⟩⟩, ⟨⟨false,77⟩,⟨false,212⟩⟩, ⟨⟨true,78⟩,⟨false,56⟩⟩],
    ![⟨⟨false,1099237298070⟩,⟨false,1099786025945⟩⟩,
      ⟨⟨true,85816379877⟩,⟨true,85653868771⟩⟩, ⟨⟨false,8300566498⟩,⟨false,8323505813⟩⟩,
      ⟨⟨true,804972832⟩,⟨true,801890724⟩⟩, ⟨⟨false,83097243⟩,⟨false,83487318⟩⟩,
      ⟨⟨true,8588047⟩,⟨true,8538769⟩⟩, ⟨⟨false,915369⟩,⟨false,921537⟩⟩,
      ⟨⟨true,97883⟩,⟨true,97010⟩⟩, ⟨⟨false,10570⟩,⟨false,10790⟩⟩,
      ⟨⟨true,1225⟩,⟨true,1080⟩⟩, ⟨⟨false,78⟩,⟨false,213⟩⟩, ⟨⟨true,78⟩,⟨false,56⟩⟩,
      ⟨⟨true,45⟩,⟨false,89⟩⟩, ⟨⟨true,67⟩,⟨false,67⟩⟩, ⟨⟨true,45⟩,⟨false,89⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4139122380218⟩, 130603095789,
    ![⟨⟨false,1093858426803⟩,⟨false,1096006968501⟩⟩,
      ⟨⟨true,95151188487⟩,⟨true,94788464879⟩⟩, ⟨⟨false,9111327194⟩,⟨false,9160424207⟩⟩,
      ⟨⟨true,904799510⟩,⟨true,898519435⟩⟩, ⟨⟨false,91427345⟩,⟨false,92205909⟩⟩,
      ⟨⟨true,9512820⟩,⟨true,9417765⟩⟩, ⟨⟨false,986899⟩,⟨false,998417⟩⟩,
      ⟨⟨true,105540⟩,⟨true,104109⟩⟩, ⟨⟨false,11090⟩,⟨false,11313⟩⟩,
      ⟨⟨true,1240⟩,⟨true,1159⟩⟩, ⟨⟨false,105⟩,⟨false,170⟩⟩, ⟨⟨true,44⟩,⟨false,19⟩⟩],
    ![⟨⟨false,1098440197326⟩,⟨false,1100584103311⟩⟩,
      ⟨⟨true,95604078578⟩,⟨true,95239602207⟩⟩, ⟨⟨false,9157234285⟩,⟨false,9206581993⟩⟩,
      ⟨⟨true,909561935⟩,⟨true,903248509⟩⟩, ⟨⟨false,91922941⟩,⟨false,92705768⟩⟩,
      ⟨⟨true,9565649⟩,⟨true,9470061⟩⟩, ⟨⟨false,992482⟩,⟨false,1004065⟩⟩,
      ⟨⟨true,106147⟩,⟨true,104707⟩⟩, ⟨⟨false,11154⟩,⟨false,11379⟩⟩,
      ⟨⟨true,1247⟩,⟨true,1166⟩⟩, ⟨⟨false,106⟩,⟨false,171⟩⟩, ⟨⟨true,44⟩,⟨false,18⟩⟩,
      ⟨⟨true,20⟩,⟨false,42⟩⟩, ⟨⟨true,31⟩,⟨false,31⟩⟩, ⟨⟨true,21⟩,⟨false,41⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,616667900966261⟩,⟨false,618768324378297⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z71D
