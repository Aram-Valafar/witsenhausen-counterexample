import Discharge.CalEarly.P2Z98D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z98B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z98D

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

private def midA : Iv := ⟨⟨false,14946573052485⟩,⟨false,14948653473467⟩⟩
private def halfA : Iv := ⟨⟨false,3802561269224⟩,⟨false,3802609511302⟩⟩
private def midB : Iv := ⟨⟨false,22766772955568⟩,⟨false,22768969975190⟩⟩
private def halfB : Iv := ⟨⟨false,4017638633854⟩,⟨false,4017706990426⟩⟩
private def midDiff : Iv := ⟨⟨true,7820316501725⟩,⟨true,7820199903081⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3895152256468⟩,⟨true,3895086836654⟩⟩,
    ⟨⟨false,129457249775⟩,⟨false,129457686563⟩⟩, ⟨⟨false,830701852⟩,⟨false,830800031⟩⟩,
    ⟨⟨true,15593285⟩,⟨true,15592247⟩⟩, ⟨⟨true,781369⟩,⟨true,781300⟩⟩,
    ⟨⟨false,14782⟩,⟨false,14788⟩⟩, ⟨⟨false,826⟩,⟨false,830⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3895089385286⟩,⟨false,3895149740206⟩⟩,
    ⟨⟨false,132085273258⟩,⟨false,132086276796⟩⟩, ⟨⟨false,1183397665⟩,⟨false,1183495630⟩⟩,
    ⟨⟨true,13609621⟩,⟨true,13609474⟩⟩, ⟨⟨true,1051348⟩,⟨true,1051248⟩⟩,
    ⟨⟨false,10863⟩,⟨false,10868⟩⟩, ⟨⟨false,1371⟩,⟨false,1375⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1191428747046⟩,⟨false,1191769986179⟩⟩, [
        ⟨⟨false,1185020200785⟩,⟨false,1185365825285⟩⟩,
        ⟨⟨true,122727694917⟩,⟨true,122612613640⟩⟩,
        ⟨⟨false,12766946232⟩,⟨false,12787749919⟩⟩, ⟨⟨true,1340687356⟩,⟨true,1337524876⟩⟩,
        ⟨⟨false,140956207⟩,⟨false,141399327⟩⟩, ⟨⟨true,14998430⟩,⟨true,14939132⟩⟩,
        ⟨⟨false,1591858⟩,⟨false,1599586⟩⟩, ⟨⟨true,171489⟩,⟨true,170479⟩⟩,
        ⟨⟨false,18332⟩,⟨false,18488⟩⟩, ⟨⟨true,2021⟩,⟨true,1959⟩⟩,
        ⟨⟨false,191⟩,⟨false,240⟩⟩, ⟨⟨true,49⟩,⟨true,0⟩⟩], [
        ⟨⟨false,1191428747046⟩,⟨false,1191769986179⟩⟩,
        ⟨⟨true,123399141049⟩,⟨true,123284022304⟩⟩,
        ⟨⟨false,12837705275⟩,⟨false,12858568226⟩⟩, ⟨⟨true,1348199382⟩,⟨true,1345024441⟩⟩,
        ⟨⟨false,141755363⟩,⟨false,142200503⟩⟩, ⟨⟨true,15084314⟩,⟨true,15024730⟩⟩,
        ⟨⟨false,1601070⟩,⟨false,1608841⟩⟩, ⟨⟨true,172490⟩,⟨true,171473⟩⟩,
        ⟨⟨false,18438⟩,⟨false,18597⟩⟩, ⟨⟨true,2032⟩,⟨true,1976⟩⟩,
        ⟨⟨false,191⟩,⟨false,241⟩⟩, ⟨⟨true,49⟩,⟨true,0⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,2006618687440⟩,⟨false,2007141441771⟩⟩, [
        ⟨⟨false,1997907612752⟩,⟨false,1998437215360⟩⟩,
        ⟨⟨true,183512976053⟩,⟨true,183329329807⟩⟩,
        ⟨⟨false,17357883575⟩,⟨false,17388379567⟩⟩, ⟨⟨true,1692987159⟩,⟨true,1688711078⟩⟩,
        ⟨⟨false,168114159⟩,⟨false,168674319⟩⟩, ⟨⟨true,17131612⟩,⟨true,17060561⟩⟩,
        ⟨⟨false,1759098⟩,⟨false,1767998⟩⟩, ⟨⟨true,184914⟩,⟨true,183761⟩⟩,
        ⟨⟨false,19377⟩,⟨false,19585⟩⟩, ⟨⟨true,2132⟩,⟨true,2019⟩⟩,
        ⟨⟨false,177⟩,⟨false,274⟩⟩, ⟨⟨true,81⟩,⟨false,16⟩⟩], [
        ⟨⟨false,2006618687440⟩,⟨false,2007141441771⟩⟩,
        ⟨⟨true,184360560444⟩,⟨true,184176875328⟩⟩,
        ⟨⟨false,17442263964⟩,⟨false,17472834965⟩⟩, ⟨⟨true,1701565772⟩,⟨true,1697274698⟩⟩,
        ⟨⟨false,168997208⟩,⟨false,169559694⟩⟩, ⟨⟨true,17224201⟩,⟨true,17152828⟩⟩,
        ⟨⟨false,1768842⟩,⟨false,1777791⟩⟩, ⟨⟨true,185956⟩,⟨true,184797⟩⟩,
        ⟨⟨false,19484⟩,⟨false,19698⟩⟩, ⟨⟨true,2143⟩,⟨true,2036⟩⟩,
        ⟨⟨false,177⟩,⟨false,276⟩⟩, ⟨⟨true,81⟩,⟨false,16⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2547989897043⟩,⟨false,2548599006481⟩⟩, [
        ⟨⟨false,2538693057832⟩,⟨false,2539310061563⟩⟩,
        ⟨⟨true,208276393594⟩,⟨true,208051961054⟩⟩,
        ⟨⟨false,18525723618⟩,⟨false,18560085361⟩⟩, ⟨⟨true,1750059357⟩,⟨true,1745491863⟩⟩,
        ⟨⟨false,170943991⟩,⟨false,171524321⟩⟩, ⟨⟨true,17276966⟩,⟨true,17204545⟩⟩,
        ⟨⟨false,1766537⟩,⟨false,1775558⟩⟩, ⟨⟨true,185335⟩,⟨true,184129⟩⟩,
        ⟨⟨false,19377⟩,⟨false,19633⟩⟩, ⟨⟨true,2164⟩,⟨true,2003⟩⟩,
        ⟨⟨false,161⟩,⟨false,306⟩⟩, ⟨⟨true,113⟩,⟨false,32⟩⟩], [
        ⟨⟨false,2547989897043⟩,⟨false,2548599006481⟩⟩,
        ⟨⟨true,209152461031⟩,⟨true,208927986104⟩⟩,
        ⟨⟨false,18611523366⟩,⟨false,18645963181⟩⟩, ⟨⟨true,1758710512⟩,⟨true,1754127706⟩⟩,
        ⟨⟨false,171830780⟩,⟨false,172413460⟩⟩, ⟨⟨true,17369752⟩,⟨true,17297009⟩⟩,
        ⟨⟨false,1776291⟩,⟨false,1785361⟩⟩, ⟨⟨true,186377⟩,⟨true,185166⟩⟩,
        ⟨⟨false,19484⟩,⟨false,19746⟩⟩, ⟨⟨true,2175⟩,⟨true,2020⟩⟩,
        ⟨⟨false,161⟩,⟨false,308⟩⟩, ⟨⟨true,113⟩,⟨false,32⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2896951038153⟩,⟨false,2897593978903⟩⟩, [
        ⟨⟨false,2887593814396⟩,⟨false,2888244846579⟩⟩,
        ⟨⟨true,214072939746⟩,⟨true,213824006749⟩⟩,
        ⟨⟨false,18645774176⟩,⟨false,18681144769⟩⟩, ⟨⟨true,1752860282⟩,⟨true,1748257006⟩⟩,
        ⟨⟨false,171011359⟩,⟨false,171592957⟩⟩, ⟨⟨true,17278733⟩,⟨true,17206230⟩⟩,
        ⟨⟨false,1766560⟩,⟨false,1775631⟩⟩, ⟨⟨true,185367⟩,⟨true,184113⟩⟩,
        ⟨⟨false,19361⟩,⟨false,19665⟩⟩, ⟨⟨true,2196⟩,⟨true,1987⟩⟩,
        ⟨⟨false,145⟩,⟨false,338⟩⟩, ⟨⟨true,145⟩,⟨false,48⟩⟩], [
        ⟨⟨false,2896951038153⟩,⟨false,2897593978903⟩⟩,
        ⟨⟨true,214950400263⟩,⟨true,214701422162⟩⟩,
        ⟨⟨false,18731607807⟩,⟨false,18767056719⟩⟩, ⟨⟨true,1761512309⟩,⟨true,1756893704⟩⟩,
        ⟨⟨false,171898171⟩,⟨false,172482117⟩⟩, ⟨⟨true,17371519⟩,⟨true,17298695⟩⟩,
        ⟨⟨false,1776314⟩,⟨false,1785434⟩⟩, ⟨⟨true,186409⟩,⟨true,185150⟩⟩,
        ⟨⟨false,19468⟩,⟨false,19778⟩⟩, ⟨⟨true,2207⟩,⟨true,2004⟩⟩,
        ⟨⟨false,145⟩,⟨false,340⟩⟩, ⟨⟨true,145⟩,⟨false,48⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3115269374658⟩,⟨false,3115934322515⟩⟩, [
        ⟨⟨false,3105886433709⟩,⟨false,3106559604311⟩⟩,
        ⟨⟨true,211289236141⟩,⟨true,211025270060⟩⟩,
        ⟨⟨false,18696862134⟩,⟨false,18732650853⟩⟩, ⟨⟨true,1751789337⟩,⟨true,1747172776⟩⟩,
        ⟨⟨false,171035474⟩,⟨false,171617529⟩⟩, ⟨⟨true,17278183⟩,⟨true,17205624⟩⟩,
        ⟨⟨false,1766554⟩,⟨false,1775674⟩⟩, ⟨⟨true,185383⟩,⟨true,184081⟩⟩,
        ⟨⟨false,19345⟩,⟨false,19697⟩⟩, ⟨⟨true,2212⟩,⟨true,1955⟩⟩,
        ⟨⟨false,129⟩,⟨false,370⟩⟩, ⟨⟨true,161⟩,⟨false,80⟩⟩], [
        ⟨⟨false,3115269374658⟩,⟨false,3115934322515⟩⟩,
        ⟨⟨true,212166156109⟩,⟨true,211902148299⟩⟩,
        ⟨⟨false,18782707911⟩,⟨false,18818575004⟩⟩, ⟨⟨true,1760441078⟩,⟨true,1755809184⟩⟩,
        ⟨⟨false,171922291⟩,⟨false,172506698⟩⟩, ⟨⟨true,17370969⟩,⟨true,17298089⟩⟩,
        ⟨⟨false,1776308⟩,⟨false,1785477⟩⟩, ⟨⟨true,186425⟩,⟨true,185118⟩⟩,
        ⟨⟨false,19452⟩,⟨false,19810⟩⟩, ⟨⟨true,2223⟩,⟨true,1972⟩⟩,
        ⟨⟨false,129⟩,⟨false,372⟩⟩, ⟨⟨true,161⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3247835335275⟩,⟨false,3248524502593⟩⟩, [
        ⟨⟨false,3238328673807⟩,⟨false,3239026396117⟩⟩,
        ⟨⟨true,205686387689⟩,⟨true,205412963117⟩⟩,
        ⟨⟨false,18943475944⟩,⟨false,18979988476⟩⟩, ⟨⟨true,1740532830⟩,⟨true,1735866563⟩⟩,
        ⟨⟨false,171566042⟩,⟨false,172151425⟩⟩, ⟨⟨true,17252488⟩,⟨true,17179682⟩⟩,
        ⟨⟨false,1767808⟩,⟨false,1776986⟩⟩, ⟨⟨true,185343⟩,⟨true,183991⟩⟩,
        ⟨⟨false,19329⟩,⟨false,19729⟩⟩, ⟨⟨true,2228⟩,⟨true,1923⟩⟩,
        ⟨⟨false,113⟩,⟨false,402⟩⟩, ⟨⟨true,177⟩,⟨false,112⟩⟩], [
        ⟨⟨false,3247835335275⟩,⟨false,3248524502593⟩⟩,
        ⟨⟨true,206557659459⟩,⟨true,206284201759⟩⟩,
        ⟨⟨false,19029588070⟩,⟨false,19066178831⟩⟩, ⟨⟨true,1749171673⟩,⟨true,1744490035⟩⟩,
        ⟨⟨false,172453500⟩,⟨false,173041238⟩⟩, ⟨⟨true,17345242⟩,⟨true,17272116⟩⟩,
        ⟨⟨false,1777564⟩,⟨false,1786791⟩⟩, ⟨⟨true,186385⟩,⟨true,185028⟩⟩,
        ⟨⟨false,19436⟩,⟨false,19842⟩⟩, ⟨⟨true,2239⟩,⟨true,1940⟩⟩,
        ⟨⟨false,113⟩,⟨false,404⟩⟩, ⟨⟨true,177⟩,⟨false,112⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3325965564470⟩,⟨false,3326675511539⟩⟩, [
        ⟨⟨false,3316253232619⟩,⟨false,3316972054146⟩⟩,
        ⟨⟨true,200072933221⟩,⟨true,199793448908⟩⟩,
        ⟨⟨false,19353529923⟩,⟨false,19390834637⟩⟩, ⟨⟨true,1710164299⟩,⟨true,1705416593⟩⟩,
        ⟨⟨false,173844866⟩,⟨false,174438488⟩⟩, ⟨⟨true,17079351⟩,⟨true,17005702⟩⟩,
        ⟨⟨false,1781104⟩,⟨false,1790391⟩⟩, ⟨⟨true,184330⟩,⟨true,182926⟩⟩,
        ⟨⟨false,19388⟩,⟨false,19836⟩⟩, ⟨⟨true,2243⟩,⟨true,1890⟩⟩, ⟨⟨false,97⟩,⟨false,434⟩⟩,
        ⟨⟨true,193⟩,⟨false,144⟩⟩], [
        ⟨⟨false,3325965564470⟩,⟨false,3326675511539⟩⟩,
        ⟨⟨true,200928973925⟩,⟨true,200649465954⟩⟩,
        ⟨⟨false,19440785188⟩,⟨false,19478168138⟩⟩, ⟨⟨true,1718716268⟩,⟨true,1713953118⟩⟩,
        ⟨⟨false,174739001⟩,⟨false,175334993⟩⟩, ⟨⟨true,17171583⟩,⟨true,17097617⟩⟩,
        ⟨⟨false,1790901⟩,⟨false,1800240⟩⟩, ⟨⟨true,185368⟩,⟨true,183960⟩⟩,
        ⟨⟨false,19495⟩,⟨false,19949⟩⟩, ⟨⟨true,2254⟩,⟨true,1907⟩⟩, ⟨⟨false,97⟩,⟨false,436⟩⟩,
        ⟨⟨true,193⟩,⟨false,144⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3370659787142⟩,⟨false,3371385404079⟩⟩, [
        ⟨⟨false,3360713881201⟩,⟨false,3361448601400⟩⟩,
        ⟨⟨true,195540406073⟩,⟨true,195257001596⟩⟩,
        ⟨⟨false,19818843296⟩,⟨false,19856847912⟩⟩, ⟨⟨true,1662056086⟩,⟨true,1657207981⟩⟩,
        ⟨⟨false,178853493⟩,⟨false,179460309⟩⟩, ⟨⟨true,16554377⟩,⟨true,16478971⟩⟩,
        ⟨⟨false,1836481⟩,⟨false,1846018⟩⟩, ⟨⟨true,178470⟩,⟨true,176994⟩⟩,
        ⟨⟨false,19991⟩,⟨false,20493⟩⟩, ⟨⟨true,2199⟩,⟨true,1797⟩⟩, ⟨⟨false,82⟩,⟨false,467⟩⟩,
        ⟨⟨true,209⟩,⟨false,176⟩⟩], [
        ⟨⟨false,3370659787142⟩,⟨false,3371385404079⟩⟩,
        ⟨⟨true,196372298157⟩,⟨true,196088877163⟩⟩,
        ⟨⟨false,19908612804⟩,⟨false,19946696292⟩⟩, ⟨⟨true,1670344486⟩,⟨true,1665480747⟩⟩,
        ⟨⟨false,179775437⟩,⟨false,180384664⟩⟩, ⟨⟨true,16643658⟩,⟨true,16567925⟩⟩,
        ⟨⟨false,1846593⟩,⟨false,1856186⟩⟩, ⟨⟨true,179477⟩,⟨true,177997⟩⟩,
        ⟨⟨false,20104⟩,⟨false,20609⟩⟩, ⟨⟨true,2209⟩,⟨true,1813⟩⟩, ⟨⟨false,82⟩,⟨false,469⟩⟩,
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
    ⟨true, ⟨⟨false,3214659456351⟩,⟨false,3216042774020⟩⟩, [
        ⟨⟨false,3196522812036⟩,⟨false,3197912458248⟩⟩,
        ⟨⟨true,339175771155⟩,⟨true,338810077897⟩⟩,
        ⟨⟨false,36130134085⟩,⟨false,36194024059⟩⟩, ⟨⟨true,3885162625⟩,⟨true,3875466780⟩⟩,
        ⟨⟨false,418035717⟩,⟨false,419406964⟩⟩, ⟨⟨true,45519821⟩,⟨true,45333751⟩⟩,
        ⟨⟨false,4941118⟩,⟨false,4965724⟩⟩, ⟨⟨true,544334⟩,⟨true,541115⟩⟩,
        ⟨⟨false,59507⟩,⟨false,59953⟩⟩, ⟨⟨true,6647⟩,⟨true,6558⟩⟩,
        ⟨⟨false,705⟩,⟨false,760⟩⟩, ⟨⟨true,105⟩,⟨true,56⟩⟩], [
        ⟨⟨false,3214659456351⟩,⟨false,3216042774020⟩⟩,
        ⟨⟨true,341121991336⟩,⟨true,340755550054⟩⟩,
        ⟨⟨false,36339993279⟩,⟨false,36404126760⟩⟩, ⟨⟨true,3907966497⟩,⟨true,3898225608⟩⟩,
        ⟨⟨false,420516386⟩,⟨false,421894677⟩⟩, ⟨⟨true,45792519⟩,⟨true,45605430⟩⟩,
        ⟨⟨false,4971004⟩,⟨false,4995753⟩⟩, ⟨⟨true,547656⟩,⟨true,544415⟩⟩,
        ⟨⟨false,59873⟩,⟨false,60322⟩⟩, ⟨⟨true,6688⟩,⟨true,6595⟩⟩,
        ⟨⟨false,710⟩,⟨false,766⟩⟩, ⟨⟨true,106⟩,⟨true,57⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4885033911857⟩,⟨false,4887017196790⟩⟩, [
        ⟨⟨false,4861903334399⟩,⟨false,4863896244133⟩⟩,
        ⟨⟨true,467363186934⟩,⟨true,466836446556⟩⟩,
        ⟨⟨false,46087981079⟩,⟨false,46174110637⟩⟩, ⟨⟨true,4670821622⟩,⟨true,4658551059⟩⟩,
        ⟨⟨false,480250163⟩,⟨false,481896532⟩⟩, ⟨⟨true,50537481⟩,⟨true,50323256⟩⟩,
        ⟨⟨false,5344703⟩,⟨false,5372141⟩⟩, ⟨⟨true,577526⟩,⟨true,574002⟩⟩,
        ⟨⟨false,62190⟩,⟨false,62700⟩⟩, ⟨⟨true,6899⟩,⟨true,6757⟩⟩,
        ⟨⟨false,702⟩,⟨false,805⟩⟩, ⟨⟨true,137⟩,⟨true,40⟩⟩], [
        ⟨⟨false,4885033911857⟩,⟨false,4887017196790⟩⟩,
        ⟨⟨true,469702297515⟩,⟨true,469174651696⟩⟩,
        ⟨⟨false,46329042989⟩,⟨false,46415463919⟩⟩, ⟨⟨true,4696134844⟩,⟨true,4683812380⟩⟩,
        ⟨⟨false,482933265⟩,⟨false,484587494⟩⟩, ⟨⟨true,50826773⟩,⟨true,50611439⟩⟩,
        ⟨⟨false,5375944⟩,⟨false,5403536⟩⟩, ⟨⟨true,580961⟩,⟨true,577412⟩⟩,
        ⟨⟨false,62564⟩,⟨false,63077⟩⟩, ⟨⟨true,6940⟩,⟨true,6797⟩⟩,
        ⟨⟨false,707⟩,⟨false,811⟩⟩, ⟨⟨true,138⟩,⟨true,41⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5724561400636⟩,⟨false,5726787132471⟩⟩, [
        ⟨⟨false,5700453161015⟩,⟨false,5702689695260⟩⟩,
        ⟨⟨true,507246423410⟩,⟨true,506649855708⟩⟩,
        ⟨⟨false,48037554464⟩,⟨false,48130297560⟩⟩, ⟨⟨true,4769398547⟩,⟨true,4756618264⟩⟩,
        ⟨⟨false,485297134⟩,⟨false,486979729⟩⟩, ⟨⟨true,50804720⟩,⟨true,50588001⟩⟩,
        ⟨⟨false,5358798⟩,⟨false,5386431⟩⟩, ⟨⟨true,578321⟩,⟨true,574743⟩⟩,
        ⟨⟨false,62210⟩,⟨false,62768⟩⟩, ⟨⟨true,6931⟩,⟨true,6741⟩⟩,
        ⟨⟨false,686⟩,⟨false,837⟩⟩, ⟨⟨true,169⟩,⟨true,24⟩⟩], [
        ⟨⟨false,5724561400636⟩,⟨false,5726787132471⟩⟩,
        ⟨⟨true,509634744209⟩,⟨true,509037239086⟩⟩,
        ⟨⟨false,48281147343⟩,⟨false,48374188495⟩⟩, ⟨⟨true,4794845179⟩,⟨true,4782012358⟩⟩,
        ⟨⟨false,487987314⟩,⟨false,489677818⟩⟩, ⟨⟨true,51094397⟩,⟨true,50876561⟩⟩,
        ⟨⟨false,5390059⟩,⟨false,5417849⟩⟩, ⟨⟨true,581756⟩,⟨true,578154⟩⟩,
        ⟨⟨false,62584⟩,⟨false,63145⟩⟩, ⟨⟨true,6972⟩,⟨true,6781⟩⟩,
        ⟨⟨false,691⟩,⟨false,843⟩⟩, ⟨⟨true,170⟩,⟨true,25⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6132691031979⟩,⟨false,6135006201400⟩⟩, [
        ⟨⟨false,6108503012474⟩,⟨false,6110829157989⟩⟩,
        ⟨⟨true,514543046240⟩,⟨true,513916282012⟩⟩,
        ⟨⟨false,48196261787⟩,⟨false,48290314007⟩⟩, ⟨⟨true,4773251906⟩,⟨true,4760422990⟩⟩,
        ⟨⟨false,485393212⟩,⟨false,487077579⟩⟩, ⟨⟨true,50807310⟩,⟨true,50590492⟩⟩,
        ⟨⟨false,5358845⟩,⟨false,5386526⟩⟩, ⟨⟨true,578353⟩,⟨true,574727⟩⟩,
        ⟨⟨false,62194⟩,⟨false,62800⟩⟩, ⟨⟨true,6963⟩,⟨true,6725⟩⟩,
        ⟨⟨false,670⟩,⟨false,869⟩⟩, ⟨⟨true,201⟩,⟨true,8⟩⟩], [
        ⟨⟨false,6132691031979⟩,⟨false,6135006201400⟩⟩,
        ⟨⟨true,516933284538⟩,⟨true,516305577544⟩⟩,
        ⟨⟨false,48439902961⟩,⟨false,48534253626⟩⟩, ⟨⟨true,4798699817⟩,⟨true,4785818344⟩⟩,
        ⟨⟨false,488083425⟩,⟨false,489775701⟩⟩, ⟨⟨true,51096990⟩,⟨true,50879054⟩⟩,
        ⟨⟨false,5390106⟩,⟨false,5417944⟩⟩, ⟨⟨true,581788⟩,⟨true,578138⟩⟩,
        ⟨⟨false,62568⟩,⟨false,63177⟩⟩, ⟨⟨true,7004⟩,⟨true,6765⟩⟩,
        ⟨⟨false,675⟩,⟨false,875⟩⟩, ⟨⟨true,202⟩,⟨true,9⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6324596358273⟩,⟨false,6326954796624⟩⟩, [
        ⟨⟨false,6300387206533⟩,⟨false,6302756728154⟩⟩,
        ⟨⟨true,512227770336⟩,⟨true,511587726105⟩⟩,
        ⟨⟨false,48238251351⟩,⟨false,48332629085⟩⟩, ⟨⟨true,4772374087⟩,⟨true,4759535009⟩⟩,
        ⟨⟨false,485413024⟩,⟨false,487097754⟩⟩, ⟨⟨true,50806862⟩,⟨true,50589989⟩⟩,
        ⟨⟨false,5358837⟩,⟨false,5386566⟩⟩, ⟨⟨true,578370⟩,⟨true,574696⟩⟩,
        ⟨⟨false,62178⟩,⟨false,62832⟩⟩, ⟨⟨true,6980⟩,⟨true,6694⟩⟩,
        ⟨⟨false,654⟩,⟨false,901⟩⟩, ⟨⟨true,218⟩,⟨false,23⟩⟩], [
        ⟨⟨false,6324596358273⟩,⟨false,6326954796624⟩⟩,
        ⟨⟨true,514617565859⟩,⟨true,513976581400⟩⟩,
        ⟨⟨false,48481902521⟩,⟨false,48576578705⟩⟩, ⟨⟨true,4797821762⟩,⟨true,4784930123⟩⟩,
        ⟨⟨false,488103245⟩,⟨false,489795881⟩⟩, ⟨⟨true,51096542⟩,⟨true,50878551⟩⟩,
        ⟨⟨false,5390098⟩,⟨false,5417984⟩⟩, ⟨⟨true,581805⟩,⟨true,578107⟩⟩,
        ⟨⟨false,62552⟩,⟨false,63209⟩⟩, ⟨⟨true,7021⟩,⟨true,6734⟩⟩,
        ⟨⟨false,659⟩,⟨false,907⟩⟩, ⟨⟨true,219⟩,⟨false,22⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6411872736272⟩,⟨false,6414259971980⟩⟩, [
        ⟨⟨false,6387582141656⟩,⟨false,6389980673791⟩⟩,
        ⟨⟨true,508541147282⟩,⟨true,507895077747⟩⟩,
        ⟨⟨false,48400599722⟩,⟨false,48495449564⟩⟩, ⟨⟨true,4764945994⟩,⟨true,4752076921⟩⟩,
        ⟨⟨false,485764666⟩,⟨false,487451407⟩⟩, ⟨⟨true,50789727⟩,⟨true,50572693⟩⟩,
        ⟨⟨false,5359672⟩,⟨false,5387456⟩⟩, ⟨⟨true,578350⟩,⟨true,574628⟩⟩,
        ⟨⟨false,62162⟩,⟨false,62864⟩⟩, ⟨⟨true,6996⟩,⟨true,6662⟩⟩,
        ⟨⟨false,638⟩,⟨false,933⟩⟩, ⟨⟨true,234⟩,⟨false,55⟩⟩], [
        ⟨⟨false,6411872736272⟩,⟨false,6414259971980⟩⟩,
        ⟨⟨true,510927216867⟩,⟨true,510280211596⟩⟩,
        ⟨⟨false,48644427367⟩,⟨false,48739575570⟩⟩, ⟨⟨true,4790385062⟩,⟨true,4777463414⟩⟩,
        ⟨⟨false,488455315⟩,⟨false,490149965⟩⟩, ⟨⟨true,51079386⟩,⟨true,50861234⟩⟩,
        ⟨⟨false,5390935⟩,⟨false,5418874⟩⟩, ⟨⟨true,581785⟩,⟨true,578038⟩⟩,
        ⟨⟨false,62536⟩,⟨false,63241⟩⟩, ⟨⟨true,7037⟩,⟨true,6702⟩⟩,
        ⟨⟨false,643⟩,⟨false,939⟩⟩, ⟨⟨true,235⟩,⟨false,54⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6450265376482⟩,⟨false,6452669365328⟩⟩, [
        ⟨⟨false,6425871694163⟩,⟨false,6428287126141⟩⟩,
        ⟨⟨true,505755339370⟩,⟨true,505106416862⟩⟩,
        ⟨⟨false,48606142650⟩,⟨false,48701379140⟩⟩, ⟨⟨true,4749565511⟩,⟨true,4736655861⟩⟩,
        ⟨⟨false,486931465⟩,⟨false,488622116⟩⟩, ⟨⟨true,50700062⟩,⟨true,50482615⟩⟩,
        ⟨⟨false,5366630⟩,⟨false,5394494⟩⟩, ⟨⟨true,577825⟩,⟨true,574050⟩⟩,
        ⟨⟨false,62181⟩,⟨false,62931⟩⟩, ⟨⟨true,7012⟩,⟨true,6630⟩⟩,
        ⟨⟨false,622⟩,⟨false,965⟩⟩, ⟨⟨true,250⟩,⟨false,87⟩⟩], [
        ⟨⟨false,6450265376482⟩,⟨false,6452669365328⟩⟩,
        ⟨⟨true,508133695216⟩,⟨true,507483841195⟩⟩,
        ⟨⟨false,48850555485⟩,⟨false,48946090459⟩⟩, ⟨⟨true,4774959594⟩,⟨true,4761997327⟩⟩,
        ⟨⟨false,489625614⟩,⟨false,491324183⟩⟩, ⟨⟨true,50989444⟩,⟨true,50770878⟩⟩,
        ⟨⟨false,5397916⟩,⟨false,5425934⟩⟩, ⟨⟨true,581256⟩,⟨true,577458⟩⟩,
        ⟨⟨false,62555⟩,⟨false,63308⟩⟩, ⟨⟨true,7053⟩,⟨true,6670⟩⟩,
        ⟨⟨false,627⟩,⟨false,971⟩⟩, ⟨⟨true,251⟩,⟨false,86⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6466601188093⟩,⟨false,6469014074991⟩⟩, [
        ⟨⟨false,6442119551040⟩,⟨false,6444543952607⟩⟩,
        ⟨⟨true,504073961803⟩,⟨true,503423473510⟩⟩,
        ⟨⟨false,48781366122⟩,⟨false,48876856433⟩⟩, ⟨⟨true,4731174603⟩,⟨true,4718227312⟩⟩,
        ⟨⟨false,488875532⟩,⟨false,490571248⟩⟩, ⟨⟨true,50493116⟩,⟨true,50275002⟩⟩,
        ⟨⟨false,5388792⟩,⟨false,5416779⟩⟩, ⟨⟨true,575456⟩,⟨true,571621⟩⟩,
        ⟨⟨false,62417⟩,⟨false,63215⟩⟩, ⟨⟨true,7008⟩,⟨true,6578⟩⟩,
        ⟨⟨false,606⟩,⟨false,997⟩⟩, ⟨⟨true,266⟩,⟨false,119⟩⟩], [
        ⟨⟨false,6466601188093⟩,⟨false,6469014074991⟩⟩,
        ⟨⟨true,506443085316⟩,⟨true,505791668534⟩⟩,
        ⟨⟨false,49026754854⟩,⟨false,49122544020⟩⟩, ⟨⟨true,4756464788⟩,⟨true,4743464792⟩⟩,
        ⟨⟨false,491580819⟩,⟨false,493284466⟩⟩, ⟨⟨true,50781297⟩,⟨true,50562060⟩⟩,
        ⟨⟨false,5420209⟩,⟨false,5448352⟩⟩, ⟨⟨true,578870⟩,⟨true,575016⟩⟩,
        ⟨⟨false,62791⟩,⟨false,63595⟩⟩, ⟨⟨true,7049⟩,⟨true,6618⟩⟩,
        ⟨⟨false,611⟩,⟨false,1003⟩⟩, ⟨⟨true,267⟩,⟨false,118⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,983217128684⟩,⟨false,993789355874⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,983217128684⟩,⟨false,993789355874⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z98B1
