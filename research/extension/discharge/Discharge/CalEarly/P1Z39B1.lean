import Discharge.CalEarly.P1Z39D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z39B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z39D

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

private def midA : Iv := ⟨⟨false,7298572669010⟩,⟨false,7301833049838⟩⟩
private def halfA : Iv := ⟨⟨false,3666430832545⟩,⟨false,3666469927796⟩⟩
private def midB : Iv := ⟨⟨false,14763337690601⟩,⟨false,14766714681945⟩⟩
private def halfB : Iv := ⟨⟨false,3798334189043⟩,⟨false,3798411704317⟩⟩
private def midDiff : Iv := ⟨⟨true,7464881632110⟩,⟨true,7464765021589⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3707929574383⟩,⟨true,3707866366001⟩⟩,
    ⟨⟨false,128643933802⟩,⟨false,128644020415⟩⟩, ⟨⟨false,438419281⟩,⟨false,438602920⟩⟩,
    ⟨⟨true,20218075⟩,⟨true,20216050⟩⟩, ⟨⟨true,486768⟩,⟨true,486592⟩⟩,
    ⟨⟨false,23762⟩,⟨false,23771⟩⟩, ⟨⟨false,532⟩,⟨false,535⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3707866500790⟩,⟨false,3707929494906⟩⟩,
    ⟨⟨false,129419316930⟩,⟨false,129420006532⟩⟩, ⟨⟨false,822083075⟩,⟨false,822242241⟩⟩,
    ⟨⟨true,15681449⟩,⟨true,15679798⟩⟩, ⟨⟨true,775827⟩,⟨true,775719⟩⟩,
    ⟨⟨false,14928⟩,⟨false,14935⟩⟩, ⟨⟨false,817⟩,⟨false,820⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,941020068728⟩,⟨false,941321873532⟩⟩, [
        ⟨⟨false,937165712557⟩,⟨false,937472903896⟩⟩,
        ⟨⟨true,83479883046⟩,⟨true,83390322341⟩⟩, ⟨⟨false,7677587741⟩,⟨false,7693445917⟩⟩,
        ⟨⟨true,730926069⟩,⟨true,728557161⟩⟩, ⟨⟨false,70958182⟩,⟨false,71286147⟩⟩,
        ⟨⟨true,7107911⟩,⟨true,7064245⟩⟩, ⟨⟨false,716223⟩,⟨false,721930⟩⟩,
        ⟨⟨true,74471⟩,⟨true,73706⟩⟩, ⟨⟨false,7668⟩,⟨false,7792⟩⟩, ⟨⟨true,840⟩,⟨true,788⟩⟩,
        ⟨⟨false,64⟩,⟨false,113⟩⟩, ⟨⟨true,39⟩,⟨false,11⟩⟩], [
        ⟨⟨false,941020068728⟩,⟨false,941321873532⟩⟩,
        ⟨⟨true,83845773937⟩,⟨true,83755947252⟩⟩, ⟨⟨false,7713201728⟩,⟨false,7729134122⟩⟩,
        ⟨⟨true,734484770⟩,⟨true,732103086⟩⟩, ⟨⟨false,71317735⟩,⟨false,71647606⟩⟩,
        ⟨⟨true,7145192⟩,⟨true,7101259⟩⟩, ⟨⟨false,720083⟩,⟨false,725824⟩⟩,
        ⟨⟨true,74881⟩,⟨true,74112⟩⟩, ⟨⟨false,7711⟩,⟨false,7838⟩⟩, ⟨⟨true,846⟩,⟨true,791⟩⟩,
        ⟨⟨false,64⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1618582359317⟩,⟨false,1618966044237⟩⟩, [
        ⟨⟨false,1614297627828⟩,⟨false,1614686998743⟩⟩,
        ⟨⟨true,104821677718⟩,⟨true,104679948906⟩⟩, ⟨⟨false,8535204828⟩,⟨false,8555815921⟩⟩,
        ⟨⟨true,769639964⟩,⟨true,766925205⟩⟩, ⟨⟨false,72776562⟩,⟨false,73128773⟩⟩,
        ⟨⟨true,7198980⟩,⟨true,7153618⟩⟩, ⟨⟨false,720712⟩,⟨false,726569⟩⟩,
        ⟨⟨true,74734⟩,⟨true,73919⟩⟩, ⟨⟨false,7661⟩,⟨false,7833⟩⟩, ⟨⟨true,872⟩,⟨true,772⟩⟩,
        ⟨⟨false,48⟩,⟨false,145⟩⟩, ⟨⟨true,71⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1618582359317⟩,⟨false,1618966044237⟩⟩,
        ⟨⟨true,105206881903⟩,⟨true,105064823976⟩⟩, ⟨⟨false,8571731238⟩,⟨false,8592423344⟩⟩,
        ⟨⟨true,773244080⟩,⟨true,770515994⟩⟩, ⟨⟨false,73138376⟩,⟨false,73492536⟩⟩,
        ⟨⟨true,7236379⟩,⟨true,7190750⟩⟩, ⟨⟨false,724579⟩,⟨false,730470⟩⟩,
        ⟨⟨true,75144⟩,⟨true,74325⟩⟩, ⟨⟨false,7704⟩,⟨false,7879⟩⟩, ⟨⟨true,878⟩,⟨true,775⟩⟩,
        ⟨⟨false,48⟩,⟨false,146⟩⟩, ⟨⟨true,71⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2055501391544⟩,⟨false,2055945661937⟩⟩, [
        ⟨⟨false,2051001734576⟩,⟨false,2051452081011⟩⟩,
        ⟨⟨true,93273285475⟩,⟨true,93096954855⟩⟩, ⟨⟨false,8963453768⟩,⟨false,8986071789⟩⟩,
        ⟨⟨true,751467923⟩,⟨true,748612622⟩⟩, ⟨⟨false,73605871⟩,⟨false,73967765⟩⟩,
        ⟨⟨true,7159399⟩,⟨true,7113346⟩⟩, ⟨⟨false,722643⟩,⟨false,728582⟩⟩,
        ⟨⟨true,74656⟩,⟨true,73792⟩⟩, ⟨⟨false,7648⟩,⟨false,7868⟩⟩, ⟨⟨true,888⟩,⟨true,740⟩⟩,
        ⟨⟨false,32⟩,⟨false,177⟩⟩, ⟨⟨true,87⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2055501391544⟩,⟨false,2055945661937⟩⟩,
        ⟨⟨true,93649343294⟩,⟨true,93472724033⟩⟩, ⟨⟨false,9000396509⟩,⟨false,9023097523⟩⟩,
        ⟨⟨true,755052153⟩,⟨true,752183349⟩⟩, ⟨⟨false,73968666⟩,⟨false,74332521⟩⟩,
        ⟨⟨true,7196750⟩,⟨true,7150427⟩⟩, ⟨⟨false,726513⟩,⟨false,732486⟩⟩,
        ⟨⟨true,75066⟩,⟨true,74198⟩⟩, ⟨⟨false,7691⟩,⟨false,7914⟩⟩, ⟨⟨true,894⟩,⟨true,743⟩⟩,
        ⟨⟨false,32⟩,⟨false,178⟩⟩, ⟨⟨true,87⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2307820540756⟩,⟨false,2308361241986⟩⟩, [
        ⟨⟨false,2302378469203⟩,⟨false,2302926337582⟩⟩,
        ⟨⟨true,71962161188⟩,⟨true,71760398500⟩⟩, ⟨⟨false,10841431049⟩,⟨false,10867455968⟩⟩,
        ⟨⟨true,579934493⟩,⟨true,576650411⟩⟩, ⟨⟨false,89781139⟩,⟨false,90202078⟩⟩,
        ⟨⟨true,5591219⟩,⟨true,5537271⟩⟩, ⟨⟨false,878279⟩,⟨false,885277⟩⟩,
        ⟨⟨true,58917⟩,⟨true,57888⟩⟩, ⟨⟨false,9251⟩,⟨false,9525⟩⟩, ⟨⟨true,743⟩,⟨true,546⟩⟩,
        ⟨⟨false,28⟩,⟨false,222⟩⟩, ⟨⟨true,103⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2307820540756⟩,⟨false,2308361241986⟩⟩,
        ⟨⟨true,72252126055⟩,⟨true,72050119228⟩⟩, ⟨⟨false,10886497445⟩,⟨false,10912601930⟩⟩,
        ⟨⟨true,582731268⟩,⟨true,579432505⟩⟩, ⟨⟨false,90222081⟩,⟨false,90645261⟩⟩,
        ⟨⟨true,5620660⟩,⟨true,5566396⟩⟩, ⟨⟨false,882964⟩,⟨false,889998⟩⟩,
        ⟨⟨true,59240⟩,⟨true,58210⟩⟩, ⟨⟨false,9301⟩,⟨false,9580⟩⟩, ⟨⟨true,748⟩,⟨true,548⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,103⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1968082458039⟩,⟨false,1969081455823⟩⟩, [
        ⟨⟨false,1959568417817⟩,⟨false,1960566722671⟩⟩,
        ⟨⟨true,179765827126⟩,⟨true,179503199761⟩⟩,
        ⟨⟨false,16965411440⟩,⟨false,17009921153⟩⟩, ⟨⟨true,1654067074⟩,⟨true,1647518386⟩⟩,
        ⟨⟨false,163706786⟩,⟨false,164609321⟩⟩, ⟨⟨true,16701444⟩,⟨true,16581324⟩⟩,
        ⟨⟨false,1706285⟩,⟨false,1721965⟩⟩, ⟨⟨true,179929⟩,⟨true,177886⟩⟩,
        ⟨⟨false,18731⟩,⟨false,19026⟩⟩, ⟨⟨true,2048⟩,⟨true,1973⟩⟩,
        ⟨⟨false,191⟩,⟨false,243⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1968082458039⟩,⟨false,1969081455823⟩⟩,
        ⟨⟨true,180593896531⟩,⟨true,180330089910⟩⟩,
        ⟨⟨false,17047584561⟩,⟨false,17092335251⟩⟩, ⟨⟨true,1662429339⟩,⟨true,1655842296⟩⟩,
        ⟨⟨false,164563446⟩,⟨false,165471514⟩⟩, ⟨⟨true,16791532⟩,⟨true,16670645⟩⟩,
        ⟨⟨false,1715698⟩,⟨false,1731487⟩⟩, ⟨⟨true,180944⟩,⟨true,178885⟩⟩,
        ⟨⟨false,18839⟩,⟨false,19135⟩⟩, ⟨⟨true,2059⟩,⟨true,1985⟩⟩,
        ⟨⟨false,194⟩,⟨false,243⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2851957343225⟩,⟨false,2853258900133⟩⟩, [
        ⟨⟨false,2842807125174⟩,⟨false,2844107675803⟩⟩,
        ⟨⟨true,209995631845⟩,⟨true,209641163415⟩⟩,
        ⟨⟨false,18233319431⟩,⟨false,18285925925⟩⟩, ⟨⟨true,1713062869⟩,⟨true,1705916728⟩⟩,
        ⟨⟨false,166536216⟩,⟨false,167481055⟩⟩, ⟨⟨true,16846008⟩,⟨true,16722927⟩⟩,
        ⟨⟨false,1713518⟩,⟨false,1729434⟩⟩, ⟨⟨true,180344⟩,⟨true,178244⟩⟩,
        ⟨⟨false,18732⟩,⟨false,19075⟩⟩, ⟨⟨true,2080⟩,⟨true,1957⟩⟩,
        ⟨⟨false,175⟩,⟨false,275⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2851957343225⟩,⟨false,2853258900133⟩⟩,
        ⟨⟨true,210853131229⟩,⟨true,210497356324⟩⟩,
        ⟨⟨false,18316912519⟩,⟨false,18369772462⟩⟩, ⟨⟨true,1721497221⟩,⟨true,1714311726⟩⟩,
        ⟨⟨false,167396518⟩,⟨false,168346961⟩⟩, ⟨⟨true,16936291⟩,⟨true,16812438⟩⟩,
        ⟨⟨false,1722943⟩,⟨false,1738967⟩⟩, ⟨⟨true,181359⟩,⟨true,179245⟩⟩,
        ⟨⟨false,18840⟩,⟨false,19184⟩⟩, ⟨⟨true,2091⟩,⟨true,1969⟩⟩,
        ⟨⟨false,178⟩,⟨false,275⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3204617830154⟩,⟨false,3206053932447⟩⟩, [
        ⟨⟨false,3195316464877⟩,⟨false,3196751958261⟩⟩,
        ⟨⟨true,201524408849⟩,⟨true,201136891423⟩⟩,
        ⟨⟨false,18534318343⟩,⟨false,18588439334⟩⟩, ⟨⟨true,1700594484⟩,⟨true,1693355034⟩⟩,
        ⟨⟨false,167096891⟩,⟨false,168048086⟩⟩, ⟨⟨true,16819499⟩,⟨true,16695957⟩⟩,
        ⟨⟨false,1714799⟩,⟨false,1730783⟩⟩, ⟨⟨true,180298⟩,⟨true,178150⟩⟩,
        ⟨⟨false,18717⟩,⟨false,19108⟩⟩, ⟨⟨true,2096⟩,⟨true,1925⟩⟩,
        ⟨⟨false,159⟩,⟨false,307⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3204617830154⟩,⟨false,3206053932447⟩⟩,
        ⟨⟨true,202375635041⟩,⟨true,201986835830⟩⟩,
        ⟨⟨false,18618193854⟩,⟨false,18672567626⟩⟩, ⟨⟨true,1709015507⟩,⟨true,1701736607⟩⟩,
        ⟨⟨false,167957846⟩,⟨false,168914653⟩⟩, ⟨⟨true,16909750⟩,⟨true,16785435⟩⟩,
        ⟨⟨false,1724226⟩,⟨false,1740316⟩⟩, ⟨⟨true,181313⟩,⟨true,179151⟩⟩,
        ⟨⟨false,18825⟩,⟨false,19217⟩⟩, ⟨⟨true,2107⟩,⟨true,1937⟩⟩,
        ⟨⟨false,162⟩,⟨false,307⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3329620708482⟩,⟨false,3331144197594⟩⟩, [
        ⟨⟨false,3319871124496⟩,⟨false,3321394612461⟩⟩,
        ⟨⟨true,191184411935⟩,⟨true,190784019897⟩⟩,
        ⟨⟨false,19427336793⟩,⟨false,19483345344⟩⟩, ⟨⟨true,1620463416⟩,⟨true,1613005784⟩⟩,
        ⟨⟨false,174542618⟩,⟨false,175519938⟩⟩, ⟨⟨true,16106026⟩,⟨true,15979066⟩⟩,
        ⟨⟨false,1784995⟩,⟨false,1801450⟩⟩, ⟨⟨true,173248⟩,⟨true,171012⟩⟩,
        ⟨⟨false,19419⟩,⟨false,19864⟩⟩, ⟨⟨true,2044⟩,⟨true,1824⟩⟩,
        ⟨⟨false,147⟩,⟨false,343⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3329620708482⟩,⟨false,3331144197594⟩⟩,
        ⟨⟨true,191995423412⟩,⟨true,191593759818⟩⟩,
        ⟨⟨false,19514950422⟩,⟨false,19571211934⟩⟩, ⟨⟨true,1628526027⟩,⟨true,1621028805⟩⟩,
        ⟨⟨false,175438843⟩,⟨false,176421846⟩⟩, ⟨⟨true,16192726⟩,⟨true,16064978⟩⟩,
        ⟨⟨false,1794786⟩,⟨false,1811350⟩⟩, ⟨⟨true,174224⟩,⟨true,171974⟩⟩,
        ⟨⟨false,19532⟩,⟨false,19976⟩⟩, ⟨⟨true,2054⟩,⟨true,1835⟩⟩,
        ⟨⟨false,150⟩,⟨false,343⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨false,51539607552⟩,⟨false,68719476736⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,51539607552⟩,⟨false,68719476736⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z39B1
