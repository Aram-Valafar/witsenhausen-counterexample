import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z84D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526599306098⟩
def d1 : SN := ⟨false,221459051233⟩
def BA : BandData :=
    ⟨⟨true,3893402273548⟩, 130321279311,
    ![⟨⟨false,1096038475402⟩,⟨false,1096515695196⟩⟩,
      ⟨⟨true,63591154811⟩,⟨true,63420371346⟩⟩, ⟨⟨false,6444089403⟩,⟨false,6464961161⟩⟩,
      ⟨⟨true,540188872⟩,⟨true,537400691⟩⟩, ⟨⟨false,58055662⟩,⟨false,58384720⟩⟩,
      ⟨⟨true,5378219⟩,⟨true,5336364⟩⟩, ⟨⟨false,595303⟩,⟨false,600301⟩⟩,
      ⟨⟨true,57962⟩,⟨true,57240⟩⟩, ⟨⟨false,6470⟩,⟨false,6663⟩⟩, ⟨⟨true,714⟩,⟨true,579⟩⟩,
      ⟨⟨false,25⟩,⟨false,153⟩⟩, ⟨⟨true,69⟩,⟨false,58⟩⟩],
    ![⟨⟨false,1099275953548⟩,⟨false,1099747352531⟩⟩,
      ⟨⟨true,63861539010⟩,⟨true,63690122681⟩⟩, ⟨⟨false,6473227488⟩,⟨false,6494192855⟩⟩,
      ⟨⟨true,542881706⟩,⟨true,540079564⟩⟩, ⟨⟨false,58354511⟩,⟨false,58685317⟩⟩,
      ⟨⟨true,5407219⟩,⟨true,5365129⟩⟩, ⟨⟨false,598579⟩,⟨false,603602⟩⟩,
      ⟨⟨true,58292⟩,⟨true,57564⟩⟩, ⟨⟨false,6507⟩,⟨false,6701⟩⟩, ⟨⟨true,719⟩,⟨true,584⟩⟩,
      ⟨⟨false,26⟩,⟨false,153⟩⟩, ⟨⟨true,69⟩,⟨false,58⟩⟩, ⟨⟨true,42⟩,⟨false,84⟩⟩,
      ⟨⟨true,63⟩,⟨false,63⟩⟩, ⟨⟨true,42⟩,⟨false,84⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3893402273548⟩, 133286989788,
    ![⟨⟨false,1094945661640⟩,⟨false,1095767343561⟩⟩,
      ⟨⟨true,85616150371⟩,⟨true,85419890895⟩⟩, ⟨⟨false,8275651002⟩,⟨false,8303659462⟩⟩,
      ⟨⟨true,803609624⟩,⟨true,799838822⟩⟩, ⟨⟨false,82863878⟩,⟨false,83348619⟩⟩,
      ⟨⟨true,8578717⟩,⟨true,8516940⟩⟩, ⟨⟨false,912802⟩,⟨false,920570⟩⟩,
      ⟨⟨true,97804⟩,⟨true,96780⟩⟩, ⟨⟨false,10566⟩,⟨false,10748⟩⟩,
      ⟨⟨true,1192⟩,⟨true,1112⟩⟩, ⟨⟨false,102⟩,⟨false,170⟩⟩, ⟨⟨true,46⟩,⟨false,21⟩⟩],
    ![⟨⟨false,1099103237500⟩,⟨false,1099920169796⟩⟩,
      ⟨⟨true,86018557493⟩,⟨true,85821348232⟩⟩, ⟨⟨false,8317243956⟩,⟨false,8345402249⟩⟩,
      ⟨⟨true,807906412⟩,⟨true,804114217⟩⟩, ⟨⟨false,83322120⟩,⟨false,83809727⟩⟩,
      ⟨⟨true,8627695⟩,⟨true,8565543⟩⟩, ⟨⟨false,918121⟩,⟨false,925938⟩⟩,
      ⟨⟨true,98385⟩,⟨true,97356⟩⟩, ⟨⟨false,10630⟩,⟨false,10813⟩⟩,
      ⟨⟨true,1199⟩,⟨true,1119⟩⟩, ⟨⟨false,102⟩,⟨false,171⟩⟩, ⟨⟨true,46⟩,⟨false,21⟩⟩,
      ⟨⟨true,22⟩,⟨false,45⟩⟩, ⟨⟨true,34⟩,⟨false,33⟩⟩, ⟨⟨true,22⟩,⟨false,44⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,70202456837638⟩,⟨false,70327580128440⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z84D
