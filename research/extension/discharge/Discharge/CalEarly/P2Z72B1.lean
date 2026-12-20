import Discharge.CalEarly.P2Z72D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z72B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z72D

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

private def midA : Iv := ⟨⟨false,14838426918828⟩,⟨false,14840505993789⟩⟩
private def halfA : Iv := ⟨⟨false,3800061237260⟩,⟨false,3800109159081⟩⟩
private def midB : Iv := ⟨⟨false,22652579052474⟩,⟨false,22654774153944⟩⟩
private def halfB : Iv := ⟨⟨false,4014090896381⟩,⟨false,4014159001079⟩⟩
private def midDiff : Iv := ⟨⟨true,7814268160157⟩,⟨true,7814152133643⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3892020554604⟩,⟨true,3891958241159⟩⟩,
    ⟨⟨false,129434733704⟩,⟨false,129435163128⟩⟩, ⟨⟨false,825618519⟩,⟨false,825716562⟩⟩,
    ⟨⟨true,15645102⟩,⟨true,15644075⟩⟩, ⟨⟨true,778077⟩,⟨true,778008⟩⟩,
    ⟨⟨false,14868⟩,⟨false,14874⟩⟩, ⟨⟨false,820⟩,⟨false,824⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3891959374317⟩,⟨false,3892019453903⟩⟩,
    ⟨⟨false,132033305334⟩,⟨false,132034300830⟩⟩, ⟨⟨false,1178307255⟩,⟨false,1178405094⟩⟩,
    ⟨⟨true,13615127⟩,⟨true,13614990⟩⟩, ⟨⟨true,1046450⟩,⟨true,1046352⟩⟩,
    ⟨⟨false,10905⟩,⟨false,10910⟩⟩, ⟨⟨false,1359⟩,⟨false,1363⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1176223478875⟩,⟨false,1176558644603⟩⟩, [
        ⟨⟨false,1169899796027⟩,⟨false,1170238964566⟩⟩,
        ⟨⟨true,121131702660⟩,⟨true,121021704030⟩⟩,
        ⟨⟨false,12598582601⟩,⟨false,12618390546⟩⟩, ⟨⟨true,1322615522⟩,⟨true,1319607014⟩⟩,
        ⟨⟨false,139039039⟩,⟨false,139460606⟩⟩, ⟨⟨true,14789384⟩,⟨true,14732941⟩⟩,
        ⟨⟨false,1569574⟩,⟨false,1576938⟩⟩, ⟨⟨true,169025⟩,⟨true,168060⟩⟩,
        ⟨⟨false,18066⟩,⟨false,18220⟩⟩, ⟨⟨true,1991⟩,⟨true,1931⟩⟩,
        ⟨⟨false,187⟩,⟨false,238⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩], [
        ⟨⟨false,1176223478875⟩,⟨false,1176558644603⟩⟩,
        ⟨⟨true,121794132939⟩,⟨true,121684081756⟩⟩,
        ⟨⟨false,12668375407⟩,⟨false,12688241530⟩⟩, ⟨⟨true,1330023234⟩,⟨true,1327002668⟩⟩,
        ⟨⟨false,139826963⟩,⟨false,140250480⟩⟩, ⟨⟨true,14874038⟩,⟨true,14817321⟩⟩,
        ⟨⟨false,1578651⟩,⟨false,1586057⟩⟩, ⟨⟨true,170008⟩,⟨true,169042⟩⟩,
        ⟨⟨false,18175⟩,⟨false,18324⟩⟩, ⟨⟨true,2002⟩,⟨true,1944⟩⟩,
        ⟨⟨false,188⟩,⟨false,239⟩⟩, ⟨⟨true,49⟩,⟨true,0⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1983896527464⟩,⟨false,1984410424078⟩⟩, [
        ⟨⟨false,1975292986751⟩,⟨false,1975813162474⟩⟩,
        ⟨⟨true,181337187562⟩,⟨true,181161692055⟩⟩,
        ⟨⟨false,17144660495⟩,⟨false,17173711772⟩⟩, ⟨⟨true,1671339653⟩,⟨true,1667268663⟩⟩,
        ⟨⟨false,165917471⟩,⟨false,166450803⟩⟩, ⟨⟨true,16899688⟩,⟨true,16832010⟩⟩,
        ⟨⟨false,1735010⟩,⟨false,1743498⟩⟩, ⟨⟨true,182297⟩,⟨true,181192⟩⟩,
        ⟨⟨false,19097⟩,⟨false,19308⟩⟩, ⟨⟨true,2100⟩,⟨true,1991⟩⟩,
        ⟨⟨false,173⟩,⟨false,272⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩], [
        ⟨⟨false,1983896527464⟩,⟨false,1984410424078⟩⟩,
        ⟨⟨true,182173981091⟩,⟨true,181998425901⟩⟩,
        ⟨⟨false,17227933452⟩,⟨false,17257058429⟩⟩, ⟨⟨true,1679802585⟩,⟨true,1675717084⟩⟩,
        ⟨⟨false,166788376⟩,⟨false,167323959⟩⟩, ⟨⟨true,16990973⟩,⟨true,16922987⟩⟩,
        ⟨⟨false,1744618⟩,⟨false,1753148⟩⟩, ⟨⟨true,183322⟩,⟨true,182218⟩⟩,
        ⟨⟨false,19210⟩,⟨false,19414⟩⟩, ⟨⟨true,2111⟩,⟨true,2004⟩⟩,
        ⟨⟨false,174⟩,⟨false,273⟩⟩, ⟨⟨true,81⟩,⟨false,16⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2522220769004⟩,⟨false,2522819840051⟩⟩, [
        ⟨⟨false,2513035285576⟩,⟨false,2513641608218⟩⟩,
        ⟨⟨true,205949740060⟩,⟨true,205735284491⟩⟩,
        ⟨⟨false,18305019492⟩,⟨false,18337768630⟩⟩, ⟨⟨true,1728016053⟩,⟨true,1723665739⟩⟩,
        ⟨⟨false,168727255⟩,⟨false,169279955⟩⟩, ⟨⟨true,17043927⟩,⟨true,16974930⟩⟩,
        ⟨⟨false,1742391⟩,⟨false,1750997⟩⟩, ⟨⟨true,182713⟩,⟨true,181558⟩⟩,
        ⟨⟨false,19097⟩,⟨false,19356⟩⟩, ⟨⟨true,2132⟩,⟨true,1975⟩⟩,
        ⟨⟨false,157⟩,⟨false,304⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩], [
        ⟨⟨false,2522220769004⟩,⟨false,2522819840051⟩⟩,
        ⟨⟨true,206814822363⟩,⟨true,206600302126⟩⟩,
        ⟨⟨false,18389701599⟩,⟨false,18422527460⟩⟩, ⟨⟨true,1736550977⟩,⟨true,1732185843⟩⟩,
        ⟨⟨false,169601871⟩,⟨false,170156846⟩⟩, ⟨⟨true,17135409⟩,⟨true,17066101⟩⟩,
        ⟨⟨false,1752010⟩,⟨false,1760659⟩⟩, ⟨⟨true,183740⟩,⟨true,182584⟩⟩,
        ⟨⟨false,19210⟩,⟨false,19462⟩⟩, ⟨⟨true,2143⟩,⟨true,1988⟩⟩,
        ⟨⟨false,158⟩,⟨false,305⟩⟩, ⟨⟨true,113⟩,⟨false,32⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2870489789180⟩,⟨false,2871122203894⟩⟩, [
        ⟨⟨false,2861244143948⟩,⟨false,2861883990898⟩⟩,
        ⟨⟨true,211728654862⟩,⟨true,211490765462⟩⟩,
        ⟨⟨false,18424659413⟩,⟨false,18458380859⟩⟩, ⟨⟨true,1730805155⟩,⟨true,1726420231⟩⟩,
        ⟨⟨false,168794342⟩,⟨false,169348267⟩⟩, ⟨⟨true,17045683⟩,⟨true,16976606⟩⟩,
        ⟨⟨false,1742414⟩,⟨false,1751069⟩⟩, ⟨⟨true,182745⟩,⟨true,181542⟩⟩,
        ⟨⟨false,19081⟩,⟨false,19388⟩⟩, ⟨⟨true,2164⟩,⟨true,1959⟩⟩,
        ⟨⟨false,141⟩,⟨false,336⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩], [
        ⟨⟨false,2870489789180⟩,⟨false,2871122203894⟩⟩,
        ⟨⟨true,212595124704⟩,⟨true,212357167767⟩⟩,
        ⟨⟨false,18509375248⟩,⟨false,18543173667⟩⟩, ⟨⟨true,1739340941⟩,⟨true,1734941188⟩⟩,
        ⟨⟨false,169668980⟩,⟨false,170225179⟩⟩, ⟨⟨true,17137166⟩,⟨true,17067777⟩⟩,
        ⟨⟨false,1752033⟩,⟨false,1760732⟩⟩, ⟨⟨true,183772⟩,⟨true,182568⟩⟩,
        ⟨⟨false,19194⟩,⟨false,19494⟩⟩, ⟨⟨true,2175⟩,⟨true,1972⟩⟩,
        ⟨⟨false,142⟩,⟨false,337⟩⟩, ⟨⟨true,145⟩,⟨false,48⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3089182345539⟩,⟨false,3089836534253⟩⟩, [
        ⟨⟨false,3079910913084⟩,⟨false,3080572657643⟩⟩,
        ⟨⟨true,208937403343⟩,⟨true,208685087061⟩⟩,
        ⟨⟨false,18475902425⟩,⟨false,18510027369⟩⟩, ⟨⟨true,1729730726⟩,⟨true,1725332918⟩⟩,
        ⟨⟨false,168818536⟩,⟨false,169372914⟩⟩, ⟨⟨true,17045131⟩,⟨true,16975998⟩⟩,
        ⟨⟨false,1742408⟩,⟨false,1751112⟩⟩, ⟨⟨true,182761⟩,⟨true,181510⟩⟩,
        ⟨⟨false,19065⟩,⟨false,19420⟩⟩, ⟨⟨true,2180⟩,⟨true,1927⟩⟩,
        ⟨⟨false,125⟩,⟨false,368⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩], [
        ⟨⟨false,3089182345539⟩,⟨false,3089836534253⟩⟩,
        ⟨⟨true,209803331027⟩,⟨true,209550950519⟩⟩,
        ⟨⟨false,18560630441⟩,⟨false,18594832418⟩⟩, ⟨⟨true,1738266226⟩,⟨true,1733853585⟩⟩,
        ⟨⟨false,169693183⟩,⟨false,170249833⟩⟩, ⟨⟨true,17136613⟩,⟨true,17067169⟩⟩,
        ⟨⟨false,1752027⟩,⟨false,1760775⟩⟩, ⟨⟨true,183788⟩,⟨true,182536⟩⟩,
        ⟨⟨false,19178⟩,⟨false,19526⟩⟩, ⟨⟨true,2191⟩,⟨true,1940⟩⟩,
        ⟨⟨false,126⟩,⟨false,369⟩⟩, ⟨⟨true,161⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3222472743996⟩,⟨false,3223151084627⟩⟩, [
        ⟨⟨false,3213076894993⟩,⟨false,3213763109368⟩⟩,
        ⟨⟨true,203303057279⟩,⟨true,203041613016⟩⟩,
        ⟨⟨false,18723936016⟩,⟨false,18758756458⟩⟩, ⟨⟨true,1718408238⟩,⟨true,1713962524⟩⟩,
        ⟨⟨false,169352258⟩,⟨false,169909852⟩⟩, ⟨⟨true,17019282⟩,⟨true,16949912⟩⟩,
        ⟨⟨false,1743668⟩,⟨false,1752432⟩⟩, ⟨⟨true,182720⟩,⟨true,181420⟩⟩,
        ⟨⟨false,19049⟩,⟨false,19452⟩⟩, ⟨⟨true,2196⟩,⟨true,1895⟩⟩,
        ⟨⟨false,109⟩,⟨false,400⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩], [
        ⟨⟨false,3222472743996⟩,⟨false,3223151084627⟩⟩,
        ⟨⟨true,204163304346⟩,⟨true,203901804177⟩⟩,
        ⟨⟨false,18808931934⟩,⟨false,18843829254⟩⟩, ⟨⟨true,1726930761⟩,⟨true,1722470184⟩⟩,
        ⟨⟨false,170227548⟩,⟨false,170787419⟩⟩, ⟨⟨true,17110730⟩,⟨true,17041050⟩⟩,
        ⟨⟨false,1753289⟩,⟨false,1762095⟩⟩, ⟨⟨true,183747⟩,⟨true,182446⟩⟩,
        ⟨⟨false,19162⟩,⟨false,19558⟩⟩, ⟨⟨true,2207⟩,⟨true,1908⟩⟩,
        ⟨⟨false,110⟩,⟨false,401⟩⟩, ⟨⟨true,177⟩,⟨false,112⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3301327155003⟩,⟨false,3302026328531⟩⟩, [
        ⟨⟨false,3291723749914⟩,⟨false,3292431103485⟩⟩,
        ⟨⟨true,197637622618⟩,⟨true,197370287490⟩⟩,
        ⟨⟨false,19137782040⟩,⟨false,19173369279⟩⟩, ⟨⟨true,1687759451⟩,⟨true,1683235107⟩⟩,
        ⟨⟨false,171652047⟩,⟨false,172217609⟩⟩, ⟨⟨true,16844557⟩,⟨true,16774374⟩⟩,
        ⟨⟨false,1757084⟩,⟨false,1765958⟩⟩, ⟨⟨true,181700⟩,⟨true,180344⟩⟩,
        ⟨⟨false,19108⟩,⟨false,19559⟩⟩, ⟨⟨true,2211⟩,⟨true,1862⟩⟩, ⟨⟨false,93⟩,⟨false,432⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩], [
        ⟨⟨false,3301327155003⟩,⟨false,3302026328531⟩⟩,
        ⟨⟨true,198482499233⟩,⟨true,198215117196⟩⟩,
        ⟨⟨false,19223931530⟩,⟨false,19259595644⟩⟩, ⟨⟨true,1696194305⟩,⟨true,1691655037⟩⟩,
        ⟨⟨false,172534077⟩,⟨false,173101931⟩⟩, ⟨⟨true,16935480⟩,⟨true,16864983⟩⟩,
        ⟨⟨false,1766747⟩,⟨false,1775664⟩⟩, ⟨⟨true,182725⟩,⟨true,181369⟩⟩,
        ⟨⟨false,19221⟩,⟨false,19665⟩⟩, ⟨⟨true,2222⟩,⟨true,1875⟩⟩, ⟨⟨false,94⟩,⟨false,433⟩⟩,
        ⟨⟨true,193⟩,⟨false,144⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3346608084065⟩,⟨false,3347323040577⟩⟩, [
        ⟨⟨false,3336768094039⟩,⟨false,3337491449497⟩⟩,
        ⟨⟨true,193046001342⟩,⟨true,192774824850⟩⟩,
        ⟨⟨false,19609119765⟩,⟨false,19645389481⟩⟩, ⟨⟨true,1639032863⟩,⟨true,1634410926⟩⟩,
        ⟨⟨false,176724568⟩,⟨false,177302936⟩⟩, ⟨⟨true,16312940⟩,⟨true,16241045⟩⟩,
        ⟨⟨false,1813155⟩,⟨false,1822274⟩⟩, ⟨⟨true,175767⟩,⟨true,174341⟩⟩,
        ⟨⟨false,19720⟩,⟨false,20222⟩⟩, ⟨⟨true,2165⟩,⟨true,1767⟩⟩, ⟨⟨false,78⟩,⟨false,465⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩], [
        ⟨⟨false,3346608084065⟩,⟨false,3347323040577⟩⟩,
        ⟨⟨true,193866420292⟩,⟨true,193595203489⟩⟩,
        ⟨⟨false,19697815435⟩,⟨false,19734162662⟩⟩, ⟨⟨true,1647200825⟩,⟨true,1642563779⟩⟩,
        ⟨⟨false,177634756⟩,⟨false,178215451⟩⟩, ⟨⟨true,16400873⟩,⟨true,16328659⟩⟩,
        ⟨⟨false,1823139⟩,⟨false,1832303⟩⟩, ⟨⟨true,176758⟩,⟨true,175329⟩⟩,
        ⟨⟨false,19838⟩,⟨false,20330⟩⟩, ⟨⟨true,2175⟩,⟨true,1780⟩⟩, ⟨⟨false,79⟩,⟨false,466⟩⟩,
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
    ⟨true, ⟨⟨false,3165316648353⟩,⟨false,3166670243047⟩⟩, [
        ⟨⟨false,3147474859005⟩,⟨false,3148834673485⟩⟩,
        ⟨⟨true,333815110601⟩,⟨true,333457087241⟩⟩,
        ⟨⟨false,35543003598⟩,⟨false,35605548965⟩⟩, ⟨⟨true,3820248534⟩,⟨true,3810758568⟩⟩,
        ⟨⟨false,410871254⟩,⟨false,412213067⟩⟩, ⟨⟨true,44719047⟩,⟨true,44537020⟩⟩,
        ⟨⟨false,4852148⟩,⟨false,4876214⟩⟩, ⟨⟨true,534290⟩,⟨true,531139⟩⟩,
        ⟨⟨false,58389⟩,⟨false,58825⟩⟩, ⟨⟨true,6517⟩,⟨true,6429⟩⟩,
        ⟨⟨false,690⟩,⟨false,747⟩⟩, ⟨⟨true,105⟩,⟨true,55⟩⟩], [
        ⟨⟨false,3165316648353⟩,⟨false,3166670243047⟩⟩,
        ⟨⟨true,335728816474⟩,⟨true,335370062494⟩⟩,
        ⟨⟨false,35749264681⟩,⟨false,35812048245⟩⟩, ⟨⟨true,3842651285⟩,⟨true,3833117259⟩⟩,
        ⟨⟨false,413307240⟩,⟨false,414655942⟩⟩, ⟨⟨true,44986714⟩,⟨true,44803693⟩⟩,
        ⟨⟨false,4881473⟩,⟨false,4905676⟩⟩, ⟨⟨true,537547⟩,⟨true,534378⟩⟩,
        ⟨⟨false,58745⟩,⟨false,59183⟩⟩, ⟨⟨true,6558⟩,⟨true,6472⟩⟩,
        ⟨⟨false,695⟩,⟨false,750⟩⟩, ⟨⟨true,105⟩,⟨true,56⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4817087234351⟩,⟨false,4819029877317⟩⟩, [
        ⟨⟨false,4794312370329⟩,⟨false,4796264482100⟩⟩,
        ⟨⟨true,460506876063⟩,⟨true,459990521511⟩⟩,
        ⟨⟨false,45379574222⟩,⟨false,45463984161⟩⟩, ⟨⟨true,4595928701⟩,⟨true,4583907891⟩⟩,
        ⟨⟨false,472265429⟩,⟨false,473877607⟩⟩, ⟨⟨true,49667997⟩,⟨true,49458310⟩⟩,
        ⟨⟨false,5250021⟩,⟨false,5276874⟩⟩, ⟨⟨true,566995⟩,⟨true,563543⟩⟩,
        ⟨⟨false,61029⟩,⟨false,61532⟩⟩, ⟨⟨true,6764⟩,⟨true,6623⟩⟩,
        ⟨⟨false,686⟩,⟨false,792⟩⟩, ⟨⟨true,137⟩,⟨true,39⟩⟩], [
        ⟨⟨false,4817087234351⟩,⟨false,4819029877317⟩⟩,
        ⟨⟨true,462808483853⟩,⟨true,462291244215⟩⟩,
        ⟨⟨false,45616626390⟩,⟨false,45701321570⟩⟩, ⟨⟨true,4620806452⟩,⟨true,4608734841⟩⟩,
        ⟨⟨false,474900979⟩,⟨false,476520850⟩⟩, ⟨⟨true,49952014⟩,⟨true,49741245⟩⟩,
        ⟨⟨false,5280679⟩,⟨false,5307677⟩⟩, ⟨⟨true,570365⟩,⟨true,566893⟩⟩,
        ⟨⟨false,61392⟩,⟨false,61901⟩⟩, ⟨⟨true,6805⟩,⟨true,6667⟩⟩,
        ⟨⟨false,692⟩,⟨false,795⟩⟩, ⟨⟨true,137⟩,⟨true,40⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5650864355387⟩,⟨false,5653045741144⟩⟩, [
        ⟨⟨false,5627119803798⟩,⟨false,5629311822772⟩⟩,
        ⟨⟨true,500090149449⟩,⟨true,499504840753⟩⟩,
        ⟨⟨false,47313264744⟩,⟨false,47404205642⟩⟩, ⟨⟨true,4693641001⟩,⟨true,4681116934⟩⟩,
        ⟨⟨false,477265333⟩,⟨false,478913270⟩⟩, ⟨⟨true,49932589⟩,⟨true,49720437⟩⟩,
        ⟨⟨false,5263968⟩,⟨false,5291014⟩⟩, ⟨⟨true,567781⟩,⟨true,564276⟩⟩,
        ⟨⟨false,61049⟩,⟨false,61600⟩⟩, ⟨⟨true,6796⟩,⟨true,6607⟩⟩,
        ⟨⟨false,670⟩,⟨false,824⟩⟩, ⟨⟨true,169⟩,⟨true,23⟩⟩], [
        ⟨⟨false,5650864355387⟩,⟨false,5653045741144⟩⟩,
        ⟨⟨true,502440536240⟩,⟨true,501854310860⟩⟩,
        ⟨⟨false,47552824252⟩,⟨false,47644056996⟩⟩, ⟨⟨true,4718650839⟩,⟨true,4706075346⟩⟩,
        ⟨⟨false,479907886⟩,⟨false,481563562⟩⟩, ⟨⟨true,50216987⟩,⟨true,50003749⟩⟩,
        ⟨⟨false,5294649⟩,⟨false,5321842⟩⟩, ⟨⟨true,571151⟩,⟨true,567628⟩⟩,
        ⟨⟨false,61412⟩,⟨false,61969⟩⟩, ⟨⟨true,6837⟩,⟨true,6651⟩⟩,
        ⟨⟨false,676⟩,⟨false,827⟩⟩, ⟨⟨true,169⟩,⟨true,24⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6057980018067⟩,⟨false,6060249666876⟩⟩, [
        ⟨⟨false,6034156048501⟩,⟨false,6036436502454⟩⟩,
        ⟨⟨true,507359769248⟩,⟨true,506744500175⟩⟩,
        ⟨⟨false,47471255294⟩,⟨false,47563495029⟩⟩, ⟨⟨true,4697474119⟩,⟨true,4684901817⟩⟩,
        ⟨⟨false,477360847⟩,⟨false,479010541⟩⟩, ⟨⟨true,49935162⟩,⟨true,49722912⟩⟩,
        ⟨⟨false,5264015⟩,⟨false,5291109⟩⟩, ⟨⟨true,567813⟩,⟨true,564260⟩⟩,
        ⟨⟨false,61033⟩,⟨false,61632⟩⟩, ⟨⟨true,6828⟩,⟨true,6591⟩⟩,
        ⟨⟨false,654⟩,⟨false,856⟩⟩, ⟨⟨true,201⟩,⟨true,7⟩⟩], [
        ⟨⟨false,6057980018067⟩,⟨false,6060249666876⟩⟩,
        ⟨⟨true,509712063502⟩,⟨true,509095872424⟩⟩,
        ⟨⟨false,47710862815⟩,⟨false,47803394781⟩⟩, ⟨⟨true,4722485231⟩,⟨true,4709861479⟩⟩,
        ⟨⟨false,480003432⟩,⟨false,481660868⟩⟩, ⟨⟨true,50219563⟩,⟨true,50006225⟩⟩,
        ⟨⟨false,5294696⟩,⟨false,5321937⟩⟩, ⟨⟨true,571183⟩,⟨true,567612⟩⟩,
        ⟨⟨false,61396⟩,⟨false,62001⟩⟩, ⟨⟨true,6869⟩,⟨true,6635⟩⟩,
        ⟨⟨false,660⟩,⟨false,859⟩⟩, ⟨⟨true,201⟩,⟨true,8⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6250261226894⟩,⟨false,6252573771798⟩⟩, [
        ⟨⟨false,6226416063891⟩,⟨false,6228739520695⟩⟩,
        ⟨⟨true,505037988852⟩,⟨true,504409476914⟩⟩,
        ⟨⟨false,47513367868⟩,⟨false,47605932734⟩⟩, ⟨⟨true,4696593749⟩,⟨true,4684011282⟩⟩,
        ⟨⟨false,477380717⟩,⟨false,479030770⟩⟩, ⟨⟨true,49934711⟩,⟨true,49722408⟩⟩,
        ⟨⟨false,5264007⟩,⟨false,5291149⟩⟩, ⟨⟨true,567830⟩,⟨true,564229⟩⟩,
        ⟨⟨false,61017⟩,⟨false,61664⟩⟩, ⟨⟨true,6845⟩,⟨true,6560⟩⟩,
        ⟨⟨false,638⟩,⟨false,888⟩⟩, ⟨⟨true,218⟩,⟨false,24⟩⟩], [
        ⟨⟨false,6250261226894⟩,⟨false,6252573771798⟩⟩,
        ⟨⟨true,507389839050⟩,⟨true,506760407649⟩⟩,
        ⟨⟨false,47752985411⟩,⟨false,47845842512⟩⟩, ⟨⟨true,4721604623⟩,⟨true,4708970705⟩⟩,
        ⟨⟨false,480023307⟩,⟨false,481681104⟩⟩, ⟨⟨true,50219112⟩,⟨true,50005721⟩⟩,
        ⟨⟨false,5294688⟩,⟨false,5321977⟩⟩, ⟨⟨true,571200⟩,⟨true,567581⟩⟩,
        ⟨⟨false,61380⟩,⟨false,62033⟩⟩, ⟨⟨true,6886⟩,⟨true,6604⟩⟩,
        ⟨⟨false,644⟩,⟨false,891⟩⟩, ⟨⟨true,218⟩,⟨false,23⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6338103224263⟩,⟨false,6340444510733⟩⟩, [
        ⟨⟨false,6314176102447⟩,⟨false,6316528514252⟩⟩,
        ⟨⟨true,501327690672⟩,⟨true,500693138534⟩⟩,
        ⟨⟨false,47676746936⟩,⟨false,47769784624⟩⟩, ⟨⟨true,4689119251⟩,⟨true,4676506722⟩⟩,
        ⟨⟨false,477734511⟩,⟨false,479386579⟩⟩, ⟨⟨true,49917476⟩,⟨true,49705013⟩⟩,
        ⟨⟨false,5264848⟩,⟨false,5292042⟩⟩, ⟨⟨true,567810⟩,⟨true,564159⟩⟩,
        ⟨⟨false,61001⟩,⟨false,61696⟩⟩, ⟨⟨true,6861⟩,⟨true,6528⟩⟩,
        ⟨⟨false,622⟩,⟨false,920⟩⟩, ⟨⟨true,234⟩,⟨false,56⟩⟩], [
        ⟨⟨false,6338103224263⟩,⟨false,6340444510733⟩⟩,
        ⟨⟨true,503675791690⟩,⟨true,503040324603⟩⟩,
        ⟨⟨false,47916542033⟩,⟨false,48009871862⟩⟩, ⟨⟨true,4714121461⟩,⟨true,4701457482⟩⟩,
        ⟨⟨false,480377532⟩,⟨false,482037346⟩⟩, ⟨⟨true,50201856⟩,⟨true,49988301⟩⟩,
        ⟨⟨false,5295529⟩,⟨false,5322872⟩⟩, ⟨⟨true,571180⟩,⟨true,567511⟩⟩,
        ⟨⟨false,61364⟩,⟨false,62065⟩⟩, ⟨⟨true,6902⟩,⟨true,6572⟩⟩,
        ⟨⟨false,628⟩,⟨false,923⟩⟩, ⟨⟨true,234⟩,⟨false,55⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6376921354252⟩,⟨false,6379279457331⟩⟩, [
        ⟨⟨false,6352890049736⟩,⟨false,6355259425776⟩⟩,
        ⟨⟨true,498511637593⟩,⟨true,497874212820⟩⟩,
        ⟨⟨false,47884474701⟩,⟨false,47977901577⟩⟩, ⟨⟨true,4673578832⟩,⟨true,4660925495⟩⟩,
        ⟨⟨false,478913166⟩,⟨false,480569167⟩⟩, ⟨⟨true,49826923⟩,⟨true,49614043⟩⟩,
        ⟨⟨false,5271873⟩,⟨false,5299146⟩⟩, ⟨⟨true,567278⟩,⟨true,563576⟩⟩,
        ⟨⟨false,61020⟩,⟨false,61764⟩⟩, ⟨⟨true,6877⟩,⟨true,6496⟩⟩,
        ⟨⟨false,606⟩,⟨false,952⟩⟩, ⟨⟨true,250⟩,⟨false,88⟩⟩], [
        ⟨⟨false,6376921354252⟩,⟨false,6379279457331⟩⟩,
        ⟨⟨true,500851944726⟩,⟨true,500213609247⟩⟩,
        ⟨⟨false,48124860937⟩,⟨false,48218580062⟩⟩, ⟨⟨true,4698535612⟩,⟨true,4685830785⟩⟩,
        ⟨⟨false,481559726⟩,⟨false,483223475⟩⟩, ⟨⟨true,50111025⟩,⟨true,49897052⟩⟩,
        ⟨⟨false,5302576⟩,⟨false,5329999⟩⟩, ⟨⟨true,570645⟩,⟨true,566926⟩⟩,
        ⟨⟨false,61383⟩,⟨false,62133⟩⟩, ⟨⟨true,6918⟩,⟨true,6540⟩⟩,
        ⟨⟨false,612⟩,⟨false,955⟩⟩, ⟨⟨true,250⟩,⟨false,87⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6393514700001⟩,⟨false,6395881782599⟩⟩, [
        ⟨⟨false,6369394108384⟩,⟨false,6371772536285⟩⟩,
        ⟨⟨true,496804263165⟩,⟨true,496165257030⟩⟩,
        ⟨⟨false,48062353539⟩,⟨false,48156037191⟩⟩, ⟨⟨true,4654914867⟩,⟨true,4642223484⟩⟩,
        ⟨⟨false,480885498⟩,⟨false,482546613⟩⟩, ⟨⟨true,49617035⟩,⟨true,49403481⟩⟩,
        ⟨⟨false,5294343⟩,⟨false,5321743⟩⟩, ⟨⟨true,564876⟩,⟨true,561116⟩⟩,
        ⟨⟨false,61259⟩,⟨false,62053⟩⟩, ⟨⟨true,6873⟩,⟨true,6444⟩⟩,
        ⟨⟨false,590⟩,⟨false,984⟩⟩, ⟨⟨true,266⟩,⟨false,120⟩⟩], [
        ⟨⟨false,6393514700001⟩,⟨false,6395881782599⟩⟩,
        ⟨⟨true,499135200951⟩,⟨true,498495287166⟩⟩,
        ⟨⟨false,48303729850⟩,⟨false,48397706130⟩⟩, ⟨⟨true,4679766272⟩,⟨true,4667023311⟩⟩,
        ⟨⟨false,483543349⟩,⟨false,485212228⟩⟩, ⟨⟨true,49899920⟩,⟨true,49685269⟩⟩,
        ⟨⟨false,5325178⟩,⟨false,5352727⟩⟩, ⟨⟨true,568230⟩,⟨true,564451⟩⟩,
        ⟨⟨false,61626⟩,⟨false,62426⟩⟩, ⟨⟨true,6914⟩,⟨true,6488⟩⟩,
        ⟨⟨false,596⟩,⟨false,987⟩⟩, ⟨⟨true,266⟩,⟨false,119⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,433461314796⟩,⟨false,444033541986⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,433461314796⟩,⟨false,444033541986⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z72B1
