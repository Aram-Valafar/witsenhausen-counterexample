import Discharge.CalEarly.P2Z97D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z97B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z97D

set_option maxHeartbeats 4000000
set_option maxRecDepth 12000
set_option Elab.async false

private def grid : List SN := [
    ⟨true,1099511627776⟩, ⟨true,1082331758592⟩, ⟨true,1065151889408⟩, ⟨true,1047972020224⟩,
    ⟨true,1030792151040⟩, ⟨true,1013612281856⟩, ⟨true,996432412672⟩, ⟨true,979252543488⟩,
    ⟨true,962072674304⟩, ⟨true,944892805120⟩, ⟨true,927712935936⟩, ⟨true,910533066752⟩,
    ⟨true,893353197568⟩, ⟨true,876173328384⟩, ⟨true,858993459200⟩, ⟨true,841813590016⟩,
    ⟨true,824633720832⟩, ⟨true,807453851648⟩, ⟨true,790273982464⟩, ⟨true,773094113280⟩,
    ⟨true,755914244096⟩, ⟨true,738734374912⟩, ⟨true,721554505728⟩, ⟨true,704374636544⟩,
    ⟨true,687194767360⟩, ⟨true,670014898176⟩, ⟨true,652835028992⟩, ⟨true,635655159808⟩,
    ⟨true,618475290624⟩, ⟨true,601295421440⟩, ⟨true,584115552256⟩, ⟨true,566935683072⟩,
    ⟨true,549755813888⟩, ⟨true,532575944704⟩, ⟨true,515396075520⟩, ⟨true,498216206336⟩,
    ⟨true,481036337152⟩, ⟨true,463856467968⟩, ⟨true,446676598784⟩, ⟨true,429496729600⟩,
    ⟨true,412316860416⟩, ⟨true,395136991232⟩, ⟨true,377957122048⟩, ⟨true,360777252864⟩,
    ⟨true,343597383680⟩, ⟨true,326417514496⟩, ⟨true,309237645312⟩, ⟨true,292057776128⟩,
    ⟨true,274877906944⟩, ⟨true,257698037760⟩, ⟨true,240518168576⟩, ⟨true,223338299392⟩,
    ⟨true,206158430208⟩, ⟨true,188978561024⟩, ⟨true,171798691840⟩, ⟨true,154618822656⟩,
    ⟨true,137438953472⟩, ⟨true,120259084288⟩, ⟨true,103079215104⟩, ⟨true,85899345920⟩,
    ⟨true,68719476736⟩, ⟨true,51539607552⟩, ⟨true,34359738368⟩, ⟨true,17179869184⟩,
    ⟨false,0⟩, ⟨false,17179869184⟩, ⟨false,34359738368⟩, ⟨false,51539607552⟩,
    ⟨false,68719476736⟩, ⟨false,85899345920⟩, ⟨false,103079215104⟩, ⟨false,120259084288⟩,
    ⟨false,137438953472⟩, ⟨false,154618822656⟩, ⟨false,171798691840⟩, ⟨false,188978561024⟩,
    ⟨false,206158430208⟩, ⟨false,223338299392⟩, ⟨false,240518168576⟩, ⟨false,257698037760⟩,
    ⟨false,274877906944⟩, ⟨false,292057776128⟩, ⟨false,309237645312⟩, ⟨false,326417514496⟩,
    ⟨false,343597383680⟩, ⟨false,360777252864⟩, ⟨false,377957122048⟩, ⟨false,395136991232⟩,
    ⟨false,412316860416⟩, ⟨false,429496729600⟩, ⟨false,446676598784⟩, ⟨false,463856467968⟩,
    ⟨false,481036337152⟩, ⟨false,498216206336⟩, ⟨false,515396075520⟩, ⟨false,532575944704⟩,
    ⟨false,549755813888⟩, ⟨false,566935683072⟩, ⟨false,584115552256⟩, ⟨false,601295421440⟩,
    ⟨false,618475290624⟩, ⟨false,635655159808⟩, ⟨false,652835028992⟩, ⟨false,670014898176⟩,
    ⟨false,687194767360⟩, ⟨false,704374636544⟩, ⟨false,721554505728⟩, ⟨false,738734374912⟩,
    ⟨false,755914244096⟩, ⟨false,773094113280⟩, ⟨false,790273982464⟩, ⟨false,807453851648⟩,
    ⟨false,824633720832⟩, ⟨false,841813590016⟩, ⟨false,858993459200⟩, ⟨false,876173328384⟩,
    ⟨false,893353197568⟩, ⟨false,910533066752⟩, ⟨false,927712935936⟩, ⟨false,944892805120⟩,
    ⟨false,962072674304⟩, ⟨false,979252543488⟩, ⟨false,996432412672⟩,
    ⟨false,1013612281856⟩, ⟨false,1030792151040⟩, ⟨false,1047972020224⟩,
    ⟨false,1065151889408⟩, ⟨false,1082331758592⟩, ⟨false,1099511627776⟩]

private def midA : Iv := ⟨⟨false,14942412294229⟩,⟨false,14944492663398⟩⟩
private def halfA : Iv := ⟨⟨false,3802464808310⟩,⟨false,3802513038036⟩⟩
private def midB : Iv := ⟨⟨false,22762379046697⟩,⟨false,22764575992404⟩⟩
private def halfB : Iv := ⟨⟨false,4017501944154⟩,⟨false,4017570290975⟩⟩
private def midDiff : Iv := ⟨⟨true,7820083329007⟩,⟨true,7819966752466⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3895031550046⟩,⟨true,3894966249713⟩⟩,
    ⟨⟨false,129456376672⟩,⟨false,129456813175⟩⟩, ⟨⟨false,830506463⟩,⟨false,830604636⟩⟩,
    ⟨⟨true,15595267⟩,⟨true,15594230⟩⟩, ⟨⟨true,781243⟩,⟨true,781174⟩⟩,
    ⟨⟨false,14785⟩,⟨false,14791⟩⟩, ⟨⟨false,825⟩,⟨false,829⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3894968744002⟩,⟨false,3895029088133⟩⟩,
    ⟨⟨false,132083266838⟩,⟨false,132084270064⟩⟩, ⟨⟨false,1183201756⟩,⟨false,1183299718⟩⟩,
    ⟨⟨true,13609822⟩,⟨true,13609675⟩⟩, ⟨⟨true,1051158⟩,⟨true,1051059⟩⟩,
    ⟨⟨false,10865⟩,⟨false,10870⟩⟩, ⟨⟨false,1371⟩,⟨false,1375⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1190839649609⟩,⟨false,1191180652759⟩⟩, [
        ⟨⟨false,1184434392556⟩,⟨false,1184779766219⟩⟩,
        ⟨⟨true,122665848410⟩,⟨true,122550964812⟩⟩,
        ⟨⟨false,12760420745⟩,⟨false,12781185695⟩⟩, ⟨⟨true,1339986764⟩,⟨true,1336830273⟩⟩,
        ⟨⟨false,140881870⟩,⟨false,141324154⟩⟩, ⟨⟨true,14990322⟩,⟨true,14931137⟩⟩,
        ⟨⟨false,1590995⟩,⟨false,1598708⟩⟩, ⟨⟨true,171396⟩,⟨true,170384⟩⟩,
        ⟨⟨false,18320⟩,⟨false,18476⟩⟩, ⟨⟨true,2021⟩,⟨true,1959⟩⟩,
        ⟨⟨false,190⟩,⟨false,240⟩⟩, ⟨⟨true,49⟩,⟨true,0⟩⟩], [
        ⟨⟨false,1190839649609⟩,⟨false,1191180652759⟩⟩,
        ⟨⟨true,123336945034⟩,⟨true,123222023379⟩⟩,
        ⟨⟨false,12831142324⟩,⟨false,12851966498⟩⟩, ⟨⟨true,1347494741⟩,⟨true,1344325813⟩⟩,
        ⟨⟨false,141680592⟩,⟨false,142124892⟩⟩, ⟨⟨true,15076164⟩,⟨true,15016682⟩⟩,
        ⟨⟨false,1600201⟩,⟨false,1607956⟩⟩, ⟨⟨true,172392⟩,⟨true,171379⟩⟩,
        ⟨⟨false,18430⟩,⟨false,18588⟩⟩, ⟨⟨true,2031⟩,⟨true,1973⟩⟩,
        ⟨⟨false,191⟩,⟨false,241⟩⟩, ⟨⟨true,49⟩,⟨true,0⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,2005738854682⟩,⟨false,2006261264939⟩⟩, [
        ⟨⟨false,1997031946508⟩,⟨false,1997561182940⟩⟩,
        ⟨⟨true,183428698354⟩,⟨true,183245368797⟩⟩,
        ⟨⟨false,17349622156⟩,⟨false,17380061994⟩⟩, ⟨⟨true,1692148162⟩,⟨true,1687880051⟩⟩,
        ⟨⟨false,168029003⟩,⟨false,168588117⟩⟩, ⟨⟨true,17122616⟩,⟨true,17051699⟩⟩,
        ⟨⟨false,1758166⟩,⟨false,1767049⟩⟩, ⟨⟨true,184815⟩,⟨true,183657⟩⟩,
        ⟨⟨false,19364⟩,⟨false,19572⟩⟩, ⟨⟨true,2132⟩,⟨true,2019⟩⟩,
        ⟨⟨false,176⟩,⟨false,274⟩⟩, ⟨⟨true,81⟩,⟨false,16⟩⟩], [
        ⟨⟨false,2005738854682⟩,⟨false,2006261264939⟩⟩,
        ⟨⟨true,184275864532⟩,⟨true,184092495295⟩⟩,
        ⟨⟨false,17433959617⟩,⟨false,17464474410⟩⟩, ⟨⟨true,1700722287⟩,⟨true,1696439211⟩⟩,
        ⟨⟨false,168911583⟩,⟨false,169473018⟩⟩, ⟨⟨true,17215161⟩,⟨true,17143912⟩⟩,
        ⟨⟨false,1767906⟩,⟨false,1776833⟩⟩, ⟨⟨true,185854⟩,⟨true,184697⟩⟩,
        ⟨⟨false,19476⟩,⟨false,19689⟩⟩, ⟨⟨true,2142⟩,⟨true,2033⟩⟩,
        ⟨⟨false,177⟩,⟨false,276⟩⟩, ⟨⟨true,81⟩,⟨false,16⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2546992413644⟩,⟨false,2547601133222⟩⟩, [
        ⟨⟨false,2537699888632⟩,⟨false,2538316477537⟩⟩,
        ⟨⟨true,208186288459⟩,⟨true,207962243231⟩⟩,
        ⟨⟨false,18517173141⟩,⟨false,18551472233⟩⟩, ⟨⟨true,1749205062⟩,⟨true,1744646002⟩⟩,
        ⟨⟨false,170858062⟩,⟨false,171437310⟩⟩, ⟨⟨true,17267925⟩,⟨true,17195640⟩⟩,
        ⟨⟨false,1765601⟩,⟨false,1774604⟩⟩, ⟨⟨true,185236⟩,⟨true,184025⟩⟩,
        ⟨⟨false,19364⟩,⟨false,19620⟩⟩, ⟨⟨true,2164⟩,⟨true,2003⟩⟩,
        ⟨⟨false,160⟩,⟨false,306⟩⟩, ⟨⟨true,113⟩,⟨false,32⟩⟩], [
        ⟨⟨false,2546992413644⟩,⟨false,2547601133222⟩⟩,
        ⟨⟨true,209061930177⟩,⟨true,208837841689⟩⟩,
        ⟨⟨false,18602929567⟩,⟨false,18637306674⟩⟩, ⟨⟨true,1757851707⟩,⟨true,1753277370⟩⟩,
        ⟨⟨false,171744377⟩,⟨false,172325976⟩⟩, ⟨⟨true,17360666⟩,⟨true,17288051⟩⟩,
        ⟨⟨false,1775353⟩,⟨false,1784399⟩⟩, ⟨⟨true,186275⟩,⟨true,185066⟩⟩,
        ⟨⟨false,19476⟩,⟨false,19737⟩⟩, ⟨⟨true,2174⟩,⟨true,2017⟩⟩,
        ⟨⟨false,161⟩,⟨false,308⟩⟩, ⟨⟨true,113⟩,⟨false,32⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2895926872267⟩,⟨false,2896569404265⟩⟩, [
        ⟨⟨false,2886573971297⟩,⟨false,2887224569139⟩⟩,
        ⟨⟨true,213982154586⟩,⟨true,213733650007⟩⟩,
        ⟨⟨false,18637207853⟩,⟨false,18672514385⟩⟩, ⟨⟨true,1752005535⟩,⟨true,1747410734⟩⟩,
        ⟨⟨false,170925422⟩,⟨false,171505933⟩⟩, ⟨⟨true,17269692⟩,⟨true,17197325⟩⟩,
        ⟨⟨false,1765624⟩,⟨false,1774677⟩⟩, ⟨⟨true,185268⟩,⟨true,184009⟩⟩,
        ⟨⟨false,19348⟩,⟨false,19652⟩⟩, ⟨⟨true,2196⟩,⟨true,1987⟩⟩,
        ⟨⟨false,144⟩,⟨false,338⟩⟩, ⟨⟨true,145⟩,⟨false,48⟩⟩], [
        ⟨⟨false,2895926872267⟩,⟨false,2896569404265⟩⟩,
        ⟨⟨true,214859189170⟩,⟨true,214610638613⟩⟩,
        ⟨⟨false,18722998153⟩,⟨false,18758382953⟩⟩, ⟨⟨true,1760653047⟩,⟨true,1756042958⟩⟩,
        ⟨⟨false,171811756⟩,⟨false,172394621⟩⟩, ⟨⟨true,17362433⟩,⟨true,17289736⟩⟩,
        ⟨⟨false,1775376⟩,⟨false,1784472⟩⟩, ⟨⟨true,186307⟩,⟨true,185050⟩⟩,
        ⟨⟨false,19460⟩,⟨false,19769⟩⟩, ⟨⟨true,2206⟩,⟨true,2001⟩⟩,
        ⟨⟨false,145⟩,⟨false,340⟩⟩, ⟨⟨true,145⟩,⟨false,48⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3114259601777⟩,⟨false,3114924131878⟩⟩, [
        ⟨⟨false,3104880980920⟩,⟨false,3105553707886⟩⟩,
        ⟨⟨true,211198160948⟩,⟨true,210934646561⟩⟩,
        ⟨⟨false,18688301768⟩,⟨false,18724025859⟩⟩, ⟨⟨true,1750934455⟩,⟨true,1746326387⟩⟩,
        ⟨⟨false,170949538⟩,⟨false,171530509⟩⟩, ⟨⟨true,17269142⟩,⟨true,17196719⟩⟩,
        ⟨⟨false,1765618⟩,⟨false,1774720⟩⟩, ⟨⟨true,185284⟩,⟨true,183977⟩⟩,
        ⟨⟨false,19332⟩,⟨false,19684⟩⟩, ⟨⟨true,2212⟩,⟨true,1955⟩⟩,
        ⟨⟨false,128⟩,⟨false,370⟩⟩, ⟨⟨true,161⟩,⟨false,80⟩⟩], [
        ⟨⟨false,3114259601777⟩,⟨false,3114924131878⟩⟩,
        ⟨⟨true,212074654923⟩,⟨true,211811097929⟩⟩,
        ⟨⟨false,18774104211⟩,⟨false,18809906634⟩⟩, ⟨⟨true,1759581684⟩,⟨true,1754958318⟩⟩,
        ⟨⟨false,171835879⟩,⟨false,172419204⟩⟩, ⟨⟨true,17361883⟩,⟨true,17289130⟩⟩,
        ⟨⟨false,1775370⟩,⟨false,1784515⟩⟩, ⟨⟨true,186323⟩,⟨true,185018⟩⟩,
        ⟨⟨false,19444⟩,⟨false,19801⟩⟩, ⟨⟨true,2222⟩,⟨true,1969⟩⟩,
        ⟨⟨false,129⟩,⟨false,372⟩⟩, ⟨⟨true,161⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3246853381528⟩,⟨false,3247542128492⟩⟩, [
        ⟨⟨false,3237351013437⟩,⟨false,3238048288967⟩⟩,
        ⟨⟨true,205594103350⟩,⟨true,205321143100⟩⟩,
        ⟨⟨false,18934970067⟩,⟨false,18971416885⟩⟩, ⟨⟨true,1739675415⟩,⟨true,1735017713⟩⟩,
        ⟨⟨false,171480230⟩,⟨false,172064523⟩⟩, ⟨⟨true,17243441⟩,⟨true,17170773⟩⟩,
        ⟨⟨false,1766872⟩,⟨false,1776032⟩⟩, ⟨⟨true,185244⟩,⟨true,183887⟩⟩,
        ⟨⟨false,19316⟩,⟨false,19716⟩⟩, ⟨⟨true,2228⟩,⟨true,1923⟩⟩,
        ⟨⟨false,112⟩,⟨false,402⟩⟩, ⟨⟨true,177⟩,⟨false,112⟩⟩], [
        ⟨⟨false,3246853381528⟩,⟨false,3247542128492⟩⟩,
        ⟨⟨true,206464947879⟩,⟨true,206191953622⟩⟩,
        ⟨⟨false,19021038918⟩,⟨false,19057563924⟩⟩, ⟨⟨true,1748309743⟩,⟨true,1743636706⟩⟩,
        ⟨⟨false,172367210⟩,⟨false,172953862⟩⟩, ⟨⟨true,17336150⟩,⟨true,17263150⟩⟩,
        ⟨⟨false,1776626⟩,⟨false,1785829⟩⟩, ⟨⟨true,186283⟩,⟨true,184928⟩⟩,
        ⟨⟨false,19428⟩,⟨false,19833⟩⟩, ⟨⟨true,2238⟩,⟨true,1937⟩⟩,
        ⟨⟨false,113⟩,⟨false,404⟩⟩, ⟨⟨true,177⟩,⟨false,112⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3325011370980⟩,⟨false,3325720899737⟩⟩, [
        ⟨⟨false,3315303260238⟩,⟨false,3316021636526⟩⟩,
        ⟨⟨true,199978656576⟩,⟨true,199699643010⟩⟩,
        ⟨⟨false,19345169373⟩,⟨false,19382407405⟩⟩, ⟨⟨true,1709296144⟩,⟨true,1704557110⟩⟩,
        ⟨⟨false,173759857⟩,⟨false,174352379⟩⟩, ⟨⟨true,17070242⟩,⟨true,16996731⟩⟩,
        ⟨⟨false,1780169⟩,⟨false,1789444⟩⟩, ⟨⟨true,184231⟩,⟨true,182822⟩⟩,
        ⟨⟨false,19375⟩,⟨false,19823⟩⟩, ⟨⟨true,2243⟩,⟨true,1890⟩⟩, ⟨⟨false,96⟩,⟨false,434⟩⟩,
        ⟨⟨true,193⟩,⟨false,144⟩⟩], [
        ⟨⟨false,3325011370980⟩,⟨false,3325720899737⟩⟩,
        ⟨⟨true,200834264699⟩,⟨true,200555226576⟩⟩,
        ⟨⟨false,19432381762⟩,⟨false,19469697986⟩⟩, ⟨⟨true,1717843569⟩,⟨true,1713089128⟩⟩,
        ⟨⟨false,174653517⟩,⟨false,175248413⟩⟩, ⟨⟨true,17162430⟩,⟨true,17088591⟩⟩,
        ⟨⟨false,1789967⟩,⟨false,1799282⟩⟩, ⟨⟨true,185266⟩,⟨true,183860⟩⟩,
        ⟨⟨false,19487⟩,⟨false,19940⟩⟩, ⟨⟨true,2253⟩,⟨true,1904⟩⟩, ⟨⟨false,97⟩,⟨false,436⟩⟩,
        ⟨⟨true,193⟩,⟨false,144⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3369728043386⟩,⟨false,3370453246352⟩⟩, [
        ⟨⟨false,3359786243353⟩,⟨false,3360520522280⟩⟩,
        ⟨⟨true,195443868355⟩,⟨true,195160937608⟩⟩,
        ⟨⟨false,19810713239⟩,⟨false,19848650515⟩⟩, ⟨⟨true,1661164273⟩,⟨true,1656324946⟩⟩,
        ⟨⟨false,178770928⟩,⟨false,179376631⟩⟩, ⟨⟨true,16545015⟩,⟨true,16469746⟩⟩,
        ⟨⟨false,1835573⟩,⟨false,1845099⟩⟩, ⟨⟨true,178370⟩,⟨true,176888⟩⟩,
        ⟨⟨false,19979⟩,⟨false,20480⟩⟩, ⟨⟨true,2199⟩,⟨true,1797⟩⟩, ⟨⟨false,81⟩,⟨false,467⟩⟩,
        ⟨⟨true,209⟩,⟨false,176⟩⟩], [
        ⟨⟨false,3369728043386⟩,⟨false,3370453246352⟩⟩,
        ⟨⟨true,196275316036⟩,⟨true,195992367848⟩⟩,
        ⟨⟨false,19900441091⟩,⟨false,19938457196⟩⟩, ⟨⟨true,1669448000⟩,⟨true,1664593076⟩⟩,
        ⟨⟨false,179692413⟩,⟨false,180300527⟩⟩, ⟨⟨true,16634248⟩,⟨true,16558646⟩⟩,
        ⟨⟨false,1845687⟩,⟨false,1855253⟩⟩, ⟨⟨true,179370⟩,⟨true,177893⟩⟩,
        ⟨⟨false,20096⟩,⟨false,20600⟩⟩, ⟨⟨true,2208⟩,⟨true,1810⟩⟩, ⟨⟨false,82⟩,⟨false,469⟩⟩,
        ⟨⟨true,209⟩,⟨false,176⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩, ⟨⟨true,192⟩,⟨false,192⟩⟩,
        ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 (grid.drop 112) = accA112 := by
    decide +kernel

private theorem integralA :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R BandAcc.zero (grid.drop 0) = accA112 :=
    joinBand grid 0 stepA0 <|
    joinBand grid 16 stepA16 <|
    joinBand grid 32 stepA32 <|
    joinBand grid 48 stepA48 <|
    joinBand grid 64 stepA64 <|
    joinBand grid 80 stepA80 <|
    joinBand grid 96 stepA96 <|
    stepA112

private def accB0 : BandAcc :=
    ⟨true, ⟨⟨false,3212744899945⟩,⟨false,3214127060886⟩⟩, [
        ⟨⟨false,3194619702644⟩,⟨false,3196008187787⟩⟩,
        ⟨⟨true,338967713388⟩,⟨true,338602319006⟩⟩,
        ⟨⟨false,36107340336⟩,⟨false,36171177890⟩⟩, ⟨⟨true,3882641811⟩,⟨true,3872953984⟩⟩,
        ⟨⟨false,417757430⟩,⟨false,419127528⟩⟩, ⟨⟨true,45488711⟩,⟨true,45302796⟩⟩,
        ⟨⟨false,4937659⟩,⟨false,4962246⟩⟩, ⟨⟨true,543942⟩,⟨true,540725⟩⟩,
        ⟨⟨false,59467⟩,⟨false,59910⟩⟩, ⟨⟨true,6640⟩,⟨true,6552⟩⟩,
        ⟨⟨false,705⟩,⟨false,760⟩⟩, ⟨⟨true,105⟩,⟨true,56⟩⟩], [
        ⟨⟨false,3212744899945⟩,⟨false,3214127060886⟩⟩,
        ⟨⟨true,340912670952⟩,⟨true,340546529220⟩⟩,
        ⟨⟨false,36317059770⟩,⟨false,36381140623⟩⟩, ⟨⟨true,3905430091⟩,⟨true,3895697269⟩⟩,
        ⟨⟨false,420236358⟩,⟨false,421613499⟩⟩, ⟨⟨true,45761207⟩,⟨true,45574282⟩⟩,
        ⟨⟨false,4967524⟩,⟨false,4992252⟩⟩, ⟨⟨true,547263⟩,⟨true,544023⟩⟩,
        ⟨⟨false,59832⟩,⟨false,60278⟩⟩, ⟨⟨true,6682⟩,⟨true,6592⟩⟩,
        ⟨⟨false,709⟩,⟨false,766⟩⟩, ⟨⟨true,106⟩,⟨true,57⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4882398962958⟩,⟨false,4884380667031⟩⟩, [
        ⟨⟨false,4859282190659⟩,⟨false,4861273513301⟩⟩,
        ⟨⟨true,467097194376⟩,⟨true,466570858568⟩⟩,
        ⟨⟨false,46060488195⟩,⟨false,46146550730⟩⟩, ⟨⟨true,4667914028⟩,⟨true,4655653192⟩⟩,
        ⟨⟨false,479940073⟩,⟨false,481585110⟩⟩, ⟨⟨true,50503705⟩,⟨true,50289656⟩⟩,
        ⟨⟨false,5341022⟩,⟨false,5368438⟩⟩, ⟨⟨true,577114⟩,⟨true,573592⟩⟩,
        ⟨⟨false,62148⟩,⟨false,62654⟩⟩, ⟨⟨true,6892⟩,⟨true,6751⟩⟩,
        ⟨⟨false,702⟩,⟨false,805⟩⟩, ⟨⟨true,137⟩,⟨true,40⟩⟩], [
        ⟨⟨false,4882398962958⟩,⟨false,4884380667031⟩⟩,
        ⟨⟨true,469434848993⟩,⟨true,468907608528⟩⟩,
        ⟨⟨false,46301394381⟩,⟨false,46387748058⟩⟩, ⟨⟨true,4693210327⟩,⟨true,4680897640⟩⟩,
        ⟨⟨false,482621324⟩,⟨false,484274215⟩⟩, ⟨⟨true,50792786⟩,⟨true,50577636⟩⟩,
        ⟨⟨false,5372241⟩,⟨false,5399805⟩⟩, ⟨⟨true,580550⟩,⟨true,577002⟩⟩,
        ⟨⟨false,62522⟩,⟨false,63031⟩⟩, ⟨⟨true,6934⟩,⟨true,6794⟩⟩,
        ⟨⟨false,706⟩,⟨false,811⟩⟩, ⟨⟨true,138⟩,⟨true,41⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5721704233021⟩,⟨false,5723928240327⟩⟩, [
        ⟨⟨false,5697610106983⟩,⟨false,5699844909955⟩⟩,
        ⟨⟨true,506968834111⟩,⟨true,506372704927⟩⟩,
        ⟨⟨false,48009447316⟩,⟨false,48102120182⟩⟩, ⟨⟨true,4766457504⟩,⟨true,4753687195⟩⟩,
        ⟨⟨false,484985219⟩,⟨false,486666470⟩⟩, ⟨⟨true,50770841⟩,⟨true,50554295⟩⟩,
        ⟨⟨false,5355110⟩,⟨false,5382723⟩⟩, ⟨⟨true,577908⟩,⟨true,574332⟩⟩,
        ⟨⟨false,62168⟩,⟨false,62722⟩⟩, ⟨⟨true,6924⟩,⟨true,6735⟩⟩,
        ⟨⟨false,686⟩,⟨false,837⟩⟩, ⟨⟨true,169⟩,⟨true,24⟩⟩], [
        ⟨⟨false,5721704233021⟩,⟨false,5723928240327⟩⟩,
        ⟨⟨true,509355682261⟩,⟨true,508758616461⟩⟩,
        ⟨⟨false,48252883558⟩,⟨false,48345854242⟩⟩, ⟨⟨true,4791887160⟩,⟨true,4779064367⟩⟩,
        ⟨⟨false,487673547⟩,⟨false,489362697⟩⟩, ⟨⟨true,51060308⟩,⟨true,50842657⟩⟩,
        ⟨⟨false,5386351⟩,⟨false,5414110⟩⟩, ⟨⟨true,581345⟩,⟨true,577744⟩⟩,
        ⟨⟨false,62542⟩,⟨false,63099⟩⟩, ⟨⟨true,6966⟩,⟨true,6778⟩⟩,
        ⟨⟨false,690⟩,⟨false,843⟩⟩, ⟨⟨true,170⟩,⟨true,25⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6129794754843⟩,⟨false,6132108154310⟩⟩, [
        ⟨⟨false,6105620862908⟩,⟨false,6107945231639⟩⟩,
        ⟨⟨true,514264414819⟩,⟨true,513638098295⟩⟩,
        ⟨⟨false,48168126967⟩,⟨false,48262108554⟩⟩, ⟨⟨true,4770310082⟩,⟨true,4757491152⟩⟩,
        ⟨⟨false,485081275⟩,⟨false,486764298⟩⟩, ⟨⟨true,50773431⟩,⟨true,50556785⟩⟩,
        ⟨⟨false,5355157⟩,⟨false,5382818⟩⟩, ⟨⟨true,577940⟩,⟨true,574316⟩⟩,
        ⟨⟨false,62152⟩,⟨false,62754⟩⟩, ⟨⟨true,6956⟩,⟨true,6719⟩⟩,
        ⟨⟨false,670⟩,⟨false,869⟩⟩, ⟨⟨true,201⟩,⟨true,8⟩⟩], [
        ⟨⟨false,6129794754843⟩,⟨false,6132108154310⟩⟩,
        ⟨⟨true,516653180078⟩,⟨true,516025921596⟩⟩,
        ⟨⟨false,48411611491⟩,⟨false,48505891291⟩⟩, ⟨⟨true,4795741016⟩,⟨true,4782869583⟩⟩,
        ⟨⟨false,487769638⟩,⟨false,489460558⟩⟩, ⟨⟨true,51062898⟩,⟨true,50845149⟩⟩,
        ⟨⟨false,5386398⟩,⟨false,5414205⟩⟩, ⟨⟨true,581377⟩,⟨true,577728⟩⟩,
        ⟨⟨false,62526⟩,⟨false,63131⟩⟩, ⟨⟨true,6998⟩,⟨true,6762⟩⟩,
        ⟨⟨false,674⟩,⟨false,875⟩⟩, ⟨⟨true,202⟩,⟨true,9⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6321714538225⟩,⟨false,6324071192239⟩⟩, [
        ⟨⟨false,6297519511705⟩,⟨false,6299887242142⟩⟩,
        ⟨⟨true,511948888866⟩,⟨true,511309293795⟩⟩,
        ⟨⟨false,48210121260⟩,⟨false,48304428344⟩⟩, ⟨⟨true,4769432164⟩,⟨true,4756603073⟩⟩,
        ⟨⟨false,485101092⟩,⟨false,486784473⟩⟩, ⟨⟨true,50772983⟩,⟨true,50556282⟩⟩,
        ⟨⟨false,5355149⟩,⟨false,5382858⟩⟩, ⟨⟨true,577957⟩,⟨true,574285⟩⟩,
        ⟨⟨false,62136⟩,⟨false,62786⟩⟩, ⟨⟨true,6973⟩,⟨true,6688⟩⟩,
        ⟨⟨false,654⟩,⟨false,901⟩⟩, ⟨⟨true,218⟩,⟨false,23⟩⟩], [
        ⟨⟨false,6321714538225⟩,⟨false,6324071192239⟩⟩,
        ⟨⟨true,514337211298⟩,⟨true,513696676810⟩⟩,
        ⟨⟨false,48453615778⟩,⟨false,48548221082⟩⟩, ⟨⟨true,4794862864⟩,⟨true,4781981264⟩⟩,
        ⟨⟨false,487789459⟩,⟨false,489480739⟩⟩, ⟨⟨true,51062449⟩,⟨true,50844646⟩⟩,
        ⟨⟨false,5386390⟩,⟨false,5414245⟩⟩, ⟨⟨true,581394⟩,⟨true,577697⟩⟩,
        ⟨⟨false,62510⟩,⟨false,63163⟩⟩, ⟨⟨true,7015⟩,⟨true,6731⟩⟩,
        ⟨⟨false,658⟩,⟨false,907⟩⟩, ⟨⟨true,219⟩,⟨false,22⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6409012629883⟩,⟨false,6411398079114⟩⟩, [
        ⟨⟨false,6384736140687⟩,⟨false,6387132879503⟩⟩,
        ⟨⟨true,508261357051⟩,⟨true,507615736116⟩⟩,
        ⟨⟨false,48372509188⟩,⟨false,48467288407⟩⟩, ⟨⟨true,4762002290⟩,⟨true,4749143202⟩⟩,
        ⟨⟨false,485452819⟩,⟨false,487138209⟩⟩, ⟨⟨true,50755847⟩,⟨true,50538984⟩⟩,
        ⟨⟨false,5355984⟩,⟨false,5383748⟩⟩, ⟨⟨true,577937⟩,⟨true,574217⟩⟩,
        ⟨⟨false,62120⟩,⟨false,62818⟩⟩, ⟨⟨true,6989⟩,⟨true,6656⟩⟩,
        ⟨⟨false,638⟩,⟨false,933⟩⟩, ⟨⟨true,234⟩,⟨false,55⟩⟩], [
        ⟨⟨false,6409012629883⟩,⟨false,6411398079114⟩⟩,
        ⟨⟨true,510645952650⟩,⟨true,509999396797⟩⟩,
        ⟨⟨false,48616180223⟩,⟨false,48711257574⟩⟩, ⟨⟨true,4787424381⟩,⟨true,4774512771⟩⟩,
        ⟨⟨false,488141617⟩,⟨false,489834907⟩⟩, ⟨⟨true,51045289⟩,⟨true,50827324⟩⟩,
        ⟨⟨false,5387227⟩,⟨false,5415135⟩⟩, ⟨⟨true,581374⟩,⟨true,577628⟩⟩,
        ⟨⟨false,62494⟩,⟨false,63195⟩⟩, ⟨⟨true,7031⟩,⟨true,6699⟩⟩,
        ⟨⟨false,642⟩,⟨false,939⟩⟩, ⟨⟨true,235⟩,⟨false,54⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6447421569342⟩,⟨false,6449823774155⟩⟩, [
        ⟨⟨false,6423041950493⟩,⟨false,6425455591639⟩⟩,
        ⟨⟨true,505474390507⟩,⟨true,504825915851⟩⟩,
        ⟨⟨false,48578135815⟩,⟨false,48673301776⟩⟩, ⟨⟨true,4746615682⟩,⟨true,4733716005⟩⟩,
        ⟨⟨false,486620075⟩,⟨false,488309374⟩⟩, ⟨⟨true,50666150⟩,⟨true,50448871⟩⟩,
        ⟨⟨false,5362945⟩,⟨false,5390786⟩⟩, ⟨⟨true,577411⟩,⟨true,573639⟩⟩,
        ⟨⟨false,62139⟩,⟨false,62885⟩⟩, ⟨⟨true,7005⟩,⟨true,6624⟩⟩,
        ⟨⟨false,622⟩,⟨false,965⟩⟩, ⟨⟨true,250⟩,⟨false,87⟩⟩], [
        ⟨⟨false,6447421569342⟩,⟨false,6449823774155⟩⟩,
        ⟨⟨true,507851269302⟩,⟨true,507201863944⟩⟩,
        ⟨⟨false,48822392270⟩,⟨false,48917856482⟩⟩, ⟨⟨true,4771992769⟩,⟨true,4759040533⟩⟩,
        ⟨⟨false,489312372⟩,⟨false,491009579⟩⟩, ⟨⟨true,50955315⟩,⟨true,50736935⟩⟩,
        ⟨⟨false,5394211⟩,⟨false,5422198⟩⟩, ⟨⟨true,580845⟩,⟨true,577048⟩⟩,
        ⟨⟨false,62513⟩,⟨false,63262⟩⟩, ⟨⟨true,7047⟩,⟨true,6667⟩⟩,
        ⟨⟨false,626⟩,⟨false,971⟩⟩, ⟨⟨true,251⟩,⟨false,86⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6463767224637⟩,⟨false,6466178330630⟩⟩, [
        ⟨⟨false,6439299600119⟩,⟨false,6441722214005⟩⟩,
        ⟨⟨true,503792019177⟩,⟨true,503141978143⟩⟩,
        ⟨⟨false,48753460802⟩,⟨false,48848880692⟩⟩, ⟨⟨true,4728214335⟩,⟨true,4715276999⟩⟩,
        ⟨⟨false,488565221⟩,⟨false,490259589⟩⟩, ⟨⟨true,50459093⟩,⟨true,50241142⟩⟩,
        ⟨⟨false,5385118⟩,⟨false,5413083⟩⟩, ⟨⟨true,575040⟩,⟨true,571209⟩⟩,
        ⟨⟨false,62375⟩,⟨false,63169⟩⟩, ⟨⟨true,7001⟩,⟨true,6572⟩⟩,
        ⟨⟨false,606⟩,⟨false,997⟩⟩, ⟨⟨true,266⟩,⟨false,119⟩⟩], [
        ⟨⟨false,6463767224637⟩,⟨false,6466178330630⟩⟩,
        ⟨⟨true,506159660403⟩,⟨true,505508691689⟩⟩,
        ⟨⟨false,48998693695⟩,⟨false,49094412213⟩⟩, ⟨⟨true,4753487470⟩,⟨true,4740497487⟩⟩,
        ⟨⟨false,491268662⟩,⟨false,492970953⟩⟩, ⟨⟨true,50747056⟩,⟨true,50528004⟩⟩,
        ⟨⟨false,5416515⟩,⟨false,5444627⟩⟩, ⟨⟨true,578458⟩,⟨true,574604⟩⟩,
        ⟨⟨false,62749⟩,⟨false,63549⟩⟩, ⟨⟨true,7043⟩,⟨true,6615⟩⟩,
        ⟨⟨false,610⟩,⟨false,1003⟩⟩, ⟨⟨true,267⟩,⟨false,118⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
        ⟨⟨true,193⟩,⟨false,191⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 (grid.drop 112) = accB112 := by
    decide +kernel

private theorem integralB :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R BandAcc.zero (grid.drop 0) = accB112 :=
    joinBand grid 0 stepB0 <|
    joinBand grid 16 stepB16 <|
    joinBand grid 32 stepB32 <|
    joinBand grid 48 stepB48 <|
    joinBand grid 64 stepB64 <|
    joinBand grid 80 stepB80 <|
    joinBand grid 96 stepB96 <|
    stepB112

theorem enclosed {θ : ℝ}
        (hz : (⟨⟨false,962072674304⟩,⟨false,972644901494⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,962072674304⟩,⟨false,972644901494⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z97B1
