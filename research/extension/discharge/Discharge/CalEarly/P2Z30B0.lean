import Discharge.CalEarly.P2Z30D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z30B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z30D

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

private def midA : Iv := ⟨⟨false,14661798983408⟩,⟨false,14663878110114⟩⟩
private def halfA : Iv := ⟨⟨false,3796010087480⟩,⟨false,3796058021599⟩⟩
private def midB : Iv := ⟨⟨false,22466128490939⟩,⟨false,22468323666100⟩⟩
private def halfB : Iv := ⟨⟨false,4008319420045⟩,⟨false,4008387534392⟩⟩
private def midDiff : Iv := ⟨⟨true,7804445555989⟩,⟨true,7804329507528⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3886932598508⟩,⟨true,3886872958100⟩⟩,
    ⟨⟨false,129398745616⟩,⟨false,129399175324⟩⟩, ⟨⟨false,817294436⟩,⟨false,817392484⟩⟩,
    ⟨⟨true,15731088⟩,⟨true,15730061⟩⟩, ⟨⟨true,772688⟩,⟨true,772619⟩⟩,
    ⟨⟨false,15012⟩,⟨false,15018⟩⟩, ⟨⟨false,812⟩,⟨false,816⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3886871353264⟩,⟨false,3886934235828⟩⟩,
    ⟨⟨false,131949245929⟩,⟨false,131950241734⟩⟩, ⟨⟨false,1170000372⟩,⟨false,1170098217⟩⟩,
    ⟨⟨true,13625397⟩,⟨true,13625260⟩⟩, ⟨⟨true,1038541⟩,⟨true,1038442⟩⟩,
    ⟨⟨false,10972⟩,⟨false,10976⟩⟩, ⟨⟨false,1341⟩,⟨false,1344⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1151859277384⟩,⟨false,1152185335477⟩⟩, [
        ⟨⟨false,1145677717432⟩,⟨false,1146007429024⟩⟩,
        ⟨⟨true,118515680070⟩,⟨true,118411156371⟩⟩,
        ⟨⟨false,12316057886⟩,⟨false,12334806382⟩⟩, ⟨⟨true,1291748018⟩,⟨true,1288904136⟩⟩,
        ⟨⟨false,135688826⟩,⟨false,136087132⟩⟩, ⟨⟨true,14419236⟩,⟨true,14365927⟩⟩,
        ⟨⟨false,1529211⟩,⟨false,1536168⟩⟩, ⟨⟨true,164518⟩,⟨true,163603⟩⟩,
        ⟨⟨false,17575⟩,⟨false,17717⟩⟩, ⟨⟨true,1937⟩,⟨true,1877⟩⟩,
        ⟨⟨false,180⟩,⟨false,232⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1151859277384⟩,⟨false,1152185335477⟩⟩,
        ⟨⟨true,119162676868⟩,⟨true,119058090107⟩⟩,
        ⟨⟨false,12384165579⟩,⟨false,12402970485⟩⟩, ⟨⟨true,1298970623⟩,⟨true,1296115193⟩⟩,
        ⟨⟨false,136456453⟩,⟨false,136856615⟩⟩, ⟨⟨true,14501646⟩,⟨true,14448057⟩⟩,
        ⟨⟨false,1538038⟩,⟨false,1545040⟩⟩, ⟨⟨true,165477⟩,⟨true,164557⟩⟩,
        ⟨⟨false,17678⟩,⟨false,17823⟩⟩, ⟨⟨true,1949⟩,⟨true,1889⟩⟩,
        ⟨⟨false,182⟩,⟨false,233⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1947431803009⟩,⟨false,1947932422380⟩⟩, [
        ⟨⟨false,1939009974140⟩,⟨false,1939516353343⟩⟩,
        ⟨⟨true,177746619684⟩,⟨true,177579738156⟩⟩,
        ⟨⟨false,16783490335⟩,⟨false,16811020999⟩⟩, ⟨⟨true,1634015966⟩,⟨true,1630162936⟩⟩,
        ⟨⟨false,162042988⟩,⟨false,162547461⟩⟩, ⟨⟨true,16485810⟩,⟨true,16421827⟩⟩,
        ⟨⟨false,1691074⟩,⟨false,1699099⟩⟩, ⟨⟨true,177487⟩,⟨true,176440⟩⟩,
        ⟨⟨false,18583⟩,⟨false,18778⟩⟩, ⟨⟨true,2046⟩,⟨true,1935⟩⟩,
        ⟨⟨false,166⟩,⟨false,266⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1947431803009⟩,⟨false,1947932422380⟩⟩,
        ⟨⟨true,178564761675⟩,⟨true,178397805697⟩⟩,
        ⟨⟨false,16864814387⟩,⟨false,16892416598⟩⟩, ⟨⟨true,1642271989⟩,⟨true,1638405039⟩⟩,
        ⟨⟨false,162891798⟩,⟨false,163398413⟩⟩, ⟨⟨true,16574700⟩,⟨true,16510404⟩⟩,
        ⟨⟨false,1700418⟩,⟨false,1708492⟩⟩, ⟨⟨true,178488⟩,⟨true,177437⟩⟩,
        ⟨⟨false,18687⟩,⟨false,18887⟩⟩, ⟨⟨true,2058⟩,⟨true,1948⟩⟩,
        ⟨⟨false,168⟩,⟨false,267⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2480828396276⟩,⟨false,2481412411071⟩⟩, [
        ⟨⟨false,2471832086983⟩,⟨false,2472422767771⟩⟩,
        ⟨⟨true,202087192813⟩,⟨true,201883121848⟩⟩,
        ⟨⟨false,17929085896⟩,⟨false,17960147329⟩⟩, ⟨⟨true,1689870871⟩,⟨true,1685750952⟩⟩,
        ⟨⟨false,164808149⟩,⟨false,165331139⟩⟩, ⟨⟨true,16627511⟩,⟨true,16562268⟩⟩,
        ⟨⟨false,1698318⟩,⟨false,1706456⟩⟩, ⟨⟨true,177894⟩,⟨true,176798⟩⟩,
        ⟨⟨false,18583⟩,⟨false,18826⟩⟩, ⟨⟨true,2078⟩,⟨true,1919⟩⟩,
        ⟨⟨false,150⟩,⟨false,298⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2480828396276⟩,⟨false,2481412411071⟩⟩,
        ⟨⟨true,202933216187⟩,⟨true,202729064671⟩⟩,
        ⟨⟨false,18011796579⟩,⟨false,18042932536⟩⟩, ⟨⟨true,1698197630⟩,⟨true,1694063489⟩⟩,
        ⟨⟨false,165660601⟩,⟨false,166185755⟩⟩, ⟨⟨true,16716591⟩,⟨true,16651039⟩⟩,
        ⟨⟨false,1707669⟩,⟨false,1715860⟩⟩, ⟨⟨true,178897⟩,⟨true,177795⟩⟩,
        ⟨⟨false,18687⟩,⟨false,18935⟩⟩, ⟨⟨true,2090⟩,⟨true,1932⟩⟩,
        ⟨⟨false,152⟩,⟨false,299⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2827973280337⟩,⟨false,2828589880454⟩⟩, [
        ⟨⟨false,2818917474975⟩,⟨false,2819540906649⟩⟩,
        ⟨⟨true,207819069758⟩,⟨true,207592540173⟩⟩,
        ⟨⟨false,18047427977⟩,⟨false,18079425176⟩⟩, ⟨⟨true,1692621771⟩,⟨true,1688468520⟩⟩,
        ⟨⟨false,164874170⟩,⟨false,165398346⟩⟩, ⟨⟨true,16629234⟩,⟨true,16563915⟩⟩,
        ⟨⟨false,1698341⟩,⟨false,1706527⟩⟩, ⟨⟨true,177926⟩,⟨true,176782⟩⟩,
        ⟨⟨false,18567⟩,⟨false,18858⟩⟩, ⟨⟨true,2110⟩,⟨true,1903⟩⟩,
        ⟨⟨false,134⟩,⟨false,330⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2827973280337⟩,⟨false,2828589880454⟩⟩,
        ⟨⟨true,208666461931⟩,⟨true,208439848831⟩⟩,
        ⟨⟨false,18130171852⟩,⟨false,18162243817⟩⟩, ⟨⟨true,1700949374⟩,⟨true,1696781894⟩⟩,
        ⟨⟨false,165726645⟩,⟨false,166252983⟩⟩, ⟨⟨true,16718315⟩,⟨true,16652685⟩⟩,
        ⟨⟨false,1707692⟩,⟨false,1715931⟩⟩, ⟨⟨true,178929⟩,⟨true,177779⟩⟩,
        ⟨⟨false,18671⟩,⟨false,18967⟩⟩, ⟨⟨true,2122⟩,⟨true,1916⟩⟩,
        ⟨⟨false,136⟩,⟨false,331⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3047277543627⟩,⟨false,3047915554563⟩⟩, [
        ⟨⟨false,3038195679952⟩,⟨false,3038840640272⟩⟩,
        ⟨⟨true,205003800067⟩,⟨true,204763359122⟩⟩,
        ⟨⟨false,18099224185⟩,⟨false,18131614233⟩⟩, ⟨⟨true,1691533393⟩,⟨true,1687367505⟩⟩,
        ⟨⟨false,164898728⟩,⟨false,165423353⟩⟩, ⟨⟨true,16628673⟩,⟨true,16563298⟩⟩,
        ⟨⟨false,1698336⟩,⟨false,1706570⟩⟩, ⟨⟨true,177942⟩,⟨true,176750⟩⟩,
        ⟨⟨false,18551⟩,⟨false,18890⟩⟩, ⟨⟨true,2126⟩,⟨true,1871⟩⟩,
        ⟨⟨false,118⟩,⟨false,362⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3047277543627⟩,⟨false,3047915554563⟩⟩,
        ⟨⟨true,205850643183⟩,⟨true,205610122004⟩⟩,
        ⟨⟨false,18181980423⟩,⟨false,18214445296⟩⟩, ⟨⟨true,1699860705⟩,⟨true,1695680579⟩⟩,
        ⟨⟨false,165751212⟩,⟨false,166277996⟩⟩, ⟨⟨true,16717754⟩,⟨true,16652068⟩⟩,
        ⟨⟨false,1707687⟩,⟨false,1715974⟩⟩, ⟨⟨true,178945⟩,⟨true,177747⟩⟩,
        ⟨⟨false,18655⟩,⟨false,18999⟩⟩, ⟨⟨true,2138⟩,⟨true,1884⟩⟩,
        ⟨⟨false,120⟩,⟨false,363⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3181757217372⟩,⟨false,3182419297908⟩⟩, [
        ⟨⟨false,3172549477600⟩,⟨false,3173218814469⟩⟩,
        ⟨⟨true,199310575193⟩,⟨true,199061258708⟩⟩,
        ⟨⟨false,18350196476⟩,⟨false,18383260923⟩⟩, ⟨⟨true,1680062391⟩,⟨true,1675849837⟩⟩,
        ⟨⟨false,165440069⟩,⟨false,165967845⟩⟩, ⟨⟨true,16602425⟩,⟨true,16536817⟩⟩,
        ⟨⟨false,1699619⟩,⟨false,1707907⟩⟩, ⟨⟨true,177900⟩,⟨true,176660⟩⟩,
        ⟨⟨false,18535⟩,⟨false,18922⟩⟩, ⟨⟨true,2142⟩,⟨true,1839⟩⟩,
        ⟨⟨false,102⟩,⟨false,394⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3181757217372⟩,⟨false,3182419297908⟩⟩,
        ⟨⟨true,200151663786⟩,⟨true,199902275202⟩⟩,
        ⟨⟨false,18433224416⟩,⟨false,18466363527⟩⟩, ⟨⟨true,1688376532⟩,⟨true,1684149701⟩⟩,
        ⟨⟨false,166293207⟩,⟨false,166823144⟩⟩, ⟨⟨true,16691474⟩,⟨true,16625554⟩⟩,
        ⟨⟨false,1708973⟩,⟨false,1717314⟩⟩, ⟨⟨true,178903⟩,⟨true,177657⟩⟩,
        ⟨⟨false,18639⟩,⟨false,19031⟩⟩, ⟨⟨true,2154⟩,⟨true,1852⟩⟩,
        ⟨⟨false,104⟩,⟨false,395⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3261806232481⟩,⟨false,3262489261493⟩⟩, [
        ⟨⟨false,3252387505575⟩,⟨false,3253078087840⟩⟩,
        ⟨⟨true,193555144250⟩,⟨true,193300042512⟩⟩,
        ⟨⟨false,18770911969⟩,⟨false,18804726623⟩⟩, ⟨⟨true,1648883918⟩,⟨true,1644594556⟩⟩,
        ⟨⟨false,167781100⟩,⟨false,168316683⟩⟩, ⟨⟨true,16424458⟩,⟨true,16358046⟩⟩,
        ⟨⟨false,1713293⟩,⟨false,1721692⟩⟩, ⟨⟨true,176859⟩,⟨true,175563⟩⟩,
        ⟨⟨false,18595⟩,⟨false,19030⟩⟩, ⟨⟨true,2157⟩,⟨true,1806⟩⟩, ⟨⟨false,86⟩,⟨false,426⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3261806232481⟩,⟨false,3262489261493⟩⟩,
        ⟨⟨true,194380597759⟩,⟨true,194125432597⟩⟩,
        ⟨⟨false,18855114096⟩,⟨false,18889003410⟩⟩, ⟨⟨true,1657108771⟩,⟨true,1652805069⟩⟩,
        ⟨⟨false,168641105⟩,⟨false,169178866⟩⟩, ⟨⟨true,16512975⟩,⟨true,16446246⟩⟩,
        ⟨⟨false,1722689⟩,⟨false,1731139⟩⟩, ⟨⟨true,177858⟩,⟨true,176560⟩⟩,
        ⟨⟨false,18699⟩,⟨false,19139⟩⟩, ⟨⟨true,2169⟩,⟨true,1819⟩⟩, ⟨⟨false,88⟩,⟨false,427⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3308059781717⟩,⟨false,3308758803830⟩⟩, [
        ⟨⟨false,3298399218043⟩,⟨false,3299106005707⟩⟩,
        ⟨⟨true,188863127882⟩,⟨true,188604214558⟩⟩,
        ⟨⟨false,19252734985⟩,⟨false,19287223737⟩⟩, ⟨⟨true,1599055334⟩,⟨true,1594669838⟩⟩,
        ⟨⟨false,172970154⟩,⟨false,173518336⟩⟩, ⟨⟨true,15880447⟩,⟨true,15812346⟩⟩,
        ⟨⟨false,1770691⟩,⟨false,1779331⟩⟩, ⟨⟨true,170782⟩,⟨true,169416⟩⟩,
        ⟨⟨false,19223⟩,⟨false,19711⟩⟩, ⟨⟨true,2110⟩,⟨true,1711⟩⟩, ⟨⟨false,71⟩,⟨false,459⟩⟩,
        ⟨⟨true,208⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3308059781717⟩,⟨false,3308758803830⟩⟩,
        ⟨⟨true,189663571853⟩,⟨true,189404601075⟩⟩,
        ⟨⟨false,19339541667⟩,⟨false,19374105728⟩⟩, ⟨⟨true,1607007085⟩,⟨true,1602607065⟩⟩,
        ⟨⟨false,173858981⟩,⟨false,174409380⟩⟩, ⟨⟨true,15965899⟩,⟨true,15897479⟩⟩,
        ⟨⟨false,1780413⟩,⟨false,1789108⟩⟩, ⟨⟨true,171744⟩,⟨true,170377⟩⟩,
        ⟨⟨false,19332⟩,⟨false,19822⟩⟩, ⟨⟨true,2122⟩,⟨true,1724⟩⟩, ⟨⟨false,73⟩,⟨false,460⟩⟩,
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
    ⟨true, ⟨⟨false,3086576044852⟩,⟨false,3087884598127⟩⟩, [
        ⟨⟨false,3069185955025⟩,⟨false,3070501507818⟩⟩,
        ⟨⟨true,325436596062⟩,⟨true,325081233310⟩⟩,
        ⟨⟨false,34641549525⟩,⟨false,34703965710⟩⟩, ⟨⟨true,3722670756⟩,⟨true,3713184772⟩⟩,
        ⟨⟨false,400252410⟩,⟨false,401594122⟩⟩, ⟨⟨true,43557414⟩,⟨true,43375442⟩⟩,
        ⟨⟨false,4724467⟩,⟨false,4748516⟩⟩, ⟨⟨true,520188⟩,⟨true,517041⟩⟩,
        ⟨⟨false,56824⟩,⟨false,57256⟩⟩, ⟨⟨true,6344⟩,⟨true,6256⟩⟩,
        ⟨⟨false,672⟩,⟨false,725⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3086576044852⟩,⟨false,3087884598127⟩⟩,
        ⟨⟨true,327301330227⟩,⟨true,326945313418⟩⟩,
        ⟨⟨false,34842489088⟩,⟨false,34905135608⟩⟩, ⟨⟨true,3744490507⟩,⟨true,3734961317⟩⟩,
        ⟨⟨false,402624397⟩,⟨false,403972911⟩⟩, ⟨⟨true,43818002⟩,⟨true,43635045⟩⟩,
        ⟨⟨false,4753010⟩,⟨false,4777194⟩⟩, ⟨⟨true,523355⟩,⟨true,520189⟩⟩,
        ⟨⟨false,57176⟩,⟨false,57608⟩⟩, ⟨⟨true,6383⟩,⟨true,6294⟩⟩,
        ⟨⟨false,676⟩,⟨false,729⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4708494047968⟩,⟨false,4710375039918⟩⟩, [
        ⟨⟨false,4686261444155⟩,⟨false,4688152976614⟩⟩,
        ⟨⟨true,449820199585⟩,⟨true,449305922589⟩⟩,
        ⟨⟨false,44296913516⟩,⟨false,44381357079⟩⟩, ⟨⟨true,4483993626⟩,⟨true,4471956715⟩⟩,
        ⟨⟨false,460494462⟩,⟨false,462108567⟩⟩, ⟨⟨true,48413390⟩,⟨true,48203570⟩⟩,
        ⟨⟨false,5114747⟩,⟨false,5141593⟩⟩, ⟨⟨true,552275⟩,⟨true,548822⟩⟩,
        ⟨⟨false,59412⟩,⟨false,59909⟩⟩, ⟨⟨true,6585⟩,⟨true,6447⟩⟩,
        ⟨⟨false,668⟩,⟨false,770⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4708494047968⟩,⟨false,4710375039918⟩⟩,
        ⟨⟨true,452065631050⟩,⟨true,451550564109⟩⟩,
        ⟨⟨false,44528068261⟩,⟨false,44612787999⟩⟩, ⟨⟨true,4508241725⟩,⟨true,4496154947⟩⟩,
        ⟨⟨false,463062219⟩,⟨false,464683921⟩⟩, ⟨⟨true,48690014⟩,⟨true,48479122⟩⟩,
        ⟨⟨false,5144600⟩,⟨false,5171587⟩⟩, ⟨⟨true,555550⟩,⟨true,552079⟩⟩,
        ⟨⟨false,59774⟩,⟨false,60270⟩⟩, ⟨⟨true,6625⟩,⟨true,6485⟩⟩,
        ⟨⟨false,672⟩,⟨false,774⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5532992539102⟩,⟨false,5535106587329⟩⟩, [
        ⟨⟨false,5509800908841⟩,⟨false,5511926757677⟩⟩,
        ⟨⟨true,488965813729⟩,⟨true,488381514492⟩⟩,
        ⟨⟨false,46209146198⟩,⟨false,46300228164⟩⟩, ⟨⟨true,4580635328⟩,⟨true,4568087415⟩⟩,
        ⟨⟨false,465438966⟩,⟨false,467089330⟩⟩, ⟨⟨true,48675118⟩,⟨true,48462795⟩⟩,
        ⟨⟨false,5128542⟩,⟨false,5155583⟩⟩, ⟨⟨true,553053⟩,⟨true,549546⟩⟩,
        ⟨⟨false,59432⟩,⟨false,59977⟩⟩, ⟨⟨true,6617⟩,⟨true,6431⟩⟩,
        ⟨⟨false,652⟩,⟨false,802⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5532992539102⟩,⟨false,5535106587329⟩⟩,
        ⟨⟨true,491259484899⟩,⟨true,490674367512⟩⟩,
        ⟨⟨false,46442780747⟩,⟨false,46534145371⟩⟩, ⟨⟨true,4605014069⟩,⟨true,4592415669⟩⟩,
        ⟨⟨false,468013651⟩,⟨false,469671655⟩⟩, ⟨⟨true,48952118⟩,⟨true,48738723⟩⟩,
        ⟨⟨false,5158413⟩,⟨false,5185600⟩⟩, ⟨⟨true,556329⟩,⟨true,552804⟩⟩,
        ⟨⟨false,59794⟩,⟨false,60338⟩⟩, ⟨⟨true,6657⟩,⟨true,6469⟩⟩,
        ⟨⟨false,656⟩,⟨false,806⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5938463547365⟩,⟨false,5940664011289⟩⟩, [
        ⟨⟨false,5915192681742⟩,⟨false,5917405137574⟩⟩,
        ⟨⟨true,496214279824⟩,⟨true,495599196311⟩⟩,
        ⟨⟨false,46366737462⟩,⟨false,46459147721⟩⟩, ⟨⟨true,4584462234⟩,⟨true,4571865114⟩⟩,
        ⟨⟨false,465534370⟩,⟨false,467186519⟩⟩, ⟨⟨true,48677693⟩,⟨true,48465269⟩⟩,
        ⟨⟨false,5128589⟩,⟨false,5155678⟩⟩, ⟨⟨true,553085⟩,⟨true,549530⟩⟩,
        ⟨⟨false,59416⟩,⟨false,60009⟩⟩, ⟨⟨true,6649⟩,⟨true,6415⟩⟩,
        ⟨⟨false,636⟩,⟨false,834⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩], [
        ⟨⟨false,5938463547365⟩,⟨false,5940664011289⟩⟩,
        ⟨⟨true,498509854979⟩,⟨true,497893948256⟩⟩,
        ⟨⟨false,46600419971⟩,⟨false,46693113277⟩⟩, ⟨⟨true,4608842245⟩,⟨true,4596194620⟩⟩,
        ⟨⟨false,468109087⟩,⟨false,469768878⟩⟩, ⟨⟨true,48954693⟩,⟨true,48741198⟩⟩,
        ⟨⟨false,5158460⟩,⟨false,5185695⟩⟩, ⟨⟨true,556361⟩,⟨true,552788⟩⟩,
        ⟨⟨false,59778⟩,⟨false,60370⟩⟩, ⟨⟨true,6689⟩,⟨true,6453⟩⟩,
        ⟨⟨false,640⟩,⟨false,838⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6131359157086⟩,⟨false,6133601928064⟩⟩, [
        ⟨⟨false,6108067121109⟩,⟨false,6110321996372⟩⟩,
        ⟨⟨true,493892595122⟩,⟨true,493263757004⟩⟩,
        ⟨⟨false,46408792043⟩,⟨false,46501539881⟩⟩, ⟨⟨true,4583584724⟩,⟨true,4570977114⟩⟩,
        ⟨⟨false,465554133⟩,⟨false,467206653⟩⟩, ⟨⟨true,48677245⟩,⟨true,48464769⟩⟩,
        ⟨⟨false,5128581⟩,⟨false,5155718⟩⟩, ⟨⟨true,553102⟩,⟨true,549499⟩⟩,
        ⟨⟨false,59400⟩,⟨false,60041⟩⟩, ⟨⟨true,6666⟩,⟨true,6384⟩⟩,
        ⟨⟨false,620⟩,⟨false,866⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6131359157086⟩,⟨false,6133601928064⟩⟩,
        ⟨⟨true,496187727546⟩,⟨true,495558068819⟩⟩,
        ⟨⟨false,46642484526⟩,⟨false,46735515414⟩⟩, ⟨⟨true,4607964500⟩,⟨true,4595306381⟩⟩,
        ⟨⟨false,468128856⟩,⟨false,469789020⟩⟩, ⟨⟨true,48954245⟩,⟨true,48740698⟩⟩,
        ⟨⟨false,5158452⟩,⟨false,5185735⟩⟩, ⟨⟨true,556378⟩,⟨true,552757⟩⟩,
        ⟨⟨false,59762⟩,⟨false,60402⟩⟩, ⟨⟨true,6706⟩,⟨true,6422⟩⟩,
        ⟨⟨false,624⟩,⟨false,870⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6220130473605⟩,⟨false,6222401918214⟩⟩, [
        ⟨⟨false,6196755828495⟩,⟨false,6199039602079⟩⟩,
        ⟨⟨true,490148317604⟩,⟨true,489513150609⟩⟩,
        ⟨⟨false,46573448651⟩,⟨false,46666692062⟩⟩, ⟨⟨true,4576061440⟩,⟨true,4563422279⟩⟩,
        ⟨⟨false,465909783⟩,⟨false,467564412⟩⟩, ⟨⟨true,48659937⟩,⟨true,48447299⟩⟩,
        ⟨⟨false,5129424⟩,⟨false,5156615⟩⟩, ⟨⟨true,553082⟩,⟨true,549429⟩⟩,
        ⟨⟨false,59384⟩,⟨false,60073⟩⟩, ⟨⟨true,6682⟩,⟨true,6352⟩⟩,
        ⟨⟨false,604⟩,⟨false,898⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6220130473605⟩,⟨false,6222401918214⟩⟩,
        ⟨⟨true,492439675940⟩,⟨true,491803693118⟩⟩,
        ⟨⟨false,46807319643⟩,⟨false,46900846009⟩⟩, ⟨⟨true,4600432524⟩,⟨true,4587742842⟩⟩,
        ⟨⟨false,468484942⟩,⟨false,470147213⟩⟩, ⟨⟨true,48936916⟩,⟨true,48723206⟩⟩,
        ⟨⟨false,5159296⟩,⟨false,5186633⟩⟩, ⟨⟨true,556358⟩,⟨true,552687⟩⟩,
        ⟨⟨false,59746⟩,⟨false,60434⟩⟩, ⟨⟨true,6722⟩,⟨true,6390⟩⟩,
        ⟨⟨false,608⟩,⟨false,902⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6259651790966⟩,⟨false,6261940174086⟩⟩, [
        ⟨⟨false,6236171304943⟩,⟨false,6238472174512⟩⟩,
        ⟨⟨true,487284467311⟩,⟨true,486646276927⟩⟩,
        ⟨⟨false,46784468464⟩,⟨false,46878122035⟩⟩, ⟨⟨true,4560291977⟩,⟨true,4547609794⟩⟩,
        ⟨⟨false,467104515⟩,⟨false,468763288⟩⟩, ⟨⟨true,48568247⟩,⟨true,48355173⟩⟩,
        ⟨⟨false,5136529⟩,⟨false,5163802⟩⟩, ⟨⟨true,552543⟩,⟨true,548842⟩⟩,
        ⟨⟨false,59404⟩,⟨false,60141⟩⟩, ⟨⟨true,6698⟩,⟨true,6320⟩⟩,
        ⟨⟨false,588⟩,⟨false,930⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6259651790966⟩,⟨false,6261940174086⟩⟩,
        ⟨⟨true,489567916370⟩,⟨true,488928914754⟩⟩,
        ⟨⟨false,47018938691⟩,⟨false,47112875335⟩⟩, ⟨⟨true,4584617059⟩,⟨true,4571884312⟩⟩,
        ⟨⟨false,469683250⟩,⟨false,471349672⟩⟩, ⟨⟨true,48844948⟩,⟨true,48630798⟩⟩,
        ⟨⟨false,5166424⟩,⟨false,5193842⟩⟩, ⟨⟨true,555819⟩,⟨true,552099⟩⟩,
        ⟨⟨false,59766⟩,⟨false,60502⟩⟩, ⟨⟨true,6738⟩,⟨true,6358⟩⟩,
        ⟨⟨false,592⟩,⟨false,934⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6276673317098⟩,⟨false,6278970825259⟩⟩, [
        ⟨⟨false,6253101422161⟩,⟨false,6255411495566⟩⟩,
        ⟨⟨true,485534813758⟩,⟨true,484894964851⟩⟩,
        ⟨⟨false,46966566091⟩,⟨false,47060491750⟩⟩, ⟨⟨true,4541204683⟩,⟨true,4528482185⟩⟩,
        ⟨⟨false,469119547⟩,⟨false,470783742⟩⟩, ⟨⟨true,48354030⟩,⟨true,48140240⟩⟩,
        ⟨⟨false,5159440⟩,⟨false,5186840⟩⟩, ⟨⟨true,550094⟩,⟨true,546338⟩⟩,
        ⟨⟨false,59651⟩,⟨false,60436⟩⟩, ⟨⟨true,6694⟩,⟨true,6268⟩⟩,
        ⟨⟨false,572⟩,⟨false,962⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6276673317098⟩,⟨false,6278970825259⟩⟩,
        ⟨⟨true,487808680538⟩,⟨true,487168023767⟩⟩,
        ⟨⟨false,47202047876⟩,⟨false,47296256996⟩⟩, ⟨⟨true,4565422217⟩,⟨true,4552649055⟩⟩,
        ⟨⟨false,471709799⟩,⟨false,473381653⟩⟩, ⟨⟨true,48629492⟩,⟨true,48414623⟩⟩,
        ⟨⟨false,5189470⟩,⟨false,5217020⟩⟩, ⟨⟨true,553359⟩,⟨true,549579⟩⟩,
        ⟨⟨false,60013⟩,⟨false,60797⟩⟩, ⟨⟨true,6734⟩,⟨true,6306⟩⟩,
        ⟨⟨false,576⟩,⟨false,966⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,465177996367⟩,⟨true,454605769176⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,465177996367⟩,⟨true,454605769176⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z30B0
