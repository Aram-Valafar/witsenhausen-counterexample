import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z4D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553470837032⟩
def d1 : SN := ⟨false,232930116386⟩
def BA : BandData :=
    ⟨⟨true,4132102494333⟩, 133102456363,
    ![⟨⟨false,1095125929985⟩,⟨false,1095675285768⟩⟩,
      ⟨⟨true,84762342112⟩,⟨true,84604163398⟩⟩, ⟨⟨false,8190521824⟩,⟨false,8212679327⟩⟩,
      ⟨⟨true,791313001⟩,⟨true,788343952⟩⟩, ⟨⟨false,81637597⟩,⟨false,82012098⟩⟩,
      ⟨⟨true,8414078⟩,⟨true,8366832⟩⟩, ⟨⟨false,896468⟩,⟨false,902375⟩⟩,
      ⟨⟨true,95638⟩,⟨true,94798⟩⟩, ⟨⟨false,10322⟩,⟨false,10542⟩⟩,
      ⟨⟨true,1197⟩,⟨true,1049⟩⟩, ⟨⟨false,72⟩,⟨false,212⟩⟩, ⟨⟨true,80⟩,⟨false,58⟩⟩],
    ![⟨⟨false,1099239975302⟩,⟨false,1099783347383⟩⟩,
      ⟨⟨true,85158653755⟩,⟨true,84999781250⟩⟩, ⟨⟨false,8231492054⟩,⟨false,8253759142⟩⟩,
      ⟨⟨true,795527989⟩,⟨true,792543259⟩⟩, ⟨⟨false,82087576⟩,⟨false,82464148⟩⟩,
      ⟨⟨true,8461964⟩,⟨true,8414449⟩⟩, ⟨⟨false,901680⟩,⟨false,907619⟩⟩,
      ⟨⟨true,96206⟩,⟨true,95360⟩⟩, ⟨⟨false,10384⟩,⟨false,10604⟩⟩,
      ⟨⟨true,1204⟩,⟨true,1056⟩⟩, ⟨⟨false,74⟩,⟨false,212⟩⟩, ⟨⟨true,80⟩,⟨false,58⟩⟩,
      ⟨⟨true,46⟩,⟨false,91⟩⟩, ⟨⟨true,69⟩,⟨false,68⟩⟩, ⟨⟨true,46⟩,⟨false,91⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4132102494333⟩, 135518759388,
    ![⟨⟨false,1093449578268⟩,⟨false,1095622383486⟩⟩,
      ⟨⟨true,99475922617⟩,⟨true,99094944126⟩⟩, ⟨⟨false,9898498443⟩,⟨false,9952157791⟩⟩,
      ⟨⟨true,1022198561⟩,⟨true,1015068310⟩⟩, ⟨⟨false,107221398⟩,⟨false,108139531⟩⟩,
      ⟨⟨true,11587792⟩,⟨true,11471444⟩⟩, ⟨⟨false,1247359⟩,⟨false,1261974⟩⟩,
      ⟨⟨true,138478⟩,⟨true,136613⟩⟩, ⟨⟨false,15106⟩,⟨false,15386⟩⟩,
      ⟨⟨true,1737⟩,⟨true,1653⟩⟩, ⟨⟨false,167⟩,⟨false,228⟩⟩, ⟨⟨true,49⟩,⟨false,9⟩⟩],
    ![⟨⟨false,1098428246340⟩,⟨false,1100596077753⟩⟩,
      ⟨⟨true,99987640236⟩,⟨true,99604744070⟩⟩, ⟨⟨false,9952351450⟩,⟨false,10006299002⟩⟩,
      ⟨⟨true,1028000584⟩,⟨true,1020830291⟩⟩, ⟨⟨false,107847970⟩,⟨false,108771435⟩⟩,
      ⟨⟨true,11657122⟩,⟨true,11540083⟩⟩, ⟨⟨false,1254960⟩,⟨false,1269664⟩⟩,
      ⟨⟨true,139335⟩,⟨true,137458⟩⟩, ⟨⟨false,15201⟩,⟨false,15481⟩⟩,
      ⟨⟨true,1748⟩,⟨true,1664⟩⟩, ⟨⟨false,168⟩,⟨false,229⟩⟩, ⟨⟨true,49⟩,⟨false,9⟩⟩,
      ⟨⟨true,18⟩,⟨false,39⟩⟩, ⟨⟨true,28⟩,⟨false,28⟩⟩, ⟨⟨true,19⟩,⟨false,38⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,567845802633765⟩,⟨false,569778214127326⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z4D
