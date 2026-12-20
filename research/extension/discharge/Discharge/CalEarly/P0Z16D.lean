import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z16D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,3610900895938⟩
def d1 : SN := ⟨false,205579716029⟩
def BA : BandData :=
    ⟨⟨true,3611395195288⟩, 128653513824,
    ![⟨⟨false,1096706854641⟩,⟨false,1097594645690⟩⟩, ⟨⟨true,423283936⟩,⟨true,264294767⟩⟩,
      ⟨⟨false,4706802131⟩,⟨false,4718201097⟩⟩, ⟨⟨true,3721424⟩,⟨true,1730179⟩⟩,
      ⟨⟨false,37588627⟩,⟨false,37750855⟩⟩, ⟨⟨true,40368⟩,⟨true,11668⟩⟩,
      ⟨⟨false,361204⟩,⟨false,363795⟩⟩, ⟨⟨true,528⟩,⟨true,17⟩⟩, ⟨⟨false,3758⟩,⟨false,3891⟩⟩,
      ⟨⟨true,56⟩,⟨false,51⟩⟩, ⟨⟨false,2⟩,⟨false,108⟩⟩, ⟨⟨true,52⟩,⟨false,52⟩⟩],
    ![⟨⟨false,1099068371978⟩,⟨false,1099955062339⟩⟩, ⟨⟨true,424787819⟩,⟨true,265523049⟩⟩,
      ⟨⟨false,4725660704⟩,⟨false,4737102988⟩⟩, ⟨⟨true,3739787⟩,⟨true,1737908⟩⟩,
      ⟨⟨false,37769920⟩,⟨false,37933015⟩⟩, ⟨⟨true,40591⟩,⟨true,11719⟩⟩,
      ⟨⟨false,363111⟩,⟨false,365714⟩⟩, ⟨⟨true,531⟩,⟨true,16⟩⟩, ⟨⟨false,3779⟩,⟨false,3912⟩⟩,
      ⟨⟨true,57⟩,⟨false,51⟩⟩, ⟨⟨false,2⟩,⟨false,108⟩⟩, ⟨⟨true,52⟩,⟨false,52⟩⟩,
      ⟨⟨true,35⟩,⟨false,69⟩⟩, ⟨⟨true,52⟩,⟨false,52⟩⟩, ⟨⟨true,35⟩,⟨false,69⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3611395195288⟩, 129118828462,
    ![⟨⟨false,1096430899930⟩,⟨false,1097405799383⟩⟩,
      ⟨⟨true,34528736833⟩,⟨true,34401202961⟩⟩, ⟨⟨false,5168073442⟩,⟨false,5184220520⟩⟩,
      ⟨⟨true,278218223⟩,⟨true,276237915⟩⟩, ⟨⟨false,42801939⟩,⟨false,43042467⟩⟩,
      ⟨⟨true,2681596⟩,⟨true,2650290⟩⟩, ⟨⟨false,418635⟩,⟨false,422447⟩⟩,
      ⟨⟨true,28248⟩,⟨true,27682⟩⟩, ⟨⟨false,4407⟩,⟨false,4547⟩⟩, ⟨⟨true,356⟩,⟨true,260⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099024911181⟩,⟨false,1099998559919⟩⟩,
      ⟨⟨true,34667932832⟩,⟨true,34539903072⟩⟩, ⟨⟨false,5189550673⟩,⟨false,5205770820⟩⟩,
      ⟨⟨true,279560309⟩,⟨true,277568777⟩⟩, ⟨⟨false,43012048⟩,⟨false,43254018⟩⟩,
      ⟨⟨true,2695717⟩,⟨true,2664211⟩⟩, ⟨⟨false,420864⟩,⟨false,424702⟩⟩,
      ⟨⟨true,28404⟩,⟨true,27836⟩⟩, ⟨⟨false,4431⟩,⟨false,4571⟩⟩, ⟨⟨true,360⟩,⟨true,262⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,2354361612118⟩,⟨false,2363280473202⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z16D
