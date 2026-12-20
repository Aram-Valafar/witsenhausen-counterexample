import Discharge.CalEarly.P2Z35D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z35B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z35D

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

private def midA : Iv := ⟨⟨false,14682569165273⟩,⟨false,14684648033264⟩⟩
private def halfA : Iv := ⟨⟨false,3796484418002⟩,⟨false,3796532290641⟩⟩
private def midB : Iv := ⟨⟨false,22488050215534⟩,⟨false,22490245022267⟩⟩
private def halfB : Iv := ⟨⟨false,4008996632253⟩,⟨false,4009064698365⟩⟩
private def midDiff : Iv := ⟨⟨true,7805596989004⟩,⟨true,7805481050259⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3887529112967⟩,⟨true,3887469420638⟩⟩,
    ⟨⟨false,129402927414⟩,⟨false,129403355712⟩⟩, ⟨⟨false,818274716⟩,⟨false,818372739⟩⟩,
    ⟨⟨true,15720889⟩,⟨true,15719863⟩⟩, ⟨⟨true,773322⟩,⟨true,773254⟩⟩,
    ⟨⟨false,14995⟩,⟨false,15001⟩⟩, ⟨⟨false,813⟩,⟨false,817⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3887468192565⟩,⟨false,3887530373519⟩⟩,
    ⟨⟨false,131959078187⟩,⟨false,131960072450⟩⟩, ⟨⟨false,1170976771⟩,⟨false,1171074591⟩⟩,
    ⟨⟨true,13624105⟩,⟨true,13623970⟩⟩, ⟨⟨true,1039465⟩,⟨true,1039367⟩⟩,
    ⟨⟨false,10964⟩,⟨false,10968⟩⟩, ⟨⟨false,1343⟩,⟨false,1347⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1154694520593⟩,⟨false,1155021572732⟩⟩, [
        ⟨⟨false,1148497215352⟩,⟨false,1148827933111⟩⟩,
        ⟨⟨true,118812508125⟩,⟨true,118707637488⟩⟩,
        ⟨⟨false,12347415208⟩,⟨false,12366226999⟩⟩, ⟨⟨true,1295092827⟩,⟨true,1292239268⟩⟩,
        ⟨⟨false,136045464⟩,⟨false,136445128⟩⟩, ⟨⟨true,14457751⟩,⟨true,14404259⟩⟩,
        ⟨⟨false,1533351⟩,⟨false,1540334⟩⟩, ⟨⟨true,164971⟩,⟨true,164052⟩⟩,
        ⟨⟨false,17623⟩,⟨false,17765⟩⟩, ⟨⟨true,1940⟩,⟨true,1882⟩⟩,
        ⟨⟨false,182⟩,⟨false,232⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1154694520593⟩,⟨false,1155021572732⟩⟩,
        ⟨⟨true,119461179832⟩,⟨true,119356245911⟩⟩,
        ⟨⟨false,12415701982⟩,⟨false,12434570377⟩⟩, ⟨⟨true,1302334720⟩,⟨true,1299469575⟩⟩,
        ⟨⟨false,136815168⟩,⟨false,137216697⟩⟩, ⟨⟨true,14540385⟩,⟨true,14486615⟩⟩,
        ⟨⟨false,1542207⟩,⟨false,1549229⟩⟩, ⟨⟨true,165932⟩,⟨true,165010⟩⟩,
        ⟨⟨false,17726⟩,⟨false,17872⟩⟩, ⟨⟨true,1953⟩,⟨true,1895⟩⟩,
        ⟨⟨false,184⟩,⟨false,234⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1951678755911⟩,⟨false,1952180822933⟩⟩, [
        ⟨⟨false,1943236956949⟩,⟨false,1943744801363⟩⟩,
        ⟨⟨true,178151896927⟩,⟨true,177984498593⟩⟩,
        ⟨⟨false,16823266635⟩,⟨false,16850884667⟩⟩, ⟨⟨true,1638024733⟩,⟨true,1634159245⟩⟩,
        ⟨⟨false,162452041⟩,⟨false,162958158⟩⟩, ⟨⟨true,16528545⟩,⟨true,16464351⟩⟩,
        ⟨⟨false,1695554⟩,⟨false,1703605⟩⟩, ⟨⟨true,177968⟩,⟨true,176918⟩⟩,
        ⟨⟨false,18632⟩,⟨false,18828⟩⟩, ⟨⟨true,2049⟩,⟨true,1941⟩⟩,
        ⟨⟨false,168⟩,⟨false,266⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1951678755911⟩,⟨false,1952180822933⟩⟩,
        ⟨⟨true,178972045656⟩,⟨true,178804572614⟩⟩,
        ⟨⟨false,16904796065⟩,⟨false,16932485886⟩⟩, ⟨⟨true,1646302150⟩,⟨true,1642422706⟩⟩,
        ⟨⟨false,163303093⟩,⟨false,163811373⟩⟩, ⟨⟨true,16617673⟩,⟨true,16553167⟩⟩,
        ⟨⟨false,1704926⟩,⟨false,1713022⟩⟩, ⟨⟨true,178970⟩,⟨true,177919⟩⟩,
        ⟨⟨false,18739⟩,⟨false,18938⟩⟩, ⟨⟨true,2062⟩,⟨true,1954⟩⟩,
        ⟨⟨false,170⟩,⟨false,268⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2485651692817⟩,⟨false,2486237349704⟩⟩, [
        ⟨⟨false,2476634701411⟩,⟨false,2477227043641⟩⟩,
        ⟨⟨true,202520771904⟩,⟨true,202316106539⟩⟩,
        ⟨⟨false,17970279838⟩,⟨false,18001435938⟩⟩, ⟨⟨true,1693952929⟩,⟨true,1689819994⟩⟩,
        ⟨⟨false,165221003⟩,⟨false,165745676⟩⟩, ⟨⟨true,16670450⟩,⟨true,16604995⟩⟩,
        ⟨⟨false,1702806⟩,⟨false,1710973⟩⟩, ⟨⟨true,178378⟩,⟨true,177276⟩⟩,
        ⟨⟨false,18632⟩,⟨false,18876⟩⟩, ⟨⟨true,2081⟩,⟨true,1925⟩⟩,
        ⟨⟨false,152⟩,⟨false,298⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2485651692817⟩,⟨false,2486237349704⟩⟩,
        ⟨⟨true,203368838552⟩,⟨true,203164092369⟩⟩,
        ⟨⟨false,18053197808⟩,⟨false,18084428677⟩⟩, ⟨⟨true,1702301178⟩,⟨true,1698153991⟩⟩,
        ⟨⟨false,166075701⟩,⟨false,166602563⟩⟩, ⟨⟨true,16759770⟩,⟨true,16694004⟩⟩,
        ⟨⟨false,1712187⟩,⟨false,1720399⟩⟩, ⟨⟨true,179380⟩,⟨true,178277⟩⟩,
        ⟨⟨false,18739⟩,⟨false,18986⟩⟩, ⟨⟨true,2094⟩,⟨true,1938⟩⟩,
        ⟨⟨false,154⟩,⟨false,300⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2832928366854⟩,⟨false,2833546694621⟩⟩, [
        ⟨⟨false,2823851838997⟩,⟨false,2824477017964⟩⟩,
        ⟨⟨true,208255890094⟩,⟨true,208028735021⟩⟩,
        ⟨⟨false,18088701745⟩,⟨false,18120794858⟩⟩, ⟨⟨true,1696705945⟩,⟨true,1692539638⟩⟩,
        ⟨⟨false,165287080⟩,⟨false,165812938⟩⟩, ⟨⟨true,16672176⟩,⟨true,16606642⟩⟩,
        ⟨⟨false,1702829⟩,⟨false,1711044⟩⟩, ⟨⟨true,178410⟩,⟨true,177260⟩⟩,
        ⟨⟨false,18616⟩,⟨false,18908⟩⟩, ⟨⟨true,2113⟩,⟨true,1909⟩⟩,
        ⟨⟨false,136⟩,⟨false,330⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2832928366854⟩,⟨false,2833546694621⟩⟩,
        ⟨⟨true,209105326591⟩,⟨true,208878087733⟩⟩,
        ⟨⟨false,18171652937⟩,⟨false,18203821056⟩⟩, ⟨⟨true,1705055047⟩,⟨true,1700874471⟩⟩,
        ⟨⟨false,166141801⟩,⟨false,166669849⟩⟩, ⟨⟨true,16761496⟩,⟨true,16695652⟩⟩,
        ⟨⟨false,1712210⟩,⟨false,1720470⟩⟩, ⟨⟨true,179412⟩,⟨true,178261⟩⟩,
        ⟨⟨false,18723⟩,⟨false,19018⟩⟩, ⟨⟨true,2126⟩,⟨true,1922⟩⟩,
        ⟨⟨false,138⟩,⟨false,332⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3052160664837⟩,⟨false,3052800444346⟩⟩, [
        ⟨⟨false,3043058092864⟩,⟨false,3043704841493⟩⟩,
        ⟨⟨true,205442016740⟩,⟨true,205200941972⟩⟩,
        ⟨⟨false,18140469449⟩,⟨false,18172955461⟩⟩, ⟨⟨true,1695618201⟩,⟨true,1691439255⟩⟩,
        ⟨⟨false,165311625⟩,⟨false,165837928⟩⟩, ⟨⟨true,16671615⟩,⟨true,16606025⟩⟩,
        ⟨⟨false,1702824⟩,⟨false,1711087⟩⟩, ⟨⟨true,178426⟩,⟨true,177228⟩⟩,
        ⟨⟨false,18600⟩,⟨false,18940⟩⟩, ⟨⟨true,2129⟩,⟨true,1877⟩⟩,
        ⟨⟨false,120⟩,⟨false,362⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3052160664837⟩,⟨false,3052800444346⟩⟩,
        ⟨⟨true,206290904498⟩,⟨true,206049749224⟩⟩,
        ⟨⟨false,18223432998⟩,⟨false,18255994070⟩⟩, ⟨⟨true,1703967010⟩,⟨true,1699773793⟩⟩,
        ⟨⟨false,166166352⟩,⟨false,166694845⟩⟩, ⟨⟨true,16760935⟩,⟨true,16695035⟩⟩,
        ⟨⟨false,1712205⟩,⟨false,1720513⟩⟩, ⟨⟨true,179428⟩,⟨true,178229⟩⟩,
        ⟨⟨false,18707⟩,⟨false,19050⟩⟩, ⟨⟨true,2142⟩,⟨true,1890⟩⟩,
        ⟨⟨false,122⟩,⟨false,364⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3186500095875⟩,⟨false,3187163951516⟩⟩, [
        ⟨⟨false,3177271784338⟩,⟨false,3177942916049⟩⟩,
        ⟨⟨true,199754865472⟩,⟨true,199504917460⟩⟩,
        ⟨⟨false,18391168886⟩,⟨false,18424329178⟩⟩, ⟨⟨true,1684159840⟩,⟨true,1679934251⟩⟩,
        ⟨⟨false,165852365⟩,⟨false,166381819⟩⟩, ⟨⟨true,16645398⟩,⟨true,16579573⟩⟩,
        ⟨⟨false,1704105⟩,⟨false,1712423⟩⟩, ⟨⟨true,178384⟩,⟨true,177138⟩⟩,
        ⟨⟨false,18584⟩,⟨false,18972⟩⟩, ⟨⟨true,2145⟩,⟨true,1845⟩⟩,
        ⟨⟨false,104⟩,⟨false,394⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3186500095875⟩,⟨false,3187163951516⟩⟩,
        ⟨⟨true,200598005039⟩,⟨true,200347984653⟩⟩,
        ⟨⟨false,18474403834⟩,⟨false,18507639034⟩⟩, ⟨⟨true,1692495495⟩,⟨true,1688255594⟩⟩,
        ⟨⟨false,166707745⟩,⟨false,167239391⟩⟩, ⟨⟨true,16734683⟩,⟨true,16668551⟩⟩,
        ⟨⟨false,1713488⟩,⟨false,1721850⟩⟩, ⟨⟨true,179386⟩,⟨true,178139⟩⟩,
        ⟨⟨false,18691⟩,⟨false,19082⟩⟩, ⟨⟨true,2158⟩,⟨true,1858⟩⟩,
        ⟨⟨false,106⟩,⟨false,396⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3266407868907⟩,⟨false,3267092656191⟩⟩, [
        ⟨⟨false,3256968940079⟩,⟨false,3257661300128⟩⟩,
        ⟨⟨true,194009562090⟩,⟨true,193753835531⟩⟩,
        ⟨⟨false,18811146292⟩,⟨false,18845056078⟩⟩, ⟨⟨true,1653035859⟩,⟨true,1648733538⟩⟩,
        ⟨⟨false,168189323⟩,⟨false,168726578⟩⟩, ⟨⟨true,16467738⟩,⟨true,16401113⟩⟩,
        ⟨⟨false,1717757⟩,⟨false,1726183⟩⟩, ⟨⟨true,177345⟩,⟨true,176045⟩⟩,
        ⟨⟨false,18644⟩,⟨false,19080⟩⟩, ⟨⟨true,2160⟩,⟨true,1812⟩⟩, ⟨⟨false,88⟩,⟨false,426⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3266407868907⟩,⟨false,3267092656191⟩⟩,
        ⟨⟨true,194837093884⟩,⟨true,194581303611⟩⟩,
        ⟨⟨false,18895553383⟩,⟨false,18929538077⟩⟩, ⟨⟨true,1661282384⟩,⟨true,1656965687⟩⟩,
        ⟨⟨false,169051564⟩,⟨false,169591017⟩⟩, ⟨⟨true,16556491⟩,⟨true,16489555⟩⟩,
        ⟨⟨false,1727178⟩,⟨false,1735651⟩⟩, ⟨⟨true,178344⟩,⟨true,177042⟩⟩,
        ⟨⟨false,18751⟩,⟨false,19190⟩⟩, ⟨⟨true,2173⟩,⟨true,1825⟩⟩, ⟨⟨false,90⟩,⟨false,428⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3312546112255⟩,⟨false,3313246865119⟩⟩, [
        ⟨⟨false,3302865940140⟩,⟨false,3303574477760⟩⟩,
        ⟨⟨true,189329154233⟩,⟨true,189069623820⟩⟩,
        ⟨⟨false,19291786400⟩,⟨false,19326369072⟩⟩, ⟨⟨true,1603328642⟩,⟨true,1598930340⟩⟩,
        ⟨⟨false,173365841⟩,⟨false,173915675⟩⟩, ⟨⟨true,15925028⟩,⟨true,15856718⟩⟩,
        ⟨⟨false,1775018⟩,⟨false,1783685⟩⟩, ⟨⟨true,171284⟩,⟨true,169913⟩⟩,
        ⟨⟨false,19271⟩,⟨false,19758⟩⟩, ⟨⟨true,2113⟩,⟨true,1717⟩⟩, ⟨⟨false,73⟩,⟨false,459⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3312546112255⟩,⟨false,3313246865119⟩⟩,
        ⟨⟨true,190131737382⟩,⟨true,189872149218⟩⟩,
        ⟨⟨false,19378791759⟩,⟨false,19413449982⟩⟩, ⟨⟨true,1611302717⟩,⟨true,1606889861⟩⟩,
        ⟨⟨false,174256837⟩,⟨false,174808905⟩⟩, ⟨⟨true,16010729⟩,⟨true,15942099⟩⟩,
        ⟨⟨false,1784765⟩,⟨false,1793483⟩⟩, ⟨⟨true,172249⟩,⟨true,170875⟩⟩,
        ⟨⟨false,19382⟩,⟨false,19871⟩⟩, ⟨⟨true,2126⟩,⟨true,1730⟩⟩, ⟨⟨false,75⟩,⟨false,461⟩⟩,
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
    ⟨true, ⟨⟨false,3095718349119⟩,⟨false,3097031884277⟩⟩, [
        ⟨⟨false,3078273797665⟩,⟨false,3079594133502⟩⟩,
        ⟨⟨true,326428178137⟩,⟨true,326073573572⟩⟩,
        ⟨⟨false,34750441203⟩,⟨false,34812652963⟩⟩, ⟨⟨true,3734642599⟩,⟨true,3725190563⟩⟩,
        ⟨⟨false,401582140⟩,⟨false,402919036⟩⟩, ⟨⟨true,43704698⟩,⟨true,43523362⟩⟩,
        ⟨⟨false,4740990⟩,⟨false,4764962⟩⟩, ⟨⟨true,522029⟩,⟨true,518895⟩⟩,
        ⟨⟨false,57032⟩,⟨false,57463⟩⟩, ⟨⟨true,6368⟩,⟨true,6282⟩⟩,
        ⟨⟨false,674⟩,⟨false,727⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3095718349119⟩,⟨false,3097031884277⟩⟩,
        ⟨⟨true,328298932550⟩,⟨true,327943659258⟩⟩,
        ⟨⟨false,34952046027⟩,⟨false,35014489063⟩⟩, ⟨⟨true,3756536405⟩,⟨true,3747041121⟩⟩,
        ⟨⟨false,403962399⟩,⟨false,405306088⟩⟩, ⟨⟨true,43966209⟩,⟨true,43783892⟩⟩,
        ⟨⟨false,4769638⟩,⟨false,4793741⟩⟩, ⟨⟨true,525209⟩,⟨true,522057⟩⟩,
        ⟨⟨false,57386⟩,⟨false,57819⟩⟩, ⟨⟨true,6408⟩,⟨true,6318⟩⟩,
        ⟨⟨false,677⟩,⟨false,734⟩⟩, ⟨⟨true,103⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4721112998464⟩,⟨false,4723000812225⟩⟩, [
        ⟨⟨false,4698814612490⟩,⟨false,4700712692380⟩⟩,
        ⟨⟨true,451090589497⟩,⟨true,450577692511⟩⟩,
        ⟨⟨false,44428534342⟩,⟨false,44512671621⟩⟩, ⟨⟨true,4497817787⟩,⟨true,4485826621⟩⟩,
        ⟨⟨false,461978259⟩,⟨false,463586340⟩⟩, ⟨⟨true,48573383⟩,⟨true,48364312⟩⟩,
        ⟨⟨false,5132345⟩,⟨false,5159101⟩⟩, ⟨⟨true,554202⟩,⟨true,550765⟩⟩,
        ⟨⟨false,59630⟩,⟨false,60124⟩⟩, ⟨⟨true,6610⟩,⟨true,6473⟩⟩,
        ⟨⟨false,670⟩,⟨false,772⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4721112998464⟩,⟨false,4723000812225⟩⟩,
        ⟨⟨true,453342973817⟩,⟨true,452829268417⟩⟩,
        ⟨⟨false,44660431140⟩,⟨false,44744845682⟩⟩, ⟨⟨true,4522146335⟩,⟨true,4510105258⟩⟩,
        ⟨⟨false,464554825⟩,⟨false,466170491⟩⟩, ⟨⟨true,48850973⟩,⟨true,48640841⟩⟩,
        ⟨⟨false,5162304⟩,⟨false,5189204⟩⟩, ⟨⟨true,557491⟩,⟨true,554038⟩⟩,
        ⟨⟨false,59991⟩,⟨false,60489⟩⟩, ⟨⟨true,6651⟩,⟨true,6509⟩⟩,
        ⟨⟨false,673⟩,⟨false,779⟩⟩, ⟨⟨true,135⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5546695379079⟩,⟨false,5548816883535⟩⟩, [
        ⟨⟨false,5523436477104⟩,⟨false,5525569483585⟩⟩,
        ⟨⟨true,490292456235⟩,⟨true,489709941185⟩⟩,
        ⟨⟨false,46343787233⟩,⟨false,46434524662⟩⟩, ⟨⟨true,4594620442⟩,⟨true,4582121003⟩⟩,
        ⟨⟨false,466931766⟩,⟨false,468575921⟩⟩, ⟨⟨true,48835601⟩,⟨true,48624041⟩⟩,
        ⟨⟨false,5146167⟩,⟨false,5173117⟩⟩, ⟨⟨true,554983⟩,⟨true,551491⟩⟩,
        ⟨⟨false,59650⟩,⟨false,60192⟩⟩, ⟨⟨true,6642⟩,⟨true,6457⟩⟩,
        ⟨⟨false,654⟩,⟨false,804⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5546695379079⟩,⟨false,5548816883535⟩⟩,
        ⟨⟨true,492593161841⟩,⟨true,492009809456⟩⟩,
        ⟨⟨false,46578168284⟩,⟨false,46669189479⟩⟩, ⟨⟨true,4619079878⟩,⟨true,4606529912⟩⟩,
        ⟨⟨false,469515265⟩,⟨false,471167067⟩⟩, ⟨⟨true,49113567⟩,⟨true,48900944⟩⟩,
        ⟨⟨false,5176148⟩,⟨false,5203242⟩⟩, ⟨⟨true,558273⟩,⟨true,554766⟩⟩,
        ⟨⟨false,60011⟩,⟨false,60557⟩⟩, ⟨⟨true,6683⟩,⟨true,6493⟩⟩,
        ⟨⟨false,657⟩,⟨false,811⟩⟩, ⟨⟨true,167⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5952359057776⟩,⟨false,5954567188659⟩⟩, [
        ⟨⟨false,5929020853834⟩,⟨false,5931240673419⟩⟩,
        ⟨⟨true,497545931900⟩,⟨true,496932866091⟩⟩,
        ⟨⟨false,46501520290⟩,⟨false,46593578038⟩⟩, ⟨⟨true,4598451050⟩,⟨true,4585902654⟩⟩,
        ⟨⟨false,467027281⟩,⟨false,468673217⟩⟩, ⟨⟨true,48838180⟩,⟨true,48626520⟩⟩,
        ⟨⟨false,5146214⟩,⟨false,5173212⟩⟩, ⟨⟨true,555015⟩,⟨true,551475⟩⟩,
        ⟨⟨false,59634⟩,⟨false,60224⟩⟩, ⟨⟨true,6674⟩,⟨true,6441⟩⟩,
        ⟨⟨false,638⟩,⟨false,836⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩], [
        ⟨⟨false,5952359057776⟩,⟨false,5954567188659⟩⟩,
        ⟨⟨true,499848543434⟩,⟨true,499234635171⟩⟩,
        ⟨⟨false,46735949356⟩,⟨false,46828291255⟩⟩, ⟨⟨true,4622911758⟩,⟨true,4610312817⟩⟩,
        ⟨⟨false,469610813⟩,⟨false,471264397⟩⟩, ⟨⟨true,49116146⟩,⟨true,48903424⟩⟩,
        ⟨⟨false,5176195⟩,⟨false,5203337⟩⟩, ⟨⟨true,558305⟩,⟨true,554750⟩⟩,
        ⟨⟨false,59995⟩,⟨false,60589⟩⟩, ⟨⟨true,6715⟩,⟨true,6477⟩⟩,
        ⟨⟨false,641⟩,⟨false,843⟩⟩, ⟨⟨true,199⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6145182387263⟩,⟨false,6147432892434⟩⟩, [
        ⟨⟨false,6121823025628⟩,⟨false,6124085330362⟩⟩,
        ⟨⟨true,495225439825⟩,⟨true,494598744904⟩⟩,
        ⟨⟨false,46543552640⟩,⟨false,46635944828⟩⟩, ⟨⟨true,4597573993⟩,⟨true,4585015194⟩⟩,
        ⟨⟨false,467047034⟩,⟨false,468693340⟩⟩, ⟨⟨true,48837732⟩,⟨true,48626020⟩⟩,
        ⟨⟨false,5146206⟩,⟨false,5173252⟩⟩, ⟨⟨true,555032⟩,⟨true,551444⟩⟩,
        ⟨⟨false,59618⟩,⟨false,60256⟩⟩, ⟨⟨true,6691⟩,⟨true,6410⟩⟩,
        ⟨⟨false,622⟩,⟨false,868⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6145182387263⟩,⟨false,6147432892434⟩⟩,
        ⟨⟨true,497527608881⟩,⟨true,496900074091⟩⟩,
        ⟨⟨false,46777991674⟩,⟨false,46870668014⟩⟩, ⟨⟨true,4622034465⟩,⟨true,4609425120⟩⟩,
        ⟨⟨false,469630573⟩,⟨false,471284525⟩⟩, ⟨⟨true,49115698⟩,⟨true,48902924⟩⟩,
        ⟨⟨false,5176187⟩,⟨false,5203377⟩⟩, ⟨⟨true,558322⟩,⟨true,554719⟩⟩,
        ⟨⟨false,59979⟩,⟨false,60621⟩⟩, ⟨⟨true,6732⟩,⟨true,6446⟩⟩,
        ⟨⟨false,625⟩,⟨false,875⟩⟩, ⟨⟨true,216⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6233844067172⟩,⟨false,6236123251301⟩⟩, [
        ⟨⟨false,6210402197731⟩,⟨false,6212693403481⟩⟩,
        ⟨⟨true,491485721470⟩,⟨true,490852762040⟩⟩,
        ⟨⟨false,46708011986⟩,⟨false,46800894422⟩⟩, ⟨⟨true,4590059541⟩,⟨true,4577469543⟩⟩,
        ⟨⟨false,467402279⟩,⟨false,469050672⟩⟩, ⟨⟨true,48820446⟩,⟨true,48608570⟩⟩,
        ⟨⟨false,5147048⟩,⟨false,5174148⟩⟩, ⟨⟨true,555012⟩,⟨true,551374⟩⟩,
        ⟨⟨false,59602⟩,⟨false,60288⟩⟩, ⟨⟨true,6707⟩,⟨true,6378⟩⟩,
        ⟨⟨false,606⟩,⟨false,900⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6233844067172⟩,⟨false,6236123251301⟩⟩,
        ⟨⟨true,493784120970⟩,⟨true,493150326398⟩⟩,
        ⟨⟨false,46942629317⟩,⟨false,47035795816⟩⟩, ⟨⟨true,4614511327⟩,⟨true,4601870772⟩⟩,
        ⟨⟨false,469986252⟩,⟨false,471642291⟩⟩, ⟨⟨true,49098388⟩,⟨true,48885454⟩⟩,
        ⟨⟨false,5177030⟩,⟨false,5204275⟩⟩, ⟨⟨true,558302⟩,⟨true,554649⟩⟩,
        ⟨⟨false,59963⟩,⟨false,60653⟩⟩, ⟨⟨true,6748⟩,⟨true,6414⟩⟩,
        ⟨⟨false,609⟩,⟨false,907⟩⟩, ⟨⟨true,232⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6273282160980⟩,⟨false,6275578267202⟩⟩, [
        ⟨⟨false,6249734665569⟩,⟨false,6252042948741⟩⟩,
        ⟨⟨true,488627770153⟩,⟨true,487991818885⟩⟩,
        ⟨⟨false,46918606877⟩,⟨false,47011894983⟩⟩, ⟨⟨true,4574321094⟩,⟨true,4561688560⟩⟩,
        ⟨⟨false,468594717⟩,⟨false,470247207⟩⟩, ⟨⟨true,48728928⟩,⟨true,48516619⟩⟩,
        ⟨⟨false,5154140⟩,⟨false,5181319⟩⟩, ⟨⟨true,554475⟩,⟨true,550787⟩⟩,
        ⟨⟨false,59622⟩,⟨false,60356⟩⟩, ⟨⟨true,6723⟩,⟨true,6346⟩⟩,
        ⟨⟨false,590⟩,⟨false,932⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6273282160980⟩,⟨false,6275578267202⟩⟩,
        ⟨⟨true,490918276063⟩,⟨true,490281494175⟩⟩,
        ⟨⟨false,47153822288⟩,⟨false,47247394571⟩⟩, ⟨⟨true,4598726966⟩,⟨true,4586043833⟩⟩,
        ⟨⟨false,471182261⟩,⟨false,472842403⟩⟩, ⟨⟨true,49006590⟩,⟨true,48793221⟩⟩,
        ⟨⟨false,5184145⟩,⟨false,5211472⟩⟩, ⟨⟨true,557763⟩,⟨true,554062⟩⟩,
        ⟨⟨false,59983⟩,⟨false,60721⟩⟩, ⟨⟨true,6764⟩,⟨true,6382⟩⟩,
        ⟨⟨false,593⟩,⟨false,939⟩⟩, ⟨⟨true,248⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6290252845277⟩,⟨false,6292558058051⟩⟩, [
        ⟨⟨false,6266614204204⟩,⟨false,6268931671368⟩⟩,
        ⟨⟨true,486883239129⟩,⟨true,486245644543⟩⟩,
        ⟨⟨false,47100182275⟩,⟨false,47193739416⟩⟩, ⟨⟨true,4555287397⟩,⟨true,4542615014⟩⟩,
        ⟨⟨false,470604217⟩,⟨false,472262061⟩⟩, ⟨⟨true,48515286⟩,⟨true,48302271⟩⟩,
        ⟨⟨false,5176991⟩,⟨false,5204300⟩⟩, ⟨⟨true,552033⟩,⟨true,548288⟩⟩,
        ⟨⟨false,59869⟩,⟨false,60651⟩⟩, ⟨⟨true,6719⟩,⟨true,6294⟩⟩,
        ⟨⟨false,574⟩,⟨false,964⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6290252845277⟩,⟨false,6292558058051⟩⟩,
        ⟨⟨true,489164189783⟩,⟨true,488525767876⟩⟩,
        ⟨⟨false,47336406454⟩,⟨false,47430248151⟩⟩, ⟨⟨true,4579586012⟩,⟨true,4566862932⟩⟩,
        ⟨⟨false,473203243⟩,⟨false,474868754⟩⟩, ⟨⟨true,48791711⟩,⟨true,48577633⟩⟩,
        ⟨⟨false,5207129⟩,⟨false,5234585⟩⟩, ⟨⟨true,555310⟩,⟨true,551545⟩⟩,
        ⟨⟨false,60230⟩,⟨false,61016⟩⟩, ⟨⟨true,6760⟩,⟨true,6330⟩⟩,
        ⟨⟨false,577⟩,⟨false,971⟩⟩, ⟨⟨true,264⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,359455724465⟩,⟨true,348883497275⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,359455724465⟩,⟨true,348883497275⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z35B0
