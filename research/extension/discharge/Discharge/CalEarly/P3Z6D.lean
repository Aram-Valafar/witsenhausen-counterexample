import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z6D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553485416246⟩
def d1 : SN := ⟨false,232946283424⟩
def BA : BandData :=
    ⟨⟨true,4132311136131⟩, 133106452163,
    ![⟨⟨false,1095124830092⟩,⟨false,1095674327115⟩⟩,
      ⟨⟨true,84781893363⟩,⟨true,84623668141⟩⟩, ⟨⟨false,8192567926⟩,⟨false,8214735473⟩⟩,
      ⟨⟨true,791591785⟩,⟨true,788621224⟩⟩, ⟨⟨false,81667444⟩,⟨false,82042164⟩⟩,
      ⟨⟨true,8417786⟩,⟨true,8370510⟩⟩, ⟨⟨false,896874⟩,⟨false,902783⟩⟩,
      ⟨⟨true,95689⟩,⟨true,94847⟩⟩, ⟨⟨false,10328⟩,⟨false,10547⟩⟩,
      ⟨⟨true,1197⟩,⟨true,1050⟩⟩, ⟨⟨false,73⟩,⟨false,212⟩⟩, ⟨⟨true,80⟩,⟨false,58⟩⟩],
    ![⟨⟨false,1099239906047⟩,⟨false,1099783416672⟩⟩,
      ⟨⟨true,85178344661⟩,⟨true,85019425292⟩⟩, ⟨⟨false,8233553148⟩,⟨false,8255830350⟩⟩,
      ⟨⟨true,795808630⟩,⟨true,792822376⟩⟩, ⟨⟨false,82117625⟩,⟨false,82494421⟩⟩,
      ⟨⟨true,8465695⟩,⟨true,8418149⟩⟩, ⟨⟨false,902087⟩,⟨false,908030⟩⟩,
      ⟨⟨true,96255⟩,⟨true,95410⟩⟩, ⟨⟨false,10390⟩,⟨false,10610⟩⟩,
      ⟨⟨true,1204⟩,⟨true,1057⟩⟩, ⟨⟨false,74⟩,⟨false,212⟩⟩, ⟨⟨true,80⟩,⟨false,58⟩⟩,
      ⟨⟨true,46⟩,⟨false,91⟩⟩, ⟨⟨true,69⟩,⟨false,68⟩⟩, ⟨⟨true,46⟩,⟨false,91⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4132311136131⟩, 135371799728,
    ![⟨⟨false,1093462068345⟩,⟨false,1095634090824⟩⟩,
      ⟨⟨true,99346771105⟩,⟨true,98966420481⟩⟩, ⟨⟨false,9874502800⟩,⟨false,9928008463⟩⟩,
      ⟨⟨true,1018549833⟩,⟨true,1011448150⟩⟩, ⟨⟨false,106721733⟩,⟨false,107635155⟩⟩,
      ⟨⟨true,11520924⟩,⟨true,11405301⟩⟩, ⟨⟨false,1238822⟩,⟨false,1253330⟩⟩,
      ⟨⟨true,137378⟩,⟨true,135529⟩⟩, ⟨⟨false,14970⟩,⟨false,15247⟩⟩,
      ⟨⟨true,1720⟩,⟨true,1636⟩⟩, ⟨⟨false,165⟩,⟨false,226⟩⟩, ⟨⟨true,49⟩,⟨false,9⟩⟩],
    ![⟨⟨false,1098428628466⟩,⟨false,1100595694872⟩⟩,
      ⟨⟨true,99856660800⟩,⟨true,99474397253⟩⟩, ⟨⟨false,9928104313⟩,⟨false,9981897000⟩⟩,
      ⟨⟨true,1024318358⟩,⟨true,1017176849⟩⟩, ⟨⟨false,107344010⟩,⟨false,108262728⟩⟩,
      ⟨⟨true,11589705⟩,⟨true,11473394⟩⟩, ⟨⟨false,1246354⟩,⟨false,1260950⟩⟩,
      ⟨⟨true,138226⟩,⟨true,136366⟩⟩, ⟨⟨false,15064⟩,⟨false,15342⟩⟩,
      ⟨⟨true,1730⟩,⟨true,1646⟩⟩, ⟨⟨false,166⟩,⟨false,227⟩⟩, ⟨⟨true,49⟩,⟨false,9⟩⟩,
      ⟨⟨true,18⟩,⟨false,40⟩⟩, ⟨⟨true,29⟩,⟨false,28⟩⟩, ⟨⟨true,19⟩,⟨false,38⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,569240580815289⟩,⟨false,571177740636149⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z6D
