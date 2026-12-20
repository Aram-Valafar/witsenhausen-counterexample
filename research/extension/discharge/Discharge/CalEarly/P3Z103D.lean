import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z103D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553500544841⟩
def d1 : SN := ⟨false,233726210000⟩
def BA : BandData :=
    ⟨⟨true,4142496942311⟩, 133305907079,
    ![⟨⟨false,1095069953152⟩,⟨false,1095628931394⟩⟩,
      ⟨⟨true,85726767936⟩,⟨true,85559923538⟩⟩, ⟨⟨false,8291709012⟩,⟨false,8315387754⟩⟩,
      ⟨⟨true,805227399⟩,⟨true,802041141⟩⟩, ⟨⟨false,83118823⟩,⟨false,83522876⟩⟩,
      ⟨⟨true,8600268⟩,⟨true,8549199⟩⟩, ⟨⟨false,916568⟩,⟨false,922959⟩⟩,
      ⟨⟨true,98121⟩,⟨true,97222⟩⟩, ⟨⟨false,10595⟩,⟨false,10817⟩⟩,
      ⟨⟨true,1228⟩,⟨true,1084⟩⟩, ⟨⟨false,78⟩,⟨false,212⟩⟩, ⟨⟨true,77⟩,⟨false,55⟩⟩],
    ![⟨⟨false,1099235470961⟩,⟨false,1099787853969⟩⟩,
      ⟨⟨true,86130002819⟩,⟨true,85962469471⟩⟩, ⟨⟨false,8333428073⟩,⟨false,8357219761⟩⟩,
      ⟨⟨true,809535195⟩,⟨true,806332523⟩⟩, ⟨⟨false,83578946⟩,⟨false,83985190⟩⟩,
      ⟨⟨true,8649392⟩,⟨true,8598035⟩⟩, ⟨⟨false,921915⟩,⟨false,928343⟩⟩,
      ⟨⟨true,98703⟩,⟨true,97799⟩⟩, ⟨⟨false,10660⟩,⟨false,10882⟩⟩,
      ⟨⟨true,1234⟩,⟨true,1092⟩⟩, ⟨⟨false,79⟩,⟨false,213⟩⟩, ⟨⟨true,78⟩,⟨false,54⟩⟩,
      ⟨⟨true,44⟩,⟨false,88⟩⟩, ⟨⟨true,66⟩,⟨false,66⟩⟩, ⟨⟨true,44⟩,⟨false,88⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4142496942311⟩, 128261870492,
    ![⟨⟨false,1094045746546⟩,⟨false,1096186066884⟩⟩,
      ⟨⟨true,93088337988⟩,⟨true,92730040936⟩⟩, ⟨⟨false,8747329163⟩,⟨false,8795029283⟩⟩,
      ⟨⟨true,852194896⟩,⟨true,846197389⟩⟩, ⟨⟨false,84540954⟩,⟨false,85271467⟩⟩,
      ⟨⟨true,8635343⟩,⟨true,8547715⟩⟩, ⟨⟨false,879655⟩,⟨false,890091⟩⟩,
      ⟨⟨true,92383⟩,⟨true,91102⟩⟩, ⟨⟨false,9527⟩,⟨false,9732⟩⟩, ⟨⟨true,1052⟩,⟨true,971⟩⟩,
      ⟨⟨false,83⟩,⟨false,149⟩⟩, ⟨⟨true,43⟩,⟨false,22⟩⟩],
    ![⟨⟨false,1098444377421⟩,⟨false,1100579915073⟩⟩,
      ⟨⟨true,93514842030⟩,⟨true,93154882070⟩⟩, ⟨⟨false,8789775750⟩,⟨false,8837710160⟩⟩,
      ⟨⟨true,856517455⟩,⟨true,850489288⟩⟩, ⟨⟨false,84982667⟩,⟨false,85717030⟩⟩,
      ⟨⟨true,8681578⟩,⟨true,8593477⟩⟩, ⟨⟨false,884452⟩,⟨false,894945⟩⟩,
      ⟨⟨true,92895⟩,⟨true,91606⟩⟩, ⟨⟨false,9581⟩,⟨false,9787⟩⟩, ⟨⟨true,1058⟩,⟨true,977⟩⟩,
      ⟨⟨false,83⟩,⟨false,150⟩⟩, ⟨⟨true,43⟩,⟨false,22⟩⟩, ⟨⟨true,21⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,21⟩,⟨false,42⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,641583962484294⟩,⟨false,643773085790647⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z103D
