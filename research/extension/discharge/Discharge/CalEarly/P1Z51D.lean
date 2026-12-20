import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z51D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929472228746⟩
def d1 : SN := ⟨false,211076219679⟩
def BA : BandData :=
    ⟨⟨true,3709223978045⟩, 129106082984,
    ![⟨⟨false,1096772162823⟩,⟨false,1097063198376⟩⟩,
      ⟨⟨true,34550453732⟩,⟨true,34450791705⟩⟩, ⟨⟨false,5171739300⟩,⟨false,5182559149⟩⟩,
      ⟨⟨true,278325302⟩,⟨true,276724008⟩⟩, ⟨⟨false,42842471⟩,⟨false,43024927⟩⟩,
      ⟨⟨true,2681910⟩,⟨true,2655781⟩⟩, ⟨⟨false,419116⟩,⟨false,422224⟩⟩,
      ⟨⟨true,28244⟩,⟨true,27748⟩⟩, ⟨⟨false,4413⟩,⟨false,4543⟩⟩, ⟨⟨true,357⟩,⟨true,260⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099367463726⟩,⟨false,1099655810731⟩⟩,
      ⟨⟨true,34689762570⟩,⟨true,34589675732⟩⟩, ⟨⟨false,5193231570⟩,⟨false,5204105908⟩⟩,
      ⟨⟨true,279668038⟩,⟨true,278057129⟩⟩, ⟨⟨false,43052773⟩,⟨false,43236413⟩⟩,
      ⟨⟨true,2696037⟩,⟨true,2669729⟩⟩, ⟨⟨false,421350⟩,⟨false,424474⟩⟩,
      ⟨⟨true,28400⟩,⟨true,27900⟩⟩, ⟨⟨false,4437⟩,⟨false,4568⟩⟩, ⟨⟨true,359⟩,⟨true,262⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3709223978045⟩, 130280640260,
    ![⟨⟨false,1095927316227⟩,⟨false,1096640121846⟩⟩,
      ⟨⟨true,63387617409⟩,⟨true,63253010143⟩⟩, ⟨⟨false,6432276757⟩,⟨false,6450673947⟩⟩,
      ⟨⟨true,537926333⟩,⟨true,535451889⟩⟩, ⟨⟨false,57871411⟩,⟨false,58191502⟩⟩,
      ⟨⟨true,5351783⟩,⟨true,5309728⟩⟩, ⟨⟨false,592449⟩,⟨false,597845⟩⟩,
      ⟨⟨true,57620⟩,⟨true,56875⟩⟩, ⟨⟨false,6452⟩,⟨false,6597⟩⟩, ⟨⟨true,680⟩,⟨true,607⟩⟩,
      ⟨⟨false,48⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099154741285⟩,⟨false,1099868630145⟩⟩,
      ⟨⟨true,63657027587⟩,⟨true,63521624000⟩⟩, ⟨⟨false,6461308730⟩,⟨false,6479822464⟩⟩,
      ⟨⟨true,540607115⟩,⟨true,538116200⟩⟩, ⟨⟨false,58168706⟩,⟨false,58490987⟩⟩,
      ⟨⟨true,5380635⟩,⟨true,5338286⟩⟩, ⟨⟨false,595701⟩,⟨false,601137⟩⟩,
      ⟨⟨true,57944⟩,⟨true,57196⟩⟩, ⟨⟨false,6489⟩,⟨false,6635⟩⟩, ⟨⟨true,684⟩,⟨true,611⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11388990657029⟩,⟨false,11403485569212⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z51D
