import Discharge.CalEarly.P1Z68D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z68B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z68D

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

private def midA : Iv := ⟨⟨false,7422491480072⟩,⟨false,7424122324082⟩⟩
private def halfA : Iv := ⟨⟨false,3667928718951⟩,⟨false,3667948596030⟩⟩
private def midB : Iv := ⟨⟨false,14891711355280⟩,⟨false,14893401140413⟩⟩
private def halfB : Iv := ⟨⟨false,3801291156251⟩,⟨false,3801330220304⟩⟩
private def midDiff : Iv := ⟨⟨true,7469278816332⟩,⟨true,7469219875205⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3710303612903⟩,⟨true,3710270217218⟩⟩,
    ⟨⟨false,128647322129⟩,⟨false,128647368152⟩⟩, ⟨⟨false,445385127⟩,⟨false,445477183⟩⟩,
    ⟨⟨true,20141110⟩,⟨true,20140088⟩⟩, ⟨⟨true,493135⟩,⟨true,493043⟩⟩,
    ⟨⟨false,23592⟩,⟨false,23599⟩⟩, ⟨⟨false,538⟩,⟨false,542⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3710271024892⟩,⟨false,3710302819060⟩⟩,
    ⟨⟨false,129445781413⟩,⟨false,129446133252⟩⟩, ⟨⟨false,828124398⟩,⟨false,828204112⟩⟩,
    ⟨⟨true,15619490⟩,⟨true,15618649⟩⟩, ⟨⟨true,779687⟩,⟨true,779631⟩⟩,
    ⟨⟨false,14826⟩,⟨false,14831⟩⟩, ⟨⟨false,822⟩,⟨false,826⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,952019077869⟩,⟨false,952176680848⟩⟩, [
        ⟨⟨false,948121398324⟩,⟨false,948282776597⟩⟩,
        ⟨⟨true,84423711393⟩,⟨true,84372162010⟩⟩, ⟨⟨false,7768467137⟩,⟨false,7778680919⟩⟩,
        ⟨⟨true,738845938⟩,⟨true,737202781⟩⟩, ⟨⟨false,71799637⟩,⟨false,72039376⟩⟩,
        ⟨⟨true,7180894⟩,⟨true,7147690⟩⟩, ⟨⟨false,724623⟩,⟨false,729109⟩⟩,
        ⟨⟨true,75184⟩,⟨true,74564⟩⟩, ⟨⟨false,7754⟩,⟨false,7867⟩⟩, ⟨⟨true,852⟩,⟨true,795⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,952019077869⟩,⟨false,952176680848⟩⟩,
        ⟨⟨true,84793778517⟩,⟨true,84741913322⟩⟩, ⟨⟨false,7804483277⟩,⟨false,7814766309⟩⟩,
        ⟨⟨true,742443135⟩,⟨true,740788622⟩⟩, ⟨⟨false,72163214⟩,⟨false,72404624⟩⟩,
        ⟨⟨true,7218550⟩,⟨true,7185112⟩⟩, ⟨⟨false,728525⟩,⟨false,733041⟩⟩,
        ⟨⟨true,75597⟩,⟨true,74975⟩⟩, ⟨⟨false,7799⟩,⟨false,7910⟩⟩, ⟨⟨true,855⟩,⟨true,802⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1632352195922⟩,⟨false,1632556768474⟩⟩, [
        ⟨⟨false,1628022793538⟩,⟨false,1628230741647⟩⟩,
        ⟨⟨true,105841828230⟩,⟨true,105757652422⟩⟩, ⟨⟨false,8630075524⟩,⟨false,8643844897⟩⟩,
        ⟨⟨true,777663998⟩,⟨true,775746415⟩⟩, ⟨⟨false,73625987⟩,⟨false,73885744⟩⟩,
        ⟨⟨true,7272082⟩,⟨true,7237432⟩⟩, ⟨⟨false,729131⟩,⟨false,733750⟩⟩,
        ⟨⟨true,75447⟩,⟨true,74777⟩⟩, ⟨⟨false,7747⟩,⟨false,7908⟩⟩, ⟨⟨true,884⟩,⟨true,779⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1632352195922⟩,⟨false,1632556768474⟩⟩,
        ⟨⟨true,106231284094⟩,⟨true,106146718447⟩⟩, ⟨⟨false,8667007030⟩,⟨false,8680852425⟩⟩,
        ⟨⟨true,781306720⟩,⟨true,779377254⟩⟩, ⟨⟨false,73991834⟩,⟨false,74253299⟩⟩,
        ⟨⟨true,7309856⟩,⟨true,7274971⟩⟩, ⟨⟨false,733037⟩,⟨false,737688⟩⟩,
        ⟨⟨true,75860⟩,⟨true,75189⟩⟩, ⟨⟨false,7792⟩,⟨false,7951⟩⟩, ⟨⟨true,887⟩,⟨true,786⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2067744866012⟩,⟨false,2067990593830⟩⟩, [
        ⟨⟨false,2063201438467⟩,⟨false,2063450636204⟩⟩,
        ⟨⟨true,94327148108⟩,⟨true,94220985861⟩⟩, ⟨⟨false,9057155444⟩,⟨false,9072260956⟩⟩,
        ⟨⟨true,759532536⟩,⟨true,757511562⟩⟩, ⟨⟨false,74453984⟩,⟨false,74721328⟩⟩,
        ⟨⟨true,7232532⟩,⟨true,7197313⟩⟩, ⟨⟨false,731062⟩,⟨false,735757⟩⟩,
        ⟨⟨true,75369⟩,⟨true,74650⟩⟩, ⟨⟨false,7734⟩,⟨false,7943⟩⟩, ⟨⟨true,900⟩,⟨true,747⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2067744866012⟩,⟨false,2067990593830⟩⟩,
        ⟨⟨true,94707489867⟩,⟨true,94600972884⟩⟩, ⟨⟨false,9094502131⟩,⟨false,9109685582⟩⟩,
        ⟨⟨true,763155408⟩,⟨true,761122393⟩⟩, ⟨⟨false,74820811⟩,⟨false,75089872⟩⟩,
        ⟨⟨true,7270257⟩,⟨true,7234802⟩⟩, ⟨⟨false,734971⟩,⟨false,739698⟩⟩,
        ⟨⟨true,75782⟩,⟨true,75062⟩⟩, ⟨⟨false,7779⟩,⟨false,7986⟩⟩, ⟨⟨true,903⟩,⟨true,754⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2317274989882⟩,⟨false,2317579939040⟩⟩, [
        ⟨⟨false,2311799666630⟩,⟨false,2312108743711⟩⟩,
        ⟨⟨true,73245993133⟩,⟨true,73124714159⟩⟩, ⟨⟨false,10915309722⟩,⟨false,10932345278⟩⟩,
        ⟨⟨true,589768651⟩,⟨true,587504046⟩⟩, ⟨⟨false,90466513⟩,⟨false,90770911⟩⟩,
        ⟨⟨true,5679687⟩,⟨true,5639127⟩⟩, ⟨⟨false,885225⟩,⟨false,890683⟩⟩,
        ⟨⟨true,59773⟩,⟨true,58924⟩⟩, ⟨⟨false,9321⟩,⟨false,9582⟩⟩, ⟨⟨true,757⟩,⟨true,555⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2317274989882⟩,⟨false,2317579939040⟩⟩,
        ⟨⟨true,73541181145⟩,⟨true,73419579719⟩⟩, ⟨⟨false,10960693627⟩,⟨false,10977802441⟩⟩,
        ⟨⟨true,592612209⟩,⟨true,590334755⟩⟩, ⟨⟨false,90910710⟩,⟨false,91217036⟩⟩,
        ⟨⟨true,5709578⟩,⟨true,5668748⟩⟩, ⟨⟨false,889942⟩,⟨false,895436⟩⟩,
        ⟨⟨true,60102⟩,⟨true,59251⟩⟩, ⟨⟨false,9376⟩,⟨false,9636⟩⟩, ⟨⟨true,758⟩,⟨true,561⟩⟩,
        ⟨⟨false,29⟩,⟨false,224⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1994833038490⟩,⟨false,1995494931896⟩⟩, [
        ⟨⟨false,1986187860312⟩,⟨false,1986845387536⟩⟩,
        ⟨⟨true,182344472482⟩,⟨true,182168033950⟩⟩,
        ⟨⟨false,17237111579⟩,⟨false,17268680730⟩⟩, ⟨⟨true,1680547033⟩,⟨true,1675688757⟩⟩,
        ⟨⟨false,166671149⟩,⟨false,167365138⟩⟩, ⟨⟨true,16992374⟩,⟨true,16897275⟩⟩,
        ⟨⟨false,1740324⟩,⟨false,1753053⟩⟩, ⟨⟨true,183284⟩,⟨true,181581⟩⟩,
        ⟨⟨false,19137⟩,⟨false,19391⟩⟩, ⟨⟨true,2087⟩,⟨true,2020⟩⟩,
        ⟨⟨false,197⟩,⟨false,247⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1994833038490⟩,⟨false,1995494931896⟩⟩,
        ⟨⟨true,183186298782⟩,⟨true,183008569106⟩⟩,
        ⟨⟨false,17320724624⟩,⟨false,17352523265⟩⟩, ⟨⟨true,1689059813⟩,⟨true,1684166492⟩⟩,
        ⟨⟨false,167544413⟩,⟨false,168243388⟩⟩, ⟨⟨true,17084188⟩,⟨true,16988408⟩⟩,
        ⟨⟨false,1749940⟩,⟨false,1762761⟩⟩, ⟨⟨true,184322⟩,⟨true,182611⟩⟩,
        ⟨⟨false,19246⟩,⟨false,19501⟩⟩, ⟨⟨true,2099⟩,⟨true,2032⟩⟩,
        ⟨⟨false,197⟩,⟨false,247⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2883124339757⟩,⟨false,2884036293999⟩⟩, [
        ⟨⟨false,2873837418490⟩,⟨false,2874743869942⟩⟩,
        ⟨⟨true,212794496597⟩,⟨true,212553107810⟩⟩,
        ⟨⟨false,18517847614⟩,⟨false,18555747365⟩⟩, ⟨⟨true,1740120747⟩,⟨true,1734773715⟩⟩,
        ⟨⟨false,169538126⟩,⟨false,170267888⟩⟩, ⟨⟨true,17138631⟩,⟨true,17040961⟩⟩,
        ⟨⟨false,1747675⟩,⟨false,1760618⟩⟩, ⟨⟨true,183704⟩,⟨true,181946⟩⟩,
        ⟨⟨false,19138⟩,⟨false,19440⟩⟩, ⟨⟨true,2119⟩,⟨true,2004⟩⟩,
        ⟨⟨false,181⟩,⟨false,279⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2883124339757⟩,⟨false,2884036293999⟩⟩,
        ⟨⟨true,213666077964⟩,⟨true,213423253465⟩⟩,
        ⟨⟨false,18602897771⟩,⟨false,18641039515⟩⟩, ⟨⟨true,1748706541⟩,⟨true,1743323502⟩⟩,
        ⟨⟨false,170415085⟩,⟨false,171149903⟩⟩, ⟨⟨true,17230642⟩,⟨true,17132289⟩⟩,
        ⟨⟨false,1757302⟩,⟨false,1770335⟩⟩, ⟨⟨true,184742⟩,⟨true,182978⟩⟩,
        ⟨⟨false,19247⟩,⟨false,19550⟩⟩, ⟨⟨true,2131⟩,⟨true,2016⟩⟩,
        ⟨⟨false,181⟩,⟨false,279⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3234494458756⟩,⟨false,3235525352713⟩⟩, [
        ⟨⟨false,3225057788563⟩,⟨false,3226083347324⟩⟩,
        ⟨⟨true,204378687627⟩,⟨true,204114906221⟩⟩,
        ⟨⟨false,18816537783⟩,⟨false,18855438727⟩⟩, ⟨⟨true,1727758221⟩,⟨true,1722345515⟩⟩,
        ⟨⟨false,170093672⟩,⟨false,170828254⟩⟩, ⟨⟨true,17112381⟩,⟨true,17014332⟩⟩,
        ⟨⟨false,1748941⟩,⟨false,1761947⟩⟩, ⟨⟨true,183658⟩,⟨true,181852⟩⟩,
        ⟨⟨false,19123⟩,⟨false,19473⟩⟩, ⟨⟨true,2135⟩,⟨true,1972⟩⟩,
        ⟨⟨false,165⟩,⟨false,311⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3234494458756⟩,⟨false,3235525352713⟩⟩,
        ⟨⟨true,205244057647⟩,⟨true,204978861254⟩⟩,
        ⟨⟨false,18901867425⟩,⟨false,18941009672⟩⟩, ⟨⟨true,1736330828⟩,⟨true,1730882031⟩⟩,
        ⟨⟨false,170971274⟩,⟨false,171710922⟩⟩, ⟨⟨true,17204360⟩,⟨true,17105628⟩⟩,
        ⟨⟨false,1758571⟩,⟨false,1771666⟩⟩, ⟨⟨true,184696⟩,⟨true,182884⟩⟩,
        ⟨⟨false,19232⟩,⟨false,19583⟩⟩, ⟨⟨true,2147⟩,⟨true,1984⟩⟩,
        ⟨⟨false,165⟩,⟨false,311⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3357953040247⟩,⟨false,3359050659995⟩⟩, [
        ⟨⟨false,3348074531193⟩,⟨false,3349167203066⟩⟩,
        ⟨⟨true,194172907462⟩,⟨true,193901721554⟩⟩,
        ⟨⟨false,19697428848⟩,⟨false,19737450449⟩⟩, ⟨⟨true,1648758838⟩,⟨true,1643221253⟩⟩,
        ⟨⟨false,177430717⟩,⟨false,178180555⟩⟩, ⟨⟨true,16409607⟩,⟨true,16309393⟩⟩,
        ⟨⟨false,1818061⟩,⟨false,1831395⟩⟩, ⟨⟨true,176720⟩,⟨true,174840⟩⟩,
        ⟨⟨false,19813⟩,⟨false,20213⟩⟩, ⟨⟨true,2083⟩,⟨true,1872⟩⟩,
        ⟨⟨false,152⟩,⟨false,346⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3357953040247⟩,⟨false,3359050659995⟩⟩,
        ⟨⟨true,194998655353⟩,⟨true,194726060654⟩⟩,
        ⟨⟨false,19786439753⟩,⟨false,19826702150⟩⟩, ⟨⟨true,1656978627⟩,⟨true,1651404985⟩⟩,
        ⟨⟨false,178343032⟩,⟨false,179097968⟩⟩, ⟨⟨true,16498094⟩,⟨true,16397185⟩⟩,
        ⟨⟨false,1828051⟩,⟨false,1841471⟩⟩, ⟨⟨true,177720⟩,⟨true,175834⟩⟩,
        ⟨⟨false,19925⟩,⟨false,20327⟩⟩, ⟨⟨true,2095⟩,⟨true,1884⟩⟩,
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
        (hz : (⟨⟨false,704374636544⟩,⟨false,712964571136⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,704374636544⟩,⟨false,712964571136⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z68B0
