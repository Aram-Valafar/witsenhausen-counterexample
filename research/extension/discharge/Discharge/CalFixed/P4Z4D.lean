import Discharge.CalLinksBandsMid

open MeasureTheory ProbabilityTheory Function Filter Set Real
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor.Discharge.CalFixed.P4Z4D

open Parameters Cal Shape CalLinksCore CalLinksKernel CalLinksEval CalLinksCheck CalLinksDriver CalLinksBands CalLinksBandsMid

def d0 : SN := ⟨false, 35132199548954⟩
def d1 : SN := ⟨false, 6681893358⟩
def BA : BandData := ⟨⟨true, 4434936000577⟩, 138167172516, ![⟨⟨false, 1094164853604⟩, ⟨false, 1094402125429⟩⟩, ⟨⟨true, 102109703633⟩, ⟨true, 102028801213⟩⟩, ⟨⟨false, 10420030823⟩, ⟨false, 10433394495⟩⟩, ⟨⟨true, 1094878672⟩, ⟨true, 1092922573⟩⟩, ⟨⟨false, 117885407⟩, ⟨false, 118154082⟩⟩, ⟨⟨true, 12919588⟩, ⟨true, 12883625⟩⟩, ⟨⟨false, 1429773⟩, ⟨false, 1434523⟩⟩, ⟨⟨true, 160538⟩, ⟨true, 159880⟩⟩, ⟨⟨false, 18044⟩, ⟨false, 18172⟩⟩, ⟨⟨true, 2085⟩, ⟨true, 2024⟩⟩, ⟨⟨false, 215⟩, ⟨false, 269⟩⟩, ⟨⟨true, 52⟩, ⟨false, 1⟩⟩], ![⟨⟨false, 1099394670144⟩, ⟨false, 1099628597850⟩⟩, ⟨⟨true, 102658696023⟩, ⟨true, 102576941440⟩⟩, ⟨⟨false, 10479159552⟩, ⟨false, 10492644290⟩⟩, ⟨⟨true, 1101357808⟩, ⟨true, 1099385180⟩⟩, ⟨⟨false, 118602651⟩, ⟨false, 118873521⟩⟩, ⟨⟨true, 13000094⟩, ⟨true, 12963844⟩⟩, ⟨⟨false, 1438836⟩, ⟨false, 1443623⟩⟩, ⟨⟨true, 161572⟩, ⟨true, 160909⟩⟩, ⟨⟨false, 18162⟩, ⟨false, 18291⟩⟩, ⟨⟨true, 2099⟩, ⟨true, 2037⟩⟩, ⟨⟨false, 216⟩, ⟨false, 270⟩⟩, ⟨⟨true, 52⟩, ⟨false, 1⟩⟩, ⟨⟨true, 16⟩, ⟨false, 37⟩⟩, ⟨⟨true, 26⟩, ⟨false, 26⟩⟩, ⟨⟨true, 18⟩, ⟨false, 35⟩⟩]⟩
def BB : BandData := ⟨⟨false, 4434936000577⟩, 122015147198, ![⟨⟨false, 1094904879573⟩, ⟨false, 1095435578637⟩⟩, ⟨⟨true, 94502807237⟩, ⟨true, 94372963723⟩⟩, ⟨⟨false, 8653732050⟩, ⟨false, 8672702411⟩⟩, ⟨⟨true, 816200986⟩, ⟨true, 813751084⟩⟩, ⟨⟨false, 78143669⟩, ⟨false, 78441991⟩⟩, ⟨⟨true, 7637730⟩, ⟨true, 7602474⟩⟩, ⟨⟨false, 748407⟩, ⟨false, 752513⟩⟩, ⟨⟨true, 74757⟩, ⟨true, 74262⟩⟩, ⟨⟨false, 7417⟩, ⟨false, 7499⟩⟩, ⟨⟨true, 767⟩, ⟨true, 731⟩⟩, ⟨⟨false, 64⟩, ⟨false, 95⟩⟩, ⟨⟨true, 22⟩, ⟨false, 8⟩⟩], ![⟨⟨false, 1099248396525⟩, ⟨false, 1099774922062⟩⟩, ⟨⟨true, 94911784532⟩, ⟨true, 94780870473⟩⟩, ⟨⟨false, 8692905164⟩, ⟨false, 8712010036⟩⟩, ⟨⟨true, 820028466⟩, ⟨true, 817562363⟩⟩, ⟨⟨false, 78518881⟩, ⟨false, 78819104⟩⟩, ⟨⟨true, 7675189⟩, ⟨true, 7639713⟩⟩, ⟨⟨false, 752131⟩, ⟨false, 756262⟩⟩, ⟨⟨true, 75134⟩, ⟨true, 74636⟩⟩, ⟨⟨false, 7455⟩, ⟨false, 7537⟩⟩, ⟨⟨true, 771⟩, ⟨true, 735⟩⟩, ⟨⟨false, 64⟩, ⟨false, 96⟩⟩, ⟨⟨true, 22⟩, ⟨false, 8⟩⟩, ⟨⟨true, 10⟩, ⟨false, 20⟩⟩, ⟨⟨true, 15⟩, ⟨false, 15⟩⟩, ⟨⟨true, 10⟩, ⟨false, 20⟩⟩]⟩
def M_iv : Iv := ⟨⟨false, 9143118838827348⟩, ⟨false, 9153027769934447⟩⟩

end Witsenhausen.Anchor.Discharge.CalFixed.P4Z4D
