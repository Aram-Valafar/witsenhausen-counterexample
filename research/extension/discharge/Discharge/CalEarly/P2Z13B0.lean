import Discharge.CalEarly.P2Z13D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z13B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z13D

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

private def midA : Iv := ⟨⟨false,14591199728999⟩,⟨false,14593279735527⟩⟩
private def halfA : Iv := ⟨⟨false,3794401972195⟩,⟨false,3794450115500⟩⟩
private def midB : Iv := ⟨⟨false,22391622226151⟩,⟨false,22393818654612⟩⟩
private def halfB : Iv := ⟨⟨false,4006020524952⟩,⟨false,4006088803590⟩⟩
private def midDiff : Iv := ⟨⟨true,7800538919087⟩,⟨true,7800422497150⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3884908326719⟩,⟨true,3884848863327⟩⟩,
    ⟨⟨false,129384632339⟩,⟨false,129385066853⟩⟩, ⟨⟨false,813959534⟩,⟨false,814057670⟩⟩,
    ⟨⟨true,15765925⟩,⟨true,15764890⟩⟩, ⟨⟨true,770528⟩,⟨true,770460⟩⟩,
    ⟨⟨false,15072⟩,⟨false,15077⟩⟩, ⟨⟨false,810⟩,⟨false,814⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3884845976574⟩,⟨false,3884911246021⟩⟩,
    ⟨⟨false,131915931983⟩,⟨false,131916933039⟩⟩, ⟨⟨false,1166682363⟩,⟨false,1166780289⟩⟩,
    ⟨⟨true,13629949⟩,⟨true,13629804⟩⟩, ⟨⟨true,1035409⟩,⟨true,1035310⟩⟩,
    ⟨⟨false,10997⟩,⟨false,11002⟩⟩, ⟨⟨false,1334⟩,⟨false,1338⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1142280788546⟩,⟨false,1142603494393⟩⟩, [
        ⟨⟨false,1136152403251⟩,⟨false,1136478721663⟩⟩,
        ⟨⟨true,117513063848⟩,⟨true,117409710969⟩⟩,
        ⟨⟨false,12210158437⟩,⟨false,12228693326⟩⟩, ⟨⟨true,1280453904⟩,⟨true,1277642695⟩⟩,
        ⟨⟨false,134484818⟩,⟨false,134878520⟩⟩, ⟨⟨true,14289231⟩,⟨true,14236534⟩⟩,
        ⟨⟨false,1515240⟩,⟨false,1522113⟩⟩, ⟨⟨true,162994⟩,⟨true,162084⟩⟩,
        ⟨⟨false,17409⟩,⟨false,17553⟩⟩, ⟨⟨true,1918⟩,⟨true,1859⟩⟩,
        ⟨⟨false,179⟩,⟨false,228⟩⟩, ⟨⟨true,47⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1142280788546⟩,⟨false,1142603494393⟩⟩,
        ⟨⟨true,118154405154⟩,⟨true,118050989945⟩⟩,
        ⟨⟨false,12277661539⟩,⟨false,12296252198⟩⟩, ⟨⟨true,1287611403⟩,⟨true,1284788778⟩⟩,
        ⟨⟨false,135245425⟩,⟨false,135640963⟩⟩, ⟨⟨true,14370868⟩,⟨true,14317909⟩⟩,
        ⟨⟨false,1523987⟩,⟨false,1530899⟩⟩, ⟨⟨true,163940⟩,⟨true,163031⟩⟩,
        ⟨⟨false,17512⟩,⟨false,17657⟩⟩, ⟨⟨true,1927⟩,⟨true,1874⟩⟩,
        ⟨⟨false,180⟩,⟨false,230⟩⟩, ⟨⟨true,47⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1933076977998⟩,⟨false,1933572714161⟩⟩, [
        ⟨⟨false,1924722611465⟩,⟨false,1925224048032⟩⟩,
        ⟨⟨true,176377163788⟩,⟨true,176212027343⟩⟩,
        ⟨⟨false,16649119144⟩,⟨false,16676354826⟩⟩, ⟨⟨true,1620476922⟩,⟨true,1616665954⟩⟩,
        ⟨⟨false,160661807⟩,⟨false,161160679⟩⟩, ⟨⟨true,16341543⟩,⟨true,16278272⟩⟩,
        ⟨⟨false,1675958⟩,⟨false,1683892⟩⟩, ⟨⟨true,175870⟩,⟨true,174828⟩⟩,
        ⟨⟨false,18407⟩,⟨false,18606⟩⟩, ⟨⟨true,2026⟩,⟨true,1917⟩⟩,
        ⟨⟨false,165⟩,⟨false,262⟩⟩, ⟨⟨true,79⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1933076977998⟩,⟨false,1933572714161⟩⟩,
        ⟨⟨true,177188528338⟩,⟨true,177023318285⟩⟩,
        ⟨⟨false,16729749698⟩,⟨false,16757056144⟩⟩, ⟨⟨true,1628660705⟩,⟨true,1624835982⟩⟩,
        ⟨⟨false,161503025⟩,⟨false,162004017⟩⟩, ⟨⟨true,16429614⟩,⟨true,16366046⟩⟩,
        ⟨⟨false,1685222⟩,⟨false,1693195⟩⟩, ⟨⟨true,176857⟩,⟨true,175819⟩⟩,
        ⟨⟨false,18514⟩,⟨false,18715⟩⟩, ⟨⟨true,2035⟩,⟨true,1932⟩⟩,
        ⟨⟨false,166⟩,⟨false,264⟩⟩, ⟨⟨true,79⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2464520702455⟩,⟨false,2465099177156⟩⟩, [
        ⟨⟨false,2455594266562⟩,⟨false,2456179341824⟩⟩,
        ⟨⟨true,200621870371⟩,⟨true,200419807372⟩⟩,
        ⟨⟨false,17789914154⟩,⟨false,17820655886⟩⟩, ⟨⟨true,1676083728⟩,⟨true,1672007738⟩⟩,
        ⟨⟨false,163414105⟩,⟨false,163931365⟩⟩, ⟨⟨true,16482554⟩,⟨true,16418029⟩⟩,
        ⟨⟨false,1683164⟩,⟨false,1691212⟩⟩, ⟨⟨true,176277⟩,⟨true,175184⟩⟩,
        ⟨⟨false,18406⟩,⟨false,18654⟩⟩, ⟨⟨true,2058⟩,⟨true,1901⟩⟩,
        ⟨⟨false,149⟩,⟨false,294⟩⟩, ⟨⟨true,111⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2464520702455⟩,⟨false,2465099177156⟩⟩,
        ⟨⟨true,201460992624⟩,⟨true,201258849939⟩⟩,
        ⟨⟨false,17871924882⟩,⟨false,17902740329⟩⟩, ⟨⟨true,1684337895⟩,⟨true,1680247859⟩⟩,
        ⟨⟨false,164258946⟩,⟨false,164778348⟩⟩, ⟨⟨true,16570816⟩,⟨true,16505995⟩⟩,
        ⟨⟨false,1692435⟩,⟨false,1700528⟩⟩, ⟨⟨true,177264⟩,⟨true,176176⟩⟩,
        ⟨⟨false,18514⟩,⟨false,18763⟩⟩, ⟨⟨true,2067⟩,⟨true,1916⟩⟩,
        ⟨⟨false,150⟩,⟨false,296⟩⟩, ⟨⟨true,111⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2811218418420⟩,⟨false,2811829189187⟩⟩, [
        ⟨⟨false,2802232623345⟩,⟨false,2802850159236⟩⟩,
        ⟨⟨true,206342754209⟩,⟨true,206118338215⟩⟩,
        ⟨⟨false,17907985603⟩,⟨false,17939658884⟩⟩, ⟨⟨true,1678827441⟩,⟨true,1674718272⟩⟩,
        ⟨⟨false,163479940⟩,⟨false,163998374⟩⟩, ⟨⟨true,16484272⟩,⟨true,16419672⟩⟩,
        ⟨⟨false,1683187⟩,⟨false,1691283⟩⟩, ⟨⟨true,176309⟩,⟨true,175168⟩⟩,
        ⟨⟨false,18390⟩,⟨false,18686⟩⟩, ⟨⟨true,2090⟩,⟨true,1885⟩⟩,
        ⟨⟨false,133⟩,⟨false,326⟩⟩, ⟨⟨true,143⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2811218418420⟩,⟨false,2811829189187⟩⟩,
        ⟨⟨true,207183241706⟩,⟨true,206958743062⟩⟩,
        ⟨⟨false,17990029426⟩,⟨false,18021776665⟩⟩, ⟨⟨true,1687082450⟩,⟨true,1682959228⟩⟩,
        ⟨⟨false,164324804⟩,⟨false,164845380⟩⟩, ⟨⟨true,16572535⟩,⟨true,16507638⟩⟩,
        ⟨⟨false,1692458⟩,⟨false,1700599⟩⟩, ⟨⟨true,177296⟩,⟨true,176160⟩⟩,
        ⟨⟨false,18498⟩,⟨false,18795⟩⟩, ⟨⟨true,2099⟩,⟨true,1900⟩⟩,
        ⟨⟨false,134⟩,⟨false,328⟩⟩, ⟨⟨true,143⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3030767364952⟩,⟨false,3031399407925⟩⟩, [
        ⟨⟨false,3021755463258⟩,⟨false,3022394388829⟩⟩,
        ⟨⟨true,203522733213⟩,⟨true,203284434356⟩⟩,
        ⟨⟨false,17959878850⟩,⟨false,17991944818⟩⟩, ⟨⟨true,1677736904⟩,⟨true,1673615092⟩⟩,
        ⟨⟨false,163504550⟩,⟨false,164023431⟩⟩, ⟨⟨true,16483709⟩,⟨true,16419053⟩⟩,
        ⟨⟨false,1683182⟩,⟨false,1691326⟩⟩, ⟨⟨true,176325⟩,⟨true,175136⟩⟩,
        ⟨⟨false,18374⟩,⟨false,18718⟩⟩, ⟨⟨true,2106⟩,⟨true,1853⟩⟩,
        ⟨⟨false,117⟩,⟨false,358⟩⟩, ⟨⟨true,159⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3030767364952⟩,⟨false,3031399407925⟩⟩,
        ⟨⟨true,204362670569⟩,⟨true,204124292348⟩⟩,
        ⟨⟨false,18041935061⟩,⟨false,18074075044⟩⟩, ⟨⟨true,1685991617⟩,⟨true,1681855753⟩⟩,
        ⟨⟨false,164349422⟩,⟨false,164870444⟩⟩, ⟨⟨true,16571972⟩,⟨true,16507019⟩⟩,
        ⟨⟨false,1692453⟩,⟨false,1700642⟩⟩, ⟨⟨true,177312⟩,⟨true,176128⟩⟩,
        ⟨⟨false,18482⟩,⟨false,18827⟩⟩, ⟨⟨true,2115⟩,⟨true,1868⟩⟩,
        ⟨⟨false,118⟩,⟨false,360⟩⟩, ⟨⟨true,159⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3165724521756⟩,⟨false,3166380612182⟩⟩, [
        ⟨⟨false,3156586278879⟩,⟨false,3157249558874⟩⟩,
        ⟨⟨true,197808824117⟩,⟨true,197561642031⟩⟩,
        ⟨⟨false,18211780594⟩,⟨false,18244521341⟩⟩, ⟨⟨true,1666222823⟩,⟨true,1662054279⟩⟩,
        ⟨⟨false,164047939⟩,⟨false,164569980⟩⟩, ⟨⟨true,16457363⟩,⟨true,16392471⟩⟩,
        ⟨⟨false,1684470⟩,⟨false,1692669⟩⟩, ⟨⟨true,176283⟩,⟨true,175046⟩⟩,
        ⟨⟨false,18358⟩,⟨false,18750⟩⟩, ⟨⟨true,2122⟩,⟨true,1821⟩⟩,
        ⟨⟨false,101⟩,⟨false,390⟩⟩, ⟨⟨true,175⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3165724521756⟩,⟨false,3166380612182⟩⟩,
        ⟨⟨true,198642985373⟩,⟨true,198395732075⟩⟩,
        ⟨⟨false,18294109530⟩,⟨false,18326924140⟩⟩, ⟨⟨true,1674464319⟩,⟨true,1670281678⟩⟩,
        ⟨⟨false,164893470⟩,⟨false,165417652⟩⟩, ⟨⟨true,16545591⟩,⟨true,16480404⟩⟩,
        ⟨⟨false,1693742⟩,⟨false,1701986⟩⟩, ⟨⟨true,177270⟩,⟨true,176038⟩⟩,
        ⟨⟨false,18466⟩,⟨false,18859⟩⟩, ⟨⟨true,2131⟩,⟨true,1836⟩⟩,
        ⟨⟨false,102⟩,⟨false,392⟩⟩, ⟨⟨true,175⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3246255165076⟩,⟨false,3246932261352⟩⟩, [
        ⟨⟨false,3236904673663⟩,⟨false,3237589257176⟩⟩,
        ⟨⟨true,192018854995⟩,⟨true,191765864908⟩⟩,
        ⟨⟨false,18635013457⟩,⟨false,18668506835⟩⟩, ⟨⟨true,1634858464⟩,⟨true,1630612870⟩⟩,
        ⟨⟨false,166402866⟩,⟨false,166932741⟩⟩, ⟨⟨true,16278345⟩,⟨true,16212647⟩⟩,
        ⟨⟨false,1698223⟩,⟨false,1706531⟩⟩, ⟨⟨true,175236⟩,⟨true,173944⟩⟩,
        ⟨⟨false,18418⟩,⟨false,18858⟩⟩, ⟨⟨true,2137⟩,⟨true,1788⟩⟩, ⟨⟨false,85⟩,⟨false,422⟩⟩,
        ⟨⟨true,191⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3246255165076⟩,⟨false,3246932261352⟩⟩,
        ⟨⟨true,192837288011⟩,⟨true,192584235428⟩⟩,
        ⟨⟨false,18718523543⟩,⟨false,18752090779⟩⟩, ⟨⟨true,1643010149⟩,⟨true,1638750392⟩⟩,
        ⟨⟨false,167255301⟩,⟨false,167787338⟩⟩, ⟨⟨true,16366035⟩,⟨true,16300043⟩⟩,
        ⟨⟨false,1707538⟩,⟨false,1715893⟩⟩, ⟨⟨true,176219⟩,⟨true,174933⟩⟩,
        ⟨⟨false,18526⟩,⟨false,18968⟩⟩, ⟨⟨true,2146⟩,⟨true,1803⟩⟩, ⟨⟨false,86⟩,⟨false,424⟩⟩,
        ⟨⟨true,191⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3292902523312⟩,⟨false,3293595706588⟩⟩, [
        ⟨⟨false,3283308168054⟩,⟨false,3284009051889⟩⟩,
        ⟨⟨true,187287190128⟩,⟨true,187030362130⟩⟩,
        ⟨⟨false,19120876806⟩,⟨false,19155048419⟩⟩, ⟨⟨true,1584615330⟩,⟨true,1580273058⟩⟩,
        ⟨⟨false,171634735⟩,⟨false,172177283⟩⟩, ⟨⟨true,15729882⟩,⟨true,15662484⟩⟩,
        ⟨⟨false,1756088⟩,⟨false,1764638⟩⟩, ⟨⟨true,169114⟩,⟨true,167748⟩⟩,
        ⟨⟨false,19051⟩,⟨false,19543⟩⟩, ⟨⟨true,2090⟩,⟨true,1693⟩⟩, ⟨⟨false,70⟩,⟨false,455⟩⟩,
        ⟨⟨true,207⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3292902523312⟩,⟨false,3293595706588⟩⟩,
        ⟨⟨true,188080405628⟩,⟨true,187823521126⟩⟩,
        ⟨⟨false,19207012930⟩,⟨false,19241259048⟩⟩, ⟨⟨true,1592491678⟩,⟨true,1588135060⟩⟩,
        ⟨⟨false,172516230⟩,⟨false,173060973⟩⟩, ⟨⟨true,15814487⟩,⟨true,15746788⟩⟩,
        ⟨⟨false,1765731⟩,⟨false,1774329⟩⟩, ⟨⟨true,170058⟩,⟨true,168702⟩⟩,
        ⟨⟨false,19165⟩,⟨false,19657⟩⟩, ⟨⟨true,2099⟩,⟨true,1707⟩⟩, ⟨⟨false,71⟩,⟨false,457⟩⟩,
        ⟨⟨true,207⟩,⟨false,178⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩, ⟨⟨true,192⟩,⟨false,192⟩⟩,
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
    ⟨true, ⟨⟨false,3055730620438⟩,⟨false,3057022399418⟩⟩, [
        ⟨⟨false,3038524192509⟩,⟨false,3039823638244⟩⟩,
        ⟨⟨true,322091873681⟩,⟨true,321733979111⟩⟩,
        ⟨⟨false,34274337781⟩,⟨false,34337437348⟩⟩, ⟨⟨true,3682307194⟩,⟨true,3672707769⟩⟩,
        ⟨⟨false,395770323⟩,⟨false,397128146⟩⟩, ⟨⟨true,43061061⟩,⟨true,42876969⟩⟩,
        ⟨⟨false,4668805⟩,⟨false,4693116⟩⟩, ⟨⟨true,513980⟩,⟨true,510802⟩⟩,
        ⟨⟨false,56120⟩,⟨false,56559⟩⟩, ⟨⟨true,6265⟩,⟨true,6178⟩⟩,
        ⟨⟨false,661⟩,⟨false,717⟩⟩, ⟨⟨true,102⟩,⟨true,53⟩⟩], [
        ⟨⟨false,3055730620438⟩,⟨false,3057022399418⟩⟩,
        ⟨⟨true,323936310715⟩,⟨true,323577811363⟩⟩,
        ⟨⟨false,34473034932⟩,⟨false,34536361702⟩⟩, ⟨⟨true,3703877390⟩,⟨true,3694234892⟩⟩,
        ⟨⟨false,398114457⟩,⟨false,399479079⟩⟩, ⟨⟨true,43318527⟩,⟨true,43133450⟩⟩,
        ⟨⟨false,4696993⟩,⟨false,4721443⟩⟩, ⟨⟨true,517110⟩,⟨true,513912⟩⟩,
        ⟨⟨false,56468⟩,⟨false,56906⟩⟩, ⟨⟨true,6305⟩,⟨true,6214⟩⟩,
        ⟨⟨false,667⟩,⟨false,722⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4665897900066⟩,⟨false,4667755914041⟩⟩, [
        ⟨⟨false,4643887199344⟩,⟨false,4645756675280⟩⟩,
        ⟨⟨true,445533400231⟩,⟨true,445014498104⟩⟩,
        ⟨⟨false,43852923566⟩,⟨false,43938393232⟩⟩, ⟨⟨true,4437374547⟩,⟨true,4425184534⟩⟩,
        ⟨⟨false,455492234⟩,⟨false,457126492⟩⟩, ⟨⟨true,47874138⟩,⟨true,47661815⟩⟩,
        ⟨⟨false,5055460⟩,⟨false,5082601⟩⟩, ⟨⟨true,545762⟩,⟨true,542276⟩⟩,
        ⟨⟨false,58683⟩,⟨false,59187⟩⟩, ⟨⟨true,6504⟩,⟨true,6368⟩⟩,
        ⟨⟨false,657⟩,⟨false,762⟩⟩, ⟨⟨true,134⟩,⟨true,37⟩⟩], [
        ⟨⟨false,4665897900066⟩,⟨false,4667755914041⟩⟩,
        ⟨⟨true,447755385092⟩,⟨true,447235755072⟩⟩,
        ⟨⟨false,44081576634⟩,⟨false,44167318843⟩⟩, ⟨⟨true,4461351502⟩,⟨true,4449111763⟩⟩,
        ⟨⟨false,458030331⟩,⟨false,459672185⟩⟩, ⟨⟨true,48147489⟩,⟨true,47934093⟩⟩,
        ⟨⟨false,5084943⟩,⟨false,5112233⟩⟩, ⟨⟨true,549003⟩,⟨true,545493⟩⟩,
        ⟨⟨false,59040⟩,⟨false,59542⟩⟩, ⟨⟨true,6545⟩,⟨true,6404⟩⟩,
        ⟨⟨false,663⟩,⟨false,767⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5486726443537⟩,⟨false,5488815371590⟩⟩, [
        ⟨⟨false,5463761756365⟩,⟨false,5465863488257⟩⟩,
        ⟨⟨true,484488617138⟩,⟨true,483898325619⟩⟩,
        ⟨⟨false,45754937358⟩,⟨false,45847174711⟩⟩, ⟨⟨true,4533471826⟩,⟨true,4520761594⟩⟩,
        ⟨⟨false,460406305⟩,⟨false,462077415⟩⟩, ⟨⟨true,48134209⟩,⟨true,47919348⟩⟩,
        ⟨⟨false,5069159⟩,⟨false,5096500⟩⟩, ⟨⟨true,546535⟩,⟨true,542993⟩⟩,
        ⟨⟨false,58703⟩,⟨false,59255⟩⟩, ⟨⟨true,6536⟩,⟨true,6352⟩⟩,
        ⟨⟨false,641⟩,⟨false,794⟩⟩, ⟨⟨true,166⟩,⟨true,21⟩⟩], [
        ⟨⟨false,5486726443537⟩,⟨false,5488815371590⟩⟩,
        ⟨⟨true,486758565751⟩,⟨true,486167520580⟩⟩,
        ⟨⟨false,45986055177⟩,⟨false,46078571505⟩⟩, ⟨⟨true,4557578587⟩,⟨true,4544818003⟩⟩,
        ⟨⟨false,462951281⟩,⟨false,464630037⟩⟩, ⟨⟨true,48407934⟩,⟨true,48191996⟩⟩,
        ⟨⟨false,5098660⟩,⟨false,5126152⟩⟩, ⟨⟨true,549776⟩,⟨true,546213⟩⟩,
        ⟨⟨false,59060⟩,⟨false,59610⟩⟩, ⟨⟨true,6577⟩,⟨true,6388⟩⟩,
        ⟨⟨false,647⟩,⟨false,799⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5891544000498⟩,⟨false,5893718631532⟩⟩, [
        ⟨⟨false,5868500303654⟩,⟨false,5870687945495⟩⟩,
        ⟨⟨true,491720101556⟩,⟨true,491098232831⟩⟩,
        ⟨⟨false,45912048155⟩,⟨false,46005640837⟩⟩, ⟨⟨true,4537286184⟩,⟨true,4524525899⟩⟩,
        ⟨⟨false,460501325⟩,⟨false,462174249⟩⟩, ⟨⟨true,48136772⟩,⟨true,47921810⟩⟩,
        ⟨⟨false,5069206⟩,⟨false,5096595⟩⟩, ⟨⟨true,546567⟩,⟨true,542977⟩⟩,
        ⟨⟨false,58687⟩,⟨false,59287⟩⟩, ⟨⟨true,6568⟩,⟨true,6336⟩⟩,
        ⟨⟨false,625⟩,⟨false,826⟩⟩, ⟨⟨true,198⟩,⟨true,5⟩⟩], [
        ⟨⟨false,5891544000498⟩,⟨false,5893718631532⟩⟩,
        ⟨⟨true,493991947565⟩,⟨true,493369320329⟩⟩,
        ⟨⟨false,46143213752⟩,⟨false,46237085799⟩⟩, ⟨⟨true,4561394213⟩,⟨true,4548583554⟩⟩,
        ⟨⟨false,463046335⟩,⟨false,464726903⟩⟩, ⟨⟨true,48410498⟩,⟨true,48194459⟩⟩,
        ⟨⟨false,5098707⟩,⟨false,5126247⟩⟩, ⟨⟨true,549808⟩,⟨true,546197⟩⟩,
        ⟨⟨false,59044⟩,⟨false,59642⟩⟩, ⟨⟨true,6609⟩,⟨true,6372⟩⟩,
        ⟨⟨false,631⟩,⟨false,831⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6084685359540⟩,⟨false,6086902069642⟩⟩, [
        ⟨⟨false,6061620449245⟩,⟨false,6063850287727⟩⟩,
        ⟨⟨true,489394360206⟩,⟨true,488758309276⟩⟩,
        ⟨⟨false,45954178376⟩,⟨false,46048119349⟩⟩, ⟨⟨true,4536407134⟩,⟨true,4523636063⟩⟩,
        ⟨⟨false,460521119⟩,⟨false,462194426⟩⟩, ⟨⟨true,48136324⟩,⟨true,47921309⟩⟩,
        ⟨⟨false,5069198⟩,⟨false,5096635⟩⟩, ⟨⟨true,546584⟩,⟨true,542946⟩⟩,
        ⟨⟨false,58671⟩,⟨false,59319⟩⟩, ⟨⟨true,6585⟩,⟨true,6305⟩⟩,
        ⟨⟨false,609⟩,⟨false,858⟩⟩, ⟨⟨true,215⟩,⟨false,26⟩⟩], [
        ⟨⟨false,6084685359540⟩,⟨false,6086902069642⟩⟩,
        ⟨⟨true,491665762611⟩,⟨true,491028955821⟩⟩,
        ⟨⟨false,46185353966⟩,⟨false,46279574305⟩⟩, ⟨⟨true,4560514925⟩,⟨true,4547693479⟩⟩,
        ⟨⟨false,463066134⟩,⟨false,464747085⟩⟩, ⟨⟨true,48410050⟩,⟨true,48193958⟩⟩,
        ⟨⟨false,5098699⟩,⟨false,5126287⟩⟩, ⟨⟨true,549825⟩,⟨true,546166⟩⟩,
        ⟨⟨false,59028⟩,⟨false,59674⟩⟩, ⟨⟨true,6626⟩,⟨true,6341⟩⟩,
        ⟨⟨false,615⟩,⟨false,863⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6173830050879⟩,⟨false,6176075416439⟩⟩, [
        ⟨⟨false,6150682186268⟩,⟨false,6152940913901⟩⟩,
        ⟨⟨true,485634554666⟩,⟨true,484991954807⟩⟩,
        ⟨⟨false,46119506897⟩,⟨false,46213961637⟩⟩, ⟨⟨true,4528853774⟩,⟨true,4516049946⟩⟩,
        ⟨⟨false,460878156⟩,⟨false,462553646⟩⟩, ⟨⟨true,48118952⟩,⟨true,47903769⟩⟩,
        ⟨⟨false,5070042⟩,⟨false,5097536⟩⟩, ⟨⟨true,546562⟩,⟨true,542876⟩⟩,
        ⟨⟨false,58655⟩,⟨false,59351⟩⟩, ⟨⟨true,6601⟩,⟨true,6273⟩⟩,
        ⟨⟨false,593⟩,⟨false,890⟩⟩, ⟨⟨true,231⟩,⟨false,58⟩⟩], [
        ⟨⟨false,6173830050879⟩,⟨false,6176075416439⟩⟩,
        ⟨⟨true,487902167534⟩,⟨true,487258816802⟩⟩,
        ⟨⟨false,46350861708⟩,⟨false,46445595718⟩⟩, ⟨⟨true,4552952838⟩,⟨true,4540098622⟩⟩,
        ⟨⟨false,463423605⟩,⟨false,465106743⟩⟩, ⟨⟨true,48392659⟩,⟨true,48176395⟩⟩,
        ⟨⟨false,5099545⟩,⟨false,5127189⟩⟩, ⟨⟨true,549803⟩,⟨true,546096⟩⟩,
        ⟨⟨false,59012⟩,⟨false,59706⟩⟩, ⟨⟨true,6642⟩,⟨true,6309⟩⟩,
        ⟨⟨false,599⟩,⟨false,895⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6213635322269⟩,⟨false,6215897682210⟩⟩, [
        ⟨⟨false,6190380883352⟩,⟨false,6192656770215⟩⟩,
        ⟨⟨true,482750577924⟩,⟨true,482104846455⟩⟩,
        ⟨⟨false,46331976439⟩,⟨false,46426856736⟩⟩, ⟨⟨true,4512978496⟩,⟨true,4500129976⟩⟩,
        ⟨⟨false,462080707⟩,⟨false,463760510⟩⟩, ⟨⟨true,48026678⟩,⟨true,47811041⟩⟩,
        ⟨⟨false,5077190⟩,⟨false,5104768⟩⟩, ⟨⟨true,546023⟩,⟨true,542285⟩⟩,
        ⟨⟨false,58675⟩,⟨false,59419⟩⟩, ⟨⟨true,6617⟩,⟨true,6241⟩⟩,
        ⟨⟨false,577⟩,⟨false,922⟩⟩, ⟨⟨true,247⟩,⟨false,90⟩⟩], [
        ⟨⟨false,6213635322269⟩,⟨false,6215897682210⟩⟩,
        ⟨⟨true,485010227977⟩,⟨true,484363750499⟩⟩,
        ⟨⟨false,46563934443⟩,⟨false,46659094132⟩⟩, ⟨⟨true,4537031256⟩,⟨true,4524132311⟩⟩,
        ⟨⟨false,464629754⟩,⟨false,466317210⟩⟩, ⟨⟨true,48300104⟩,⟨true,48083382⟩⟩,
        ⟨⟨false,5106716⟩,⟨false,5134446⟩⟩, ⟨⟨true,549262⟩,⟨true,545505⟩⟩,
        ⟨⟨false,59032⟩,⟨false,59774⟩⟩, ⟨⟨true,6658⟩,⟨true,6277⟩⟩,
        ⟨⟨false,583⟩,⟨false,927⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6230830651370⟩,⟨false,6233102199417⟩⟩, [
        ⟨⟨false,6207483903707⟩,⟨false,6209769062158⟩⟩,
        ⟨⟨true,480983414394⟩,⟨true,480335972108⟩⟩,
        ⟨⟨false,46515859025⟩,⟨false,46611021912⟩⟩, ⟨⟨true,4493708018⟩,⟨true,4480817587⟩⟩,
        ⟨⟨false,464114668⟩,⟨false,465800106⟩⟩, ⟨⟨true,47810491⟩,⟨true,47594113⟩⟩,
        ⟨⟨false,5100307⟩,⟨false,5128020⟩⟩, ⟨⟨true,543553⟩,⟨true,539758⟩⟩,
        ⟨⟨false,58922⟩,⟨false,59714⟩⟩, ⟨⟨true,6613⟩,⟨true,6189⟩⟩,
        ⟨⟨false,561⟩,⟨false,954⟩⟩, ⟨⟨true,263⟩,⟨false,122⟩⟩], [
        ⟨⟨false,6230830651370⟩,⟨false,6233102199417⟩⟩,
        ⟨⟨true,483233389815⟩,⟨true,482585205118⟩⟩,
        ⟨⟨false,46748838126⟩,⟨false,46844280794⟩⟩, ⟨⟨true,4517652233⟩,⟨true,4504711281⟩⟩,
        ⟨⟨false,466675331⟩,⟨false,468368438⟩⟩, ⟨⟨true,48082668⟩,⟨true,47865198⟩⟩,
        ⟨⟨false,5129970⟩,⟨false,5157833⟩⟩, ⟨⟨true,546778⟩,⟨true,542964⟩⟩,
        ⟨⟨false,59280⟩,⟨false,60071⟩⟩, ⟨⟨true,6654⟩,⟨true,6225⟩⟩,
        ⟨⟨false,567⟩,⟨false,959⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,824633720832⟩,⟨true,814061493642⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,824633720832⟩,⟨true,814061493642⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z13B0
