import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z3D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526514740605⟩
def d1 : SN := ⟨false,220911706779⟩
def BA : BandData :=
    ⟨⟨true,3883720382895⟩, 130234442447,
    ![⟨⟨false,1096078510614⟩,⟨false,1096545844111⟩⟩,
      ⟨⟨true,62461817217⟩,⟨true,62297329442⟩⟩, ⟨⟨false,6374639289⟩,⟨false,6394493637⟩⟩,
      ⟨⟨true,528812760⟩,⟨true,526155619⟩⟩, ⟨⟨false,57191176⟩,⟨false,57502804⟩⟩,
      ⟨⟨true,5253228⟩,⟨true,5213480⟩⟩, ⟨⟨false,584971⟩,⟨false,589702⟩⟩,
      ⟨⟨true,56522⟩,⟨true,55827⟩⟩, ⟨⟨false,6343⟩,⟨false,6536⟩⟩, ⟨⟨true,699⟩,⟨true,562⟩⟩,
      ⟨⟨false,23⟩,⟨false,153⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩],
    ![⟨⟨false,1099280709675⟩,⟨false,1099742594384⟩⟩,
      ⟨⟨true,62726527683⟩,⟨true,62561413281⟩⟩, ⟨⟨false,6403341018⟩,⟨false,6423285907⟩⟩,
      ⟨⟨true,531443199⟩,⟨true,528772596⟩⟩, ⟨⟨false,57484811⟩,⟨false,57798113⟩⟩,
      ⟨⟨true,5281506⟩,⟨true,5241536⟩⟩, ⟨⟨false,588184⟩,⟨false,592943⟩⟩,
      ⟨⟨true,56840⟩,⟨true,56141⟩⟩, ⟨⟨false,6381⟩,⟨false,6572⟩⟩, ⟨⟨true,703⟩,⟨true,566⟩⟩,
      ⟨⟨false,23⟩,⟨false,153⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩,
      ⟨⟨true,65⟩,⟨false,65⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3883720382895⟩, 133114113407,
    ![⟨⟨false,1094999027594⟩,⟨false,1095804036012⟩⟩,
      ⟨⟨true,84771262621⟩,⟨true,84571569615⟩⟩, ⟨⟨false,8185652293⟩,⟨false,8214160874⟩⟩,
      ⟨⟨true,791487573⟩,⟨true,787652261⟩⟩, ⟨⟨false,81544315⟩,⟨false,82036554⟩⟩,
      ⟨⟨true,8417076⟩,⟨true,8354433⟩⟩, ⟨⟨false,894877⟩,⟨false,902742⟩⟩,
      ⟨⟨true,95657⟩,⟨true,94619⟩⟩, ⟨⟨false,10324⟩,⟨false,10509⟩⟩,
      ⟨⟨true,1165⟩,⟨true,1082⟩⟩, ⟨⟨false,97⟩,⟨false,168⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩],
    ![⟨⟨false,1099111830371⟩,⟨false,1099911570606⟩⟩,
      ⟨⟨true,85167544879⟩,⟨true,84966956214⟩⟩, ⟨⟨false,8226587292⟩,⟨false,8255241246⟩⟩,
      ⟨⟨true,795702859⟩,⟨true,791846532⟩⟩, ⟨⟨false,81993609⟩,⟨false,82488674⟩⟩,
      ⟨⟨true,8464972⟩,⟨true,8401957⟩⟩, ⟨⟨false,900075⟩,⟨false,907987⟩⟩,
      ⟨⟨true,96223⟩,⟨true,95180⟩⟩, ⟨⟨false,10386⟩,⟨false,10572⟩⟩,
      ⟨⟨true,1171⟩,⟨true,1089⟩⟩, ⟨⟨false,99⟩,⟨false,169⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩,
      ⟨⟨true,23⟩,⟨false,47⟩⟩, ⟨⟨true,35⟩,⟨false,34⟩⟩, ⟨⟨true,23⟩,⟨false,46⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,64346962423101⟩,⟨false,64460434176449⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z3D
