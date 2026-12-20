import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z0D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,3610867485816⟩
def d1 : SN := ⟨false,205475145955⟩
def BA : BandData :=
    ⟨⟨true,3609555020055⟩, 128637579665,
    ![⟨⟨false,1096911471721⟩,⟨false,1097389584716⟩⟩,
      ⟨⟨false,944591988⟩,⟨false,1024251241⟩⟩, ⟨⟨false,4709587314⟩,⟨false,4716049300⟩⟩,
      ⟨⟨false,7243808⟩,⟨false,8366319⟩⟩, ⟨⟨false,37619548⟩,⟨false,37727002⟩⟩,
      ⟨⟨false,65473⟩,⟨false,83520⟩⟩, ⟨⟨false,361575⟩,⟨false,363495⟩⟩,
      ⟨⟨false,591⟩,⟨false,965⟩⟩, ⟨⟨false,3762⟩,⟨false,3885⟩⟩, ⟨⟨true,43⟩,⟨false,62⟩⟩,
      ⟨⟨false,2⟩,⟨false,107⟩⟩, ⟨⟨true,52⟩,⟨false,52⟩⟩],
    ![⟨⟨false,1099273027930⟩,⟨false,1099750279411⟩⟩,
      ⟨⟨false,948479602⟩,⟨false,1028187283⟩⟩, ⟨⟨false,4728452956⟩,⟨false,4734947712⟩⟩,
      ⟨⟨false,7277669⟩,⟨false,8407145⟩⟩, ⟨⟨false,37800947⟩,⟨false,37909092⟩⟩,
      ⟨⟨false,65803⟩,⟨false,83969⟩⟩, ⟨⟨false,363484⟩,⟨false,365419⟩⟩,
      ⟨⟨false,594⟩,⟨false,970⟩⟩, ⟨⟨false,3783⟩,⟨false,3907⟩⟩, ⟨⟨true,44⟩,⟨false,62⟩⟩,
      ⟨⟨false,2⟩,⟨false,107⟩⟩, ⟨⟨true,52⟩,⟨false,52⟩⟩, ⟨⟨true,35⟩,⟨false,69⟩⟩,
      ⟨⟨true,52⟩,⟨false,52⟩⟩, ⟨⟨true,35⟩,⟨false,69⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3609555020055⟩, 129073989539,
    ![⟨⟨false,1096678669032⟩,⟨false,1097191149248⟩⟩,
      ⟨⟨true,33287082625⟩,⟨true,33215139262⟩⟩, ⟨⟨false,5137935488⟩,⟨false,5147807006⟩⟩,
      ⟨⟨true,267788904⟩,⟨true,266534743⟩⟩, ⟨⟨false,42460194⟩,⟨false,42621993⟩⟩,
      ⟨⟨true,2578317⟩,⟨true,2556748⟩⟩, ⟨⟨false,414898⟩,⟨false,417681⟩⟩,
      ⟨⟨true,27137⟩,⟨true,26706⟩⟩, ⟨⟨false,4365⟩,⟨false,4492⟩⟩, ⟨⟨true,345⟩,⟨true,249⟩⟩,
      ⟨⟨false,12⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099255968698⟩,⟨false,1099767346313⟩⟩,
      ⟨⟨true,33421142459⟩,⟨true,33348883971⟩⟩, ⟨⟨false,5159233283⟩,⟨false,5169154526⟩⟩,
      ⟨⟨true,269080009⟩,⟨true,267817910⟩⟩, ⟨⟨false,42668358⟩,⟨false,42831225⟩⟩,
      ⟨⟨true,2591889⟩,⟨true,2570174⟩⟩, ⟨⟨false,417108⟩,⟨false,419909⟩⟩,
      ⟨⟨true,27288⟩,⟨true,26856⟩⟩, ⟨⟨false,4389⟩,⟨false,4516⟩⟩, ⟨⟨true,347⟩,⟨true,250⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩,
      ⟨⟨true,47⟩,⟨false,47⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,2226202689418⟩,⟨false,2230472042408⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z0D
