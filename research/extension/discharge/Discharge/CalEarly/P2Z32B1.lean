import Discharge.CalEarly.P2Z32D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z32B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z32D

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

private def midA : Iv := ⟨⟨false,14672183750813⟩,⟨false,14674262748160⟩⟩
private def halfA : Iv := ⟨⟨false,3796247175783⟩,⟨false,3796295079160⟩⟩
private def midB : Iv := ⟨⟨false,22477088892251⟩,⟨false,22479283883191⟩⟩
private def halfB : Iv := ⟨⟨false,4008657965651⟩,⟨false,4008726055877⟩⟩
private def midDiff : Iv := ⟨⟨true,7805021135034⟩,⟨true,7804905141436⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3887230774760⟩,⟨true,3887171140892⟩⟩,
    ⟨⟨false,129400834761⟩,⟨false,129401263761⟩⟩, ⟨⟨false,817784608⟩,⟨false,817882645⟩⟩,
    ⟨⟨true,15725986⟩,⟨true,15724959⟩⟩, ⟨⟨true,773005⟩,⟨true,772936⟩⟩,
    ⟨⟨false,15004⟩,⟨false,15010⟩⟩, ⟨⟨false,813⟩,⟨false,816⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3887169691941⟩,⟨false,3887232256194⟩⟩,
    ⟨⟨false,131954160126⟩,⟨false,131955155158⟩⟩, ⟨⟨false,1170488542⟩,⟨false,1170586374⟩⟩,
    ⟨⟨true,13624748⟩,⟨true,13624612⟩⟩, ⟨⟨true,1039003⟩,⟨true,1038904⟩⟩,
    ⟨⟨false,10968⟩,⟨false,10972⟩⟩, ⟨⟨false,1342⟩,⟨false,1345⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1153275869415⟩,⟨false,1153602424122⟩⟩, [
        ⟨⟨false,1147080007634⟩,⟨false,1147410219554⟩⟩,
        ⟨⟨true,118725543703⟩,⟨true,118620863355⟩⟩,
        ⟨⟨false,12344525055⟩,⟨false,12363309392⟩⟩, ⟨⟨true,1295422259⟩,⟨true,1292571601⟩⟩,
        ⟨⟨false,136146571⟩,⟨false,136546015⟩⟩, ⟨⟨true,14475384⟩,⟨true,14421895⟩⟩,
        ⟨⟨false,1535959⟩,⟨false,1542947⟩⟩, ⟨⟨true,165329⟩,⟨true,164408⟩⟩,
        ⟨⟨false,17672⟩,⟨false,17814⟩⟩, ⟨⟨true,1948⟩,⟨true,1889⟩⟩,
        ⟨⟨false,183⟩,⟨false,233⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1153275869415⟩,⟨false,1153602424122⟩⟩,
        ⟨⟨true,119374383155⟩,⟨true,119269639341⟩⟩,
        ⟨⟨false,12412862655⟩,⟨false,12431703593⟩⟩, ⟨⟨true,1302673018⟩,⟨true,1299810767⟩⟩,
        ⟨⟨false,136917585⟩,⟨false,137318896⟩⟩, ⟨⟨true,14558196⟩,⟨true,14504431⟩⟩,
        ⟨⟨false,1544840⟩,⟨false,1551863⟩⟩, ⟨⟨true,166292⟩,⟨true,165367⟩⟩,
        ⟨⟨false,17775⟩,⟨false,17921⟩⟩, ⟨⟨true,1961⟩,⟨true,1900⟩⟩,
        ⟨⟨false,184⟩,⟨false,233⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1949553856201⟩,⟨false,1950055198768⟩⟩, [
        ⟨⟨false,1941112398911⟩,⟨false,1941619507297⟩⟩,
        ⟨⟨true,178053507570⟩,⟨true,177886398659⟩⟩,
        ⟨⟨false,16822575643⟩,⟨false,16850157409⟩⟩, ⟨⟨true,1638750051⟩,⟨true,1634887831⟩⟩,
        ⟨⟨false,162601037⟩,⟨false,163106967⟩⟩, ⟨⟨true,16551252⟩,⟨true,16487049⟩⟩,
        ⟨⟨false,1698662⟩,⟨false,1706721⟩⟩, ⟨⟨true,178374⟩,⟨true,177320⟩⟩,
        ⟨⟨false,18686⟩,⟨false,18882⟩⟩, ⟨⟨true,2057⟩,⟨true,1948⟩⟩,
        ⟨⟨false,169⟩,⟨false,267⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1949553856201⟩,⟨false,1950055198768⟩⟩,
        ⟨⟨true,178874022741⟩,⟨true,178706838880⟩⟩,
        ⟨⟨false,16904179916⟩,⟨false,16931833472⟩⟩, ⟨⟨true,1647038880⟩,⟨true,1643162687⟩⟩,
        ⟨⟨false,163453653⟩,⟨false,163961744⟩⟩, ⟨⟨true,16640580⟩,⟨true,16576065⟩⟩,
        ⟨⟨false,1708061⟩,⟨false,1716160⟩⟩, ⟨⟨true,179378⟩,⟨true,178322⟩⟩,
        ⟨⟨false,18791⟩,⟨false,18992⟩⟩, ⟨⟨true,2070⟩,⟨true,1960⟩⟩,
        ⟨⟨false,170⟩,⟨false,267⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2483238509042⟩,⟨false,2483823344170⟩⟩, [
        ⟨⟨false,2474220894236⟩,⟨false,2474812402670⟩⟩,
        ⟨⟨true,202437081235⟩,⟨true,202232755370⟩⟩,
        ⟨⟨false,17971517420⟩,⟨false,18002636193⟩⟩, ⟨⟨true,1694828733⟩,⟨true,1690698875⟩⟩,
        ⟨⟨false,165380181⟩,⟨false,165904704⟩⟩, ⟨⟨true,16693808⟩,⟨true,16628345⟩⟩,
        ⟨⟨false,1705956⟩,⟨false,1714129⟩⟩, ⟨⟨true,178786⟩,⟨true,177680⟩⟩,
        ⟨⟨false,18686⟩,⟨false,18930⟩⟩, ⟨⟨true,2089⟩,⟨true,1932⟩⟩,
        ⟨⟨false,153⟩,⟨false,299⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2483238509042⟩,⟨false,2483823344170⟩⟩,
        ⟨⟨true,203285589605⟩,⟨true,203081182672⟩⟩,
        ⟨⟨false,18054515341⟩,⟨false,18085708886⟩⟩, ⟨⟨true,1703188720⟩,⟨true,1699044593⟩⟩,
        ⟨⟨false,166236464⟩,⟨false,166763169⟩⟩, ⟨⟨true,16783332⟩,⟨true,16717554⟩⟩,
        ⟨⟨false,1715363⟩,⟨false,1723580⟩⟩, ⟨⟨true,179791⟩,⟨true,178683⟩⟩,
        ⟨⟨false,18791⟩,⟨false,19040⟩⟩, ⟨⟨true,2102⟩,⟨true,1944⟩⟩,
        ⟨⟨false,154⟩,⟨false,299⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2830449272725⟩,⟨false,2831066735926⟩⟩, [
        ⟨⟨false,2821371830377⟩,⟨false,2821996133266⟩⟩,
        ⟨⟨true,208189401574⟩,⟨true,207962610053⟩⟩,
        ⟨⟨false,18090520098⟩,⟨false,18122577349⟩⟩, ⟨⟨true,1697600155⟩,⟨true,1693436798⟩⟩,
        ⟨⟨false,165446825⟩,⟨false,165972537⟩⟩, ⟨⟨true,16695550⟩,⟨true,16630009⟩⟩,
        ⟨⟨false,1705979⟩,⟨false,1714201⟩⟩, ⟨⟨true,178818⟩,⟨true,177664⟩⟩,
        ⟨⟨false,18670⟩,⟨false,18962⟩⟩, ⟨⟨true,2121⟩,⟨true,1916⟩⟩,
        ⟨⟨false,137⟩,⟨false,331⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2830449272725⟩,⟨false,2831066735926⟩⟩,
        ⟨⟨true,209039288971⟩,⟨true,208812413409⟩⟩,
        ⟨⟨false,18173551516⟩,⟨false,18205683793⟩⟩, ⟨⟨true,1705960994⟩,⟨true,1701783363⟩⟩,
        ⟨⟨false,166303128⟩,⟨false,166831026⟩⟩, ⟨⟨true,16785074⟩,⟨true,16719219⟩⟩,
        ⟨⟨false,1715386⟩,⟨false,1723652⟩⟩, ⟨⟨true,179823⟩,⟨true,178667⟩⟩,
        ⟨⟨false,18775⟩,⟨false,19072⟩⟩, ⟨⟨true,2134⟩,⟨true,1928⟩⟩,
        ⟨⟨false,138⟩,⟨false,331⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3049717553345⟩,⟨false,3050356447809⟩⟩, [
        ⟨⟨false,3040614212938⟩,⟨false,3041260064150⟩⟩,
        ⟨⟨true,205386718781⟩,⟨true,205146017872⟩⟩,
        ⟨⟨false,18141997260⟩,⟨false,18174446102⟩⟩, ⟨⟨true,1696520494⟩,⟨true,1692344562⟩⟩,
        ⟨⟨false,165471142⟩,⟨false,165997297⟩⟩, ⟨⟨true,16694996⟩,⟨true,16629400⟩⟩,
        ⟨⟨false,1705973⟩,⟨false,1714244⟩⟩, ⟨⟨true,178834⟩,⟨true,177632⟩⟩,
        ⟨⟨false,18654⟩,⟨false,18994⟩⟩, ⟨⟨true,2137⟩,⟨true,1884⟩⟩,
        ⟨⟨false,121⟩,⟨false,363⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3049717553345⟩,⟨false,3050356447809⟩⟩,
        ⟨⟨true,206236061499⟩,⟨true,205995279823⟩⟩,
        ⟨⟨false,18225040917⟩,⟨false,18257564846⟩⟩, ⟨⟨true,1704881043⟩,⟨true,1700690837⟩⟩,
        ⟨⟨false,166327451⟩,⟨false,166855792⟩⟩, ⟨⟨true,16784519⟩,⟨true,16718610⟩⟩,
        ⟨⟨false,1715380⟩,⟨false,1723695⟩⟩, ⟨⟨true,179839⟩,⟨true,178635⟩⟩,
        ⟨⟨false,18759⟩,⟨false,19104⟩⟩, ⟨⟨true,2150⟩,⟨true,1896⟩⟩,
        ⟨⟨false,122⟩,⟨false,363⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3184127094748⟩,⟨false,3184790062073⟩⟩, [
        ⟨⟨false,3174898255550⟩,⟨false,3175568486000⟩⟩,
        ⟨⟨true,199703801154⟩,⟨true,199454230086⟩⟩,
        ⟨⟨false,18392216865⟩,⟨false,18425338801⟩⟩, ⟨⟨true,1685096550⟩,⟨true,1680874089⟩⟩,
        ⟨⟨false,166009699⟩,⟨false,166538996⟩⟩, ⟨⟨true,16668910⟩,⟨true,16603080⟩⟩,
        ⟨⟨false,1707248⟩,⟨false,1715573⟩⟩, ⟨⟨true,178792⟩,⟨true,177542⟩⟩,
        ⟨⟨false,18638⟩,⟨false,19026⟩⟩, ⟨⟨true,2153⟩,⟨true,1852⟩⟩,
        ⟨⟨false,105⟩,⟨false,395⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3184127094748⟩,⟨false,3184790062073⟩⟩,
        ⟨⟨true,200547412947⟩,⟨true,200297769217⟩⟩,
        ⟨⟨false,18475530826⟩,⟨false,18508727692⟩⟩, ⟨⟨true,1693444007⟩,⟨true,1689207238⟩⟩,
        ⟨⟨false,166866659⟩,⟨false,167398140⟩⟩, ⟨⟨true,16758400⟩,⟨true,16692259⟩⟩,
        ⟨⟨false,1716655⟩,⟨false,1725028⟩⟩, ⟨⟨true,179797⟩,⟨true,178545⟩⟩,
        ⟨⟨false,18743⟩,⟨false,19136⟩⟩, ⟨⟨true,2166⟩,⟨true,1864⟩⟩,
        ⟨⟨false,106⟩,⟨false,395⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3264105465368⟩,⟨false,3264789372745⟩⟩, [
        ⟨⟨false,3254666136202⟩,⟨false,3255357603150⟩⟩,
        ⟨⟨true,193957739535⟩,⟨true,193702389353⟩⟩,
        ⟨⟨false,18811941359⟩,⟨false,18845812177⟩⟩, ⟨⟨true,1654013550⟩,⟨true,1649714476⟩⟩,
        ⟨⟨false,168341952⟩,⟨false,168879034⟩⟩, ⟨⟨true,16491728⟩,⟨true,16425101⟩⟩,
        ⟨⟨false,1720851⟩,⟨false,1729283⟩⟩, ⟨⟨true,177757⟩,⟨true,176454⟩⟩,
        ⟨⟨false,18697⟩,⟨false,19134⟩⟩, ⟨⟨true,2168⟩,⟨true,1819⟩⟩, ⟨⟨false,89⟩,⟨false,427⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3264105465368⟩,⟨false,3264789372745⟩⟩,
        ⟨⟨true,194785764139⟩,⟨true,194530349949⟩⟩,
        ⟨⟨false,18896425099⟩,⟨false,18930370852⟩⟩, ⟨⟨true,1662272116⟩,⟨true,1657958668⟩⟩,
        ⟨⟨false,169205746⟩,⟨false,169745026⟩⟩, ⟨⟨true,16580689⟩,⟨true,16513745⟩⟩,
        ⟨⟨false,1730302⟩,⟨false,1738783⟩⟩, ⟨⟨true,178758⟩,⟨true,177453⟩⟩,
        ⟨⟨false,18803⟩,⟨false,19244⟩⟩, ⟨⟨true,2181⟩,⟨true,1831⟩⟩, ⟨⟨false,90⟩,⟨false,427⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3310301332159⟩,⟨false,3311001218870⟩⟩, [
        ⟨⟨false,3300620717491⟩,⟨false,3301328375702⟩⟩,
        ⟨⟨true,189273996877⟩,⟨true,189014840797⟩⟩,
        ⟨⟨false,19292667128⟩,⟨false,19327210753⟩⟩, ⟨⟨true,1604323658⟩,⟨true,1599928679⟩⟩,
        ⟨⟨false,173513976⟩,⟨false,174063621⟩⟩, ⟨⟨true,15949770⟩,⟨true,15881459⟩⟩,
        ⟨⟨false,1778005⟩,⟨false,1786678⟩⟩, ⟨⟨true,171711⟩,⟨true,170337⟩⟩,
        ⟨⟨false,19320⟩,⟨false,19810⟩⟩, ⟨⟨true,2121⟩,⟨true,1724⟩⟩, ⟨⟨false,74⟩,⟨false,460⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3310301332159⟩,⟨false,3311001218870⟩⟩,
        ⟨⟨true,190077081613⟩,⟨true,189817867483⟩⟩,
        ⟨⟨false,19379746872⟩,⟨false,19414366071⟩⟩, ⟨⟨true,1612310152⟩,⟨true,1607900619⟩⟩,
        ⟨⟨false,174406470⟩,⟨false,174958348⟩⟩, ⟨⟨true,16035684⟩,⟨true,15967049⟩⟩,
        ⟨⟨false,1787781⟩,⟨false,1796504⟩⟩, ⟨⟨true,172678⟩,⟨true,171302⟩⟩,
        ⟨⟨false,19431⟩,⟨false,19924⟩⟩, ⟨⟨true,2134⟩,⟨true,1736⟩⟩, ⟨⟨false,75⟩,⟨false,460⟩⟩,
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
    ⟨true, ⟨⟨false,3091143192280⟩,⟨false,3092454233776⟩⟩, [
        ⟨⟨false,3073743560090⟩,⟨false,3075061511265⟩⟩,
        ⟨⟨true,325767046341⟩,⟨true,325412040139⟩⟩,
        ⟨⟨false,34660820306⟩,⟨false,34723115624⟩⟩, ⟨⟨true,3723020209⟩,⟨true,3713558163⟩⟩,
        ⟨⟨false,400112296⟩,⟨false,401450001⟩⟩, ⟨⟨true,43522266⟩,⟨true,43340910⟩⟩,
        ⟨⟨false,4718623⟩,⟨false,4742579⟩⟩, ⟨⟨true,519308⟩,⟨true,516175⟩⟩,
        ⟨⟨false,56706⟩,⟨false,57136⟩⟩, ⟨⟨true,6329⟩,⟨true,6240⟩⟩,
        ⟨⟨false,667⟩,⟨false,724⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3091143192280⟩,⟨false,3092454233776⟩⟩,
        ⟨⟨true,327631959784⟩,⟨true,327276293654⟩⟩,
        ⟨⟨false,34861688014⟩,⟨false,34924213782⟩⟩, ⟨⟨true,3744822405⟩,⟨true,3735317206⟩⟩,
        ⟨⟨false,402481334⟩,⟨false,403825815⟩⟩, ⟨⟨true,43782414⟩,⟨true,43600078⟩⟩,
        ⟨⟨false,4747100⟩,⟨false,4771193⟩⟩, ⟨⟨true,522469⟩,⟨true,519316⟩⟩,
        ⟨⟨false,57055⟩,⟨false,57487⟩⟩, ⟨⟨true,6368⟩,⟨true,6280⟩⟩,
        ⟨⟨false,674⟩,⟨false,727⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4714798346125⟩,⟨false,4716682745354⟩⟩, [
        ⟨⟨false,4692557291584⟩,⟨false,4694452105826⟩⟩,
        ⟨⟨true,450202651956⟩,⟨true,449689024796⟩⟩,
        ⟨⟨false,44314089110⟩,⟨false,44398351182⟩⟩, ⟨⟨true,4483696489⟩,⟨true,4471692111⟩⟩,
        ⟨⟨false,460266853⟩,⟨false,461875884⟩⟩, ⟨⟨true,48368200⟩,⟨true,48159124⟩⟩,
        ⟨⟨false,5107870⟩,⟨false,5134610⟩⟩, ⟨⟨true,551289⟩,⟨true,547853⟩⟩,
        ⟨⟨false,59285⟩,⟨false,59779⟩⟩, ⟨⟨true,6569⟩,⟨true,6430⟩⟩,
        ⟨⟨false,663⟩,⟨false,769⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4714798346125⟩,⟨false,4716682745354⟩⟩,
        ⟨⟨true,452447941073⟩,⟨true,451933516555⟩⟩,
        ⟨⟨false,44545127864⟩,⟨false,44629666211⟩⟩, ⟨⟨true,4507922024⟩,⟨true,4495867850⟩⟩,
        ⟨⟨false,462831142⟩,⟨false,464447741⟩⟩, ⟨⟨true,48644332⟩,⟨true,48434191⟩⟩,
        ⟨⟨false,5137653⟩,⟨false,5164533⟩⟩, ⟨⟨true,554556⟩,⟨true,551101⟩⟩,
        ⟨⟨false,59643⟩,⟨false,60139⟩⟩, ⟨⟨true,6610⟩,⟨true,6470⟩⟩,
        ⟨⟨false,670⟩,⟨false,772⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5539838525950⟩,⟨false,5541956298421⟩⟩, [
        ⟨⟨false,5516639822783⟩,⟨false,5518769258046⟩⟩,
        ⟨⟨true,489331774704⟩,⟨true,488748315456⟩⟩,
        ⟨⟨false,46223594743⟩,⟨false,46314470859⟩⟩, ⟨⟨true,4580106778⟩,⟨true,4567593669⟩⟩,
        ⟨⟨false,465195018⟩,⟨false,466840118⟩⟩, ⟨⟨true,48628825⟩,⟨true,48417262⟩⟩,
        ⟨⟨false,5121593⟩,⟨false,5148531⟩⟩, ⟨⟨true,552063⟩,⟨true,548572⟩⟩,
        ⟨⟨false,59305⟩,⟨false,59847⟩⟩, ⟨⟨true,6601⟩,⟨true,6414⟩⟩,
        ⟨⟨false,647⟩,⟨false,801⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5539838525950⟩,⟨false,5541956298421⟩⟩,
        ⟨⟨true,491625188394⟩,⟨true,491040903299⟩⟩,
        ⟨⟨false,46457105081⟩,⟨false,46548263947⟩⟩, ⟨⟨true,4604462409⟩,⟨true,4591898881⟩⟩,
        ⟨⟨false,467766197⟩,⟨false,469418919⟩⟩, ⟨⟨true,48905333⟩,⟨true,48692698⟩⟩,
        ⟨⟨false,5151397⟩,⟨false,5178475⟩⟩, ⟨⟨true,555332⟩,⟨true,551822⟩⟩,
        ⟨⟨false,59663⟩,⟨false,60207⟩⟩, ⟨⟨true,6642⟩,⟨true,6454⟩⟩,
        ⟨⟨false,654⟩,⟨false,804⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5945405842164⟩,⟨false,5947610135650⟩⟩, [
        ⟨⟨false,5922128262611⟩,⟨false,5924344407219⟩⟩,
        ⟨⟨true,496560756744⟩,⟨true,495946622638⟩⟩,
        ⟨⟨false,46380474651⟩,⟨false,46472672182⟩⟩, ⟨⟨true,4583909736⟩,⟨true,4571347743⟩⟩,
        ⟨⟨false,465289660⟩,⟨false,466936533⟩⟩, ⟨⟨true,48631375⟩,⟨true,48419712⟩⟩,
        ⟨⟨false,5121640⟩,⟨false,5148626⟩⟩, ⟨⟨true,552095⟩,⟨true,548556⟩⟩,
        ⟨⟨false,59289⟩,⟨false,59879⟩⟩, ⟨⟨true,6633⟩,⟨true,6398⟩⟩,
        ⟨⟨false,631⟩,⟨false,833⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩], [
        ⟨⟨false,5945405842164⟩,⟨false,5947610135650⟩⟩,
        ⟨⟨true,498856062526⟩,⟨true,498241097504⟩⟩,
        ⟨⟨false,46614032570⟩,⟨false,46706513230⟩⟩, ⟨⟨true,4608266627⟩,⟨true,4595654193⟩⟩,
        ⟨⟨false,467860870⟩,⟨false,469515369⟩⟩, ⟨⟨true,48907885⟩,⟨true,48695150⟩⟩,
        ⟨⟨false,5151444⟩,⟨false,5178570⟩⟩, ⟨⟨true,555364⟩,⟨true,551806⟩⟩,
        ⟨⟨false,59647⟩,⟨false,60239⟩⟩, ⟨⟨true,6674⟩,⟨true,6438⟩⟩,
        ⟨⟨false,638⟩,⟨false,836⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6138265311814⟩,⟨false,6140511945963⟩⟩, [
        ⟨⟨false,6114966441317⟩,⟨false,6117225038900⟩⟩,
        ⟨⟨true,494229210140⟩,⟨true,493601379901⟩⟩,
        ⟨⟨false,46422770747⟩,⟨false,46515305227⟩⟩, ⟨⟨true,4583025592⟩,⟨true,4570453094⟩⟩,
        ⟨⟨false,465309608⟩,⟨false,466956855⟩⟩, ⟨⟨true,48630923⟩,⟨true,48419206⟩⟩,
        ⟨⟨false,5121632⟩,⟨false,5148666⟩⟩, ⟨⟨true,552112⟩,⟨true,548525⟩⟩,
        ⟨⟨false,59273⟩,⟨false,59911⟩⟩, ⟨⟨true,6650⟩,⟨true,6367⟩⟩,
        ⟨⟨false,615⟩,⟨false,865⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6138265311814⟩,⟨false,6140511945963⟩⟩,
        ⟨⟨true,496524069865⟩,⟨true,495895411315⟩⟩,
        ⟨⟨false,46656338731⟩,⟨false,46749156346⟩⟩, ⟨⟨true,4607382246⟩,⟨true,4594759305⟩⟩,
        ⟨⟨false,467880824⟩,⟨false,469535696⟩⟩, ⟨⟨true,48907433⟩,⟨true,48694643⟩⟩,
        ⟨⟨false,5151436⟩,⟨false,5178610⟩⟩, ⟨⟨true,555381⟩,⟨true,551775⟩⟩,
        ⟨⟨false,59631⟩,⟨false,60271⟩⟩, ⟨⟨true,6691⟩,⟨true,6407⟩⟩,
        ⟨⟨false,622⟩,⟨false,868⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6226981799825⟩,⟨false,6229257110267⟩⟩, [
        ⟨⟨false,6203600167369⟩,⟨false,6205887665013⟩⟩,
        ⟨⟨true,490482413565⟩,⟨true,489848284334⟩⟩,
        ⟨⟨false,46587734454⟩,⟨false,46680762747⟩⟩, ⟨⟨true,4575479932⟩,⟨true,4562875972⟩⟩,
        ⟨⟨false,465666690⟩,⟨false,467316041⟩⟩, ⟨⟨true,48613531⟩,⟨true,48401648⟩⟩,
        ⟨⟨false,5122479⟩,⟨false,5149567⟩⟩, ⟨⟨true,552090⟩,⟨true,548455⟩⟩,
        ⟨⟨false,59257⟩,⟨false,59943⟩⟩, ⟨⟨true,6666⟩,⟨true,6335⟩⟩,
        ⟨⟨false,599⟩,⟨false,897⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6226981799825⟩,⟨false,6229257110267⟩⟩,
        ⟨⟨true,492773488038⟩,⟨true,492138535254⟩⟩,
        ⟨⟨false,46821481661⟩,⟨false,46914792994⟩⟩, ⟨⟨true,4599827847⟩,⟨true,4587173435⟩⟩,
        ⟨⟨false,468238341⟩,⟨false,469895319⟩⟩, ⟨⟨true,48890020⟩,⟨true,48677062⟩⟩,
        ⟨⟨false,5152284⟩,⟨false,5179512⟩⟩, ⟨⟨true,555359⟩,⟨true,551705⟩⟩,
        ⟨⟨false,59615⟩,⟨false,60303⟩⟩, ⟨⟨true,6707⟩,⟨true,6375⟩⟩,
        ⟨⟨false,606⟩,⟨false,900⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6266461488817⟩,⟨false,6268753729560⟩⟩, [
        ⟨⟨false,6242973967532⟩,⟨false,6245278552051⟩⟩,
        ⟨⟨true,487619389625⟩,⟨true,486982251297⟩⟩,
        ⟨⟨false,46798851307⟩,⟨false,46892288007⟩⟩, ⟨⟨true,4559691725⟩,⟨true,4547044899⟩⟩,
        ⟨⟨false,466863691⟩,⟨false,468517175⟩⟩, ⟨⟨true,48521603⟩,⟨true,48309284⟩⟩,
        ⟨⟨false,5129608⟩,⟨false,5156778⟩⟩, ⟨⟨true,551551⟩,⟨true,547868⟩⟩,
        ⟨⟨false,59277⟩,⟨false,60011⟩⟩, ⟨⟨true,6682⟩,⟨true,6303⟩⟩,
        ⟨⟨false,583⟩,⟨false,929⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6266461488817⟩,⟨false,6268753729560⟩⟩,
        ⟨⟨true,489902545473⟩,⟨true,489264588151⟩⟩,
        ⟨⟨false,47033198886⟩,⟨false,47126918738⟩⟩, ⟨⟨true,4583993515⟩,⟨true,4571296203⟩⟩,
        ⟨⟨false,469438930⟩,⟨false,471100045⟩⟩, ⟨⟨true,48797809⟩,⟨true,48584416⟩⟩,
        ⟨⟨false,5159436⟩,⟨false,5186747⟩⟩, ⟨⟨true,554820⟩,⟨true,551114⟩⟩,
        ⟨⟨false,59635⟩,⟨false,60371⟩⟩, ⟨⟨true,6723⟩,⟨true,6343⟩⟩,
        ⟨⟨false,590⟩,⟨false,932⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6283457578349⟩,⟨false,6285758934882⟩⟩, [
        ⟨⟨false,6259878684967⟩,⟨false,6262192463469⟩⟩,
        ⟨⟨true,485871391933⟩,⟨true,485232601694⟩⟩,
        ⟨⟨false,46980876199⟩,⟨false,47074583717⟩⟩, ⟨⟨true,4540601754⟩,⟨true,4527914786⟩⟩,
        ⟨⟨false,468880084⟩,⟨false,470538963⟩⟩, ⟨⟨true,48307130⟩,⟨true,48094095⟩⟩,
        ⟨⟨false,5152558⟩,⟨false,5179858⟩⟩, ⟨⟨true,549099⟩,⟨true,545355⟩⟩,
        ⟨⟨false,59524⟩,⟨false,60306⟩⟩, ⟨⟨true,6678⟩,⟨true,6251⟩⟩,
        ⟨⟨false,567⟩,⟨false,961⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6283457578349⟩,⟨false,6285758934882⟩⟩,
        ⟨⟨true,488144964193⟩,⟨true,487505358292⟩⟩,
        ⟨⟨false,47216236012⟩,⟨false,47310227066⟩⟩, ⟨⟨true,4564795866⟩,⟨true,4552058318⟩⟩,
        ⟨⟨false,471466857⟩,⟨false,473133382⟩⟩, ⟨⟨true,48582090⟩,⟨true,48367984⟩⟩,
        ⟨⟨false,5182521⟩,⟨false,5209963⟩⟩, ⟨⟨true,552350⟩,⟨true,548589⟩⟩,
        ⟨⟨false,59882⟩,⟨false,60666⟩⟩, ⟨⟨true,6719⟩,⟨true,6291⟩⟩,
        ⟨⟨false,574⟩,⟨false,964⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,412316860416⟩,⟨true,401744633226⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,412316860416⟩,⟨true,401744633226⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z32B1
