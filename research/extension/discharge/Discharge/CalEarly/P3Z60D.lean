import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z60D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553660482006⟩
def d1 : SN := ⟨false,233381498170⟩
def BA : BandData :=
    ⟨⟨true,4137965598004⟩, 133215431002,
    ![⟨⟨false,1095094929363⟩,⟨false,1095648500008⟩⟩,
      ⟨⟨true,85308023869⟩,⟨true,85147941873⟩⟩, ⟨⟨false,8247898172⟩,⟨false,8270433721⟩⟩,
      ⟨⟨true,799139544⟩,⟨true,796114687⟩⟩, ⟨⟨false,82476597⟩,⟨false,82859023⟩⟩,
      ⟨⟨true,8518457⟩,⟨true,8470166⟩⟩, ⟨⟨false,907844⟩,⟨false,913886⟩⟩,
      ⟨⟨true,97026⟩,⟨true,96170⟩⟩, ⟨⟨false,10476⟩,⟨false,10696⟩⟩,
      ⟨⟨true,1215⟩,⟨true,1069⟩⟩, ⟨⟨false,77⟩,⟨false,212⟩⟩, ⟨⟨true,79⟩,⟨false,56⟩⟩],
    ![⟨⟨false,1099237923244⟩,⟨false,1099785400459⟩⟩,
      ⟨⟨true,85708251491⟩,⟨true,85547467890⟩⟩, ⟨⟨false,8289290364⟩,⟨false,8311937351⟩⟩,
      ⟨⟨true,803406780⟩,⟨true,800365945⟩⟩, ⟨⟨false,82932295⟩,⟨false,83316837⟩⟩,
      ⟨⟨true,8567038⟩,⟨true,8518473⟩⟩, ⟨⟨false,913132⟩,⟨false,919209⟩⟩,
      ⟨⟨true,97602⟩,⟨true,96741⟩⟩, ⟨⟨false,10539⟩,⟨false,10759⟩⟩,
      ⟨⟨true,1220⟩,⟨true,1076⟩⟩, ⟨⟨false,77⟩,⟨false,213⟩⟩, ⟨⟨true,79⟩,⟨false,56⟩⟩,
      ⟨⟨true,45⟩,⟨false,89⟩⟩, ⟨⟨true,67⟩,⟨false,67⟩⟩, ⟨⟨true,45⟩,⟨false,89⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4137965598004⟩, 131408583950,
    ![⟨⟨false,1093793127333⟩,⟨false,1095944442853⟩⟩,
      ⟨⟨true,95860392864⟩,⟨true,95496142383⟩⟩, ⟨⟨false,9238293669⟩,⟨false,9287875447⟩⟩,
      ⟨⟨true,923385339⟩,⟨true,917006156⟩⟩, ⟨⟨false,93891396⟩,⟨false,94687007⟩⟩,
      ⟨⟨true,9830678⟩,⟨true,9732957⟩⟩, ⟨⟨false,1026228⟩,⟨false,1038137⟩⟩,
      ⟨⟨true,110424⟩,⟨true,108937⟩⟩, ⟨⟨false,11677⟩,⟨false,11907⟩⟩,
      ⟨⟨true,1311⟩,⟨true,1230⟩⟩, ⟨⟨false,114⟩,⟨false,178⟩⟩, ⟨⟨true,44⟩,⟨false,17⟩⟩],
    ![⟨⟨false,1098438785290⟩,⟨false,1100585518105⟩⟩,
      ⟨⟨true,96322606553⟩,⟨true,95956571698⟩⟩, ⟨⟨false,9285439078⟩,⟨false,9335277387⟩⟩,
      ⟨⟨true,928307118⟩,⟨true,921893617⟩⟩, ⟨⟨false,94406754⟩,⟨false,95206775⟩⟩,
      ⟨⟨true,9885954⟩,⟨true,9787679⟩⟩, ⟨⟨false,1032104⟩,⟨false,1044083⟩⟩,
      ⟨⟨true,111066⟩,⟨true,109571⟩⟩, ⟨⟨false,11746⟩,⟨false,11977⟩⟩,
      ⟨⟨true,1319⟩,⟨true,1237⟩⟩, ⟨⟨false,115⟩,⟨false,179⟩⟩, ⟨⟨true,45⟩,⟨false,17⟩⟩,
      ⟨⟨true,20⟩,⟨false,41⟩⟩, ⟨⟨true,30⟩,⟨false,30⟩⟩, ⟨⟨true,20⟩,⟨false,40⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,608348252210403⟩,⟨false,610419100386257⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z60D
