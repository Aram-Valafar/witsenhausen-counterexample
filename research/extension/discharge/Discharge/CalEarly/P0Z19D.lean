import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z19D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,3610894410156⟩
def d1 : SN := ⟨false,205594540140⟩
def BA : BandData :=
    ⟨⟨true,3611666193103⟩, 128656371610,
    ![⟨⟨false,1096706790959⟩,⟨false,1097594647792⟩⟩, ⟨⟨true,611294977⟩,⟨true,451304474⟩⟩,
      ⟨⟨false,4706827047⟩,⟨false,4718299436⟩⟩, ⟨⟨true,5214389⟩,⟨true,3210583⟩⟩,
      ⟨⟨false,37588819⟩,⟨false,37752046⟩⟩, ⟨⟨true,54640⟩,⟨true,25774⟩⟩,
      ⟨⟨false,361205⟩,⟨false,363807⟩⟩, ⟨⟨true,678⟩,⟨true,161⟩⟩,
      ⟨⟨false,3757⟩,⟨false,3891⟩⟩, ⟨⟨true,58⟩,⟨false,49⟩⟩, ⟨⟨false,2⟩,⟨false,108⟩⟩,
      ⟨⟨true,52⟩,⟨false,52⟩⟩],
    ![⟨⟨false,1099068357263⟩,⟨false,1099955077066⟩⟩, ⟨⟨true,613545236⟩,⟨true,453276621⟩⟩,
      ⟨⟨false,4725686115⟩,⟨false,4737201534⟩⟩, ⟨⟨true,5239884⟩,⟨true,3225397⟩⟩,
      ⟨⟨false,37770115⟩,⟨false,37934211⟩⟩, ⟨⟨true,54937⟩,⟨true,25898⟩⟩,
      ⟨⟨false,363110⟩,⟨false,365730⟩⟩, ⟨⟨true,680⟩,⟨true,164⟩⟩,
      ⟨⟨false,3779⟩,⟨false,3912⟩⟩, ⟨⟨true,58⟩,⟨false,49⟩⟩, ⟨⟨false,2⟩,⟨false,108⟩⟩,
      ⟨⟨true,52⟩,⟨false,52⟩⟩, ⟨⟨true,35⟩,⟨false,69⟩⟩, ⟨⟨true,52⟩,⟨false,52⟩⟩,
      ⟨⟨true,35⟩,⟨false,69⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3611666193103⟩, 129122588888,
    ![⟨⟨false,1096427753693⟩,⟨false,1097404143101⟩⟩,
      ⟨⟨true,34700069785⟩,⟨true,34571334818⟩⟩, ⟨⟨false,5172803488⟩,⟨false,5189073789⟩⟩,
      ⟨⟨true,279646141⟩,⟨true,277648103⟩⟩, ⟨⟨false,42855931⟩,⟨false,43098348⟩⟩,
      ⟨⟨true,2695613⟩,⟨true,2664051⟩⟩, ⟨⟨false,419231⟩,⟨false,423075⟩⟩,
      ⟨⟨true,28397⟩,⟨true,27828⟩⟩, ⟨⟨false,4413⟩,⟨false,4554⟩⟩, ⟨⟨true,361⟩,⟨true,262⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099024173294⟩,⟨false,1099999298461⟩⟩,
      ⟨⟨true,34839979210⟩,⟨true,34710744022⟩⟩, ⟨⟨false,5194307984⟩,⟨false,5210651910⟩⟩,
      ⟨⟨true,280995234⟩,⟨true,278985884⟩⟩, ⟨⟨false,43066338⟩,⟨false,43310212⟩⟩,
      ⟨⟨true,2709809⟩,⟨true,2678048⟩⟩, ⟨⟨false,421465⟩,⟨false,425333⟩⟩,
      ⟨⟨true,28554⟩,⟨true,27981⟩⟩, ⟨⟨false,4440⟩,⟨false,4580⟩⟩, ⟨⟨true,361⟩,⟨true,263⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,2373369923431⟩,⟨false,2382364777687⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z19D
