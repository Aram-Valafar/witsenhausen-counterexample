import Discharge.CalEarly.P1Z69D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z69B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z69D

set_option maxHeartbeats 4000000
set_option maxRecDepth 12000
set_option Elab.async false

private def grid : List SN := [
    ⟨true,1099511627776⟩, ⟨true,1065151889408⟩, ⟨true,1030792151040⟩, ⟨true,996432412672⟩,
    ⟨true,962072674304⟩, ⟨true,927712935936⟩, ⟨true,893353197568⟩, ⟨true,858993459200⟩,
    ⟨true,824633720832⟩, ⟨true,790273982464⟩, ⟨true,755914244096⟩, ⟨true,721554505728⟩,
    ⟨true,687194767360⟩, ⟨true,652835028992⟩, ⟨true,618475290624⟩, ⟨true,584115552256⟩,
    ⟨true,549755813888⟩, ⟨true,515396075520⟩, ⟨true,481036337152⟩, ⟨true,446676598784⟩,
    ⟨true,412316860416⟩, ⟨true,377957122048⟩, ⟨true,343597383680⟩, ⟨true,309237645312⟩,
    ⟨true,274877906944⟩, ⟨true,240518168576⟩, ⟨true,206158430208⟩, ⟨true,171798691840⟩,
    ⟨true,137438953472⟩, ⟨true,103079215104⟩, ⟨true,68719476736⟩, ⟨true,34359738368⟩,
    ⟨false,0⟩, ⟨false,34359738368⟩, ⟨false,68719476736⟩, ⟨false,103079215104⟩,
    ⟨false,137438953472⟩, ⟨false,171798691840⟩, ⟨false,206158430208⟩, ⟨false,240518168576⟩,
    ⟨false,274877906944⟩, ⟨false,309237645312⟩, ⟨false,343597383680⟩, ⟨false,377957122048⟩,
    ⟨false,412316860416⟩, ⟨false,446676598784⟩, ⟨false,481036337152⟩, ⟨false,515396075520⟩,
    ⟨false,549755813888⟩, ⟨false,584115552256⟩, ⟨false,618475290624⟩, ⟨false,652835028992⟩,
    ⟨false,687194767360⟩, ⟨false,721554505728⟩, ⟨false,755914244096⟩, ⟨false,790273982464⟩,
    ⟨false,824633720832⟩, ⟨false,858993459200⟩, ⟨false,893353197568⟩, ⟨false,927712935936⟩,
    ⟨false,962072674304⟩, ⟨false,996432412672⟩, ⟨false,1030792151040⟩,
    ⟨false,1065151889408⟩, ⟨false,1099511627776⟩]

private def midA : Iv := ⟨⟨false,7427384037708⟩,⟨false,7429014907690⟩⟩
private def halfA : Iv := ⟨⟨false,3667988362914⟩,⟨false,3668008253085⟩⟩
private def midB : Iv := ⟨⟨false,14896780758576⟩,⟨false,14898470594955⟩⟩
private def halfB : Iv := ⟨⟨false,3801408357949⟩,⟨false,3801447434184⟩⟩
private def midDiff : Iv := ⟨⟨true,7469455687267⟩,⟨true,7469396720865⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3710399058992⟩,⟨true,3710365606777⟩⟩,
    ⟨⟨false,128647460209⟩,⟨false,128647506343⟩⟩, ⟨⟨false,445659727⟩,⟨false,445751793⟩⟩,
    ⟨⟨true,20138061⟩,⟨true,20137038⟩⟩, ⟨⟨true,493388⟩,⟨true,493297⟩⟩,
    ⟨⟨false,23586⟩,⟨false,23593⟩⟩, ⟨⟨false,538⟩,⟨false,542⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3710366429479⟩,⟨false,3710398250120⟩⟩,
    ⟨⟨false,129446837141⟩,⟨false,129447189262⟩⟩, ⟨⟨false,828362673⟩,⟨false,828442395⟩⟩,
    ⟨⟨true,15617062⟩,⟨true,15616220⟩⟩, ⟨⟨true,779842⟩,⟨true,779785⟩⟩,
    ⟨⟨false,14822⟩,⟨false,14827⟩⟩, ⟨⟨false,822⟩,⟨false,826⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,952456268756⟩,⟨false,952613912082⟩⟩, [
        ⟨⟨false,948554235187⟩,⟨false,948715655012⟩⟩,
        ⟨⟨true,84491112717⟩,⟨true,84439470368⟩⟩, ⟨⟨false,7777133859⟩,⟨false,7787366584⟩⟩,
        ⟨⟨true,739891893⟩,⟨true,738245532⟩⟩, ⟨⟨false,71921611⟩,⟨false,72161855⟩⟩,
        ⟨⟨true,7195069⟩,⟨true,7161788⟩⟩, ⟨⟨false,726248⟩,⟨false,730742⟩⟩,
        ⟨⟨true,75372⟩,⟨true,74749⟩⟩, ⟨⟨false,7776⟩,⟨false,7887⟩⟩, ⟨⟨true,854⟩,⟨true,798⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,952456268756⟩,⟨false,952613912082⟩⟩,
        ⟨⟨true,84861703910⟩,⟨true,84809745509⟩⟩, ⟨⟨false,7813211267⟩,⟨false,7823513345⟩⟩,
        ⟨⟨true,743496192⟩,⟨true,741838458⟩⟩, ⟨⟨false,72286004⟩,⟨false,72527921⟩⟩,
        ⟨⟨true,7232820⟩,⟨true,7199309⟩⟩, ⟨⟨false,730161⟩,⟨false,734683⟩⟩,
        ⟨⟨true,75787⟩,⟨true,75163⟩⟩, ⟨⟨false,7822⟩,⟨false,7930⟩⟩, ⟨⟨true,858⟩,⟨true,806⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1632899144575⟩,⟨false,1633103821512⟩⟩, [
        ⟨⟨false,1628564663753⟩,⟨false,1628772718557⟩⟩,
        ⟨⟨true,105933498576⟩,⟨true,105849178462⟩⟩, ⟨⟨false,8640186048⟩,⟨false,8653979742⟩⟩,
        ⟨⟨true,778795184⟩,⟨true,776873856⟩⟩, ⟨⟨false,73752913⟩,⟨false,74013225⟩⟩,
        ⟨⟨true,7286549⟩,⟨true,7251820⟩⟩, ⟨⟨false,730772⟩,⟨false,735401⟩⟩,
        ⟨⟨true,75636⟩,⟨true,74964⟩⟩, ⟨⟨false,7769⟩,⟨false,7928⟩⟩, ⟨⟨true,886⟩,⟨true,782⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1632899144575⟩,⟨false,1633103821512⟩⟩,
        ⟨⟨true,106323521069⟩,⟨true,106238810790⟩⟩, ⟨⟨false,8677181303⟩,⟨false,8691051140⟩⟩,
        ⟨⟨true,782445151⟩,⟨true,780511923⟩⟩, ⟨⟨false,74119585⟩,⟨false,74381607⟩⟩,
        ⟨⟨true,7324419⟩,⟨true,7289458⟩⟩, ⟨⟨false,734690⟩,⟨false,739348⟩⟩,
        ⟨⟨true,76051⟩,⟨true,75378⟩⟩, ⟨⟨false,7815⟩,⟨false,7971⟩⟩, ⟨⟨true,890⟩,⟨true,790⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2068230862584⟩,⟨false,2068476733026⟩⟩, [
        ⟨⟨false,2063682739297⟩,⟨false,2063932082029⟩⟩,
        ⟨⟨true,94433736917⟩,⟨true,94327406955⟩⟩, ⟨⟨false,9066500863⟩,⟨false,9081631127⟩⟩,
        ⟨⟨true,760705281⟩,⟨true,758680644⟩⟩, ⟨⟨false,74578599⟩,⟨false,74846484⟩⟩,
        ⟨⟨true,7247129⟩,⟨true,7211833⟩⟩, ⟨⟨false,732697⟩,⟨false,737399⟩⟩,
        ⟨⟨true,75558⟩,⟨true,74838⟩⟩, ⟨⟨false,7756⟩,⟨false,7963⟩⟩, ⟨⟨true,902⟩,⟨true,750⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2068230862584⟩,⟨false,2068476733026⟩⟩,
        ⟨⟨true,94814666139⟩,⟨true,94707981079⟩⟩, ⟨⟨false,9103910140⟩,⟨false,9119118466⟩⟩,
        ⟨⟨true,764335463⟩,⟨true,762298772⟩⟩, ⟨⟨false,74946243⟩,⟨false,75215855⟩⟩,
        ⟨⟨true,7284951⟩,⟨true,7249418⟩⟩, ⟨⟨false,736615⟩,⟨false,741350⟩⟩,
        ⟨⟨true,75973⟩,⟨true,75252⟩⟩, ⟨⟨false,7802⟩,⟨false,8006⟩⟩, ⟨⟨true,906⟩,⟨true,758⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2317649995454⟩,⟨false,2317955093956⟩⟩, [
        ⟨⟨false,2312171029130⟩,⟨false,2312480258620⟩⟩,
        ⟨⟨true,73369437564⟩,⟨true,73247984416⟩⟩, ⟨⟨false,10922555651⟩,⟨false,10939616705⟩⟩,
        ⟨⟨true,591185282⟩,⟨true,588916992⟩⟩, ⟨⟨false,90563516⟩,⟨false,90868436⟩⟩,
        ⟨⟨true,5697386⟩,⟨true,5656756⟩⟩, ⟨⟨false,886511⟩,⟨false,891977⟩⟩,
        ⟨⟨true,60002⟩,⟨true,59151⟩⟩, ⟨⟨false,9339⟩,⟨false,9598⟩⟩, ⟨⟨true,759⟩,⟨true,559⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2317649995454⟩,⟨false,2317955093956⟩⟩,
        ⟨⟨true,73665335359⟩,⟨true,73543559418⟩⟩, ⟨⟨false,10967988297⟩,⟨false,10985122720⟩⟩,
        ⟨⟨true,594037708⟩,⟨true,591756555⟩⟩, ⟨⟨false,91008350⟩,⟨false,91315213⟩⟩,
        ⟨⟨true,5727393⟩,⟨true,5686492⟩⟩, ⟨⟨false,891233⟩,⟨false,896736⟩⟩,
        ⟨⟨true,60332⟩,⟨true,59483⟩⟩, ⟨⟨false,9395⟩,⟨false,9651⟩⟩, ⟨⟨true,762⟩,⟨true,565⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,96⟩,⟨false,96⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 (grid.drop 48) = accA48 := by
    decide +kernel

private theorem integralA :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R BandAcc.zero (grid.drop 0) = accA48 :=
    joinBand grid 0 stepA0 <|
    joinBand grid 16 stepA16 <|
    joinBand grid 32 stepA32 <|
    stepA48

private def accB0 : BandAcc :=
    ⟨true, ⟨⟨false,1995898007730⟩,⟨false,1996560635220⟩⟩, [
        ⟨⟨false,1987253080974⟩,⟨false,1987911342258⟩⟩,
        ⟨⟨true,182389328331⟩,⟨true,182212702613⟩⟩,
        ⟨⟨false,17236619046⟩,⟨false,17268212969⟩⟩, ⟨⟨true,1680063919⟩,⟨true,1675203247⟩⟩,
        ⟨⟨false,166580755⟩,⟨false,167274893⟩⟩, ⟨⟨true,16979027⟩,⟨true,16883936⟩⟩,
        ⟨⟨false,1738525⟩,⟨false,1751252⟩⟩, ⟨⟨true,183054⟩,⟨true,181353⟩⟩,
        ⟨⟨false,19109⟩,⟨false,19361⟩⟩, ⟨⟨true,2084⟩,⟨true,2014⟩⟩,
        ⟨⟨false,195⟩,⟨false,246⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1995898007730⟩,⟨false,1996560635220⟩⟩,
        ⟨⟨true,183230910943⟩,⟨true,183052993797⟩⟩,
        ⟨⟨false,17320186696⟩,⟨false,17352010127⟩⟩, ⟨⟨true,1688569993⟩,⟨true,1683674284⟩⟩,
        ⟨⟨false,167453116⟩,⟨false,168152237⟩⟩, ⟨⟨true,17070725⟩,⟨true,16974953⟩⟩,
        ⟨⟨false,1748125⟩,⟨false,1760940⟩⟩, ⟨⟨true,184088⟩,⟨true,182374⟩⟩,
        ⟨⟨false,19219⟩,⟨false,19471⟩⟩, ⟨⟨true,2095⟩,⟨true,2027⟩⟩,
        ⟨⟨false,197⟩,⟨false,247⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2884364441746⟩,⟨false,2885277365566⟩⟩, [
        ⟨⟨false,2875078464676⟩,⟨false,2875985885995⟩⟩,
        ⟨⟨true,212821541781⟩,⟨true,212579919187⟩⟩,
        ⟨⟨false,18515970520⟩,⟨false,18553895497⟩⟩, ⟨⟨true,1739544919⟩,⟨true,1734195741⟩⟩,
        ⟨⟨false,169441860⟩,⟨false,170171731⟩⟩, ⟨⟨true,17124916⟩,⟨true,17027259⟩⟩,
        ⟨⟨false,1745854⟩,⟨false,1758792⟩⟩, ⟨⟨true,183472⟩,⟨true,181718⟩⟩,
        ⟨⟨false,19110⟩,⟨false,19410⟩⟩, ⟨⟨true,2116⟩,⟨true,1998⟩⟩,
        ⟨⟨false,179⟩,⟨false,278⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2884364441746⟩,⟨false,2885277365566⟩⟩,
        ⟨⟨true,213692833070⟩,⟨true,213449774581⟩⟩,
        ⟨⟨false,18600972341⟩,⟨false,18639139310⟩⟩, ⟨⟨true,1748123824⟩,⟨true,1742738652⟩⟩,
        ⟨⟨false,170317904⟩,⟨false,171052833⟩⟩, ⟨⟨true,17216811⟩,⟨true,17118469⟩⟩,
        ⟨⟨false,1755464⟩,⟨false,1768491⟩⟩, ⟨⟨true,184507⟩,⟨true,182739⟩⟩,
        ⟨⟨false,19220⟩,⟨false,19520⟩⟩, ⟨⟨true,2127⟩,⟨true,2011⟩⟩,
        ⟨⟨false,181⟩,⟨false,279⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3235683013662⟩,⟨false,3236714942063⟩⟩, [
        ⟨⟨false,3226247079742⟩,⟨false,3227273674083⟩⟩,
        ⟨⟨true,204397390984⟩,⟨true,204133369208⟩⟩,
        ⟨⟨false,18815075017⟩,⟨false,18854001865⟩⟩, ⟨⟨true,1727159666⟩,⟨true,1721744733⟩⟩,
        ⟨⟨false,169998689⟩,⟨false,170733387⟩⟩, ⟨⟨true,17098592⟩,⟨true,17000558⟩⟩,
        ⟨⟨false,1747125⟩,⟨false,1760127⟩⟩, ⟨⟨true,183426⟩,⟨true,181624⟩⟩,
        ⟨⟨false,19095⟩,⟨false,19443⟩⟩, ⟨⟨true,2132⟩,⟨true,1966⟩⟩,
        ⟨⟨false,163⟩,⟨false,310⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3235683013662⟩,⟨false,3236714942063⟩⟩,
        ⟨⟨true,205262459531⟩,⟨true,204997022590⟩⟩,
        ⟨⟨false,18900356961⟩,⟨false,18939525120⟩⟩, ⟨⟨true,1735725347⟩,⟨true,1730274338⟩⟩,
        ⟨⟨false,170875380⟩,⟨false,171615142⟩⟩, ⟨⟨true,17190454⟩,⟨true,17091734⟩⟩,
        ⟨⟨false,1756736⟩,⟨false,1769828⟩⟩, ⟨⟨true,184461⟩,⟨true,182645⟩⟩,
        ⟨⟨false,19205⟩,⟨false,19553⟩⟩, ⟨⟨true,2143⟩,⟨true,1979⟩⟩,
        ⟨⟨false,165⟩,⟨false,311⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3359080146885⟩,⟨false,3360178802759⟩⟩, [
        ⟨⟨false,3349202308835⟩,⟨false,3350296018159⟩⟩,
        ⟨⟨true,194193278782⟩,⟨true,193921853658⟩⟩,
        ⟨⟨false,19696094900⟩,⟨false,19736142883⟩⟩, ⟨⟨true,1648126055⟩,⟨true,1642586139⟩⟩,
        ⟨⟨false,177340892⟩,⟨false,178090860⟩⟩, ⟨⟨true,16395144⟩,⟨true,16294943⟩⟩,
        ⟨⟨false,1816329⟩,⟨false,1829656⟩⟩, ⟨⟨true,176478⟩,⟨true,174602⟩⟩,
        ⟨⟨false,19787⟩,⟨false,20185⟩⟩, ⟨⟨true,2080⟩,⟨true,1866⟩⟩,
        ⟨⟨false,150⟩,⟨false,345⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3359080146885⟩,⟨false,3360178802759⟩⟩,
        ⟨⟨true,195018707913⟩,⟨true,194745873944⟩⟩,
        ⟨⟨false,19785060702⟩,⟨false,19825349487⟩⟩, ⟨⟨true,1656338578⟩,⟨true,1650762621⟩⟩,
        ⟨⟨false,178252337⟩,⟨false,179007409⟩⟩, ⟨⟨true,16483510⟩,⟨true,16382608⟩⟩,
        ⟨⟨false,1826299⟩,⟨false,1839720⟩⟩, ⟨⟨true,177476⟩,⟨true,175584⟩⟩,
        ⟨⟨false,19900⟩,⟨false,20299⟩⟩, ⟨⟨true,2091⟩,⟨true,1879⟩⟩,
        ⟨⟨false,152⟩,⟨false,347⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,96⟩,⟨false,96⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 (grid.drop 48) = accB48 := by
    decide +kernel

private theorem integralB :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R BandAcc.zero (grid.drop 0) = accB48 :=
    joinBand grid 0 stepB0 <|
    joinBand grid 16 stepB16 <|
    joinBand grid 32 stepB32 <|
    stepB48

theorem enclosed {θ : ℝ}
        (hz : (⟨⟨false,730144440320⟩,⟨false,738734374912⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,730144440320⟩,⟨false,738734374912⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z69B1
