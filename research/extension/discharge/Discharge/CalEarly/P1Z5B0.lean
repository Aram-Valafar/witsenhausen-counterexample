import Discharge.CalEarly.P1Z5D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z5B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z5D

set_option maxHeartbeats 4000000
set_option maxRecDepth 12000
set_option Elab.async false

private def grid : List SN := [
    ⟨true,1099511627776⟩, ⟨true,1065151889408⟩, ⟨true,1030792151040⟩, ⟨true,996432412672⟩,
    ⟨true,962072674304⟩, ⟨true,927712935936⟩, ⟨true,893353197568⟩, ⟨true,858993459200⟩,
    ⟨true,824633720832⟩, ⟨true,790273982464⟩, ⟨true,755914244096⟩, ⟨true,721554505728⟩,
    ⟨true,687194767360⟩, ⟨true,652835028992⟩, ⟨true,618475290624⟩, ⟨true,584115552256⟩,
    ⟨true,549755813888⟩, ⟨true,515396075520⟩, ⟨true,481036337152⟩, ⟨true,446676598784⟩,
    ⟨true,412316860416⟩, ⟨true,377957122048⟩, ⟨true,343597383680⟩, ⟨true,309237645312⟩,
    ⟨true,274877906944⟩, ⟨true,240518168576⟩, ⟨true,206158430208⟩, ⟨true,171798691840⟩,
    ⟨true,137438953472⟩, ⟨true,103079215104⟩, ⟨true,68719476736⟩, ⟨true,34359738368⟩,
    ⟨false,0⟩, ⟨false,34359738368⟩, ⟨false,68719476736⟩, ⟨false,103079215104⟩,
    ⟨false,137438953472⟩, ⟨false,171798691840⟩, ⟨false,206158430208⟩, ⟨false,240518168576⟩,
    ⟨false,274877906944⟩, ⟨false,309237645312⟩, ⟨false,343597383680⟩, ⟨false,377957122048⟩,
    ⟨false,412316860416⟩, ⟨false,446676598784⟩, ⟨false,481036337152⟩, ⟨false,515396075520⟩,
    ⟨false,549755813888⟩, ⟨false,584115552256⟩, ⟨false,618475290624⟩, ⟨false,652835028992⟩,
    ⟨false,687194767360⟩, ⟨false,721554505728⟩, ⟨false,755914244096⟩, ⟨false,790273982464⟩,
    ⟨false,824633720832⟩, ⟨false,858993459200⟩, ⟨false,893353197568⟩, ⟨false,927712935936⟩,
    ⟨false,962072674304⟩, ⟨false,996432412672⟩, ⟨false,1030792151040⟩,
    ⟨false,1065151889408⟩, ⟨false,1099511627776⟩]

private def midA : Iv := ⟨⟨false,7096495671509⟩,⟨false,7098126818573⟩⟩
private def halfA : Iv := ⟨⟨false,3664040506280⟩,⟨false,3664060536147⟩⟩
private def midB : Iv := ⟨⟨false,14554095676227⟩,⟨false,14555786059719⟩⟩
private def halfB : Iv := ⟨⟨false,3793559498433⟩,⟨false,3793598705003⟩⟩
private def midDiff : Iv := ⟨⟨true,7457659241147⟩,⟨true,7457600004715⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3704026409812⟩,⟨true,3703995442887⟩⟩,
    ⟨⟨false,128638842564⟩,⟨false,128638889884⟩⟩, ⟨⟨false,427015568⟩,⟨false,427107734⟩⟩,
    ⟨⟨true,20342470⟩,⟨true,20341444⟩⟩, ⟨⟨true,476010⟩,⟨true,475918⟩⟩,
    ⟨⟨false,24044⟩,⟨false,24051⟩⟩, ⟨⟨false,520⟩,⟨false,524⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3703993337179⟩,⟨false,3704028529360⟩⟩,
    ⟨⟨false,129377279833⟩,⟨false,129377634953⟩⟩, ⟨⟨false,812205037⟩,⟨false,812284815⟩⟩,
    ⟨⟨true,15784338⟩,⟨true,15783491⟩⟩, ⟨⟨true,769380⟩,⟨true,769323⟩⟩,
    ⟨⟨false,15102⟩,⟨false,15109⟩⟩, ⟨⟨false,808⟩,⟨false,812⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,923390241024⟩,⟨false,923545791029⟩⟩, [
        ⟨⟨false,919617635444⟩,⟨false,919776638380⟩⟩,
        ⟨⟨true,81795122076⟩,⟨true,81748170945⟩⟩, ⟨⟨false,7519661283⟩,⟨false,7529044257⟩⟩,
        ⟨⟨true,714523826⟩,⟨true,713002856⟩⟩, ⟨⟨false,69394597⟩,⟨false,69617735⟩⟩,
        ⟨⟨true,6935366⟩,⟨true,6904334⟩⟩, ⟨⟨false,699631⟩,⟨false,703837⟩⟩,
        ⟨⟨true,72544⟩,⟨true,71966⟩⟩, ⟨⟨false,7481⟩,⟨false,7587⟩⟩, ⟨⟨true,819⟩,⟨true,769⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩], [
        ⟨⟨false,923390241024⟩,⟨false,923545791029⟩⟩,
        ⟨⟨true,82153022740⟩,⟨true,82105766495⟩⟩, ⟨⟨false,7554469279⟩,⟨false,7563918160⟩⟩,
        ⟨⟨true,717998183⟩,⟨true,716466443⟩⟩, ⟨⟨false,69745616⟩,⟨false,69970336⟩⟩,
        ⟨⟨true,6971703⟩,⟨true,6940447⟩⟩, ⟨⟨false,703394⟩,⟨false,707627⟩⟩,
        ⟨⟨true,72946⟩,⟨true,72363⟩⟩, ⟨⟨false,7525⟩,⟨false,7632⟩⟩, ⟨⟨true,824⟩,⟨true,774⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1596471747326⟩,⟨false,1596670532782⟩⟩, [
        ⟨⟨false,1592274085398⟩,⟨false,1592476336783⟩⟩,
        ⟨⟨true,102908888455⟩,⟨true,102831780284⟩⟩, ⟨⟨false,8367621036⟩,⟨false,8380381808⟩⟩,
        ⟨⟨true,752676935⟩,⟨true,750893651⟩⟩, ⟨⟨false,71188573⟩,⟨false,71430919⟩⟩,
        ⟨⟨true,7024854⟩,⟨true,6992430⟩⟩, ⟨⟨false,704049⟩,⟨false,708391⟩⟩,
        ⟨⟨true,72803⟩,⟨true,72175⟩⟩, ⟨⟨false,7474⟩,⟨false,7628⟩⟩, ⟨⟨true,851⟩,⟨true,753⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1596471747326⟩,⟨false,1596670532782⟩⟩,
        ⟨⟨true,103285847345⟩,⟨true,103208361753⟩⟩, ⟨⟨false,8403328115⟩,⟨false,8416161334⟩⟩,
        ⟨⟨true,756195971⟩,⟨true,754401407⟩⟩, ⟨⟨false,71541820⟩,⟨false,71785784⟩⟩,
        ⟨⟨true,7061308⟩,⟨true,7028653⟩⟩, ⟨⟨false,707820⟩,⟨false,712186⟩⟩,
        ⟨⟨true,73205⟩,⟨true,72574⟩⟩, ⟨⟨false,7518⟩,⟨false,7673⟩⟩, ⟨⟨true,856⟩,⟨true,758⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2035945704665⟩,⟨false,2036183191626⟩⟩, [
        ⟨⟨false,2031530709363⟩,⟨false,2031771725194⟩⟩,
        ⟨⟨true,91237473135⟩,⟨true,91139420389⟩⟩, ⟨⟨false,8801358070⟩,⟨false,8815429115⟩⟩,
        ⟨⟨true,734240413⟩,⟨true,732354576⟩⟩, ⟨⟨false,72031209⟩,⟨false,72281126⟩⟩,
        ⟨⟨true,6984580⟩,⟨true,6951585⟩⟩, ⟨⟨false,706017⟩,⟨false,710434⟩⟩,
        ⟨⟨true,72723⟩,⟨true,72047⟩⟩, ⟨⟨false,7461⟩,⟨false,7663⟩⟩, ⟨⟨true,867⟩,⟨true,721⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2035945704665⟩,⟨false,2036183191626⟩⟩,
        ⟨⟨true,91605165348⟩,⟨true,91506770606⟩⟩, ⟨⟨false,8837487618⟩,⟨false,8851633094⟩⟩,
        ⟨⟨true,737739240⟩,⟨true,735841959⟩⟩, ⟨⟨false,72385451⟩,⟨false,72637002⟩⟩,
        ⟨⟨true,7020983⟩,⟨true,6987759⟩⟩, ⟨⟨false,709791⟩,⟨false,714232⟩⟩,
        ⟨⟨true,73125⟩,⟨true,72446⟩⟩, ⟨⟨false,7505⟩,⟨false,7708⟩⟩, ⟨⟨true,872⟩,⟨true,726⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2292974640725⟩,⟨false,2293271010174⟩⟩, [
        ⟨⟨false,2287597783212⟩,⟨false,2287898301657⟩⟩,
        ⟨⟨true,69499368815⟩,⟨true,69386359164⟩⟩, ⟨⟨false,10719375975⟩,⟨false,10735319404⟩⟩,
        ⟨⟨true,558849880⟩,⟨true,556724365⟩⟩, ⟨⟨false,88587177⟩,⟨false,88874094⟩⟩,
        ⟨⟨true,5378012⟩,⟨true,5339649⟩⟩, ⟨⟨false,865597⟩,⟨false,870783⟩⟩,
        ⟨⟨true,56573⟩,⟨true,55765⟩⟩, ⟨⟨false,9107⟩,⟨false,9361⟩⟩, ⟨⟨true,718⟩,⟨true,522⟩⟩,
        ⟨⟨false,27⟩,⟨false,221⟩⟩, ⟨⟨true,101⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2292974640725⟩,⟨false,2293271010174⟩⟩,
        ⟨⟨true,69779088130⟩,⟨true,69665768945⟩⟩, ⟨⟨false,10763815289⟩,⟨false,10779828140⟩⟩,
        ⟨⟨true,561542519⟩,⟨true,559404625⟩⟩, ⟨⟨false,89021498⟩,⟨false,89310269⟩⟩,
        ⟨⟨true,5406302⟩,⟨true,5367679⟩⟩, ⟨⟨false,870207⟩,⟨false,875422⟩⟩,
        ⟨⟨true,56889⟩,⟨true,56075⟩⟩, ⟨⟨false,9160⟩,⟨false,9413⟩⟩, ⟨⟨true,722⟩,⟨true,526⟩⟩,
        ⟨⟨false,28⟩,⟨false,221⟩⟩, ⟨⟨true,101⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,96⟩,⟨false,96⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 (grid.drop 48) = accA48 := by
    decide +kernel

private theorem integralA :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R BandAcc.zero (grid.drop 0) = accA48 :=
    joinBand grid 0 stepA0 <|
    joinBand grid 16 stepA16 <|
    joinBand grid 32 stepA32 <|
    stepA48

private def accB0 : BandAcc :=
    ⟨true, ⟨⟨false,1925384839719⟩,⟨false,1926001086990⟩⟩, [
        ⟨⟨false,1917066134771⟩,⟨false,1917678945447⟩⟩,
        ⟨⟨true,175713136666⟩,⟨true,175540706028⟩⟩,
        ⟨⟨false,16585205357⟩,⟨false,16616200782⟩⟩, ⟨⟨true,1614910168⟩,⟨true,1610145727⟩⟩,
        ⟨⟨false,159959231⟩,⟨false,160638220⟩⟩, ⟨⟨true,16292156⟩,⟨true,16199343⟩⟩,
        ⟨⟨false,1666824⟩,⟨false,1679215⟩⟩, ⟨⟨true,175415⟩,⟨true,173761⟩⟩,
        ⟨⟨false,18297⟩,⟨false,18543⟩⟩, ⟨⟨true,1996⟩,⟨true,1927⟩⟩,
        ⟨⟨false,185⟩,⟨false,237⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1925384839719⟩,⟨false,1926001086990⟩⟩,
        ⟨⟨true,176522029017⟩,⟨true,176348410061⟩⟩,
        ⟨⟨false,16665455671⟩,⟨false,16696668173⟩⟩, ⟨⟨true,1623071636⟩,⟨true,1618273729⟩⟩,
        ⟨⟨false,160795656⟩,⟨false,161479428⟩⟩, ⟨⟨true,16380023⟩,⟨true,16286556⟩⟩,
        ⟨⟨false,1676015⟩,⟨false,1688496⟩⟩, ⟨⟨true,176402⟩,⟨true,174741⟩⟩,
        ⟨⟨false,18402⟩,⟨false,18650⟩⟩, ⟨⟨true,2005⟩,⟨true,1937⟩⟩,
        ⟨⟨false,187⟩,⟨false,239⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2802138452125⟩,⟨false,2802989714173⟩⟩, [
        ⟨⟨false,2793190218092⟩,⟨false,2794037046042⟩⟩,
        ⟨⟨true,205649157076⟩,⟨true,205411160655⟩⟩,
        ⟨⟨false,17841386639⟩,⟨false,17878719717⟩⟩, ⟨⟨true,1673254313⟩,⟨true,1668003162⟩⟩,
        ⟨⟨false,162762941⟩,⟨false,163477400⟩⟩, ⟨⟨true,16435055⟩,⟨true,16339696⟩⟩,
        ⟨⟨false,1673995⟩,⟨false,1686598⟩⟩, ⟨⟨true,175825⟩,⟨true,174117⟩⟩,
        ⟨⟨false,18298⟩,⟨false,18592⟩⟩, ⟨⟨true,2028⟩,⟨true,1911⟩⟩,
        ⟨⟨false,169⟩,⟨false,269⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2802138452125⟩,⟨false,2802989714173⟩⟩,
        ⟨⟨true,206487186584⟩,⟨true,206247863708⟩⟩,
        ⟨⟨false,17923042519⟩,⟨false,17960604805⟩⟩, ⟨⟨true,1681487104⟩,⟨true,1676201560⟩⟩,
        ⟨⟨false,163602970⟩,⟨false,164322287⟩⟩, ⟨⟨true,16523113⟩,⟨true,16427097⟩⟩,
        ⟨⟨false,1683196⟩,⟨false,1695890⟩⟩, ⟨⟨true,176812⟩,⟨true,175098⟩⟩,
        ⟨⟨false,18403⟩,⟨false,18699⟩⟩, ⟨⟨true,2037⟩,⟨true,1921⟩⟩,
        ⟨⟨false,171⟩,⟨false,271⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3156956768344⟩,⟨false,3157922759331⟩⟩, [
        ⟨⟨false,3147856328750⟩,⟨false,3148818077006⟩⟩,
        ⟨⟨true,197112657518⟩,⟨true,196851189780⟩⟩,
        ⟨⟨false,18144933706⟩,⟨false,18183328173⟩⟩, ⟨⟨true,1660678654⟩,⟨true,1655357738⟩⟩,
        ⟨⟨false,163328352⟩,⟨false,164047878⟩⟩, ⟨⟨true,16408330⟩,⟨true,16312582⟩⟩,
        ⟨⟨false,1675286⟩,⟨false,1687953⟩⟩, ⟨⟨true,175779⟩,⟨true,174023⟩⟩,
        ⟨⟨false,18283⟩,⟨false,18625⟩⟩, ⟨⟨true,2044⟩,⟨true,1879⟩⟩,
        ⟨⟨false,153⟩,⟨false,301⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3156956768344⟩,⟨false,3157922759331⟩⟩,
        ⟨⟨true,197944367560⟩,⟨true,197681595040⟩⟩,
        ⟨⟨false,18226873973⟩,⟨false,18265497144⟩⟩, ⟨⟨true,1668898020⟩,⟨true,1663542626⟩⟩,
        ⟨⟨false,164169036⟩,⟨false,164893427⟩⟩, ⟨⟨true,16496353⟩,⟨true,16399951⟩⟩,
        ⟨⟨false,1684489⟩,⟨false,1697246⟩⟩, ⟨⟨true,176766⟩,⟨true,175003⟩⟩,
        ⟨⟨false,18388⟩,⟨false,18732⟩⟩, ⟨⟨true,2053⟩,⟨true,1889⟩⟩,
        ⟨⟨false,155⟩,⟨false,303⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3284568270260⟩,⟨false,3285600956837⟩⟩, [
        ⟨⟨false,3275010395143⟩,⟨false,3276039269273⟩⟩,
        ⟨⟨true,186555399603⟩,⟨true,186285863793⟩⟩,
        ⟨⟨false,19056859796⟩,⟨false,19096471136⟩⟩, ⟨⟨true,1578840624⟩,⟨true,1573383082⟩⟩,
        ⟨⟨false,170933156⟩,⟨false,171669483⟩⟩, ⟨⟨true,15679622⟩,⟨true,15581502⟩⟩,
        ⟨⟨false,1746973⟩,⟨false,1759997⟩⟩, ⟨⟨true,168581⟩,⟨true,166750⟩⟩,
        ⟨⟨false,19000⟩,⟨false,19393⟩⟩, ⟨⟨true,1990⟩,⟨true,1777⟩⟩,
        ⟨⟨false,141⟩,⟨false,337⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3284568270260⟩,⟨false,3285600956837⟩⟩,
        ⟨⟨true,187346061776⟩,⟨true,187075227825⟩⟩,
        ⟨⟨false,19142615958⟩,⟨false,19182455412⟩⟩, ⟨⟨true,1586694121⟩,⟨true,1581202136⟩⟩,
        ⟨⟨false,171809845⟩,⟨false,172551085⟩⟩, ⟨⟨true,15764023⟩,⟨true,15665238⟩⟩,
        ⟨⟨false,1756548⟩,⟨false,1769663⟩⟩, ⟨⟨true,169530⟩,⟨true,167690⟩⟩,
        ⟨⟨false,19110⟩,⟨false,19503⟩⟩, ⟨⟨true,1999⟩,⟨true,1787⟩⟩,
        ⟨⟨false,143⟩,⟨false,339⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,96⟩,⟨false,96⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 (grid.drop 48) = accB48 := by
    decide +kernel

private theorem integralB :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R BandAcc.zero (grid.drop 0) = accB48 :=
    joinBand grid 0 stepB0 <|
    joinBand grid 16 stepB16 <|
    joinBand grid 32 stepB32 <|
    stepB48

theorem enclosed {θ : ℝ}
        (hz : (⟨⟨true,1013612281856⟩,⟨true,1005022347264⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,1013612281856⟩,⟨true,1005022347264⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z5B0
