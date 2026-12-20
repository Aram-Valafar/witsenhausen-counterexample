import Discharge.CalEarly.P2Z95D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z95B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z95D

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

private def midA : Iv := ⟨⟨false,14932010850524⟩,⟨false,14934091090168⟩⟩
private def halfA : Iv := ⟨⟨false,3802223762976⟩,⟨false,3802271961829⟩⟩
private def midB : Iv := ⟨⟨false,22751394916631⟩,⟨false,22753591677574⟩⟩
private def halfB : Iv := ⟨⟨false,4017160303127⟩,⟨false,4017228625582⟩⟩
private def midDiff : Iv := ⟨⟨true,7819500587408⟩,⟨true,7819384066105⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3894729889784⟩,⟨true,3894664855776⟩⟩,
    ⟨⟨false,129454196403⟩,⟨false,129454632195⟩⟩, ⟨⟨false,830017947⟩,⟨false,830116106⟩⟩,
    ⟨⟨true,15600225⟩,⟨true,15599189⟩⟩, ⟨⟨true,780925⟩,⟨true,780857⟩⟩,
    ⟨⟨false,14793⟩,⟨false,14799⟩⟩, ⟨⟨false,825⟩,⟨false,829⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3894667246558⟩,⟨false,3894727531386⟩⟩,
    ⟨⟨false,132078253461⟩,⟨false,132079255913⟩⟩, ⟨⟨false,1182712030⟩,⟨false,1182809979⟩⟩,
    ⟨⟨true,13610329⟩,⟨true,13610183⟩⟩, ⟨⟨true,1050685⟩,⟨true,1050585⟩⟩,
    ⟨⟨false,10869⟩,⟨false,10874⟩⟩, ⟨⟨false,1370⟩,⟨false,1374⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1189368411452⟩,⟨false,1189708825580⟩⟩, [
        ⟨⟨false,1182978080691⟩,⟨false,1183322830237⟩⟩,
        ⟨⟨true,122447223297⟩,⟨true,122332816476⟩⟩,
        ⟨⟨false,12730774227⟩,⟨false,12751437283⟩⟩, ⟨⟨true,1336146722⟩,⟨true,1333007440⟩⟩,
        ⟨⟨false,140404368⟩,⟨false,140844031⟩⟩, ⟨⟨true,14931517⟩,⟨true,14872713⟩⟩,
        ⟨⟨false,1583942⟩,⟨false,1591608⟩⟩, ⟨⟨true,170542⟩,⟨true,169542⟩⟩,
        ⟨⟨false,18222⟩,⟨false,18376⟩⟩, ⟨⟨true,2006⟩,⟨true,1948⟩⟩,
        ⟨⟨false,189⟩,⟨false,239⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩], [
        ⟨⟨false,1189368411452⟩,⟨false,1189708825580⟩⟩,
        ⟨⟨true,123116397451⟩,⟨true,123001951385⟩⟩,
        ⟨⟨false,12801255610⟩,⟨false,12821977695⟩⟩, ⟨⟨true,1343625257⟩,⟨true,1340473593⟩⟩,
        ⟨⟨false,141199545⟩,⟨false,141641212⟩⟩, ⟨⟨true,15016935⟩,⟨true,14957830⟩⟩,
        ⟨⟨false,1593099⟩,⟨false,1600805⟩⟩, ⟨⟨true,171542⟩,⟨true,170532⟩⟩,
        ⟨⟨false,18329⟩,⟨false,18485⟩⟩, ⟨⟨true,2022⟩,⟨true,1958⟩⟩,
        ⟨⟨false,190⟩,⟨false,239⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,2003541348928⟩,⟨false,2004062900448⟩⟩, [
        ⟨⟨false,1994854884139⟩,⟨false,1995383208909⟩⟩,
        ⟨⟨true,183109775123⟩,⟨true,182927205383⟩⟩,
        ⟨⟨false,17309009049⟩,⟨false,17339299635⟩⟩, ⟨⟨true,1687208822⟩,⟨true,1682964048⟩⟩,
        ⟨⟨false,167447722⟩,⟨false,168003504⟩⟩, ⟨⟨true,17054156⟩,⟨true,16983694⟩⟩,
        ⟨⟨false,1750242⟩,⟨false,1759072⟩⟩, ⟨⟨true,183880⟩,⟨true,182739⟩⟩,
        ⟨⟨false,19258⟩,⟨false,19468⟩⟩, ⟨⟨true,2115⟩,⟨true,2008⟩⟩,
        ⟨⟨false,175⟩,⟨false,273⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩], [
        ⟨⟨false,2003541348928⟩,⟨false,2004062900448⟩⟩,
        ⟨⟨true,183954469754⟩,⟨true,183771858662⟩⟩,
        ⟨⟨false,17393054163⟩,⟨false,17423419461⟩⟩, ⟨⟨true,1695748678⟩,⟨true,1691489012⟩⟩,
        ⟨⟨false,168326320⟩,⟨false,168884412⟩⟩, ⟨⟨true,17146232⟩,⟨true,17075443⟩⟩,
        ⟨⟨false,1759930⟩,⟨false,1768802⟩⟩, ⟨⟨true,184926⟩,⟨true,183771⟩⟩,
        ⟨⟨false,19368⟩,⟨false,19579⟩⟩, ⟨⟨true,2131⟩,⟨true,2018⟩⟩,
        ⟨⟨false,176⟩,⟨false,274⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2544500942594⟩,⟨false,2545108689169⟩⟩, [
        ⟨⟨false,2535230585076⟩,⟨false,2535846140367⟩⟩,
        ⟨⟨true,207823240717⟩,⟨true,207600120511⟩⟩,
        ⟨⟨false,18473132688⟩,⟨false,18507263326⟩⟩, ⟨⟨true,1744035348⟩,⟨true,1739501321⟩⟩,
        ⟨⟨false,170262426⟩,⟨false,170838209⟩⟩, ⟨⟨true,17198581⟩,⟨true,17126757⟩⟩,
        ⟨⟨false,1757626⟩,⟨false,1766575⟩⟩, ⟨⟨true,184297⟩,⟨true,183105⟩⟩,
        ⟨⟨false,19258⟩,⟨false,19516⟩⟩, ⟨⟨true,2147⟩,⟨true,1992⟩⟩,
        ⟨⟨false,159⟩,⟨false,305⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩], [
        ⟨⟨false,2544500942594⟩,⟨false,2545108689169⟩⟩,
        ⟨⟨true,208696296078⟩,⟨true,208473130816⟩⟩,
        ⟨⟨false,18558589557⟩,⟨false,18592797953⟩⟩, ⟨⟨true,1752647280⟩,⟨true,1748098051⟩⟩,
        ⟨⟨false,171144736⟩,⟨false,171722855⟩⟩, ⟨⟨true,17290853⟩,⟨true,17218703⟩⟩,
        ⟨⟨false,1767325⟩,⟨false,1776319⟩⟩, ⟨⟨true,185344⟩,⟨true,184137⟩⟩,
        ⟨⟨false,19368⟩,⟨false,19627⟩⟩, ⟨⟨true,2163⟩,⟨true,2002⟩⟩,
        ⟨⟨false,160⟩,⟨false,306⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2893368716867⟩,⟨false,2894010228735⟩⟩, [
        ⟨⟨false,2884038321787⟩,⟨false,2884687836529⟩⟩,
        ⟨⟨true,213598290172⟩,⟨true,213350804931⟩⟩,
        ⟨⟨false,18592496048⟩,⟨false,18627628275⟩⟩, ⟨⟨true,1746814835⟩,⟨true,1742245337⟩⟩,
        ⟨⟨false,170329155⟩,⟨false,170906188⟩⟩, ⟨⟨true,17200326⟩,⟨true,17128421⟩⟩,
        ⟨⟨false,1757649⟩,⟨false,1766647⟩⟩, ⟨⟨true,184329⟩,⟨true,183089⟩⟩,
        ⟨⟨false,19242⟩,⟨false,19548⟩⟩, ⟨⟨true,2179⟩,⟨true,1976⟩⟩,
        ⟨⟨false,143⟩,⟨false,337⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩], [
        ⟨⟨false,2893368716867⟩,⟨false,2894010228735⟩⟩,
        ⟨⟨true,214472727976⟩,⟨true,214225194950⟩⟩,
        ⟨⟨false,18677986474⟩,⟨false,18713196709⟩⟩, ⟨⟨true,1755427624⟩,⟨true,1750842911⟩⟩,
        ⟨⟨false,171211488⟩,⟨false,171790859⟩⟩, ⟨⟨true,17292599⟩,⟨true,17220368⟩⟩,
        ⟨⟨false,1767348⟩,⟨false,1776391⟩⟩, ⟨⟨true,185376⟩,⟨true,184121⟩⟩,
        ⟨⟨false,19352⟩,⟨false,19659⟩⟩, ⟨⟨true,2195⟩,⟨true,1986⟩⟩,
        ⟨⟨false,144⟩,⟨false,338⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3111737428908⟩,⟨false,3112400916393⟩⟩, [
        ⟨⟨false,3102381153338⟩,⟨false,3103052774858⟩⟩,
        ⟨⟨true,210801603589⟩,⟨true,210539160687⟩⟩,
        ⟨⟨false,18643910972⟩,⟨false,18679460762⟩⟩, ⟨⟨true,1745734990⟩,⟨true,1741152191⟩⟩,
        ⟨⟨false,170353514⟩,⟨false,170931009⟩⟩, ⟨⟨true,17199769⟩,⟨true,17127807⟩⟩,
        ⟨⟨false,1757644⟩,⟨false,1766690⟩⟩, ⟨⟨true,184345⟩,⟨true,183057⟩⟩,
        ⟨⟨false,19226⟩,⟨false,19580⟩⟩, ⟨⟨true,2195⟩,⟨true,1944⟩⟩,
        ⟨⟨false,127⟩,⟨false,369⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩], [
        ⟨⟨false,3111737428908⟩,⟨false,3112400916393⟩⟩,
        ⟨⟨true,211675496388⟩,⟨true,211413009081⟩⟩,
        ⟨⟨false,18729413667⟩,⟨false,18765041522⟩⟩, ⟨⟨true,1754347490⟩,⟨true,1749749476⟩⟩,
        ⟨⟨false,171235856⟩,⟨false,171815689⟩⟩, ⟨⟨true,17292041⟩,⟨true,17219754⟩⟩,
        ⟨⟨false,1767343⟩,⟨false,1776434⟩⟩, ⟨⟨true,185392⟩,⟨true,184089⟩⟩,
        ⟨⟨false,19336⟩,⟨false,19691⟩⟩, ⟨⟨true,2211⟩,⟨true,1954⟩⟩,
        ⟨⟨false,128⟩,⟨false,370⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3244400771848⟩,⟨false,3245088469692⟩⟩, [
        ⟨⟨false,3234920374013⟩,⟨false,3235616536830⟩⟩,
        ⟨⟨true,205187269370⟩,⟨true,204915408090⟩⟩,
        ⟨⟨false,18891330106⟩,⟨false,18927601229⟩⟩, ⟨⟨true,1734429007⟩,⟨true,1729796608⟩⟩,
        ⟨⟨false,170886980⟩,⟨false,171467803⟩⟩, ⟨⟨true,17173909⟩,⟨true,17101701⟩⟩,
        ⟨⟨false,1758908⟩,⟨false,1768011⟩⟩, ⟨⟨true,184303⟩,⟨true,182967⟩⟩,
        ⟨⟨false,19210⟩,⟨false,19612⟩⟩, ⟨⟨true,2211⟩,⟨true,1912⟩⟩,
        ⟨⟨false,111⟩,⟨false,401⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩], [
        ⟨⟨false,3244400771848⟩,⟨false,3245088469692⟩⟩,
        ⟨⟨true,206055489248⟩,⟨true,205783592146⟩⟩,
        ⟨⟨false,18977100600⟩,⟨false,19013449639⟩⟩, ⟨⟨true,1743028525⟩,⟨true,1738380873⟩⟩,
        ⟨⟨false,171769969⟩,⟨false,172353128⟩⟩, ⟨⟨true,17266144⟩,⟨true,17193614⟩⟩,
        ⟨⟨false,1768609⟩,⟨false,1777756⟩⟩, ⟨⟨true,185350⟩,⟨true,183999⟩⟩,
        ⟨⟨false,19320⟩,⟨false,19723⟩⟩, ⟨⟨true,2227⟩,⟨true,1922⟩⟩,
        ⟨⟨false,112⟩,⟨false,402⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3322628194416⟩,⟨false,3323336679164⟩⟩, [
        ⟨⟨false,3312941564490⟩,⟨false,3313658832300⟩⟩,
        ⟨⟨true,199562584373⟩,⟨true,199284683147⟩⟩,
        ⟨⟨false,19302507696⟩,⟨false,19339568613⟩⟩, ⟨⟨true,1703955425⟩,⟨true,1699241802⟩⟩,
        ⟨⟨false,173175281⟩,⟨false,173764330⟩⟩, ⟨⟨true,16999932⟩,⟨true,16926887⟩⟩,
        ⟨⟨false,1772274⟩,⟨false,1781491⟩⟩, ⟨⟨true,183285⟩,⟨true,181898⟩⟩,
        ⟨⟨false,19269⟩,⟨false,19719⟩⟩, ⟨⟨true,2226⟩,⟨true,1879⟩⟩, ⟨⟨false,95⟩,⟨false,433⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩], [
        ⟨⟨false,3322628194416⟩,⟨false,3323336679164⟩⟩,
        ⟨⟨true,200415520630⟩,⟨true,200137593012⟩⟩,
        ⟨⟨false,19389426073⟩,⟨false,19426564913⟩⟩, ⟨⟨true,1712467648⟩,⟨true,1707738700⟩⟩,
        ⟨⟨false,174064985⟩,⟨false,174656385⟩⟩, ⟨⟨true,17091646⟩,⟨true,17018272⟩⟩,
        ⟨⟨false,1782020⟩,⟨false,1791278⟩⟩, ⟨⟨true,184330⟩,⟨true,182924⟩⟩,
        ⟨⟨false,19379⟩,⟨false,19830⟩⟩, ⟨⟨true,2242⟩,⟨true,1889⟩⟩, ⟨⟨false,96⟩,⟨false,434⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3367401031625⟩,⟨false,3368125201432⟩⟩, [
        ⟨⟨false,3357480174940⟩,⟨false,3358213355517⟩⟩,
        ⟨⟨true,195019723095⟩,⟨true,194737910368⟩⟩,
        ⟨⟨false,19769123530⟩,⟨false,19806882733⟩⟩, ⟨⟨true,1655687940⟩,⟨true,1650874132⟩⟩,
        ⟨⟨false,178203012⟩,⟨false,178805235⟩⟩, ⟨⟨true,16472695⟩,⟨true,16397891⟩⟩,
        ⟨⟨false,1827916⟩,⟨false,1837386⟩⟩, ⟨⟨true,177394⟩,⟨true,175934⟩⟩,
        ⟨⟨false,19878⟩,⟨false,20379⟩⟩, ⟨⟨true,2181⟩,⟨true,1786⟩⟩, ⟨⟨false,80⟩,⟨false,466⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩], [
        ⟨⟨false,3367401031625⟩,⟨false,3368125201432⟩⟩,
        ⟨⟨true,195848430901⟩,⟨true,195566598853⟩⟩,
        ⟨⟨false,19858565726⟩,⟨false,19896403496⟩⟩, ⟨⟨true,1663935455⟩,⟨true,1659106142⟩⟩,
        ⟨⟨false,179120665⟩,⟨false,179725273⟩⟩, ⟨⟨true,16561442⟩,⟨true,16486301⟩⟩,
        ⟨⟨false,1837979⟩,⟨false,1847488⟩⟩, ⟨⟨true,178404⟩,⟨true,176927⟩⟩,
        ⟨⟨false,19991⟩,⟨false,20492⟩⟩, ⟨⟨true,2196⟩,⟨true,1794⟩⟩, ⟨⟨false,81⟩,⟨false,467⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩, ⟨⟨true,192⟩,⟨false,192⟩⟩,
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
    ⟨true, ⟨⟨false,3207964408441⟩,⟨false,3209343682140⟩⟩, [
        ⟨⟨false,3189849242590⟩,⟨false,3191234819575⟩⟩,
        ⟨⟨true,338621197092⟩,⟨true,338256569044⟩⟩,
        ⟨⟨false,36087315938⟩,⟨false,36151042334⟩⟩, ⟨⟨true,3882267779⟩,⟨true,3872592764⟩⟩,
        ⟨⟨false,417909195⟩,⟨false,419278086⟩⟩, ⟨⟨true,45525574⟩,⟨true,45339743⟩⟩,
        ⟨⟨false,4943901⟩,⟨false,4968488⟩⟩, ⟨⟨true,544868⟩,⟨true,541650⟩⟩,
        ⟨⟨false,59593⟩,⟨false,60037⟩⟩, ⟨⟨true,6657⟩,⟨true,6569⟩⟩,
        ⟨⟨false,707⟩,⟨false,763⟩⟩, ⟨⟨true,107⟩,⟨true,56⟩⟩], [
        ⟨⟨false,3207964408441⟩,⟨false,3209343682140⟩⟩,
        ⟨⟨true,340565975421⟩,⟨true,340200600126⟩⟩,
        ⟨⟨false,36297111804⟩,⟨false,36361081359⟩⟩, ⟨⟨true,3905074625⟩,⟨true,3895354623⟩⟩,
        ⟨⟨false,420391260⟩,⟨false,421767195⟩⟩, ⟨⟨true,45798537⟩,⟨true,45611697⟩⟩,
        ⟨⟨false,4973832⟩,⟨false,4998559⟩⟩, ⟨⟨true,548196⟩,⟨true,544958⟩⟩,
        ⟨⟨false,59962⟩,⟨false,60411⟩⟩, ⟨⟨true,6701⟩,⟨true,6612⟩⟩,
        ⟨⟨false,712⟩,⟨false,767⟩⟩, ⟨⟨true,108⟩,⟨true,57⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4875819198826⟩,⟨false,4877796956692⟩⟩, [
        ⟨⟨false,4852711332115⟩,⟨false,4854698680710⟩⟩,
        ⟨⟨true,466696631821⟩,⟨true,466171342868⟩⟩,
        ⟨⟨false,46042712632⟩,⟨false,46128637556⟩⟩, ⟨⟨true,4668210470⟩,⟨true,4655963952⟩⟩,
        ⟨⟨false,480183843⟩,⟨false,481827679⟩⟩, ⟨⟨true,50551014⟩,⟨true,50337031⟩⟩,
        ⟨⟨false,5348352⟩,⟨false,5375771⟩⟩, ⟨⟨true,578148⟩,⟨true,574627⟩⟩,
        ⟨⟨false,62286⟩,⟨false,62793⟩⟩, ⟨⟨true,6910⟩,⟨true,6770⟩⟩,
        ⟨⟨false,704⟩,⟨false,808⟩⟩, ⟨⟨true,139⟩,⟨true,40⟩⟩], [
        ⟨⟨false,4875819198826⟩,⟨false,4877796956692⟩⟩,
        ⟨⟨true,469034444173⟩,⟨true,468508250564⟩⟩,
        ⟨⟨false,46283741388⟩,⟨false,46369957319⟩⟩, ⟨⟨true,4693530575⟩,⟨true,4681232203⟩⟩,
        ⟨⟨false,482868775⟩,⟨false,484520472⟩⟩, ⟨⟨true,50840613⟩,⟨true,50625534⟩⟩,
        ⟨⟨false,5379642⟩,⟨false,5407211⟩⟩, ⟨⟨true,581592⟩,⟨true,578047⟩⟩,
        ⟨⟨false,62663⟩,⟨false,63176⟩⟩, ⟨⟨true,6954⟩,⟨true,6815⟩⟩,
        ⟨⟨false,709⟩,⟨false,812⟩⟩, ⟨⟨true,140⟩,⟨true,41⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5714569291050⟩,⟨false,5716788993497⟩⟩, [
        ⟨⟨false,5690482656840⟩,⟨false,5692713125954⟩⟩,
        ⟨⟨true,506585134424⟩,⟨true,505990148374⟩⟩,
        ⟨⟨false,47994497551⟩,⟨false,48087030070⟩⟩, ⟨⟨true,4766991830⟩,⟨true,4754235555⟩⟩,
        ⟨⟨false,485245955⟩,⟨false,486926053⟩⟩, ⟨⟨true,50819290⟩,⟨true,50602803⟩⟩,
        ⟨⟨false,5362515⟩,⟨false,5390128⟩⟩, ⟨⟨true,578947⟩,⟨true,575372⟩⟩,
        ⟨⟨false,62306⟩,⟨false,62861⟩⟩, ⟨⟨true,6942⟩,⟨true,6754⟩⟩,
        ⟨⟨false,688⟩,⟨false,840⟩⟩, ⟨⟨true,171⟩,⟨true,24⟩⟩], [
        ⟨⟨false,5714569291050⟩,⟨false,5716788993497⟩⟩,
        ⟨⟨true,508972259346⟩,⟨true,508376336632⟩⟩,
        ⟨⟨false,48238064861⟩,⟨false,48330895075⟩⟩, ⟨⟨true,4792445862⟩,⟨true,4779637096⟩⟩,
        ⟨⟨false,487937996⟩,⟨false,489626007⟩⟩, ⟨⟨true,51109276⟩,⟨true,50891691⟩⟩,
        ⟨⟨false,5393826⟩,⟨false,5421589⟩⟩, ⟨⟨true,582392⟩,⟨true,578793⟩⟩,
        ⟨⟨false,62683⟩,⟨false,63244⟩⟩, ⟨⟨true,6986⟩,⟨true,6799⟩⟩,
        ⟨⟨false,693⟩,⟨false,844⟩⟩, ⟨⟨true,172⟩,⟨true,25⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6122562077923⟩,⟨false,6124871058996⟩⟩, [
        ⟨⟨false,6098395312721⟩,⟨false,6100715234521⟩⟩,
        ⟨⟨true,513900469428⟩,⟨true,513275326115⟩⟩,
        ⟨⟨false,48153905814⟩,⟨false,48247748931⟩⟩, ⟨⟨true,4770868813⟩,⟨true,4758063756⟩⟩,
        ⟨⟨false,485342792⟩,⟨false,487024671⟩⟩, ⟨⟨true,50821903⟩,⟨true,50605319⟩⟩,
        ⟨⟨false,5362562⟩,⟨false,5390225⟩⟩, ⟨⟨true,578979⟩,⟨true,575356⟩⟩,
        ⟨⟨false,62290⟩,⟨false,62893⟩⟩, ⟨⟨true,6974⟩,⟨true,6738⟩⟩,
        ⟨⟨false,672⟩,⟨false,872⟩⟩, ⟨⟨true,203⟩,⟨true,8⟩⟩], [
        ⟨⟨false,6122562077923⟩,⟨false,6124871058996⟩⟩,
        ⟨⟨true,516289523635⟩,⟨true,515663438298⟩⟩,
        ⟨⟨false,48397521796⟩,⟨false,48491663001⟩⟩, ⟨⟨true,4796324136⟩,⟨true,4783466573⟩⟩,
        ⟨⟨false,488034866⟩,⟨false,489724661⟩⟩, ⟨⟨true,51111891⟩,⟨true,50894208⟩⟩,
        ⟨⟨false,5393873⟩,⟨false,5421686⟩⟩, ⟨⟨true,582424⟩,⟨true,578777⟩⟩,
        ⟨⟨false,62667⟩,⟨false,63276⟩⟩, ⟨⟨true,7018⟩,⟨true,6783⟩⟩,
        ⟨⟨false,677⟩,⟨false,876⟩⟩, ⟨⟨true,204⟩,⟨true,9⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6314518004012⟩,⟨false,6316870203685⟩⟩, [
        ⟨⟨false,6290330225762⟩,⟨false,6292693472611⟩⟩,
        ⟨⟨true,511594840000⟩,⟨true,510956425959⟩⟩,
        ⟨⟨false,48195658262⟩,⟨false,48289825928⟩⟩, ⟨⟨true,4769997539⟩,⟨true,4757182373⟩⟩,
        ⟨⟨false,485362421⟩,⟨false,487044656⟩⟩, ⟨⟨true,50821457⟩,⟨true,50604821⟩⟩,
        ⟨⟨false,5362553⟩,⟨false,5390265⟩⟩, ⟨⟨true,578996⟩,⟨true,575325⟩⟩,
        ⟨⟨false,62274⟩,⟨false,62925⟩⟩, ⟨⟨true,6991⟩,⟨true,6707⟩⟩,
        ⟨⟨false,656⟩,⟨false,904⟩⟩, ⟨⟨true,220⟩,⟨false,23⟩⟩], [
        ⟨⟨false,6314518004012⟩,⟨false,6316870203685⟩⟩,
        ⟨⟨true,513983454720⟩,⟨true,513344101187⟩⟩,
        ⟨⟨false,48439284144⟩,⟨false,48533749905⟩⟩, ⟨⟨true,4795452627⟩,⟨true,4782584954⟩⟩,
        ⟨⟨false,488054500⟩,⟨false,489744654⟩⟩, ⟨⟨true,51111445⟩,⟨true,50893710⟩⟩,
        ⟨⟨false,5393864⟩,⟨false,5421726⟩⟩, ⟨⟨true,582441⟩,⟨true,578746⟩⟩,
        ⟨⟨false,62651⟩,⟨false,63308⟩⟩, ⟨⟨true,7035⟩,⟨true,6752⟩⟩,
        ⟨⟨false,661⟩,⟨false,908⟩⟩, ⟨⟨true,221⟩,⟨false,22⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6401870394152⟩,⟨false,6404251383689⟩⟩, [
        ⟨⟨false,6377601306264⟩,⟨false,6379993555785⟩⟩,
        ⟨⟨true,507909811979⟩,⟨true,507265372915⟩⟩,
        ⟨⟨false,48357741230⟩,⟨false,48452380215⟩⟩, ⟨⟨true,4762589883⟩,⟨true,4749744800⟩⟩,
        ⟨⟨false,485712726⟩,⟨false,487396965⟩⟩, ⟨⟨true,50804403⟩,⟨true,50587611⟩⟩,
        ⟨⟨false,5363380⟩,⟨false,5391150⟩⟩, ⟨⟨true,578977⟩,⟨true,575257⟩⟩,
        ⟨⟨false,62258⟩,⟨false,62957⟩⟩, ⟨⟨true,7007⟩,⟨true,6675⟩⟩,
        ⟨⟨false,640⟩,⟨false,936⟩⟩, ⟨⟨true,236⟩,⟨false,55⟩⟩], [
        ⟨⟨false,6401870394152⟩,⟨false,6404251383689⟩⟩,
        ⟨⟨true,510294711012⟩,⟨true,509649336946⟩⟩,
        ⟨⟨false,48601542919⟩,⟨false,48696479908⟩⟩, ⟨⟨true,4788036407⟩,⟨true,4775138805⟩⟩,
        ⟨⟨false,488405233⟩,⟨false,490097391⟩⟩, ⟨⟨true,51094371⟩,⟨true,50876478⟩⟩,
        ⟨⟨false,5394693⟩,⟨false,5422612⟩⟩, ⟨⟨true,582422⟩,⟨true,578678⟩⟩,
        ⟨⟨false,62635⟩,⟨false,63340⟩⟩, ⟨⟨true,7051⟩,⟨true,6720⟩⟩,
        ⟨⟨false,645⟩,⟨false,940⟩⟩, ⟨⟨true,237⟩,⟨false,54⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6440320104719⟩,⟨false,6442717855948⟩⟩, [
        ⟨⟨false,6415947935348⟩,⟨false,6418357093210⟩⟩,
        ⟨⟨true,505122038444⟩,⟨true,504474745243⟩⟩,
        ⟨⟨false,48563272289⟩,⟨false,48658297789⟩⟩, ⟨⟨true,4747221711⟩,⟨true,4734336098⟩⟩,
        ⟨⟨false,486877746⟩,⟨false,488565893⟩⟩, ⟨⟨true,50714939⟩,⟨true,50497733⟩⟩,
        ⟨⟨false,5370317⟩,⟨false,5398167⟩⟩, ⟨⟨true,578453⟩,⟨true,574681⟩⟩,
        ⟨⟨false,62277⟩,⟨false,63024⟩⟩, ⟨⟨true,7023⟩,⟨true,6643⟩⟩,
        ⟨⟨false,624⟩,⟨false,968⟩⟩, ⟨⟨true,252⟩,⟨false,87⟩⟩], [
        ⟨⟨false,6440320104719⟩,⟨false,6442717855948⟩⟩,
        ⟨⟨true,507499229936⟩,⟨true,506851005951⟩⟩,
        ⟨⟨false,48807658278⟩,⟨false,48902981898⟩⟩, ⟨⟨true,4772623349⟩,⟨true,4759685182⟩⟩,
        ⟨⟨false,489573746⟩,⟨false,491269809⟩⟩, ⟨⟨true,51004631⟩,⟨true,50786326⟩⟩,
        ⟨⟨false,5401653⟩,⟨false,5429651⟩⟩, ⟨⟨true,581896⟩,⟨true,578099⟩⟩,
        ⟨⟨false,62654⟩,⟨false,63407⟩⟩, ⟨⟨true,7067⟩,⟨true,6688⟩⟩,
        ⟨⟨false,629⟩,⟨false,972⟩⟩, ⟨⟨true,253⟩,⟨false,86⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6456690390681⟩,⟨false,6459097050902⟩⟩, [
        ⟨⟨false,6432230180638⟩,⟨false,6434648319069⟩⟩,
        ⟨⟨true,503438063551⟩,⟨true,502789203460⟩⟩,
        ⟨⟨false,48738667592⟩,⟨false,48833947055⟩⟩, ⟨⟨true,4728822997⟩,⟨true,4715899747⟩⟩,
        ⟨⟨false,488821571⟩,⟨false,490514779⟩⟩, ⟨⟨true,50508130⟩,⟨true,50290259⟩⟩,
        ⟨⟨false,5392452⟩,⟨false,5420428⟩⟩, ⟨⟨true,576087⟩,⟨true,572259⟩⟩,
        ⟨⟨false,62513⟩,⟨false,63308⟩⟩, ⟨⟨true,7019⟩,⟨true,6591⟩⟩,
        ⟨⟨false,608⟩,⟨false,1000⟩⟩, ⟨⟨true,268⟩,⟨false,119⟩⟩], [
        ⟨⟨false,6456690390681⟩,⟨false,6459097050902⟩⟩,
        ⟨⟨true,505806018830⟩,⟨true,505156230969⟩⟩,
        ⟨⟨false,48984029350⟩,⟨false,49079607311⟩⟩, ⟨⟨true,4754120811⟩,⟨true,4741144914⟩⟩,
        ⟨⟨false,491528693⟩,⟨false,493229833⟩⟩, ⟨⟨true,50796625⟩,⟨true,50577649⟩⟩,
        ⟨⟨false,5423919⟩,⟨false,5452042⟩⟩, ⟨⟨true,579515⟩,⟨true,575664⟩⟩,
        ⟨⟨false,62890⟩,⟨false,63692⟩⟩, ⟨⟨true,7063⟩,⟨true,6636⟩⟩,
        ⟨⟨false,613⟩,⟨false,1004⟩⟩, ⟨⟨true,269⟩,⟨false,118⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,909211538353⟩,⟨false,919783765544⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,909211538353⟩,⟨false,919783765544⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z95B0
