import Discharge.CalEarly.P2Z43D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z43B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z43D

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

private def midA : Iv := ⟨⟨false,14717884413691⟩,⟨false,14719962841903⟩⟩
private def halfA : Iv := ⟨⟨false,3797292192279⟩,⟨false,3797339960428⟩⟩
private def midB : Iv := ⟨⟨false,22525325608658⟩,⟨false,22527519789172⟩⟩
private def halfB : Iv := ⟨⟨false,4010149002684⟩,⟨false,4010216986845⟩⟩
private def midDiff : Iv := ⟨⟨true,7807556947270⟩,⟨true,7807441194964⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3888544358847⟩,⟨true,3888484610928⟩⟩,
    ⟨⟨false,129410068706⟩,⟨false,129410494606⟩⟩, ⟨⟨false,819940596⟩,⟨false,820038575⟩⟩,
    ⟨⟨true,15703601⟩,⟨true,15702579⟩⟩, ⟨⟨true,774401⟩,⟨true,774332⟩⟩,
    ⟨⟨false,14967⟩,⟨false,14972⟩⟩, ⟨⟨false,815⟩,⟨false,818⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3888483990602⟩,⟨false,3888545011652⟩⟩,
    ⟨⟨false,131975828476⟩,⟨false,131976820117⟩⟩, ⟨⟨false,1172637193⟩,⟨false,1172734972⟩⟩,
    ⟨⟨true,13621960⟩,⟨true,13621829⟩⟩, ⟨⟨true,1041041⟩,⟨true,1040943⟩⟩,
    ⟨⟨false,10951⟩,⟨false,10955⟩⟩, ⟨⟨false,1347⟩,⟨false,1350⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1159533382897⟩,⟨false,1159862133393⟩⟩, [
        ⟨⟨false,1153302716550⟩,⟨false,1153635150938⟩⟩,
        ⟨⟨true,119381167256⟩,⟨true,119275720845⟩⟩,
        ⟨⟨false,12413839484⟩,⟨false,12432763659⟩⟩, ⟨⟨true,1302821445⟩,⟨true,1299949386⟩⟩,
        ⟨⟨false,136936080⟩,⟨false,137338541⟩⟩, ⟨⟨true,14560713⟩,⟨true,14506814⟩⟩,
        ⟨⟨false,1545139⟩,⟨false,1552177⟩⟩, ⟨⟨true,166331⟩,⟨true,165405⟩⟩,
        ⟨⟨false,17777⟩,⟨false,17925⟩⟩, ⟨⟨true,1961⟩,⟨true,1901⟩⟩,
        ⟨⟨false,184⟩,⟨false,234⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1159533382897⟩,⟨false,1159862133393⟩⟩,
        ⟨⟨true,120033711853⟩,⟨true,119928201488⟩⟩,
        ⟨⟨false,12482573538⟩,⟨false,12501554727⟩⟩, ⟨⟨true,1310114932⟩,⟨true,1307231196⟩⟩,
        ⟨⟨false,137711704⟩,⟨false,138116043⟩⟩, ⟨⟨true,14644026⟩,⟨true,14589852⟩⟩,
        ⟨⟨false,1554073⟩,⟨false,1561147⟩⟩, ⟨⟨true,167301⟩,⟨true,166372⟩⟩,
        ⟨⟨false,17883⟩,⟨false,18030⟩⟩, ⟨⟨true,1970⟩,⟨true,1914⟩⟩,
        ⟨⟨false,185⟩,⟨false,235⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1958924767593⟩,⟨false,1959429307482⟩⟩, [
        ⟨⟨false,1950439167067⟩,⟨false,1950949511477⟩⟩,
        ⟨⟨true,178948582942⟩,⟨true,178780333221⟩⟩,
        ⟨⟨false,16910499683⟩,⟨false,16938274433⟩⟩, ⟨⟨true,1647618449⟩,⟨true,1643728683⟩⟩,
        ⟨⟨false,163506639⟩,⟨false,164016245⟩⟩, ⟨⟨true,16645941⟩,⟨true,16581255⟩⟩,
        ⟨⟨false,1708591⟩,⟨false,1716710⟩⟩, ⟨⟨true,179439⟩,⟨true,178378⟩⟩,
        ⟨⟨false,18794⟩,⟨false,18998⟩⟩, ⟨⟨true,2070⟩,⟨true,1961⟩⟩,
        ⟨⟨false,170⟩,⟨false,268⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1958924767593⟩,⟨false,1959429307482⟩⟩,
        ⟨⟨true,179773537533⟩,⟨true,179605212294⟩⟩,
        ⟨⟨false,16992558670⟩,⟨false,17020405710⟩⟩, ⟨⟨true,1655954678⟩,⟨true,1652050844⟩⟩,
        ⟨⟨false,164364249⟩,⟨false,164876013⟩⟩, ⟨⟨true,16735800⟩,⟨true,16670809⟩⟩,
        ⟨⟨false,1718045⟩,⟨false,1726205⟩⟩, ⟨⟨true,180449⟩,⟨true,179388⟩⟩,
        ⟨⟨false,18905⟩,⟨false,19106⟩⟩, ⟨⟨true,2079⟩,⟨true,1974⟩⟩,
        ⟨⟨false,171⟩,⟨false,269⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2493879552723⟩,⟨false,2494468014409⟩⟩, [
        ⟨⟨false,2484816219160⟩,⟨false,2485411396779⟩⟩,
        ⟨⟨true,203394661430⟩,⟨true,203189023749⟩⟩,
        ⟨⟨false,18062578390⟩,⟨false,18093906256⟩⟩, ⟨⟨true,1703859581⟩,⟨true,1699700954⟩⟩,
        ⟨⟨false,166294226⟩,⟨false,166822503⟩⟩, ⟨⟨true,16788954⟩,⟨true,16722996⟩⟩,
        ⟨⟨false,1715907⟩,⟨false,1724145⟩⟩, ⟨⟨true,179853⟩,⟨true,178740⟩⟩,
        ⟨⟨false,18794⟩,⟨false,19046⟩⟩, ⟨⟨true,2102⟩,⟨true,1945⟩⟩,
        ⟨⟨false,154⟩,⟨false,300⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2493879552723⟩,⟨false,2494468014409⟩⟩,
        ⟨⟨true,204247690205⟩,⟨true,204041970870⟩⟩,
        ⟨⟨false,18146035259⟩,⟨false,18177438411⟩⟩, ⟨⟨true,1712267196⟩,⟨true,1708094202⟩⟩,
        ⟨⟨false,167155515⟩,⟨false,167685973⟩⟩, ⟨⟨true,16879006⟩,⟨true,16812745⟩⟩,
        ⟨⟨false,1725372⟩,⟨false,1733649⟩⟩, ⟨⟨true,180863⟩,⟨true,179751⟩⟩,
        ⟨⟨false,18905⟩,⟨false,19154⟩⟩, ⟨⟨true,2111⟩,⟨true,1958⟩⟩,
        ⟨⟨false,155⟩,⟨false,301⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2841380552163⟩,⟨false,2842001830639⟩⟩, [
        ⟨⟨false,2832257301121⟩,⟨false,2832885462554⟩⟩,
        ⟨⟨true,209154173007⟩,⟨true,208926001243⟩⟩,
        ⟨⟨false,18181758899⟩,⟨false,18214027991⟩⟩, ⟨⟨true,1706635741⟩,⟨true,1702443515⟩⟩,
        ⟨⟨false,166360995⟩,⟨false,166890466⟩⟩, ⟨⟨true,16790702⟩,⟨true,16724664⟩⟩,
        ⟨⟨false,1715930⟩,⟨false,1724217⟩⟩, ⟨⟨true,179885⟩,⟨true,178724⟩⟩,
        ⟨⟨false,18778⟩,⟨false,19078⟩⟩, ⟨⟨true,2134⟩,⟨true,1929⟩⟩,
        ⟨⟨false,138⟩,⟨false,332⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2841380552163⟩,⟨false,2842001830639⟩⟩,
        ⟨⟨true,210008583153⟩,⟨true,209780326761⟩⟩,
        ⟨⟨false,18265249333⟩,⟨false,18297593957⟩⟩, ⟨⟨true,1715044215⟩,⟨true,1710837612⟩⟩,
        ⟨⟨false,167222305⟩,⟨false,167753956⟩⟩, ⟨⟨true,16880754⟩,⟨true,16814414⟩⟩,
        ⟨⟨false,1725395⟩,⟨false,1733721⟩⟩, ⟨⟨true,180895⟩,⟨true,179735⟩⟩,
        ⟨⟨false,18889⟩,⟨false,19186⟩⟩, ⟨⟨true,2143⟩,⟨true,1942⟩⟩,
        ⟨⟨false,139⟩,⟨false,333⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3060490509484⟩,⟨false,3061133309391⟩⟩, [
        ⟨⟨false,3051341391713⟩,⟨false,3051991191855⟩⟩,
        ⟨⟨true,206354575040⟩,⟨true,206112475590⟩⟩,
        ⟨⟨false,18233173149⟩,⟨false,18265833927⟩⟩, ⟨⟨true,1705557480⟩,⟨true,1701352683⟩⟩,
        ⟨⟨false,166385279⟩,⟨false,166915193⟩⟩, ⟨⟨true,16790148⟩,⟨true,16724055⟩⟩,
        ⟨⟨false,1715924⟩,⟨false,1724260⟩⟩, ⟨⟨true,179901⟩,⟨true,178692⟩⟩,
        ⟨⟨false,18762⟩,⟨false,19110⟩⟩, ⟨⟨true,2150⟩,⟨true,1897⟩⟩,
        ⟨⟨false,122⟩,⟨false,364⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3060490509484⟩,⟨false,3061133309391⟩⟩,
        ⟨⟨true,207208441210⟩,⟨true,206966260399⟩⟩,
        ⟨⟨false,18316675803⟩,⟨false,18349412178⟩⟩, ⟨⟨true,1713965666⟩,⟨true,1709746485⟩⟩,
        ⟨⟨false,167246598⟩,⟨false,167778691⟩⟩, ⟨⟨true,16880200⟩,⟨true,16813805⟩⟩,
        ⟨⟨false,1725389⟩,⟨false,1733764⟩⟩, ⟨⟨true,180911⟩,⟨true,179703⟩⟩,
        ⟨⟨false,18873⟩,⟨false,19218⟩⟩, ⟨⟨true,2159⟩,⟨true,1910⟩⟩,
        ⟨⟨false,123⟩,⟨false,365⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3194591729672⟩,⟨false,3195258616853⟩⟩, [
        ⟨⟨false,3185317413075⟩,⟨false,3185991606833⟩⟩,
        ⟨⟨true,200685005541⟩,⟨true,200434041013⟩⟩,
        ⟨⟨false,18482793319⟩,⟨false,18516126930⟩⟩, ⟨⟨true,1694161302⟩,⟨true,1689910021⟩⟩,
        ⟨⟨false,166922514⟩,⟨false,167455567⟩⟩, ⟨⟨true,16764126⟩,⟨true,16697802⟩⟩,
        ⟨⟨false,1717194⟩,⟨false,1725585⟩⟩, ⟨⟨true,179859⟩,⟨true,178602⟩⟩,
        ⟨⟨false,18746⟩,⟨false,19142⟩⟩, ⟨⟨true,2166⟩,⟨true,1865⟩⟩,
        ⟨⟨false,106⟩,⟨false,396⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3194591729672⟩,⟨false,3195258616853⟩⟩,
        ⟨⟨true,201533154689⟩,⟨true,201282116905⟩⟩,
        ⟨⟨false,18566565611⟩,⟨false,18599974667⟩⟩, ⟨⟨true,1702556428⟩,⟨true,1698290729⟩⟩,
        ⟨⟨false,167784480⟩,⟨false,168319715⟩⟩, ⟨⟨true,16854146⟩,⟨true,16787519⟩⟩,
        ⟨⟨false,1726661⟩,⟨false,1735093⟩⟩, ⟨⟨true,180869⟩,⟨true,179613⟩⟩,
        ⟨⟨false,18857⟩,⟨false,19250⟩⟩, ⟨⟨true,2175⟩,⟨true,1878⟩⟩,
        ⟨⟨false,107⟩,⟨false,397⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3274259821546⟩,⟨false,3274947611770⟩⟩, [
        ⟨⟨false,3264775826756⟩,⟨false,3265471219505⟩⟩,
        ⟨⟨true,194961182309⟩,⟨true,194704453415⟩⟩,
        ⟨⟨false,18900897791⟩,⟨false,18934978714⟩⟩, ⟨⟨true,1663197864⟩,⟨true,1658870128⟩⟩,
        ⟨⟨false,169245840⟩,⟨false,169786652⟩⟩, ⟨⟨true,16587622⟩,⟨true,16520497⟩⟩,
        ⟨⟨false,1730749⟩,⟨false,1739247⟩⟩, ⟨⟨true,178829⟩,⟨true,177517⟩⟩,
        ⟨⟨false,18805⟩,⟨false,19250⟩⟩, ⟨⟨true,2181⟩,⟨true,1832⟩⟩, ⟨⟨false,90⟩,⟨false,428⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3274259821546⟩,⟨false,3274947611770⟩⟩,
        ⟨⟨true,195793804184⟩,⟨true,195537010667⟩⟩,
        ⟨⟨false,18985835389⟩,⟨false,19019991755⟩⟩, ⟨⟨true,1671504438⟩,⟨true,1667162217⟩⟩,
        ⟨⟨false,170114610⟩,⟨false,170657622⟩⟩, ⟨⟨true,16677112⟩,⟨true,16609685⟩⟩,
        ⟨⟨false,1740254⟩,⟨false,1748798⟩⟩, ⟨⟨true,179835⟩,⟨true,178526⟩⟩,
        ⟨⟨false,18916⟩,⟨false,19358⟩⟩, ⟨⟨true,2190⟩,⟨true,1845⟩⟩, ⟨⟨false,91⟩,⟨false,429⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3320202585902⟩,⟨false,3320906295011⟩⟩, [
        ⟨⟨false,3310478607382⟩,⟨false,3311190130284⟩⟩,
        ⟨⟨true,190302911668⟩,⟨true,190042393820⟩⟩,
        ⟨⟨false,19379028903⟩,⟨false,19413779960⟩⟩, ⟨⟨true,1613774086⟩,⟨true,1609350796⟩⟩,
        ⟨⟨false,174390387⟩,⟨false,174943719⟩⟩, ⟨⟨true,16048518⟩,⟨true,15979717⟩⟩,
        ⟨⟨false,1787603⟩,⟨false,1796343⟩⟩, ⟨⟨true,172813⟩,⟨true,171430⟩⟩,
        ⟨⟨false,19423⟩,⟨false,19921⟩⟩, ⟨⟨true,2134⟩,⟨true,1737⟩⟩, ⟨⟨false,75⟩,⟨false,461⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3320202585902⟩,⟨false,3320906295011⟩⟩,
        ⟨⟨true,191110727170⟩,⟨true,190850150672⟩⟩,
        ⟨⟨false,19466548716⟩,⟨false,19501375860⟩⟩, ⟨⟨true,1621810022⟩,⟨true,1617372067⟩⟩,
        ⟨⟨false,175287710⟩,⟨false,175843273⟩⟩, ⟨⟨true,16134980⟩,⟨true,16065866⟩⟩,
        ⟨⟨false,1797435⟩,⟨false,1806218⟩⟩, ⟨⟨true,173784⟩,⟨true,172404⟩⟩,
        ⟨⟨false,19539⟩,⟨false,20034⟩⟩, ⟨⟨true,2143⟩,⟨true,1750⟩⟩, ⟨⟨false,76⟩,⟨false,462⟩⟩,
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
    ⟨true, ⟨⟨false,3111334003495⟩,⟨false,3112656058824⟩⟩, [
        ⟨⟨false,3093814216711⟩,⟨false,3095142741492⟩⟩,
        ⟨⟨true,327955828105⟩,⟨true,327602505434⟩⟩,
        ⟨⟨false,34901063410⟩,⟨false,34962905362⟩⟩, ⟨⟨true,3749419726⟩,⟨true,3740032949⟩⟩,
        ⟨⟨false,403043164⟩,⟨false,404370176⟩⟩, ⟨⟨true,43846736⟩,⟨true,43666785⟩⟩,
        ⟨⟨false,4755004⟩,⟨false,4778784⟩⟩, ⟨⟨true,523363⟩,⟨true,520252⟩⟩,
        ⟨⟨false,57164⟩,⟨false,57591⟩⟩, ⟨⟨true,6380⟩,⟨true,6292⟩⟩,
        ⟨⟨false,676⟩,⟨false,728⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3111334003495⟩,⟨false,3112656058824⟩⟩,
        ⟨⟨true,329834017113⟩,⟨true,329480002055⟩⟩,
        ⟨⟨false,35103397403⟩,⟨false,35165471868⟩⟩, ⟨⟨true,3771385060⟩,⟨true,3761955049⟩⟩,
        ⟨⟨false,405430408⟩,⟨false,406764195⟩⟩, ⟨⟨true,44108920⟩,⟨true,43927992⟩⟩,
        ⟨⟨false,4783714⟩,⟨false,4807628⟩⟩, ⟨⟨true,526552⟩,⟨true,523421⟩⟩,
        ⟨⟨false,57513⟩,⟨false,57944⟩⟩, ⟨⟨true,6419⟩,⟨true,6331⟩⟩,
        ⟨⟨false,679⟩,⟨false,734⟩⟩, ⟨⟨true,104⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4742660526021⟩,⟨false,4744560004007⟩⟩, [
        ⟨⟨false,4720274376858⟩,⟨false,4722183662749⟩⟩,
        ⟨⟨true,453006142554⟩,⟨true,452495573947⟩⟩,
        ⟨⟨false,44604407037⟩,⟨false,44687990604⟩⟩, ⟨⟨true,4514173793⟩,⟨true,4502270745⟩⟩,
        ⟨⟨false,463536656⟩,⟨false,465132332⟩⟩, ⟨⟨true,48720610⟩,⟨true,48513189⟩⟩,
        ⟨⟨false,5146612⟩,⟨false,5173150⟩⟩, ⟨⟨true,555541⟩,⟨true,552128⟩⟩,
        ⟨⟨false,59762⟩,⟨false,60251⟩⟩, ⟨⟨true,6622⟩,⟨true,6483⟩⟩,
        ⟨⟨false,672⟩,⟨false,773⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4742660526021⟩,⟨false,4744560004007⟩⟩,
        ⟨⟨true,455266760359⟩,⟨true,454755353564⟩⟩,
        ⟨⟨false,44837081012⟩,⟨false,44920943238⟩⟩, ⟨⟨true,4538576525⟩,⟨true,4526623599⟩⟩,
        ⟨⟨false,466120325⟩,⟨false,467723570⟩⟩, ⟨⟨true,48998877⟩,⟨true,48790399⟩⟩,
        ⟨⟨false,5176633⟩,⟨false,5203318⟩⟩, ⟨⟨true,558838⟩,⟨true,555406⟩⟩,
        ⟨⟨false,60118⟩,⟨false,60613⟩⟩, ⟨⟨true,6662⟩,⟨true,6522⟩⟩,
        ⟨⟨false,675⟩,⟨false,779⟩⟩, ⟨⟨true,136⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5570090227441⟩,⟨false,5572224479304⟩⟩, [
        ⟨⟨false,5546743155465⟩,⟨false,5548888409622⟩⟩,
        ⟨⟨true,492259086555⟩,⟨true,491679577449⟩⟩,
        ⟨⟨false,46520551693⟩,⟨false,46610664986⟩⟩, ⟨⟨true,4610937431⟩,⟨true,4598531661⟩⟩,
        ⟨⟨false,468484558⟩,⟨false,470115914⟩⟩, ⟨⟨true,48982308⟩,⟨true,48772425⟩⟩,
        ⟨⟨false,5160397⟩,⟨false,5187130⟩⟩, ⟨⟨true,556317⟩,⟨true,552850⟩⟩,
        ⟨⟨false,59782⟩,⟨false,60319⟩⟩, ⟨⟨true,6654⟩,⟨true,6467⟩⟩,
        ⟨⟨false,656⟩,⟨false,805⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5570090227441⟩,⟨false,5572224479304⟩⟩,
        ⟨⟨true,494568008042⟩,⟨true,493987630671⟩⟩,
        ⟨⟨false,46755707016⟩,⟨false,46846105478⟩⟩, ⟨⟨true,4635470801⟩,⟨true,4623014530⟩⟩,
        ⟨⟨false,471075149⟩,⟨false,472714124⟩⟩, ⟨⟨true,49260953⟩,⟨true,49050011⟩⟩,
        ⟨⟨false,5190439⟩,⟨false,5217321⟩⟩, ⟨⟨true,559615⟩,⟨true,556128⟩⟩,
        ⟨⟨false,60138⟩,⟨false,60681⟩⟩, ⟨⟨true,6694⟩,⟨true,6506⟩⟩,
        ⟨⟨false,659⟩,⟨false,811⟩⟩, ⟨⟨true,168⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5976081946828⟩,⟨false,5978303184491⟩⟩, [
        ⟨⟨false,5952655853029⟩,⟨false,5954888271167⟩⟩,
        ⟨⟨true,499499041110⟩,⟨true,498889371274⟩⟩,
        ⟨⟨false,46677741321⟩,⟨false,46769158510⟩⟩, ⟨⟨true,4614748456⟩,⟨true,4602294348⟩⟩,
        ⟨⟨false,468579442⟩,⟨false,470212559⟩⟩, ⟨⟨true,48984865⟩,⟨true,48774882⟩⟩,
        ⟨⟨false,5160444⟩,⟨false,5187225⟩⟩, ⟨⟨true,556349⟩,⟨true,552834⟩⟩,
        ⟨⟨false,59766⟩,⟨false,60351⟩⟩, ⟨⟨true,6686⟩,⟨true,6451⟩⟩,
        ⟨⟨false,640⟩,⟨false,837⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩], [
        ⟨⟨false,5976081946828⟩,⟨false,5978303184491⟩⟩,
        ⟨⟨true,501809858926⟩,⟨true,501199315628⟩⟩,
        ⟨⟨false,46912944339⟩,⟨false,47004647086⟩⟩, ⟨⟨true,4639283090⟩,⟨true,4626778465⟩⟩,
        ⟨⟨false,471170066⟩,⟨false,472810804⟩⟩, ⟨⟨true,49263510⟩,⟨true,49052468⟩⟩,
        ⟨⟨false,5190486⟩,⟨false,5217416⟩⟩, ⟨⟨true,559647⟩,⟨true,556112⟩⟩,
        ⟨⟨false,60122⟩,⟨false,60713⟩⟩, ⟨⟨true,6726⟩,⟨true,6490⟩⟩,
        ⟨⟨false,643⟩,⟨false,843⟩⟩, ⟨⟨true,200⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6168782398989⟩,⟨false,6171046125430⟩⟩, [
        ⟨⟨false,6145335042012⟩,⟨false,6147610057873⟩⟩,
        ⟨⟨true,497170106390⟩,⟨true,496547016234⟩⟩,
        ⟨⟨false,46719988723⟩,⟨false,46811735937⟩⟩, ⟨⟨true,4613865299⟩,⟨true,4601400883⟩⟩,
        ⟨⟨false,468599370⟩,⟨false,470232854⟩⟩, ⟨⟨true,48984413⟩,⟨true,48774377⟩⟩,
        ⟨⟨false,5160436⟩,⟨false,5187265⟩⟩, ⟨⟨true,556366⟩,⟨true,552803⟩⟩,
        ⟨⟨false,59750⟩,⟨false,60383⟩⟩, ⟨⟨true,6703⟩,⟨true,6420⟩⟩,
        ⟨⟨false,624⟩,⟨false,869⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6168782398989⟩,⟨false,6171046125430⟩⟩,
        ⟨⟨true,499480478709⟩,⟨true,498856517661⟩⟩,
        ⟨⟨false,46955201799⟩,⟨false,47047234574⟩⟩, ⟨⟨true,4638399697⟩,⟨true,4625884761⟩⟩,
        ⟨⟨false,471190002⟩,⟨false,472831105⟩⟩, ⟨⟨true,49263058⟩,⟨true,49051962⟩⟩,
        ⟨⟨false,5190478⟩,⟨false,5217456⟩⟩, ⟨⟨true,559664⟩,⟨true,556081⟩⟩,
        ⟨⟨false,60106⟩,⟨false,60745⟩⟩, ⟨⟨true,6743⟩,⟨true,6459⟩⟩,
        ⟨⟨false,627⟩,⟨false,875⟩⟩, ⟨⟨true,217⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6257257884010⟩,⟨false,6259550298455⟩⟩, [
        ⟨⟨false,6233727987946⟩,⟨false,6236031909800⟩⟩,
        ⟨⟨true,493433335180⟩,⟨true,492804087278⟩⟩,
        ⟨⟨false,46884518532⟩,⟨false,46976747870⟩⟩, ⟨⟨true,4606339064⟩,⟨true,4593843961⟩⟩,
        ⟨⟨false,468955555⟩,⟨false,470591097⟩⟩, ⟨⟨true,48967064⟩,⟨true,48756865⟩⟩,
        ⟨⟨false,5161280⟩,⟨false,5188164⟩⟩, ⟨⟨true,556344⟩,⟨true,552733⟩⟩,
        ⟨⟨false,59734⟩,⟨false,60415⟩⟩, ⟨⟨true,6719⟩,⟨true,6388⟩⟩,
        ⟨⟨false,608⟩,⟨false,901⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6257257884010⟩,⟨false,6259550298455⟩⟩,
        ⟨⟨true,495739932223⟩,⟨true,495109818059⟩⟩,
        ⟨⟨false,47119910366⟩,⟨false,47212425179⟩⟩, ⟨⟨true,4630864748⟩,⟨true,4618319115⟩⟩,
        ⟨⟨false,471546622⟩,⟨false,473189785⟩⟩, ⟨⟨true,49245684⟩,⟨true,49034429⟩⟩,
        ⟨⟨false,5191322⟩,⟨false,5218357⟩⟩, ⟨⟨true,559642⟩,⟨true,556011⟩⟩,
        ⟨⟨false,60090⟩,⟨false,60777⟩⟩, ⟨⟨true,6759⟩,⟨true,6427⟩⟩,
        ⟨⟨false,611⟩,⟨false,907⟩⟩, ⟨⟨true,233⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6296554802218⟩,⟨false,6298864110859⟩⟩, [
        ⟨⟨false,6272919489784⟩,⟨false,6275240457703⟩⟩,
        ⟨⟨true,490583272192⟩,⟨true,489951084332⟩⟩,
        ⟨⟨false,47094701366⟩,⟨false,47187329261⟩⟩, ⟨⟨true,4590619063⟩,⟨true,4578082158⟩⟩,
        ⟨⟨false,470147513⟩,⟨false,471787082⟩⟩, ⟨⟨true,48875514⟩,⟨true,48664890⟩⟩,
        ⟨⟨false,5168381⟩,⟨false,5195347⟩⟩, ⟨⟨true,555806⟩,⟨true,552146⟩⟩,
        ⟨⟨false,59754⟩,⟨false,60483⟩⟩, ⟨⟨true,6735⟩,⟨true,6356⟩⟩,
        ⟨⟨false,592⟩,⟨false,933⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6296554802218⟩,⟨false,6298864110859⟩⟩,
        ⟨⟨true,492881985112⟩,⟨true,492248935381⟩⟩,
        ⟨⟨false,47330691020⟩,⟨false,47423604507⟩⟩, ⟨⟨true,4615098812⟩,⟨true,4602511347⟩⟩,
        ⟨⟨false,472742154⟩,⟨false,474389348⟩⟩, ⟨⟨true,49153853⟩,⟨true,48942170⟩⟩,
        ⟨⟨false,5198445⟩,⟨false,5225560⟩⟩, ⟨⟨true,559103⟩,⟨true,555424⟩⟩,
        ⟨⟨false,60110⟩,⟨false,60845⟩⟩, ⟨⟨true,6775⟩,⟨true,6395⟩⟩,
        ⟨⟨false,595⟩,⟨false,939⟩⟩, ⟨⟨true,249⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6313439342982⟩,⟨false,6315757726814⟩⟩, [
        ⟨⟨false,6289713236513⟩,⟨false,6292043354835⟩⟩,
        ⟨⟨true,488846518190⟩,⟨true,488212711697⟩⟩,
        ⟨⟨false,47275579522⟩,⟨false,47368471548⟩⟩, ⟨⟨true,4571646834⟩,⟨true,4559070802⟩⟩,
        ⟨⟨false,472151737⟩,⟨false,473796565⟩⟩, ⟨⟨true,48662304⟩,⟨true,48450988⟩⟩,
        ⟨⟨false,5191200⟩,⟨false,5218293⟩⟩, ⟨⟨true,553365⟩,⟨true,549651⟩⟩,
        ⟨⟨false,60001⟩,⟨false,60778⟩⟩, ⟨⟨true,6731⟩,⟨true,6304⟩⟩,
        ⟨⟨false,576⟩,⟨false,965⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6313439342982⟩,⟨false,6315757726814⟩⟩,
        ⟨⟨true,491135706883⟩,⟨true,490501041704⟩⟩,
        ⟨⟨false,47512575275⟩,⟨false,47605753277⟩⟩, ⟨⟨true,4596019544⟩,⟨true,4583392857⟩⟩,
        ⟨⟨false,474757845⟩,⟨false,476410311⟩⟩, ⟨⟨true,48939406⟩,⟨true,48727029⟩⟩,
        ⟨⟨false,5221399⟩,⟨false,5248641⟩⟩, ⟨⟨true,556652⟩,⟨true,552911⟩⟩,
        ⟨⟨false,60357⟩,⟨false,61140⟩⟩, ⟨⟨true,6771⟩,⟨true,6343⟩⟩,
        ⟨⟨false,579⟩,⟨false,971⟩⟩, ⟨⟨true,265⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,179727862232⟩,⟨true,169155635042⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,179727862232⟩,⟨true,169155635042⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z43B1
