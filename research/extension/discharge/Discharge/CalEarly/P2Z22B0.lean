import Discharge.CalEarly.P2Z22D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z22B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z22D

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

private def midA : Iv := ⟨⟨false,14628572076536⟩,⟨false,14630651617213⟩⟩
private def halfA : Iv := ⟨⟨false,3795252439734⟩,⟨false,3795300472244⟩⟩
private def midB : Iv := ⟨⟨false,22431061404422⟩,⟨false,22433257169167⟩⟩
private def halfB : Iv := ⟨⟨false,4007236888146⟩,⟨false,4007305079714⟩⟩
private def midDiff : Iv := ⟨⟨true,7802605551957⟩,⟨true,7802489327884⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3885979253000⟩,⟨true,3885919695833⟩⟩,
    ⟨⟨false,129392083911⟩,⟨false,129392515879⟩⟩, ⟨⟨false,815725448⟩,⟨false,815823537⟩⟩,
    ⟨⟨true,15747451⟩,⟨true,15746420⟩⟩, ⟨⟨true,771672⟩,⟨true,771604⟩⟩,
    ⟨⟨false,15040⟩,⟨false,15046⟩⟩, ⟨⟨false,811⟩,⟨false,814⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3885917487937⟩,⟨false,3885981493388⟩⟩,
    ⟨⟨false,131933546484⟩,⟨false,131934544758⟩⟩, ⟨⟨false,1168438620⟩,⟨false,1168536502⟩⟩,
    ⟨⟨true,13627507⟩,⟨true,13627367⟩⟩, ⟨⟨true,1037064⟩,⟨true,1036965⟩⟩,
    ⟨⟨false,10984⟩,⟨false,10989⟩⟩, ⟨⟨false,1337⟩,⟨false,1341⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1147339979255⟩,⟨false,1147664454554⟩⟩, [
        ⟨⟨false,1141183511615⟩,⟨false,1141511621158⟩⟩,
        ⟨⟨true,118042594055⟩,⟨true,117938623037⟩⟩,
        ⟨⟨false,12266085551⟩,⟨false,12284733209⟩⟩, ⟨⟨true,1286418121⟩,⟨true,1283589667⟩⟩,
        ⟨⟨false,135120594⟩,⟨false,135516728⟩⟩, ⟨⟨true,14357876⟩,⟨true,14304857⟩⟩,
        ⟨⟨false,1522616⟩,⟨false,1529538⟩⟩, ⟨⟨true,163800⟩,⟨true,162887⟩⟩,
        ⟨⟨false,17498⟩,⟨false,17639⟩⟩, ⟨⟨true,1927⟩,⟨true,1869⟩⟩,
        ⟨⟨false,179⟩,⟨false,230⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1147339979255⟩,⟨false,1147664454554⟩⟩,
        ⟨⟨true,118686921920⟩,⟨true,118582888194⟩⟩,
        ⟨⟨false,12333907907⟩,⟨false,12352611675⟩⟩, ⟨⟨true,1293609999⟩,⟨true,1290770056⟩⟩,
        ⟨⟨false,135884907⟩,⟨false,136282889⟩⟩, ⟨⟨true,14439920⟩,⟨true,14386632⟩⟩,
        ⟨⟨false,1531405⟩,⟨false,1538362⟩⟩, ⟨⟨true,164751⟩,⟨true,163835⟩⟩,
        ⟨⟨false,17599⟩,⟨false,17744⟩⟩, ⟨⟨true,1938⟩,⟨true,1879⟩⟩,
        ⟨⟨false,180⟩,⟨false,232⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1940660308215⟩,⟨false,1941158622193⟩⟩, [
        ⟨⟨false,1932270309995⟩,⟨false,1932774355844⟩⟩,
        ⟨⟨true,177100540731⟩,⟨true,176934482782⟩⟩,
        ⟨⟨false,16720090199⟩,⟨false,16747481635⟩⟩, ⟨⟨true,1627627226⟩,⟨true,1623794055⟩⟩,
        ⟨⟨false,161391183⟩,⟨false,161893014⟩⟩, ⟨⟨true,16417725⟩,⟨true,16354074⟩⟩,
        ⟨⟨false,1683941⟩,⟨false,1691925⟩⟩, ⟨⟨true,176726⟩,⟨true,175681⟩⟩,
        ⟨⟨false,18500⟩,⟨false,18697⟩⟩, ⟨⟨true,2035⟩,⟨true,1927⟩⟩,
        ⟨⟨false,165⟩,⟨false,264⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1940660308215⟩,⟨false,1941158622193⟩⟩,
        ⟨⟨true,177915484611⟩,⟨true,177749352616⟩⟩,
        ⟨⟨false,16801086975⟩,⟨false,16828549595⟩⟩, ⟨⟨true,1635849152⟩,⟨true,1632002141⟩⟩,
        ⟨⟨false,162236409⟩,⟨false,162740373⟩⟩, ⟨⟨true,16506222⟩,⟨true,16442277⟩⟩,
        ⟨⟨false,1693245⟩,⟨false,1701265⟩⟩, ⟨⟨true,177717⟩,⟨true,176669⟩⟩,
        ⟨⟨false,18607⟩,⟨false,18805⟩⟩, ⟨⟨true,2047⟩,⟨true,1937⟩⟩,
        ⟨⟨false,166⟩,⟨false,266⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2473136616963⟩,⟨false,2473718016364⟩⟩, [
        ⟨⟨false,2464173274805⟩,⟨false,2464761309420⟩⟩,
        ⟨⟨true,201395931059⟩,⟨true,201192807585⟩⟩,
        ⟨⟨false,17863422949⟩,⟨false,17894333495⟩⟩, ⟨⟨true,1683365172⟩,⟨true,1679265994⟩⟩,
        ⟨⟨false,164150278⟩,⟨false,164670569⟩⟩, ⟨⟨true,16559100⟩,⟨true,16494193⟩⟩,
        ⟨⟨false,1691166⟩,⟨false,1699266⟩⟩, ⟨⟨true,177133⟩,⟨true,176039⟩⟩,
        ⟨⟨false,18500⟩,⟨false,18745⟩⟩, ⟨⟨true,2067⟩,⟨true,1911⟩⟩,
        ⟨⟨false,149⟩,⟨false,296⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2473136616963⟩,⟨false,2473718016364⟩⟩,
        ⟨⟨true,202238698020⟩,⟨true,202035494407⟩⟩,
        ⟨⟨false,17945803307⟩,⟨false,17976788009⟩⟩, ⟨⟨true,1691657668⟩,⟨true,1687544353⟩⟩,
        ⟨⟨false,164999134⟩,⟨false,165521580⟩⟩, ⟨⟨true,16647787⟩,⟨true,16582587⟩⟩,
        ⟨⟨false,1700478⟩,⟨false,1708615⟩⟩, ⟨⟨true,178124⟩,⟨true,177027⟩⟩,
        ⟨⟨false,18607⟩,⟨false,18853⟩⟩, ⟨⟨true,2079⟩,⟨true,1921⟩⟩,
        ⟨⟨false,150⟩,⟨false,298⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2820070892503⟩,⟨false,2820684740785⟩⟩, [
        ⟨⟨false,2811048118767⟩,⟨false,2811668767356⟩⟩,
        ⟨⟨true,207122629559⟩,⟨true,206897097192⟩⟩,
        ⟨⟨false,17981637524⟩,⟨false,18013481849⟩⟩, ⟨⟨true,1686112688⟩,⟨true,1681980244⟩⟩,
        ⟨⟨false,164216212⟩,⟨false,164737683⟩⟩, ⟨⟨true,16560821⟩,⟨true,16495837⟩⟩,
        ⟨⟨false,1691189⟩,⟨false,1699337⟩⟩, ⟨⟨true,177165⟩,⟨true,176023⟩⟩,
        ⟨⟨false,18484⟩,⟨false,18777⟩⟩, ⟨⟨true,2099⟩,⟨true,1895⟩⟩,
        ⟨⟨false,133⟩,⟨false,328⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2820070892503⟩,⟨false,2820684740785⟩⟩,
        ⟨⟨true,207966763641⟩,⟨true,207741148175⟩⟩,
        ⟨⟨false,18064051025⟩,⟨false,18095969752⟩⟩, ⟨⟨true,1694406028⟩,⟨true,1690259442⟩⟩,
        ⟨⟨false,165065090⟩,⟨false,165588716⟩⟩, ⟨⟨true,16649508⟩,⟨true,16584231⟩⟩,
        ⟨⟨false,1700501⟩,⟨false,1708686⟩⟩, ⟨⟨true,178156⟩,⟨true,177011⟩⟩,
        ⟨⟨false,18591⟩,⟨false,18885⟩⟩, ⟨⟨true,2111⟩,⟨true,1905⟩⟩,
        ⟨⟨false,134⟩,⟨false,330⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3039490300622⟩,⟨false,3040125494384⟩⟩, [
        ⟨⟨false,3030441445847⟩,⟨false,3031083557581⟩⟩,
        ⟨⟨true,204305124684⟩,⟨true,204065694339⟩⟩,
        ⟨⟨false,18033479375⟩,⟨false,18065716471⟩⟩, ⟨⟨true,1685023294⟩,⟨true,1680878209⟩⟩,
        ⟨⟨false,164240794⟩,⟨false,164762714⟩⟩, ⟨⟨true,16560259⟩,⟨true,16495220⟩⟩,
        ⟨⟨false,1691184⟩,⟨false,1699380⟩⟩, ⟨⟨true,177181⟩,⟨true,175991⟩⟩,
        ⟨⟨false,18468⟩,⟨false,18809⟩⟩, ⟨⟨true,2115⟩,⟨true,1863⟩⟩,
        ⟨⟨false,117⟩,⟨false,360⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3039490300622⟩,⟨false,3040125494384⟩⟩,
        ⟨⟨true,205148709195⟩,⟨true,204909199041⟩⟩,
        ⟨⟨false,18115905249⟩,⟨false,18148216809⟩⟩, ⟨⟨true,1693316341⟩,⟨true,1689157112⟩⟩,
        ⟨⟨false,165089681⟩,⟨false,165613752⟩⟩, ⟨⟨true,16648945⟩,⟨true,16583614⟩⟩,
        ⟨⟨false,1700496⟩,⟨false,1708729⟩⟩, ⟨⟨true,178172⟩,⟨true,176979⟩⟩,
        ⟨⟨false,18575⟩,⟨false,18917⟩⟩, ⟨⟨true,2127⟩,⟨true,1873⟩⟩,
        ⟨⟨false,118⟩,⟨false,362⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3174194545605⟩,⟨false,3174853798532⟩⟩, [
        ⟨⟨false,3165019596044⟩,⟨false,3165686073898⟩⟩,
        ⟨⟨true,198602172596⟩,⟨true,198353863075⟩⟩,
        ⟨⟨false,18284888719⟩,⟨false,18317800396⟩⟩, ⟨⟨true,1673532041⟩,⟨true,1669340252⟩⟩,
        ⟨⟨false,164783097⟩,⟨false,165308175⟩⟩, ⟨⟨true,16533966⟩,⟨true,16468692⟩⟩,
        ⟨⟨false,1692471⟩,⟨false,1700720⟩⟩, ⟨⟨true,177139⟩,⟨true,175901⟩⟩,
        ⟨⟨false,18452⟩,⟨false,18841⟩⟩, ⟨⟨true,2131⟩,⟨true,1831⟩⟩,
        ⟨⟨false,101⟩,⟨false,392⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3174194545605⟩,⟨false,3174853798532⟩⟩,
        ⟨⟨true,199439992439⟩,⟨true,199191611250⟩⟩,
        ⟨⟨false,18367586777⟩,⟨false,18400572760⟩⟩, ⟨⟨true,1681811889⟩,⟨true,1677605924⟩⟩,
        ⟨⟨false,165632641⟩,⟨false,166159869⟩⟩, ⟨⟨true,16622618⟩,⟨true,16557055⟩⟩,
        ⟨⟨false,1701784⟩,⟨false,1710070⟩⟩, ⟨⟨true,178130⟩,⟨true,176889⟩⟩,
        ⟨⟨false,18559⟩,⟨false,18949⟩⟩, ⟨⟨true,2143⟩,⟨true,1841⟩⟩,
        ⟨⟨false,102⟩,⟨false,394⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3254469938560⟩,⟨false,3255150166941⟩⟩, [
        ⟨⟨false,3245083409026⟩,⟨false,3245771159608⟩⟩,
        ⟨⟨true,192830508522⟩,⟨true,192576403037⟩⟩,
        ⟨⟨false,18706787338⟩,⟨false,18740450364⟩⟩, ⟨⟨true,1642266204⟩,⟨true,1637997502⟩⟩,
        ⟨⟨false,167130659⟩,⟨false,167663556⟩⟩, ⟨⟨true,16355506⟩,⟨true,16289427⟩⟩,
        ⟨⟨false,1706181⟩,⟨false,1714540⟩⟩, ⟨⟨true,176094⟩,⟨true,174804⟩⟩,
        ⟨⟨false,18512⟩,⟨false,18949⟩⟩, ⟨⟨true,2146⟩,⟨true,1798⟩⟩, ⟨⟨false,85⟩,⟨false,424⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3254469938560⟩,⟨false,3255150166941⟩⟩,
        ⟨⟨true,193652649499⟩,⟨true,193398481045⟩⟩,
        ⟨⟨false,18790662854⟩,⟨false,18824400182⟩⟩, ⟨⟨true,1650456521⟩,⟨true,1646173571⟩⟩,
        ⟨⟨false,167987089⟩,⟨false,168522154⟩⟩, ⟨⟨true,16443623⟩,⟨true,16377253⟩⟩,
        ⟨⟨false,1715536⟩,⟨false,1723934⟩⟩, ⟨⟨true,177083⟩,⟨true,175787⟩⟩,
        ⟨⟨false,18619⟩,⟨false,19058⟩⟩, ⟨⟨true,2158⟩,⟨true,1808⟩⟩, ⟨⟨false,86⟩,⟨false,426⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3300908468656⟩,⟨false,3301604734263⟩⟩, [
        ⟨⟨false,3291279150220⟩,⟨false,3291983150802⟩⟩,
        ⟨⟨true,188119868651⟩,⟨true,187861939203⟩⟩,
        ⟨⟨false,19190508131⟩,⟨false,19224847203⟩⟩, ⟨⟨true,1592242906⟩,⟨true,1587877813⟩⟩,
        ⟨⟨false,172339823⟩,⟨false,172885352⟩⟩, ⟨⟨true,15809404⟩,⟨true,15741630⟩⟩,
        ⟨⟨false,1763800⟩,⟨false,1772398⟩⟩, ⟨⟨true,169997⟩,⟨true,168635⟩⟩,
        ⟨⟨false,19143⟩,⟨false,19630⟩⟩, ⟨⟨true,2099⟩,⟨true,1703⟩⟩, ⟨⟨false,70⟩,⟨false,457⟩⟩,
        ⟨⟨true,208⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3300908468656⟩,⟨false,3301604734263⟩⟩,
        ⟨⟨true,188916902401⟩,⟨true,188658915972⟩⟩,
        ⟨⟨false,19276998297⟩,⟨false,19311412310⟩⟩, ⟨⟨true,1600159073⟩,⟨true,1595779544⟩⟩,
        ⟨⟨false,173225187⟩,⟨false,173772920⟩⟩, ⟨⟨true,15894448⟩,⟨true,15826377⟩⟩,
        ⟨⟨false,1773481⟩,⟨false,1782123⟩⟩, ⟨⟨true,170949⟩,⟨true,169582⟩⟩,
        ⟨⟨false,19253⟩,⟨false,19745⟩⟩, ⟨⟨true,2111⟩,⟨true,1713⟩⟩, ⟨⟨false,71⟩,⟨false,459⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩, ⟨⟨true,192⟩,⟨false,192⟩⟩,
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
    ⟨true, ⟨⟨false,3072014810705⟩,⟨false,3073315438622⟩⟩, [
        ⟨⟨false,3054711439100⟩,⟨false,3056019382263⟩⟩,
        ⟨⟨true,323857495201⟩,⟨true,323500932415⟩⟩,
        ⟨⟨false,34468164743⟩,⟨false,34530904696⟩⟩, ⟨⟨true,3703610787⟩,⟨true,3694071046⟩⟩,
        ⟨⟨false,398135711⟩,⟨false,399485060⟩⟩, ⟨⟨true,43322989⟩,⟨true,43140012⟩⟩,
        ⟨⟨false,4698179⟩,⟨false,4722348⟩⟩, ⟨⟨true,517254⟩,⟨true,514093⟩⟩,
        ⟨⟨false,56494⟩,⟨false,56927⟩⟩, ⟨⟨true,6307⟩,⟨true,6218⟩⟩,
        ⟨⟨false,667⟩,⟨false,722⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3072014810705⟩,⟨false,3073315438622⟩⟩,
        ⟨⟨true,325712644843⟩,⟨true,325355451316⟩⟩,
        ⟨⟨false,34668045315⟩,⟨false,34731014129⟩⟩, ⟨⟨true,3725312675⟩,⟨true,3715729791⟩⟩,
        ⟨⟨false,400494545⟩,⟨false,401850690⟩⟩, ⟨⟨true,43582101⟩,⟨true,43398142⟩⟩,
        ⟨⟨false,4726550⟩,⟨false,4750862⟩⟩, ⟨⟨true,520405⟩,⟨true,517227⟩⟩,
        ⟨⟨false,56842⟩,⟨false,57276⟩⟩, ⟨⟨true,6347⟩,⟨true,6257⟩⟩,
        ⟨⟨false,672⟩,⟨false,726⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4688389646203⟩,⟨false,4690259783405⟩⟩, [
        ⟨⟨false,4666261804227⟩,⟨false,4668142917803⟩⟩,
        ⟨⟨true,447796641509⟩,⟨true,447280175499⟩⟩,
        ⟨⟨false,44087301675⟩,⟨false,44172230961⟩⟩, ⟨⟨true,4461981753⟩,⟨true,4449872333⟩⟩,
        ⟨⟨false,458132286⟩,⟨false,459755938⟩⟩, ⟨⟨true,48158716⟩,⟨true,47947713⟩⟩,
        ⟨⟨false,5086748⟩,⟨false,5113730⟩⟩, ⟨⟨true,549196⟩,⟨true,545731⟩⟩,
        ⟨⟨false,59071⟩,⟨false,59568⟩⟩, ⟨⟨true,6547⟩,⟨true,6408⟩⟩,
        ⟨⟨false,663⟩,⟨false,767⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4688389646203⟩,⟨false,4690259783405⟩⟩,
        ⟨⟨true,450031002229⟩,⟨true,449513775639⟩⟩,
        ⟨⟨false,44317275073⟩,⟨false,44402478819⟩⟩, ⟨⟨true,4486101798⟩,⟨true,4473942584⟩⟩,
        ⟨⟨false,460686036⟩,⟨false,462317278⟩⟩, ⟨⟨true,48433793⟩,⟨true,48221717⟩⟩,
        ⟨⟨false,5116423⟩,⟨false,5143555⟩⟩, ⟨⟨true,552455⟩,⟨true,548972⟩⟩,
        ⟨⟨false,59428⟩,⟨false,59925⟩⟩, ⟨⟨true,6588⟩,⟨true,6448⟩⟩,
        ⟨⟨false,668⟩,⟨false,771⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5511158167957⟩,⟨false,5513260350418⟩⟩, [
        ⟨⟨false,5488073675998⟩,⟨false,5490188133507⟩⟩,
        ⟨⟨true,486852491398⟩,⟨true,486265358489⟩⟩,
        ⟨⟨false,45994715905⟩,⟨false,46086344569⟩⟩, ⟨⟨true,4558366716⟩,⟨true,4545741944⟩⟩,
        ⟨⟨false,463062435⟩,⟨false,464722631⟩⟩, ⟨⟨true,48419661⟩,⟨true,48206144⟩⟩,
        ⟨⟨false,5100497⟩,⟨false,5127677⟩⟩, ⟨⟨true,549972⟩,⟨true,546452⟩⟩,
        ⟨⟨false,59091⟩,⟨false,59636⟩⟩, ⟨⟨true,6579⟩,⟨true,6392⟩⟩,
        ⟨⟨false,647⟩,⟨false,799⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5511158167957⟩,⟨false,5513260350418⟩⟩,
        ⟨⟨true,489134961684⟩,⟨true,488547041154⟩⟩,
        ⟨⟨false,46227162003⟩,⟨false,46319071594⟩⟩, ⟨⟨true,4582617007⟩,⟨true,4569941821⟩⟩,
        ⟨⟨false,465623088⟩,⟨false,467290921⟩⟩, ⟨⟨true,48695115⟩,⟨true,48480518⟩⟩,
        ⟨⟨false,5130191⟩,⟨false,5157524⟩⟩, ⟨⟨true,553231⟩,⟨true,549695⟩⟩,
        ⟨⟨false,59448⟩,⟨false,59993⟩⟩, ⟨⟨true,6620⟩,⟨true,6432⟩⟩,
        ⟨⟨false,652⟩,⟨false,803⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5916321356639⟩,⟨false,5918509618685⟩⟩, [
        ⟨⟨false,5893157735665⟩,⟨false,5895358471447⟩⟩,
        ⟨⟨true,494092956321⟩,⟨true,493474665827⟩⟩,
        ⟨⟨false,46152080755⟩,⟨false,46245050452⟩⟩, ⟨⟨true,4562187708⟩,⟨true,4549513331⟩⟩,
        ⟨⟨false,463157657⟩,⟨false,464819654⟩⟩, ⟨⟨true,48422232⟩,⟨true,48208613⟩⟩,
        ⟨⟨false,5100544⟩,⟨false,5127772⟩⟩, ⟨⟨true,550004⟩,⟨true,546436⟩⟩,
        ⟨⟨false,59075⟩,⟨false,59668⟩⟩, ⟨⟨true,6611⟩,⟨true,6376⟩⟩,
        ⟨⟨false,631⟩,⟨false,831⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩], [
        ⟨⟨false,5916321356639⟩,⟨false,5918509618685⟩⟩,
        ⟨⟨true,496377327492⟩,⟨true,495758244407⟩⟩,
        ⟨⟨false,46384574730⟩,⟨false,46477825738⟩⟩, ⟨⟨true,4586439269⟩,⟨true,4573714458⟩⟩,
        ⟨⟨false,465718343⟩,⟨false,467387977⟩⟩, ⟨⟨true,48697686⟩,⟨true,48482988⟩⟩,
        ⟨⟨false,5130238⟩,⟨false,5157619⟩⟩, ⟨⟨true,553263⟩,⟨true,549679⟩⟩,
        ⟨⟨false,59432⟩,⟨false,60025⟩⟩, ⟨⟨true,6652⟩,⟨true,6416⟩⟩,
        ⟨⟨false,636⟩,⟨false,835⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6109332613793⟩,⟨false,6111563075499⟩⟩, [
        ⟨⟨false,6086147802189⟩,⟨false,6088390852454⟩⟩,
        ⟨⟨true,491769362933⟩,⟨true,491137116807⟩⟩,
        ⟨⟨false,46194170917⟩,⟨false,46287483230⟩⟩, ⟨⟨true,4561309473⟩,⟨true,4548624465⟩⟩,
        ⟨⟨false,463177436⟩,⟨false,464839809⟩⟩, ⟨⟨true,48421784⟩,⟨true,48208113⟩⟩,
        ⟨⟨false,5100536⟩,⟨false,5127812⟩⟩, ⟨⟨true,550021⟩,⟨true,546405⟩⟩,
        ⟨⟨false,59059⟩,⟨false,59700⟩⟩, ⟨⟨true,6628⟩,⟨true,6345⟩⟩,
        ⟨⟨false,615⟩,⟨false,863⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6109332613793⟩,⟨false,6111563075499⟩⟩,
        ⟨⟨true,494053290960⟩,⟨true,493420254870⟩⟩,
        ⟨⟨false,46426674878⟩,⟨false,46520268502⟩⟩, ⟨⟨true,4585560800⟩,⟨true,4572825357⟩⟩,
        ⟨⟨false,465738127⟩,⟨false,467408137⟩⟩, ⟨⟨true,48697238⟩,⟨true,48482487⟩⟩,
        ⟨⟨false,5130230⟩,⟨false,5157659⟩⟩, ⟨⟨true,553280⟩,⟨true,549648⟩⟩,
        ⟨⟨false,59416⟩,⟨false,60057⟩⟩, ⟨⟨true,6669⟩,⟨true,6385⟩⟩,
        ⟨⟨false,620⟩,⟨false,867⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6198279518642⟩,⟨false,6200538645433⟩⟩, [
        ⟨⟨false,6175011935592⟩,⟨false,6177283879856⟩⟩,
        ⟨⟨true,488017783280⟩,⟨true,487379104962⟩⟩,
        ⟨⟨false,46359143485⟩,⟨false,46452959910⟩⟩, ⟨⟨true,4553772048⟩,⟨true,4541054922⟩⟩,
        ⟨⟨false,463533740⟩,⟨false,465198254⟩⟩, ⟨⟨true,48404448⟩,⟨true,48190610⟩⟩,
        ⟨⟨false,5101380⟩,⟨false,5128710⟩⟩, ⟨⟨true,550001⟩,⟨true,546335⟩⟩,
        ⟨⟨false,59043⟩,⟨false,59732⟩⟩, ⟨⟨true,6644⟩,⟨true,6313⟩⟩,
        ⟨⟨false,599⟩,⟨false,895⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6198279518642⟩,⟨false,6200538645433⟩⟩,
        ⟨⟨true,490297929954⟩,⟨true,489658466550⟩⟩,
        ⟨⟨false,46591826291⟩,⟨false,46685923932⟩⟩, ⟨⟨true,4578014665⟩,⟨true,4565247091⟩⟩,
        ⟨⟨false,466094865⟩,⟨false,467767015⟩⟩, ⟨⟨true,48679880⟩,⟨true,48464959⟩⟩,
        ⟨⟨false,5131074⟩,⟨false,5158559⟩⟩, ⟨⟨true,553259⟩,⟨true,549578⟩⟩,
        ⟨⟨false,59400⟩,⟨false,60089⟩⟩, ⟨⟨true,6685⟩,⟨true,6353⟩⟩,
        ⟨⟨false,604⟩,⟨false,899⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6237934269943⟩,⟨false,6240210361528⟩⟩, [
        ⟨⟨false,6214560501353⟩,⟨false,6216849571336⟩⟩,
        ⟨⟨true,485144475191⟩,⟨true,484502722738⟩⟩,
        ⟨⟨false,46570844555⟩,⟨false,46665078366⟩⟩, ⟨⟨true,4537952857⟩,⟨true,4525191929⟩⟩,
        ⟨⟨false,464732146⟩,⟨false,466400883⟩⟩, ⟨⟨true,48312483⟩,⟨true,48098200⟩⟩,
        ⟨⟨false,5108508⟩,⟨false,5135918⟩⟩, ⟨⟨true,549462⟩,⟨true,545748⟩⟩,
        ⟨⟨false,59063⟩,⟨false,59800⟩⟩, ⟨⟨true,6660⟩,⟨true,6281⟩⟩,
        ⟨⟨false,583⟩,⟨false,927⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6237934269943⟩,⟨false,6240210361528⟩⟩,
        ⟨⟨true,487416687431⟩,⟨true,486774154611⟩⟩,
        ⟨⟨false,46804128463⟩,⟨false,46898643599⟩⟩, ⟨⟨true,4562149332⟩,⟨true,4549337913⟩⟩,
        ⟨⟨false,467296858⟩,⟨false,468973236⟩⟩, ⟨⟨true,48587637⟩,⟨true,48372266⟩⟩,
        ⟨⟨false,5138221⟩,⟨false,5165789⟩⟩, ⟨⟨true,552720⟩,⟨true,548987⟩⟩,
        ⟨⟨false,59420⟩,⟨false,60157⟩⟩, ⟨⟨true,6701⟩,⟨true,6321⟩⟩,
        ⟨⟨false,588⟩,⟨false,931⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6255037404327⟩,⟨false,6257322650591⟩⟩, [
        ⟨⟨false,6231571804289⟩,⟨false,6233870109940⟩⟩,
        ⟨⟨true,483386599654⟩,⟨true,482743164183⟩⟩,
        ⟨⟨false,46753780355⟩,⟨false,46848291174⟩⟩, ⟨⟨true,4518779543⟩,⟨true,4505977552⟩⟩,
        ⟨⟨false,466756069⟩,⟨false,468430325⟩⟩, ⟨⟨true,48097343⟩,⟨true,47882328⟩⟩,
        ⟨⟨false,5131515⟩,⟨false,5159059⟩⟩, ⟨⟨true,547004⟩,⟨true,543231⟩⟩,
        ⟨⟨false,59310⟩,⟨false,60095⟩⟩, ⟨⟨true,6656⟩,⟨true,6229⟩⟩,
        ⟨⟨false,567⟩,⟨false,959⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6255037404327⟩,⟨false,6257322650591⟩⟩,
        ⟨⟨true,485649186252⟩,⟨true,485004973883⟩⟩,
        ⟨⟨false,46988080302⟩,⟨false,47082872830⟩⟩, ⟨⟨true,4542867999⟩,⟨true,4530015424⟩⟩,
        ⟨⟨false,469332344⟩,⟨false,471014258⟩⟩, ⟨⟨true,48371250⟩,⟨true,48155149⟩⟩,
        ⟨⟨false,5161365⟩,⟨false,5189064⟩⟩, ⟨⟨true,550248⟩,⟨true,546455⟩⟩,
        ⟨⟨false,59667⟩,⟨false,60453⟩⟩, ⟨⟨true,6697⟩,⟨true,6269⟩⟩,
        ⟨⟨false,572⟩,⟨false,963⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,634333631409⟩,⟨true,623761404219⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,634333631409⟩,⟨true,623761404219⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z22B0
