import Discharge.CalEarly.P2Z12D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z12B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z12D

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

private def midA : Iv := ⟨⟨false,14589123733474⟩,⟨false,14591203765901⟩⟩
private def halfA : Iv := ⟨⟨false,3794354782587⟩,⟨false,3794402932063⟩⟩
private def midB : Iv := ⟨⟨false,22389431511453⟩,⟨false,22391627976850⟩⟩
private def halfB : Iv := ⟨⟨false,4005952995387⟩,⟨false,4006021278891⟩⟩
private def midDiff : Iv := ⟨⟨true,7800424210951⟩,⟨true,7800307777976⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3884848863879⟩,⟨true,3884789438233⟩⟩,
    ⟨⟨false,129384219691⟩,⟨false,129384654347⟩⟩, ⟨⟨false,813861403⟩,⟨false,813959541⟩⟩,
    ⟨⟨true,15766953⟩,⟨true,15765918⟩⟩, ⟨⟨true,770465⟩,⟨true,770397⟩⟩,
    ⟨⟨false,15074⟩,⟨false,15079⟩⟩, ⟨⟨false,810⟩,⟨false,814⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3884786481186⟩,⟨false,3884851853481⟩⟩,
    ⟨⟨false,131914954871⟩,⟨false,131915956083⟩⟩, ⟨⟨false,1166584815⟩,⟨false,1166682744⟩⟩,
    ⟨⟨true,13630087⟩,⟨true,13629942⟩⟩, ⟨⟨true,1035316⟩,⟨true,1035218⟩⟩,
    ⟨⟨false,10998⟩,⟨false,11003⟩⟩, ⟨⟨false,1334⟩,⟨false,1338⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1142000496084⟩,⟨false,1142323104012⟩⟩, [
        ⟨⟨false,1135867317357⟩,⟨false,1136193534330⟩⟩,
        ⟨⟨true,117544475433⟩,⟨true,117441173426⟩⟩,
        ⟨⟨false,12219689578⟩,⟨false,12238222323⟩⟩, ⟨⟨true,1282099539⟩,⟨true,1279287378⟩⟩,
        ⟨⟨false,134725335⟩,⟨false,135119359⟩⟩, ⟨⟨true,14321825⟩,⟨true,14269059⟩⟩,
        ⟨⟨false,1519446⟩,⟨false,1526332⟩⟩, ⟨⟨true,163522⟩,⟨true,162614⟩⟩,
        ⟨⟨false,17474⟩,⟨false,17618⟩⟩, ⟨⟨true,1925⟩,⟨true,1867⟩⟩,
        ⟨⟨false,180⟩,⟨false,229⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1142000496084⟩,⟨false,1142323104012⟩⟩,
        ⟨⟨true,118186643534⟩,⟨true,118083278918⟩⟩,
        ⟨⟨false,12287313514⟩,⟨false,12305902098⟩⟩, ⟨⟨true,1289273388⟩,⟨true,1286449800⟩⟩,
        ⟨⟨false,135488057⟩,⟨false,135883921⟩⟩, ⟨⟨true,14403730⟩,⟨true,14350698⟩⟩,
        ⟨⟨false,1528226⟩,⟨false,1535150⟩⟩, ⟨⟨true,164476⟩,⟨true,163565⟩⟩,
        ⟨⟨false,17576⟩,⟨false,17720⟩⟩, ⟨⟨true,1938⟩,⟨true,1877⟩⟩,
        ⟨⟨false,180⟩,⟨false,232⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1932656752084⟩,⟨false,1933152345563⟩⟩, [
        ⟨⟨false,1924294829599⟩,⟨false,1924796118988⟩⟩,
        ⟨⟨true,176440211025⟩,⟨true,176275156382⟩⟩,
        ⟨⟨false,16664158857⟩,⟨false,16691393164⟩⟩, ⟨⟨true,1622776925⟩,⟨true,1618964267⟩⟩,
        ⟨⟨false,160970423⟩,⟨false,161469761⟩⟩, ⟨⟨true,16380826⟩,⟨true,16317459⟩⟩,
        ⟨⟨false,1680796⟩,⟨false,1688743⟩⟩, ⟨⟨true,176456⟩,⟨true,175417⟩⟩,
        ⟨⟨false,18478⟩,⟨false,18677⟩⟩, ⟨⟨true,2034⟩,⟨true,1925⟩⟩,
        ⟨⟨false,166⟩,⟨false,263⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1932656752084⟩,⟨false,1933152345563⟩⟩,
        ⟨⟨true,177252730239⟩,⟨true,177087601639⟩⟩,
        ⟨⟨false,16744944395⟩,⟨false,16772249568⟩⟩, ⟨⟨true,1630980409⟩,⟨true,1627153974⟩⟩,
        ⟨⟨false,161814073⟩,⟨false,162315537⟩⟩, ⟨⟨true,16469184⟩,⟨true,16405526⟩⟩,
        ⟨⟨false,1690091⟩,⟨false,1698079⟩⟩, ⟨⟨true,177453⟩,⟨true,176410⟩⟩,
        ⟨⟨false,18585⟩,⟨false,18782⟩⟩, ⟨⟨true,2047⟩,⟨true,1936⟩⟩,
        ⟨⟨false,166⟩,⟨false,266⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2464043195485⟩,⟨false,2464621508262⟩⟩, [
        ⟨⟨false,2455107963798⟩,⟨false,2455692872839⟩⟩,
        ⟨⟨true,200710737832⟩,⟨true,200508775614⟩⟩,
        ⟨⟨false,17807429514⟩,⟨false,17838171692⟩⟩, ⟨⟨true,1678562037⟩,⟨true,1674483942⟩⟩,
        ⟨⟨false,163734324⟩,⟨false,164252098⟩⟩, ⟨⟨true,16522565⟩,⟨true,16457944⟩⟩,
        ⟨⟨false,1688043⟩,⟨false,1696108⟩⟩, ⟨⟨true,176865⟩,⟨true,175775⟩⟩,
        ⟨⟨false,18478⟩,⟨false,18725⟩⟩, ⟨⟨true,2066⟩,⟨true,1909⟩⟩,
        ⟨⟨false,150⟩,⟨false,295⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2464043195485⟩,⟨false,2464621508262⟩⟩,
        ⟨⟨true,201551103897⟩,⟨true,201349061630⟩⟩,
        ⟨⟨false,17889601043⟩,⟨false,17920417047⟩⟩, ⟨⟨true,1686836268⟩,⟨true,1682744108⟩⟩,
        ⟨⟨false,164581618⟩,⟨false,165101543⟩⟩, ⟨⟨true,16611116⟩,⟨true,16546201⟩⟩,
        ⟨⟨false,1697349⟩,⟨false,1705454⟩⟩, ⟨⟨true,177863⟩,⟨true,176768⟩⟩,
        ⟨⟨false,18585⟩,⟨false,18830⟩⟩, ⟨⟨true,2079⟩,⟨true,1920⟩⟩,
        ⟨⟨false,150⟩,⟨false,298⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2810727780880⟩,⟨false,2811338381260⟩⟩, [
        ⟨⟨false,2801732884532⟩,⟨false,2802350246370⟩⟩,
        ⟨⟨true,206450028278⟩,⟨true,206225724688⟩⟩,
        ⟨⟨false,17926110164⟩,⟨false,17957785844⟩⟩, ⟨⟨true,1681324881⟩,⟨true,1677213467⟩⟩,
        ⟨⟨false,163800739⟩,⟨false,164319699⟩⟩, ⟨⟨true,16524301⟩,⟨true,16459601⟩⟩,
        ⟨⟨false,1688066⟩,⟨false,1696179⟩⟩, ⟨⟨true,176897⟩,⟨true,175759⟩⟩,
        ⟨⟨false,18462⟩,⟨false,18757⟩⟩, ⟨⟨true,2098⟩,⟨true,1893⟩⟩,
        ⟨⟨false,134⟩,⟨false,327⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2810727780880⟩,⟨false,2811338381260⟩⟩,
        ⟨⟨true,207291769124⟩,⟨true,207067382513⟩⟩,
        ⟨⟨false,18008315081⟩,⟨false,18040064832⟩⟩, ⟨⟨true,1689599967⟩,⟨true,1685474474⟩⟩,
        ⟨⟨false,164648055⟩,⟨false,165169168⟩⟩, ⟨⟨true,16612854⟩,⟨true,16547860⟩⟩,
        ⟨⟨false,1697372⟩,⟨false,1705525⟩⟩, ⟨⟨true,177895⟩,⟨true,176752⟩⟩,
        ⟨⟨false,18569⟩,⟨false,18862⟩⟩, ⟨⟨true,2111⟩,⟨true,1904⟩⟩,
        ⟨⟨false,134⟩,⟨false,330⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3030283924018⟩,⟨false,3030915792517⟩⟩, [
        ⟨⟨false,3021263072548⟩,⟨false,3021901819160⟩⟩,
        ⟨⟨true,203641730282⟩,⟨true,203403550846⟩⟩,
        ⟨⟨false,17977701929⟩,⟨false,18009769014⟩⟩, ⟨⟨true,1680242672⟩,⟨true,1676118677⟩⟩,
        ⟨⟨false,163825116⟩,⟨false,164344517⟩⟩, ⟨⟨true,16523746⟩,⟨true,16458990⟩⟩,
        ⟨⟨false,1688061⟩,⟨false,1696222⟩⟩, ⟨⟨true,176913⟩,⟨true,175727⟩⟩,
        ⟨⟨false,18446⟩,⟨false,18789⟩⟩, ⟨⟨true,2114⟩,⟨true,1861⟩⟩,
        ⟨⟨false,118⟩,⟨false,359⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3030283924018⟩,⟨false,3030915792517⟩⟩,
        ⟨⟨true,204482925178⟩,⟨true,204244665988⟩⟩,
        ⟨⟨false,18059919116⟩,⟨false,18092060334⟩⟩, ⟨⟨true,1688517467⟩,⟨true,1684379394⟩⟩,
        ⟨⟨false,164672439⟩,⟨false,165193994⟩⟩, ⟨⟨true,16612299⟩,⟨true,16547248⟩⟩,
        ⟨⟨false,1697367⟩,⟨false,1705568⟩⟩, ⟨⟨true,177911⟩,⟨true,176720⟩⟩,
        ⟨⟨false,18553⟩,⟨false,18894⟩⟩, ⟨⟨true,2127⟩,⟨true,1872⟩⟩,
        ⟨⟨false,118⟩,⟨false,362⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3165255139840⟩,⟨false,3165911055142⟩⟩, [
        ⟨⟨false,3156108242755⟩,⟨false,3156771342561⟩⟩,
        ⟨⟨true,197934486873⟩,⟨true,197687428249⟩⟩,
        ⟨⟨false,18229014341⟩,⟨false,18261754964⟩⟩, ⟨⟨true,1668768096⟩,⟨true,1664597486⟩⟩,
        ⟨⟨false,164366084⟩,⟨false,164888634⟩⟩, ⟨⟨true,16497543⟩,⟨true,16432555⟩⟩,
        ⟨⟨false,1689339⟩,⟨false,1697558⟩⟩, ⟨⟨true,176871⟩,⟨true,175637⟩⟩,
        ⟨⟨false,18430⟩,⟨false,18821⟩⟩, ⟨⟨true,2130⟩,⟨true,1829⟩⟩,
        ⟨⟨false,102⟩,⟨false,391⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3165255139840⟩,⟨false,3165911055142⟩⟩,
        ⟨⟨true,198769925480⟩,⟨true,198522795234⟩⟩,
        ⟨⟨false,18311503037⟩,⟨false,18344317641⟩⟩, ⟨⟨true,1677029741⟩,⟨true,1672845018⟩⟩,
        ⟨⟨false,165214061⟩,⟨false,165738765⟩⟩, ⟨⟨true,16586064⟩,⟨true,16520780⟩⟩,
        ⟨⟨false,1698645⟩,⟨false,1706905⟩⟩, ⟨⟨true,177869⟩,⟨true,176630⟩⟩,
        ⟨⟨false,18537⟩,⟨false,18926⟩⟩, ⟨⟨true,2143⟩,⟨true,1840⟩⟩,
        ⟨⟨false,102⟩,⟨false,394⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3245799981611⟩,⟨false,3246476904457⟩⟩, [
        ⟨⟨false,3236441112094⟩,⟨false,3237125516758⟩⟩,
        ⟨⟨true,192147818665⟩,⟨true,191894954193⟩⟩,
        ⟨⟨false,18651697389⟩,⟨false,18685189741⟩⟩, ⟨⟨true,1637466711⟩,⟨true,1633219205⟩⟩,
        ⟨⟨false,166714657⟩,⟨false,167245022⟩⟩, ⟨⟨true,16319130⟩,⟨true,16253335⟩⟩,
        ⟨⟨false,1703036⟩,⟨false,1711366⟩⟩, ⟨⟨true,175828⟩,⟨true,174541⟩⟩,
        ⟨⟨false,18490⟩,⟨false,18929⟩⟩, ⟨⟨true,2145⟩,⟨true,1796⟩⟩, ⟨⟨false,86⟩,⟨false,423⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3245799981611⟩,⟨false,3246476904457⟩⟩,
        ⟨⟨true,192967560645⟩,⟨true,192714633249⟩⟩,
        ⟨⟨false,18735364047⟩,⟨false,18768930377⟩⟩, ⟨⟨true,1645638847⟩,⟨true,1641377164⟩⟩,
        ⟨⟨false,167569510⟩,⟨false,168102048⟩⟩, ⟨⟨true,16407115⟩,⟨true,16341027⟩⟩,
        ⟨⟨false,1712385⟩,⟨false,1720755⟩⟩, ⟨⟨true,176824⟩,⟨true,175529⟩⟩,
        ⟨⟨false,18597⟩,⟨false,19034⟩⟩, ⟨⟨true,2158⟩,⟨true,1807⟩⟩, ⟨⟨false,86⟩,⟨false,426⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3292458963955⟩,⟨false,3293151976559⟩⟩, [
        ⟨⟨false,3282856426763⟩,⟨false,3283557134327⟩⟩,
        ⟨⟨true,187417465978⟩,⟨true,187160764657⟩⟩,
        ⟨⟨false,19137171267⟩,⟨false,19171341278⟩⟩, ⟨⟨true,1587289815⟩,⟨true,1582945763⟩⟩,
        ⟨⟨false,171936962⟩,⟨false,172479976⟩⟩, ⟨⟨true,15771944⟩,⟨true,15704457⟩⟩,
        ⟨⟨false,1760735⟩,⟨false,1769308⟩⟩, ⟨⟨true,169726⟩,⟨true,168365⟩⟩,
        ⟨⟨false,19121⟩,⟨false,19611⟩⟩, ⟨⟨true,2098⟩,⟨true,1701⟩⟩, ⟨⟨false,71⟩,⟨false,456⟩⟩,
        ⟨⟨true,208⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3292458963955⟩,⟨false,3293151976559⟩⟩,
        ⟨⟨true,188212023761⟩,⟨true,187955265504⟩⟩,
        ⟨⟨false,19223459157⟩,⟨false,19257703791⟩⟩, ⟨⟨true,1595187257⟩,⟨true,1590828849⟩⟩,
        ⟨⟨false,172820793⟩,⟨false,173366013⟩⟩, ⟨⟨true,15856856⟩,⟨true,15789067⟩⟩,
        ⟨⟨false,1770414⟩,⟨false,1779026⟩⟩, ⟨⟨true,170683⟩,⟨true,169317⟩⟩,
        ⟨⟨false,19231⟩,⟨false,19721⟩⟩, ⟨⟨true,2111⟩,⟨true,1712⟩⟩, ⟨⟨false,71⟩,⟨false,459⟩⟩,
        ⟨⟨true,208⟩,⟨false,178⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩, ⟨⟨true,192⟩,⟨false,192⟩⟩,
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
    ⟨true, ⟨⟨false,3054828947022⟩,⟨false,3056120236309⟩⟩, [
        ⟨⟨false,3037645274928⟩,⟨false,3038944259136⟩⟩,
        ⟨⟨true,321831728943⟩,⟨true,321473738804⟩⟩,
        ⟨⟨false,34229028953⟩,⟨false,34292129128⟩⟩, ⟨⟨true,3675586441⟩,⟨true,3665990852⟩⟩,
        ⟨⟨false,394848146⟩,⟨false,396204801⟩⟩, ⟨⟨true,42939647⟩,⟨true,42755794⟩⟩,
        ⟨⟨false,4653318⟩,⟨false,4677584⟩⟩, ⟨⟨true,512027⟩,⟨true,508858⟩⟩,
        ⟨⟨false,55880⟩,⟨false,56319⟩⟩, ⟨⟨true,6235⟩,⟨true,6145⟩⟩,
        ⟨⟨false,660⟩,⟨false,712⟩⟩, ⟨⟨true,102⟩,⟨true,52⟩⟩], [
        ⟨⟨false,3054828947022⟩,⟨false,3056120236309⟩⟩,
        ⟨⟨true,323672789960⟩,⟨true,323314197834⟩⟩,
        ⟨⟨false,34427263004⟩,⟨false,34490589938⟩⟩, ⟨⟨true,3697095708⟩,⟨true,3687457125⟩⟩,
        ⟨⟨false,397184499⟩,⟨false,398547947⟩⟩, ⟨⟨true,43196131⟩,⟨true,43011304⟩⟩,
        ⟨⟨false,4681384⟩,⟨false,4705792⟩⟩, ⟨⟨true,515145⟩,⟨true,511953⟩⟩,
        ⟨⟨false,56225⟩,⟨false,56663⟩⟩, ⟨⟨true,6274⟩,⟨true,6186⟩⟩,
        ⟨⟨false,661⟩,⟨false,718⟩⟩, ⟨⟨true,102⟩,⟨true,53⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4664652244270⟩,⟨false,4666509587271⟩⟩, [
        ⟨⟨false,4642672082650⟩,⟨false,4644540925121⟩⟩,
        ⟨⟨true,445159425163⟩,⟨true,444640348888⟩⟩,
        ⟨⟨false,43792083378⟩,⟨false,43877553643⟩⟩, ⟨⟨true,4428918768⟩,⟨true,4416734200⟩⟩,
        ⟨⟨false,454392542⟩,⟨false,456025287⟩⟩, ⟨⟨true,47735305⟩,⟨true,47523271⟩⟩,
        ⟨⟨false,5038318⟩,⟨false,5065409⟩⟩, ⟨⟨true,543654⟩,⟨true,540178⟩⟩,
        ⟨⟨false,58430⟩,⟨false,58931⟩⟩, ⟨⟨true,6474⟩,⟨true,6334⟩⟩,
        ⟨⟨false,656⟩,⟨false,757⟩⟩, ⟨⟨true,134⟩,⟨true,36⟩⟩], [
        ⟨⟨false,4664652244270⟩,⟨false,4666509587271⟩⟩,
        ⟨⟨true,447377164364⟩,⟨true,446857363694⟩⟩,
        ⟨⟨false,44020184341⟩,⟨false,44105926608⟩⟩, ⟨⟨true,4452826074⟩,⟨true,4440591870⟩⟩,
        ⟨⟨false,456922031⟩,⟨false,458562355⟩⟩, ⟨⟨true,48007594⟩,⟨true,47794504⟩⟩,
        ⟨⟨false,5067676⟩,⟨false,5094912⟩⟩, ⟨⟨true,546878⟩,⟨true,543380⟩⟩,
        ⟨⟨false,58782⟩,⟨false,59288⟩⟩, ⟨⟨true,6513⟩,⟨true,6375⟩⟩,
        ⟨⟨false,657⟩,⟨false,763⟩⟩, ⟨⟨true,134⟩,⟨true,37⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5485373204347⟩,⟨false,5487461398720⟩⟩, [
        ⟨⟨false,5462441306647⟩,⟨false,5464542344468⟩⟩,
        ⟨⟨true,484064846824⟩,⟨true,483474329175⟩⟩,
        ⟨⟨false,45689600538⟩,⟨false,45781836877⟩⟩, ⟨⟨true,4524691270⟩,⟨true,4511987132⟩⟩,
        ⟨⟨false,459285098⟩,⟨false,460954614⟩⟩, ⟨⟨true,47993995⟩,⟨true,47779430⟩⟩,
        ⟨⟨false,5051929⟩,⟨false,5079220⟩⟩, ⟨⟨true,544421⟩,⟨true,540890⟩⟩,
        ⟨⟨false,58449⟩,⟨false,58999⟩⟩, ⟨⟨true,6506⟩,⟨true,6318⟩⟩,
        ⟨⟨false,640⟩,⟨false,789⟩⟩, ⟨⟨true,166⟩,⟨true,20⟩⟩], [
        ⟨⟨false,5485373204347⟩,⟨false,5487461398720⟩⟩,
        ⟨⟨true,486330387309⟩,⟨true,485739119643⟩⟩,
        ⟨⟨false,45920155475⟩,⟨false,46012670226⟩⟩, ⟨⟨true,4548727687⟩,⟨true,4535973301⟩⟩,
        ⟨⟨false,461821424⟩,⟨false,463498567⟩⟩, ⟨⟨true,48266653⟩,⟨true,48051032⟩⟩,
        ⟨⟨false,5081308⟩,⟨false,5108744⟩⟩, ⟨⟨true,547646⟩,⟨true,544093⟩⟩,
        ⟨⟨false,58801⟩,⟨false,59356⟩⟩, ⟨⟨true,6545⟩,⟨true,6359⟩⟩,
        ⟨⟨false,641⟩,⟨false,795⟩⟩, ⟨⟨true,166⟩,⟨true,21⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5890171580155⟩,⟨false,5892345456641⟩⟩, [
        ⟨⟨false,5867161069224⟩,⟨false,5869347995873⟩⟩,
        ⟨⟨true,491273963060⟩,⟨true,490651837516⟩⟩,
        ⟨⟨false,45845919994⟩,⟨false,45939509472⟩⟩, ⟨⟨true,4528479639⟩,⟨true,4515725627⟩⟩,
        ⟨⟨false,459379297⟩,⟨false,461050615⟩⟩, ⟨⟨true,47996533⟩,⟨true,47781867⟩⟩,
        ⟨⟨false,5051975⟩,⟨false,5079315⟩⟩, ⟨⟨true,544453⟩,⟨true,540874⟩⟩,
        ⟨⟨false,58433⟩,⟨false,59031⟩⟩, ⟨⟨true,6538⟩,⟨true,6302⟩⟩,
        ⟨⟨false,624⟩,⟨false,821⟩⟩, ⟨⟨true,198⟩,⟨true,4⟩⟩], [
        ⟨⟨false,5890171580155⟩,⟨false,5892345456641⟩⟩,
        ⟨⟨true,493541387978⟩,⟨true,492918507577⟩⟩,
        ⟨⟨false,46076522295⟩,⟨false,46170390569⟩⟩, ⟨⟨true,4552517307⟩,⟨true,4539713031⟩⟩,
        ⟨⟨false,461915658⟩,⟨false,463594603⟩⟩, ⟨⟨true,48269192⟩,⟨true,48053470⟩⟩,
        ⟨⟨false,5081354⟩,⟨false,5108839⟩⟩, ⟨⟨true,547678⟩,⟨true,544077⟩⟩,
        ⟨⟨false,58785⟩,⟨false,59388⟩⟩, ⟨⟨true,6577⟩,⟨true,6343⟩⟩,
        ⟨⟨false,625⟩,⟨false,827⟩⟩, ⟨⟨true,198⟩,⟨true,5⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6083320167029⟩,⟨false,6085536115899⟩⟩, [
        ⟨⟨false,6060288314612⟩,⟨false,6062517432089⟩⟩,
        ⟨⟨true,488937664905⟩,⟨true,488301340220⟩⟩,
        ⟨⟨false,45888304710⟩,⟨false,45982243778⟩⟩, ⟨⟨true,4527593691⟩,⟨true,4514828830⟩⟩,
        ⟨⟨false,459399284⟩,⟨false,461070986⟩⟩, ⟨⟨true,47996080⟩,⟨true,47781360⟩⟩,
        ⟨⟨false,5051967⟩,⟨false,5079355⟩⟩, ⟨⟨true,544470⟩,⟨true,540843⟩⟩,
        ⟨⟨false,58417⟩,⟨false,59063⟩⟩, ⟨⟨true,6555⟩,⟨true,6271⟩⟩,
        ⟨⟨false,608⟩,⟨false,853⟩⟩, ⟨⟨true,215⟩,⟨false,27⟩⟩], [
        ⟨⟨false,6083320167029⟩,⟨false,6085536115899⟩⟩,
        ⟨⟨true,491204642745⟩,⟨true,490567565872⟩⟩,
        ⟨⟨false,46118917100⟩,⟨false,46213134967⟩⟩, ⟨⟨true,4551631119⟩,⟨true,4538815993⟩⟩,
        ⟨⟨false,461935651⟩,⟨false,463614979⟩⟩, ⟨⟨true,48268739⟩,⟨true,48052963⟩⟩,
        ⟨⟨false,5081346⟩,⟨false,5108879⟩⟩, ⟨⟨true,547695⟩,⟨true,544046⟩⟩,
        ⟨⟨false,58769⟩,⟨false,59420⟩⟩, ⟨⟨true,6594⟩,⟨true,6312⟩⟩,
        ⟨⟨false,609⟩,⟨false,859⟩⟩, ⟨⟨true,215⟩,⟨false,26⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6172475854248⟩,⟨false,6174720458048⟩⟩, [
        ⟨⟨false,6149360833550⟩,⟨false,6151618840319⟩⟩,
        ⟨⟨true,485172595979⟩,⟨true,484529713516⟩⟩,
        ⟨⟨false,46054059335⟩,⟨false,46148513634⟩⟩, ⟨⟨true,4520012618⟩,⟨true,4507214872⟩⟩,
        ⟨⟨false,459757998⟩,⟨false,461431891⟩⟩, ⟨⟨true,47978610⟩,⟨true,47763720⟩⟩,
        ⟨⟨false,5052819⟩,⟨false,5080258⟩⟩, ⟨⟨true,544448⟩,⟨true,540772⟩⟩,
        ⟨⟨false,58401⟩,⟨false,59095⟩⟩, ⟨⟨true,6571⟩,⟨true,6239⟩⟩,
        ⟨⟨false,592⟩,⟨false,885⟩⟩, ⟨⟨true,231⟩,⟨false,59⟩⟩], [
        ⟨⟨false,6172475854248⟩,⟨false,6174720458048⟩⟩,
        ⟨⟨true,487435770374⟩,⟨true,486792140725⟩⟩,
        ⟨⟨false,46284851787⟩,⟨false,46379584790⟩⟩, ⟨⟨true,4544041272⟩,⟨true,4531193246⟩⟩,
        ⟨⟨false,462294804⟩,⟨false,463976323⟩⟩, ⟨⟨true,48251245⟩,⟨true,48035300⟩⟩,
        ⟨⟨false,5082200⟩,⟨false,5109783⟩⟩, ⟨⟨true,547673⟩,⟨true,543975⟩⟩,
        ⟨⟨false,58753⟩,⟨false,59452⟩⟩, ⟨⟨true,6610⟩,⟨true,6280⟩⟩,
        ⟨⟨false,593⟩,⟨false,891⟩⟩, ⟨⟨true,231⟩,⟨false,58⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6212289500506⟩,⟨false,6214551100335⟩⟩, [
        ⟨⟨false,6189067727697⟩,⟨false,6191342895742⟩⟩,
        ⟨⟨true,482285890823⟩,⟨true,481639872030⟩⟩,
        ⟨⟨false,46266882693⟩,⟨false,46361763515⟩⟩, ⟨⟨true,4504099800⟩,⟨true,4491257225⟩⟩,
        ⟨⟨false,460964210⟩,⟨false,462642433⟩⟩, ⟨⟨true,47885994⟩,⟨true,47670649⟩⟩,
        ⟨⟨false,5060000⟩,⟨false,5087523⟩⟩, ⟨⟨true,543905⟩,⟨true,540178⟩⟩,
        ⟨⟨false,58421⟩,⟨false,59163⟩⟩, ⟨⟨true,6587⟩,⟨true,6207⟩⟩,
        ⟨⟨false,576⟩,⟨false,917⟩⟩, ⟨⟨true,247⟩,⟨false,91⟩⟩], [
        ⟨⟨false,6212289500506⟩,⟨false,6214551100335⟩⟩,
        ⟨⟨true,484541083555⟩,⟨true,483894322448⟩⟩,
        ⟨⟨false,46498280176⟩,⟨false,46593439823⟩⟩, ⟨⟨true,4528081982⟩,⟨true,4515189086⟩⟩,
        ⟨⟨false,463504633⟩,⟨false,465190483⟩⟩, ⟨⟨true,48158346⟩,⟨true,47941942⟩⟩,
        ⟨⟨false,5089404⟩,⟨false,5117072⟩⟩, ⟨⟨true,547130⟩,⟨true,543379⟩⟩,
        ⟨⟨false,58773⟩,⟨false,59520⟩⟩, ⟨⟨true,6626⟩,⟨true,6248⟩⟩,
        ⟨⟨false,577⟩,⟨false,923⟩⟩, ⟨⟨true,247⟩,⟨false,90⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6229489963525⟩,⟨false,6231760753319⟩⟩, [
        ⟨⟨false,6206175759718⟩,⟨false,6208460201430⟩⟩,
        ⟨⟨true,480517295427⟩,⟨true,479869563251⟩⟩,
        ⟨⟨false,46451008092⟩,⟨false,46546172079⟩⟩, ⟨⟨true,4484794183⟩,⟨true,4471909590⟩⟩,
        ⟨⟨false,463002889⟩,⟨false,464686765⟩⟩, ⟨⟨true,47669201⟩,⟨true,47453114⟩⟩,
        ⟨⟨false,5083193⟩,⟨false,5110850⟩⟩, ⟨⟨true,541426⟩,⟨true,537641⟩⟩,
        ⟨⟨false,58668⟩,⟨false,59459⟩⟩, ⟨⟨true,6583⟩,⟨true,6155⟩⟩,
        ⟨⟨false,560⟩,⟨false,949⟩⟩, ⟨⟨true,263⟩,⟨false,123⟩⟩], [
        ⟨⟨false,6229489963525⟩,⟨false,6231760753319⟩⟩,
        ⟨⟨true,482762795848⟩,⟨true,482114324967⟩⟩,
        ⟨⟨false,46683429046⟩,⟨false,46778872247⟩⟩, ⟨⟨true,4508667514⟩,⟨true,4495732505⟩⟩,
        ⟨⟨false,465554966⟩,⟨false,467246485⟩⟩, ⟨⟨true,47940297⟩,⟨true,47723148⟩⟩,
        ⟨⟨false,5112734⟩,⟨false,5140534⟩⟩, ⟨⟨true,544637⟩,⟨true,540827⟩⟩,
        ⟨⟨false,59022⟩,⟨false,59818⟩⟩, ⟨⟨true,6622⟩,⟨true,6193⟩⟩,
        ⟨⟨false,561⟩,⟨false,955⟩⟩, ⟨⟨true,263⟩,⟨false,122⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,835205948022⟩,⟨true,824633720832⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,835205948022⟩,⟨true,824633720832⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z12B1
