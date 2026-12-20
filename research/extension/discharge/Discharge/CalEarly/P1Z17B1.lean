import Discharge.CalEarly.P1Z17D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z17B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z17D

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

private def midA : Iv := ⟨⟨false,7155148792196⟩,⟨false,7158410454240⟩⟩
private def halfA : Iv := ⟨⟨false,3664727215289⟩,⟨false,3664766956350⟩⟩
private def midB : Iv := ⟨⟨false,14614814944484⟩,⟨false,14618194463500⟩⟩
private def halfB : Iv := ⟨⟨false,3794938936994⟩,⟨false,3795017052913⟩⟩
private def midDiff : Iv := ⟨⟨true,7459784009261⟩,⟨true,7459666152285⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3705174828255⟩,⟨true,3705112629203⟩⟩,
    ⟨⟨false,128640262757⟩,⟨false,128640354689⟩⟩, ⟨⟨false,430331174⟩,⟨false,430515268⟩⟩,
    ⟨⟨true,20306521⟩,⟨true,20304483⟩⟩, ⟨⟨true,479214⟩,⟨true,479037⟩⟩,
    ⟨⟨false,23962⟩,⟨false,23971⟩⟩, ⟨⟨false,524⟩,⟨false,528⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3705109707577⟩,⟨false,3705177805206⟩⟩,
    ⟨⟨false,129389330289⟩,⟨false,129390033680⟩⟩, ⟨⟨false,815075591⟩,⟨false,815235010⟩⟩,
    ⟨⟨true,15754243⟩,⟨true,15752569⟩⟩, ⟨⟨true,771291⟩,⟨true,771183⟩⟩,
    ⟨⟨false,15051⟩,⟨false,15057⟩⟩, ⟨⟨false,810⟩,⟨false,814⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,928468321469⟩,⟨false,928767297658⟩⟩, [
        ⟨⟨false,924668902740⟩,⟨false,924973084740⟩⟩,
        ⟨⟨true,82326258029⟩,⟨true,82239192054⟩⟩, ⟨⟨false,7568377745⟩,⟨false,7583798932⟩⟩,
        ⟨⟨true,720235153⟩,⟨true,717929476⟩⟩, ⟨⟨false,69901458⟩,⟨false,70220943⟩⟩,
        ⟨⟨true,6999834⟩,⟨true,6957271⟩⟩, ⟨⟨false,705233⟩,⟨false,710797⟩⟩,
        ⟨⟨true,73306⟩,⟨true,72564⟩⟩, ⟨⟨false,7547⟩,⟨false,7673⟩⟩, ⟨⟨true,827⟩,⟨true,776⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,39⟩,⟨false,11⟩⟩], [
        ⟨⟨false,928468321469⟩,⟨false,928767297658⟩⟩,
        ⟨⟨true,82686803728⟩,⟨true,82599475945⟩⟩, ⟨⟨false,7603460642⟩,⟨false,7618954498⟩⟩,
        ⟨⟨true,723739805⟩,⟨true,721421634⟩⟩, ⟨⟨false,70255491⟩,⟨false,70576826⟩⟩,
        ⟨⟨true,7036532⟩,⟨true,6993705⟩⟩, ⟨⟨false,709030⟩,⟨false,714630⟩⟩,
        ⟨⟨true,73712⟩,⟨true,72966⟩⟩, ⟨⟨false,7588⟩,⟨false,7712⟩⟩, ⟨⟨true,832⟩,⟨true,780⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,39⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1602845574936⟩,⟨false,1603224614838⟩⟩, [
        ⟨⟨false,1598618710126⟩,⟨false,1599003464900⟩⟩,
        ⟨⟨true,103533893816⟩,⟨true,103395805071⟩⟩, ⟨⟨false,8419972236⟩,⟨false,8440062623⟩⟩,
        ⟨⟨true,758654863⟩,⟨true,756009049⟩⟩, ⟨⟨false,71705515⟩,⟨false,72048862⟩⟩,
        ⟨⟨true,7090149⟩,⟨true,7045914⟩⟩, ⟨⟨false,709683⟩,⟨false,715398⟩⟩,
        ⟨⟨true,73567⟩,⟨true,72776⟩⟩, ⟨⟨false,7540⟩,⟨false,7714⟩⟩, ⟨⟨true,859⟩,⟨true,760⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,71⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1602845574936⟩,⟨false,1603224614838⟩⟩,
        ⟨⟨true,103913606656⟩,⟨true,103775193768⟩⟩, ⟨⟨false,8455960354⟩,⟨false,8476130082⟩⟩,
        ⟨⟨true,762204550⟩,⟨true,759545707⟩⟩, ⟨⟨false,72061789⟩,⟨false,72407030⟩⟩,
        ⟨⟨true,7126966⟩,⟨true,7082463⟩⟩, ⟨⟨false,713489⟩,⟨false,719235⟩⟩,
        ⟨⟨true,73973⟩,⟨true,73178⟩⟩, ⟨⟨false,7581⟩,⟨false,7753⟩⟩, ⟨⟨true,864⟩,⟨true,764⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,71⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2041561814206⟩,⟨false,2042000491310⟩⟩, [
        ⟨⟨false,2037118562183⟩,⟨false,2037563332850⟩⟩,
        ⟨⟨true,91916354671⟩,⟨true,91744043404⟩⟩, ⟨⟨false,8851157357⟩,⟨false,8873248703⟩⟩,
        ⟨⟨true,740348289⟩,⟨true,737561966⟩⟩, ⟨⟨false,72541279⟩,⟨false,72894323⟩⟩,
        ⟨⟨true,7050249⟩,⟨true,7005320⟩⟩, ⟨⟨false,711631⟩,⟨false,717428⟩⟩,
        ⟨⟨true,73488⟩,⟨true,72648⟩⟩, ⟨⟨false,7527⟩,⟨false,7749⟩⟩, ⟨⟨true,875⟩,⟨true,728⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,87⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2041561814206⟩,⟨false,2042000491310⟩⟩,
        ⟨⟨true,92286853752⟩,⟨true,92114259008⟩⟩, ⟨⟨false,8887565030⟩,⟨false,8909737714⟩⟩,
        ⟨⟨true,743877927⟩,⟨true,741078399⟩⟩, ⟨⟨false,72898541⟩,⟨false,73253493⟩⟩,
        ⟨⟨true,7087014⟩,⟨true,7041819⟩⟩, ⟨⟨false,715439⟩,⟨false,721267⟩⟩,
        ⟨⟨true,73893⟩,⟨true,73050⟩⟩, ⟨⟨false,7568⟩,⟨false,7788⟩⟩, ⟨⟨true,880⟩,⟨true,732⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,87⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2297188552639⟩,⟨false,2297724047239⟩⟩, [
        ⟨⟨false,2291789662100⟩,⟨false,2292332331648⟩⟩,
        ⟨⟨true,70315491813⟩,⟨true,70117663780⟩⟩, ⟨⟨false,10755533306⟩,⟨false,10781029314⟩⟩,
        ⟨⟨true,566334000⟩,⟨true,563117654⟩⟩, ⟨⟨false,88956112⟩,⟨false,89368549⟩⟩,
        ⟨⟨true,5458390⟩,⟨true,5405508⟩⟩, ⟨⟨false,869653⟩,⟨false,876519⟩⟩,
        ⟨⟨true,57504⟩,⟨true,56501⟩⟩, ⟨⟨false,9155⟩,⟨false,9432⟩⟩, ⟨⟨true,728⟩,⟨true,532⟩⟩,
        ⟨⟨false,28⟩,⟨false,220⟩⟩, ⟨⟨true,103⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2297188552639⟩,⟨false,2297724047239⟩⟩,
        ⟨⟨true,70598654086⟩,⟨true,70400587361⟩⟩, ⟨⟨false,10800184863⟩,⟨false,10825758659⟩⟩,
        ⟨⟨true,569064323⟩,⟨true,565833542⟩⟩, ⟨⟨false,89392721⟩,⟨false,89807337⟩⟩,
        ⟨⟨true,5487120⟩,⟨true,5433935⟩⟩, ⟨⟨false,874290⟩,⟨false,881186⟩⟩,
        ⟨⟨true,57823⟩,⟨true,56814⟩⟩, ⟨⟨false,9203⟩,⟨false,9482⟩⟩, ⟨⟨true,733⟩,⟨true,535⟩⟩,
        ⟨⟨false,28⟩,⟨false,220⟩⟩, ⟨⟨true,103⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1937659845481⟩,⟨false,1938633498741⟩⟩, [
        ⟨⟨false,1929288296575⟩,⟨false,1930262191321⟩⟩,
        ⟨⟨true,176866032602⟩,⟨true,176600124224⟩⟩,
        ⟨⟨false,16679877465⟩,⟨false,16725090851⟩⟩, ⟨⟨true,1625458753⟩,⟨true,1618814739⟩⟩,
        ⟨⟨false,160767879⟩,⟨false,161681541⟩⟩, ⟨⟨true,16397099⟩,⟨true,16275775⟩⟩,
        ⟨⟨false,1674112⟩,⟨false,1689915⟩⟩, ⟨⟨true,176517⟩,⟨true,174459⟩⟩,
        ⟨⟨false,18364⟩,⟨false,18658⟩⟩, ⟨⟨true,2006⟩,⟨true,1931⟩⟩,
        ⟨⟨false,187⟩,⟨false,239⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1937659845481⟩,⟨false,1938633498741⟩⟩,
        ⟨⟨true,177679700198⟩,⟨true,177412683705⟩⟩,
        ⟨⟨false,16760582725⟩,⟨false,16806031403⟩⟩, ⟨⟨true,1633667870⟩,⟨true,1626985995⟩⟩,
        ⟨⟨false,161608459⟩,⟨false,162527608⟩⟩, ⟨⟨true,16485470⟩,⟨true,16363388⟩⟩,
        ⟨⟨false,1683340⟩,⟨false,1699251⟩⟩, ⟨⟨true,177513⟩,⟨true,175443⟩⟩,
        ⟨⟨false,18470⟩,⟨false,18766⟩⟩, ⟨⟨true,2019⟩,⟨true,1942⟩⟩,
        ⟨⟨false,188⟩,⟨false,240⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2816470041706⟩,⟨false,2817739293929⟩⟩, [
        ⟨⟨false,2807467602350⟩,⟨false,2808736936393⟩⟩,
        ⟨⟨true,206872298612⟩,⟨true,206511544923⟩⟩,
        ⟨⟨false,17936970419⟩,⟨false,17990467665⟩⟩, ⟨⟨true,1683924303⟩,⟨true,1676672196⟩⟩,
        ⟨⟨false,163569419⟩,⟨false,164525965⟩⟩, ⟨⟨true,16540223⟩,⟨true,16415912⟩⟩,
        ⟨⟨false,1681267⟩,⟨false,1697309⟩⟩, ⟨⟨true,176927⟩,⟨true,174813⟩⟩,
        ⟨⟨false,18365⟩,⟨false,18707⟩⟩, ⟨⟨true,2038⟩,⟨true,1915⟩⟩,
        ⟨⟨false,171⟩,⟨false,271⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2816470041706⟩,⟨false,2817739293929⟩⟩,
        ⟨⟨true,207715125836⟩,⟨true,207353141573⟩⟩,
        ⟨⟨false,18019081926⟩,⟨false,18072826766⟩⟩, ⟨⟨true,1692204777⟩,⟨true,1684913815⟩⟩,
        ⟨⟨false,164413600⟩,⟨false,165375708⟩⟩, ⟨⟨true,16628786⟩,⟨true,16503709⟩⟩,
        ⟨⟨false,1690506⟩,⟨false,1706656⟩⟩, ⟨⟨true,177923⟩,⟨true,175798⟩⟩,
        ⟨⟨false,18471⟩,⟨false,18815⟩⟩, ⟨⟨true,2051⟩,⟨true,1926⟩⟩,
        ⟨⟨false,172⟩,⟨false,272⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3170648668738⟩,⟨false,3172050737864⟩⟩, [
        ⟨⟨false,3161493987083⟩,⟨false,3162896575338⟩⟩,
        ⟨⟨true,198348634194⟩,⟨true,197953145426⟩⟩,
        ⟨⟨false,18240075519⟩,⟨false,18295173115⟩⟩, ⟨⟨true,1671363778⟩,⟨true,1664013359⟩⟩,
        ⟨⟨false,164134345⟩,⟨false,165097529⟩⟩, ⟨⟨true,16513509⟩,⟨true,16388726⟩⟩,
        ⟨⟨false,1682558⟩,⟨false,1698669⟩⟩, ⟨⟨true,176881⟩,⟨true,174718⟩⟩,
        ⟨⟨false,18350⟩,⟨false,18740⟩⟩, ⟨⟨true,2054⟩,⟨true,1883⟩⟩,
        ⟨⟨false,155⟩,⟨false,303⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3170648668738⟩,⟨false,3172050737864⟩⟩,
        ⟨⟨true,199185140406⟩,⟨true,198788446707⟩⟩,
        ⟨⟨false,18322471552⟩,⟨false,18377816262⟩⟩, ⟨⟨true,1679630818⟩,⟨true,1672241449⟩⟩,
        ⟨⟨false,164979186⟩,⟨false,165947939⟩⟩, ⟨⟨true,16602040⟩,⟨true,16476485⟩⟩,
        ⟨⟨false,1691798⟩,⟨false,1708018⟩⟩, ⟨⟨true,177877⟩,⟨true,175703⟩⟩,
        ⟨⟨false,18456⟩,⟨false,18848⟩⟩, ⟨⟨true,2067⟩,⟨true,1894⟩⟩,
        ⟨⟨false,156⟩,⟨false,304⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3297483421597⟩,⟨false,3298973197380⟩⟩, [
        ⟨⟨false,3287873618811⟩,⟨false,3289364577978⟩⟩,
        ⟨⟨true,187853797923⟩,⟨true,187444641679⟩⟩,
        ⟨⟨false,19146751046⟩,⟨false,19203859415⟩⟩, ⟨⟨true,1589984765⟩,⟨true,1582400580⟩⟩,
        ⟨⟨false,171697681⟩,⟨false,172688917⟩⟩, ⟨⟨true,15788651⟩,⟨true,15660218⟩⟩,
        ⟨⟨false,1753881⟩,⟨false,1770492⟩⟩, ⟨⟨true,169717⟩,⟨true,167462⟩⟩,
        ⟨⟨false,19064⟩,⟨false,19505⟩⟩, ⟨⟨true,2000⟩,⟨true,1781⟩⟩,
        ⟨⟨false,143⟩,⟨false,339⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3297483421597⟩,⟨false,3298973197380⟩⟩,
        ⟨⟨true,188649458906⟩,⟨true,188239110388⟩⟩,
        ⟨⟨false,19232944638⟩,⟨false,19290300280⟩⟩, ⟨⟨true,1597887641⟩,⟨true,1590264351⟩⟩,
        ⟨⟨false,172578362⟩,⟨false,173575241⟩⟩, ⟨⟨true,15873577⟩,⟨true,15744354⟩⟩,
        ⟨⟨false,1763490⟩,⟨false,1780213⟩⟩, ⟨⟨true,170677⟩,⟨true,168407⟩⟩,
        ⟨⟨false,19174⟩,⟨false,19617⟩⟩, ⟨⟨true,2013⟩,⟨true,1792⟩⟩,
        ⟨⟨false,144⟩,⟨false,340⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨true,704374636544⟩,⟨true,687194767360⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,704374636544⟩,⟨true,687194767360⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z17B1
