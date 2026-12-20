import Discharge.CalEarly.P2Z36D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z36B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z36D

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

private def midA : Iv := ⟨⟨false,14688800724513⟩,⟨false,14690879514894⟩⟩
private def halfA : Iv := ⟨⟨false,3796626837197⟩,⟨false,3796674691395⟩⟩
private def midB : Iv := ⟨⟨false,22494627451975⟩,⟨false,22496822148189⟩⟩
private def halfB : Iv := ⟨⟨false,4009199890261⟩,⟨false,4009267941906⟩⟩
private def midDiff : Iv := ⟨⟨true,7805942633298⟩,⟨true,7805826727461⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3887708151996⟩,⟨true,3887648476609⟩⟩,
    ⟨⟨false,129404184691⟩,⟨false,129404612564⟩⟩, ⟨⟨false,818568748⟩,⟨false,818666764⟩⟩,
    ⟨⟨true,15717834⟩,⟨true,15716809⟩⟩, ⟨⟨true,773513⟩,⟨true,773445⟩⟩,
    ⟨⟨false,14990⟩,⟨false,14996⟩⟩, ⟨⟨false,814⟩,⟨false,817⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3887647329041⟩,⟨false,3887709332046⟩⟩,
    ⟨⟨false,131962030877⟩,⟨false,131963024677⟩⟩, ⟨⟨false,1171269737⟩,⟨false,1171367550⟩⟩,
    ⟨⟨true,13623722⟩,⟨true,13623587⟩⟩, ⟨⟨true,1039743⟩,⟨true,1039645⟩⟩,
    ⟨⟨false,10962⟩,⟨false,10966⟩⟩, ⟨⟨false,1344⟩,⟨false,1347⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1155546701058⟩,⟨false,1155874052136⟩⟩, [
        ⟨⟨false,1149338210188⟩,⟨false,1149669228218⟩⟩,
        ⟨⟨true,118963453891⟩,⟨true,118858495622⟩⟩,
        ⟨⟨false,12369676215⟩,⟨false,12388511286⟩⟩, ⟨⟨true,1298106952⟩,⟨true,1295248529⟩⟩,
        ⟨⟨false,136433018⟩,⟨false,136833557⟩⟩, ⟨⟨true,14506346⟩,⟨true,14452702⟩⟩,
        ⟨⟨false,1539288⟩,⟨false,1546295⟩⟩, ⟨⟨true,165691⟩,⟨true,164769⟩⟩,
        ⟨⟨false,17710⟩,⟨false,17854⟩⟩, ⟨⟨true,1952⟩,⟨true,1893⟩⟩,
        ⟨⟨false,184⟩,⟨false,233⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1155546701058⟩,⟨false,1155874052136⟩⟩,
        ⟨⟨true,119613637703⟩,⟨true,119508615797⟩⟩,
        ⟨⟨false,12438157662⟩,⟨false,12457049472⟩⟩, ⟨⟨true,1305373210⟩,⟨true,1302503167⟩⟩,
        ⟨⟨false,137205702⟩,⟨false,137608116⟩⟩, ⟨⟨true,14589335⟩,⟨true,14535423⟩⟩,
        ⟨⟨false,1548190⟩,⟨false,1555231⟩⟩, ⟨⟨true,166659⟩,⟨true,165733⟩⟩,
        ⟨⟨false,17814⟩,⟨false,17959⟩⟩, ⟨⟨true,1963⟩,⟨true,1905⟩⟩,
        ⟨⟨false,185⟩,⟨false,235⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1952955063920⟩,⟨false,1953457566240⟩⟩, [
        ⟨⟨false,1944497587452⟩,⟨false,1945005869680⟩⟩,
        ⟨⟨true,178378348757⟩,⟨true,178210825895⟩⟩,
        ⟨⟨false,16854482396⟩,⟨false,16882134183⟩⟩, ⟨⟨true,1641968058⟩,⟨true,1638095837⟩⟩,
        ⟨⟨false,162929621⟩,⟨false,163436887⟩⟩, ⟨⟨true,16585612⟩,⟨true,16521225⟩⟩,
        ⟨⟨false,1702264⟩,⟨false,1710345⟩⟩, ⟨⟨true,178759⟩,⟨true,177702⟩⟩,
        ⟨⟨false,18725⟩,⟨false,18924⟩⟩, ⟨⟨true,2061⟩,⟨true,1953⟩⟩,
        ⟨⟨false,170⟩,⟨false,267⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1952955063920⟩,⟨false,1953457566240⟩⟩,
        ⟨⟨true,179200474827⟩,⟨true,179032876813⟩⟩,
        ⟨⟨false,16936251661⟩,⟨false,16963975407⟩⟩, ⟨⟨true,1650274077⟩,⟨true,1646387861⟩⟩,
        ⟨⟨false,163784051⟩,⟨false,164293471⟩⟩, ⟨⟨true,16675127⟩,⟨true,16610443⟩⟩,
        ⟨⟨false,1711683⟩,⟨false,1719805⟩⟩, ⟨⟨true,179771⟩,⟨true,178710⟩⟩,
        ⟨⟨false,18831⟩,⟨false,19032⟩⟩, ⟨⟨true,2072⟩,⟨true,1965⟩⟩,
        ⟨⟨false,171⟩,⟨false,269⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2487101079125⟩,⟨false,2487687229762⟩⟩, [
        ⟨⟨false,2478066872964⟩,⟨false,2478659712416⟩⟩,
        ⟨⟨true,202784624332⟩,⟨true,202579822402⟩⟩,
        ⟨⟨false,18004563406⟩,⟨false,18035758053⟩⟩, ⟨⟨true,1698105732⟩,⟨true,1693965426⟩⟩,
        ⟨⟨false,165711832⟩,⟨false,166237718⟩⟩, ⟨⟨true,16728333⟩,⟨true,16662682⟩⟩,
        ⟨⟨false,1709566⟩,⟨false,1717764⟩⟩, ⟨⟨true,179172⟩,⟨true,178062⟩⟩,
        ⟨⟨false,18725⟩,⟨false,18972⟩⟩, ⟨⟨true,2093⟩,⟨true,1937⟩⟩,
        ⟨⟨false,154⟩,⟨false,299⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2487101079125⟩,⟨false,2487687229762⟩⟩,
        ⟨⟨true,203634773012⟩,⟨true,203429889804⟩⟩,
        ⟨⟨false,18087727853⟩,⟨false,18118997448⟩⟩, ⟨⟨true,1706482995⟩,⟨true,1702328392⟩⟩,
        ⟨⟨false,166569931⟩,⟨false,167097997⟩⟩, ⟨⟨true,16818045⟩,⟨true,16752093⟩⟩,
        ⟨⟨false,1718995⟩,⟨false,1727235⟩⟩, ⟨⟨true,180184⟩,⟨true,179072⟩⟩,
        ⟨⟨false,18831⟩,⟨false,19080⟩⟩, ⟨⟨true,2104⟩,⟨true,1949⟩⟩,
        ⟨⟨false,155⟩,⟨false,301⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2834417314136⟩,⟨false,2835036161359⟩⟩, [
        ⟨⟨false,2825323247761⟩,⟨false,2825948950415⟩⟩,
        ⟨⟨true,208539557624⟩,⟨true,208312265163⟩⟩,
        ⟨⟨false,18123630691⟩,⟨false,18155764815⟩⟩, ⟨⟨true,1700878876⟩,⟨true,1696705034⟩⟩,
        ⟨⟨false,165778520⟩,⟨false,166305599⟩⟩, ⟨⟨true,16730077⟩,⟨true,16664348⟩⟩,
        ⟨⟨false,1709589⟩,⟨false,1717836⟩⟩, ⟨⟨true,179204⟩,⟨true,178046⟩⟩,
        ⟨⟨false,18709⟩,⟨false,19004⟩⟩, ⟨⟨true,2125⟩,⟨true,1921⟩⟩,
        ⟨⟨false,138⟩,⟨false,331⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2834417314136⟩,⟨false,2835036161359⟩⟩,
        ⟨⟨true,209391086184⟩,⟨true,209163709466⟩⟩,
        ⟨⟨false,18206828660⟩,⟨false,18239037979⟩⟩, ⟨⟨true,1709256995⟩,⟨true,1705068846⟩⟩,
        ⟨⟨false,166636641⟩,⟨false,167165900⟩⟩, ⟨⟨true,16819789⟩,⟨true,16753759⟩⟩,
        ⟨⟨false,1719018⟩,⟨false,1727307⟩⟩, ⟨⟨true,180216⟩,⟨true,179056⟩⟩,
        ⟨⟨false,18815⟩,⟨false,19112⟩⟩, ⟨⟨true,2136⟩,⟨true,1933⟩⟩,
        ⟨⟨false,139⟩,⟨false,333⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3053628022567⟩,⟨false,3054268333803⟩⟩, [
        ⟨⟨false,3044508069531⟩,⟨false,3045155353330⟩⟩,
        ⟨⟨true,205737996876⟩,⟨true,205496788361⟩⟩,
        ⟨⟨false,18175084967⟩,⟨false,18207610715⟩⟩, ⟨⟨true,1699799726⟩,⟨true,1695613309⟩⟩,
        ⟨⟨false,165802826⟩,⟨false,166330346⟩⟩, ⟨⟨true,16729523⟩,⟨true,16663739⟩⟩,
        ⟨⟨false,1709583⟩,⟨false,1717879⟩⟩, ⟨⟨true,179220⟩,⟨true,178014⟩⟩,
        ⟨⟨false,18693⟩,⟨false,19036⟩⟩, ⟨⟨true,2141⟩,⟨true,1889⟩⟩,
        ⟨⟨false,122⟩,⟨false,363⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3053628022567⟩,⟨false,3054268333803⟩⟩,
        ⟨⟨true,206588981014⟩,⟨true,206347691510⟩⟩,
        ⟨⟨false,18258295168⟩,⟨false,18290896176⟩⟩, ⟨⟨true,1708177554⟩,⟨true,1703976828⟩⟩,
        ⟨⟨false,166660953⟩,⟨false,167190655⟩⟩, ⟨⟨true,16819235⟩,⟨true,16753150⟩⟩,
        ⟨⟨false,1719012⟩,⟨false,1727350⟩⟩, ⟨⟨true,180232⟩,⟨true,179024⟩⟩,
        ⟨⟨false,18799⟩,⟨false,19144⟩⟩, ⟨⟨true,2152⟩,⟨true,1901⟩⟩,
        ⟨⟨false,123⟩,⟨false,365⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3187925397936⟩,⟨false,3188589787270⟩⟩, [
        ⟨⟨false,3178680055255⟩,⟨false,3179351723514⟩⟩,
        ⟨⟨true,200059935661⟩,⟨true,199809858827⟩⟩,
        ⟨⟨false,18425086464⟩,⟨false,18458285209⟩⟩, ⟨⟨true,1688385885⟩,⟨true,1684152955⟩⟩,
        ⟨⟨false,166340902⟩,⟨false,166871562⟩⟩, ⟨⟨true,16703463⟩,⟨true,16637444⟩⟩,
        ⟨⟨false,1710855⟩,⟨false,1719208⟩⟩, ⟨⟨true,179178⟩,⟨true,177924⟩⟩,
        ⟨⟨false,18677⟩,⟨false,19068⟩⟩, ⟨⟨true,2157⟩,⟨true,1857⟩⟩,
        ⟨⟨false,106⟩,⟨false,395⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3187925397936⟩,⟨false,3188589787270⟩⟩,
        ⟨⟨true,200905193934⟩,⟨true,200655044214⟩⟩,
        ⟨⟨false,18508566728⟩,⟨false,18541840577⟩⟩, ⟨⟨true,1696750633⟩,⟨true,1692503357⟩⟩,
        ⟨⟨false,167199676⟩,⟨false,167732524⟩⟩, ⟨⟨true,16793140⟩,⟨true,16726821⟩⟩,
        ⟨⟨false,1720287⟩,⟨false,1728681⟩⟩, ⟨⟨true,180190⟩,⟨true,178934⟩⟩,
        ⟨⟨false,18783⟩,⟨false,19176⟩⟩, ⟨⟨true,2168⟩,⟨true,1869⟩⟩,
        ⟨⟨false,107⟩,⟨false,397⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3267790834931⟩,⟨false,3268476150855⟩⟩, [
        ⟨⟨false,3258335297772⟩,⟨false,3259028188878⟩⟩,
        ⟨⟨true,194321968535⟩,⟨true,194066117946⟩⟩,
        ⟨⟨false,18844221268⟩,⟨false,18878168327⟩⟩, ⟨⟨true,1657346408⟩,⟨true,1653036921⟩⟩,
        ⟨⟨false,168669904⟩,⟨false,169208342⟩⟩, ⟨⟨true,16526528⟩,⟨true,16459711⟩⟩,
        ⟨⟨false,1724441⟩,⟨false,1732901⟩⟩, ⟨⟨true,178146⟩,⟨true,176837⟩⟩,
        ⟨⟨false,18736⟩,⟨false,19176⟩⟩, ⟨⟨true,2172⟩,⟨true,1824⟩⟩, ⟨⟨false,90⟩,⟨false,427⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3267790834931⟩,⟨false,3268476150855⟩⟩,
        ⟨⟨true,195151661428⟩,⟨true,194895746601⟩⟩,
        ⟨⟨false,18928869684⟩,⟨false,18962891847⟩⟩, ⟨⟨true,1665622388⟩,⟨true,1661298494⟩⟩,
        ⟨⟨false,169535504⟩,⟨false,170076140⟩⟩, ⟨⟨true,16615678⟩,⟨true,16548552⟩⟩,
        ⟨⟨false,1733913⟩,⟨false,1742418⟩⟩, ⟨⟨true,179154⟩,⟨true,177844⟩⟩,
        ⟨⟨false,18843⟩,⟨false,19284⟩⟩, ⟨⟨true,2183⟩,⟨true,1836⟩⟩, ⟨⟨false,91⟩,⟨false,429⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3313894532514⟩,⟨false,3314595805770⟩⟩, [
        ⟨⟨false,3304198183915⟩,⟨false,3304907244043⟩⟩,
        ⟨⟨true,189647501815⟩,⟨true,189387851502⟩⟩,
        ⟨⟨false,19324002150⟩,⟨false,19358621044⟩⟩, ⟨⟨true,1607753426⟩,⟨true,1603348163⟩⟩,
        ⟨⟨false,173831922⟩,⟨false,174382907⟩⟩, ⟨⟨true,15985610⟩,⟨true,15917111⟩⟩,
        ⟨⟨false,1781487⟩,⟨false,1790187⟩⟩, ⟨⟨true,172113⟩,⟨true,170731⟩⟩,
        ⟨⟨false,19359⟩,⟨false,19850⟩⟩, ⟨⟨true,2125⟩,⟨true,1729⟩⟩, ⟨⟨false,75⟩,⟨false,460⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3313894532514⟩,⟨false,3314595805770⟩⟩,
        ⟨⟨true,190452303461⟩,⟨true,190192594865⟩⟩,
        ⟨⟨false,19411241548⟩,⟨false,19445936188⟩⟩, ⟨⟨true,1615757859⟩,⟨true,1611338007⟩⟩,
        ⟨⟨false,174726168⟩,⟨false,175279388⟩⟩, ⟨⟨true,16071717⟩,⟨true,16002903⟩⟩,
        ⟨⟨false,1791283⟩,⟨false,1800029⟩⟩, ⟨⟨true,173086⟩,⟨true,171703⟩⟩,
        ⟨⟨false,19469⟩,⟨false,19962⟩⟩, ⟨⟨true,2136⟩,⟨true,1741⟩⟩, ⟨⟨false,76⟩,⟨false,462⟩⟩,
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
    ⟨true, ⟨⟨false,3098467294072⟩,⟨false,3099782328213⟩⟩, [
        ⟨⟨false,3081024083082⟩,⟨false,3082345867497⟩⟩,
        ⟨⟨true,326560954029⟩,⟨true,326206556458⟩⟩,
        ⟨⟨false,34747953466⟩,⟨false,34810084821⟩⟩, ⟨⟨true,3732594325⟩,⟨true,3723159501⟩⟩,
        ⟨⟨false,401175122⟩,⟨false,402508966⟩⟩, ⟨⟨true,43639920⟩,⟨true,43459077⟩⟩,
        ⟨⟨false,4731809⟩,⟨false,4755707⟩⟩, ⟨⟨true,520777⟩,⟨true,517653⟩⟩,
        ⟨⟨false,56872⟩,⟨false,57302⟩⟩, ⟨⟨true,6347⟩,⟨true,6259⟩⟩,
        ⟨⟨false,671⟩,⟨false,725⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3098467294072⟩,⟨false,3099782328213⟩⟩,
        ⟨⟨true,328430681997⟩,⟨true,328075612734⟩⟩,
        ⟨⟨false,34949352902⟩,⟨false,35011715453⟩⟩, ⟨⟨true,3754455676⟩,⟨true,3744977673⟩⟩,
        ⟨⟨false,403550764⟩,⟨false,404891379⟩⟩, ⟨⟨true,43900805⟩,⟨true,43718985⟩⟩,
        ⟨⟨false,4760377⟩,⟨false,4784404⟩⟩, ⟨⟨true,523948⟩,⟨true,520806⟩⟩,
        ⟨⟨false,57221⟩,⟨false,57654⟩⟩, ⟨⟨true,6384⟩,⟨true,6298⟩⟩,
        ⟨⟨false,676⟩,⟨false,730⟩⟩, ⟨⟨true,103⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4724906767767⟩,⟨false,4726796633828⟩⟩, [
        ⟨⟨false,4702613084052⟩,⟨false,4704513145237⟩⟩,
        ⟨⟨true,451219647854⟩,⟨true,450707127718⟩⟩,
        ⟨⟨false,44419393576⟩,⟨false,44503410094⟩⟩, ⟨⟨true,4494750250⟩,⟨true,4482782539⟩⟩,
        ⟨⟨false,461452652⟩,⟨false,463056856⟩⟩, ⟨⟨true,48495988⟩,⟨true,48287520⟩⟩,
        ⟨⟨false,5121918⟩,⟨false,5148583⟩⟩, ⟨⟨true,552829⟩,⟨true,549404⟩⟩,
        ⟨⟨false,59458⟩,⟨false,59951⟩⟩, ⟨⟨true,6588⟩,⟨true,6449⟩⟩,
        ⟨⟨false,667⟩,⟨false,770⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4724906767767⟩,⟨false,4726796633828⟩⟩,
        ⟨⟨true,453470496475⟩,⟨true,452957164188⟩⟩,
        ⟨⟨false,44651025350⟩,⟨false,44735319002⟩⟩, ⟨⟨true,4519040038⟩,⟨true,4507022499⟩⟩,
        ⟨⟨false,464023968⟩,⟨false,465635741⟩⟩, ⟨⟨true,48772896⟩,⟨true,48563362⟩⟩,
        ⟨⟨false,5151785⟩,⟨false,5178596⟩⟩, ⟨⟨true,556108⟩,⟨true,552662⟩⟩,
        ⟨⟨false,59813⟩,⟨false,60312⟩⟩, ⟨⟨true,6626⟩,⟨true,6489⟩⟩,
        ⟨⟨false,672⟩,⟨false,775⟩⟩, ⟨⟨true,135⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5550814714881⟩,⟨false,5552938462382⟩⟩, [
        ⟨⟨false,5527562193760⟩,⟨false,5529697364783⟩⟩,
        ⟨⟨true,490393731761⟩,⟨true,489811703205⟩⟩,
        ⟨⟨false,46331309660⟩,⟨false,46421909616⟩⟩, ⟨⟨true,4591288821⟩,⟨true,4578814556⟩⟩,
        ⟨⟨false,466387980⟩,⟨false,468028116⟩⟩, ⟨⟨true,48757003⟩,⟨true,48546053⟩⟩,
        ⟨⟨false,5135664⟩,⟨false,5162526⟩⟩, ⟨⟨true,553605⟩,⟨true,550125⟩⟩,
        ⟨⟨false,59478⟩,⟨false,60019⟩⟩, ⟨⟨true,6620⟩,⟨true,6433⟩⟩,
        ⟨⟨false,651⟩,⟨false,802⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5550814714881⟩,⟨false,5552938462382⟩⟩,
        ⟨⟨true,492692769979⟩,⟨true,492109900201⟩⟩,
        ⟨⟨false,46565416557⟩,⟨false,46656300146⟩⟩, ⟨⟨true,4615708895⟩,⟨true,4603184191⟩⟩,
        ⟨⟨false,468966198⟩,⟨false,470613952⟩⟩, ⟨⟨true,49034287⟩,⟨true,48822272⟩⟩,
        ⟨⟨false,5165551⟩,⟨false,5192558⟩⟩, ⟨⟨true,556884⟩,⟨true,553383⟩⟩,
        ⟨⟨false,59833⟩,⟨false,60380⟩⟩, ⟨⟨true,6658⟩,⟨true,6473⟩⟩,
        ⟨⟨false,656⟩,⟨false,807⟩⟩, ⟨⟨true,167⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5956536237251⟩,⟨false,5958746674480⟩⟩, [
        ⟨⟨false,5933204786904⟩,⟨false,5935426832310⟩⟩,
        ⟨⟨true,497626699998⟩,⟨true,497014183455⟩⟩,
        ⟨⟨false,46488302072⟩,⟨false,46580217078⟩⟩, ⟨⟨true,4595094708⟩,⟨true,4582571758⟩⟩,
        ⟨⟨false,466482708⟩,⟨false,468124615⟩⟩, ⟨⟨true,48759555⟩,⟨true,48548507⟩⟩,
        ⟨⟨false,5135711⟩,⟨false,5162621⟩⟩, ⟨⟨true,553637⟩,⟨true,550109⟩⟩,
        ⟨⟨false,59462⟩,⟨false,60051⟩⟩, ⟨⟨true,6652⟩,⟨true,6417⟩⟩,
        ⟨⟨false,635⟩,⟨false,834⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩], [
        ⟨⟨false,5956536237251⟩,⟨false,5958746674480⟩⟩,
        ⟨⟨true,499927631847⟩,⟨true,499314268964⟩⟩,
        ⟨⟨false,46722456591⟩,⟨false,46814655613⟩⟩, ⟨⟨true,4619516041⟩,⟨true,4606942638⟩⟩,
        ⟨⟨false,469060960⟩,⟨false,470710486⟩⟩, ⟨⟨true,49036840⟩,⟨true,48824727⟩⟩,
        ⟨⟨false,5165598⟩,⟨false,5192653⟩⟩, ⟨⟨true,556916⟩,⟨true,553367⟩⟩,
        ⟨⟨false,59817⟩,⟨false,60412⟩⟩, ⟨⟨true,6690⟩,⟨true,6457⟩⟩,
        ⟨⟨false,640⟩,⟨false,839⟩⟩, ⟨⟨true,199⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6149337882597⟩,⟨false,6151590714298⟩⟩, [
        ⟨⟨false,6125985151408⟩,⟨false,6128249702374⟩⟩,
        ⟨⟨true,495296103293⟩,⟨true,494669990976⟩⟩,
        ⟨⟨false,46530580457⟩,⟨false,46622829896⟩⟩, ⟨⟨true,4594210922⟩,⟨true,4581677542⟩⟩,
        ⟨⟨false,466502649⟩,⟨false,468144927⟩⟩, ⟨⟨true,48759103⟩,⟨true,48548001⟩⟩,
        ⟨⟨false,5135703⟩,⟨false,5162661⟩⟩, ⟨⟨true,553654⟩,⟨true,550078⟩⟩,
        ⟨⟨false,59446⟩,⟨false,60083⟩⟩, ⟨⟨true,6669⟩,⟨true,6386⟩⟩,
        ⟨⟨false,619⟩,⟨false,866⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6149337882597⟩,⟨false,6151590714298⟩⟩,
        ⟨⟨true,497596589287⟩,⟨true,496969633223⟩⟩,
        ⟨⟨false,46764745039⟩,⟨false,46857278494⟩⟩, ⟨⟨true,4618632016⟩,⟨true,4606048182⟩⟩,
        ⟨⟨false,469080908⟩,⟨false,470730805⟩⟩, ⟨⟨true,49036388⟩,⟨true,48824221⟩⟩,
        ⟨⟨false,5165590⟩,⟨false,5192693⟩⟩, ⟨⟨true,556933⟩,⟨true,553336⟩⟩,
        ⟨⟨false,59801⟩,⟨false,60444⟩⟩, ⟨⟨true,6707⟩,⟨true,6426⟩⟩,
        ⟨⟨false,624⟩,⟨false,871⟩⟩, ⟨⟨true,216⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6237966687436⟩,⟨false,6240248199698⟩⟩, [
        ⟨⟨false,6214531275381⟩,⟨false,6216824728570⟩⟩,
        ⟨⟨true,491552954310⟩,⟨true,490920594455⟩⟩,
        ⟨⟨false,46695386291⟩,⟨false,46788125288⟩⟩, ⟨⟨true,4586672330⟩,⟨true,4574107772⟩⟩,
        ⟨⟨false,466859405⟩,⟨false,468503769⟩⟩, ⟨⟨true,48741727⟩,⟨true,48530461⟩⟩,
        ⟨⟨false,5136547⟩,⟨false,5163562⟩⟩, ⟨⟨true,553632⟩,⟨true,550008⟩⟩,
        ⟨⟨false,59430⟩,⟨false,60115⟩⟩, ⟨⟨true,6685⟩,⟨true,6354⟩⟩,
        ⟨⟨false,603⟩,⟨false,898⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6237966687436⟩,⟨false,6240248199698⟩⟩,
        ⟨⟨true,493849658680⟩,⟨true,493216459791⟩⟩,
        ⟨⟨false,46929729931⟩,⟨false,47022752845⟩⟩, ⟨⟨true,4611084690⟩,⟨true,4598469671⟩⟩,
        ⟨⟨false,469438099⟩,⟨false,471090087⟩⟩, ⟨⟨true,49018989⟩,⟨true,48806657⟩⟩,
        ⟨⟨false,5166437⟩,⟨false,5193595⟩⟩, ⟨⟨true,556911⟩,⟨true,553266⟩⟩,
        ⟨⟨false,59785⟩,⟨false,60476⟩⟩, ⟨⟨true,6723⟩,⟨true,6394⟩⟩,
        ⟨⟨false,608⟩,⟨false,903⟩⟩, ⟨⟨true,232⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6277379840060⟩,⟨false,6279678269482⟩⟩, [
        ⟨⟨false,6253838711168⟩,⟨false,6256149236381⟩⟩,
        ⟨⟨true,488694648668⟩,⟨true,488059304921⟩⟩,
        ⟨⟨false,46906163129⟩,⟨false,46999306939⟩⟩, ⟨⟨true,4570908952⟩,⟨true,4558301917⟩⟩,
        ⟨⟨false,468054569⟩,⟨false,469703026⟩⟩, ⟨⟨true,48649939⟩,⟨true,48438237⟩⟩,
        ⟨⟨false,5143666⟩,⟨false,5170760⟩⟩, ⟨⟨true,553093⟩,⟨true,549421⟩⟩,
        ⟨⟨false,59450⟩,⟨false,60183⟩⟩, ⟨⟨true,6701⟩,⟨true,6322⟩⟩,
        ⟨⟨false,587⟩,⟨false,930⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6277379840060⟩,⟨false,6279678269482⟩⟩,
        ⟨⟨true,490983446974⟩,⟨true,490347268694⟩⟩,
        ⟨⟨false,47141106211⟩,⟨false,47234534056⟩⟩, ⟨⟨true,4595275255⟩,⟨true,4582617725⟩⟩,
        ⟨⟨false,470636845⟩,⟨false,472292933⟩⟩, ⟨⟨true,48926917⟩,⟨true,48714151⟩⟩,
        ⟨⟨false,5173578⟩,⟨false,5200817⟩⟩, ⟨⟨true,556372⟩,⟨true,552676⟩⟩,
        ⟨⟨false,59805⟩,⟨false,60544⟩⟩, ⟨⟨true,6739⟩,⟨true,6362⟩⟩,
        ⟨⟨false,592⟩,⟨false,935⟩⟩, ⟨⟨true,248⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6294335296262⟩,⟨false,6296642826698⟩⟩, [
        ⟨⟨false,6270703005833⟩,⟨false,6273022709161⟩⟩,
        ⟨⟨true,486950746556⟩,⟨true,486313763040⟩⟩,
        ⟨⟨false,47087770326⟩,⟨false,47181182514⟩⟩, ⟨⟨true,4551861868⟩,⟨true,4539215059⟩⟩,
        ⟨⟨false,470066529⟩,⟨false,471720331⟩⟩, ⟨⟨true,48435924⟩,⟨true,48223518⟩⟩,
        ⟨⟨false,5166570⟩,⟨false,5193790⟩⟩, ⟨⟨true,550646⟩,⟨true,546916⟩⟩,
        ⟨⟨false,59697⟩,⟨false,60478⟩⟩, ⟨⟨true,6697⟩,⟨true,6270⟩⟩,
        ⟨⟨false,571⟩,⟨false,962⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6294335296262⟩,⟨false,6296642826698⟩⟩,
        ⟨⟨true,489229982891⟩,⟨true,488592168127⟩⟩,
        ⟨⟨false,47323723404⟩,⟨false,47417420020⟩⟩, ⟨⟨true,4576120723⟩,⟨true,4563423326⟩⟩,
        ⟨⟨false,472660314⟩,⟨false,474321764⟩⟩, ⟨⟨true,48711663⟩,⟨true,48498190⟩⟩,
        ⟨⟨false,5196615⟩,⟨false,5223984⟩⟩, ⟨⟨true,553908⟩,⟨true,550156⟩⟩,
        ⟨⟨false,60052⟩,⟨false,60839⟩⟩, ⟨⟨true,6735⟩,⟨true,6310⟩⟩,
        ⟨⟨false,576⟩,⟨false,967⟩⟩, ⟨⟨true,264⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,327739042895⟩,⟨true,317166815705⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,327739042895⟩,⟨true,317166815705⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z36B1
