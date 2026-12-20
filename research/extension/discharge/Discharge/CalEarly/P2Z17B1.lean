import Discharge.CalEarly.P2Z17D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z17B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z17D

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

private def midA : Iv := ⟨⟨false,14609884854050⟩,⟨false,14611964627602⟩⟩
private def halfA : Iv := ⟨⟨false,3794826956221⟩,⟨false,3794875044089⟩⟩
private def midB : Iv := ⟨⟨false,22411340320061⟩,⟨false,22413536416500⟩⟩
private def halfB : Iv := ⟨⟨false,4006628509785⟩,⟨false,4006696744814⟩⟩
private def midDiff : Iv := ⟨⟨true,7801571788901⟩,⟨true,7801455466009⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3885443563321⟩,⟨true,3885384085608⟩⟩,
    ⟨⟨false,129388352461⟩,⟨false,129388785698⟩⟩, ⟨⟨false,814842597⟩,⟨false,814940711⟩⟩,
    ⟨⟨true,15756680⟩,⟨true,15755646⟩⟩, ⟨⟨true,771100⟩,⟨true,771032⟩⟩,
    ⟨⟨false,15056⟩,⟨false,15061⟩⟩, ⟨⟨false,810⟩,⟨false,814⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3885381505822⟩,⟨false,3885446175604⟩⟩,
    ⟨⟨false,131924732959⟩,⟨false,131925732623⟩⟩, ⟨⟨false,1167560398⟩,⟨false,1167658302⟩⟩,
    ⟨⟨true,13628720⟩,⟨true,13628576⟩⟩, ⟨⟨true,1036235⟩,⟨true,1036137⟩⟩,
    ⟨⟨false,10991⟩,⟨false,10996⟩⟩, ⟨⟨false,1335⟩,⟨false,1339⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1144807081764⟩,⟨false,1145130670829⟩⟩, [
        ⟨⟨false,1138658304178⟩,⟨false,1138985514269⟩⟩,
        ⟨⟨true,117838422858⟩,⟨true,117734778119⟩⟩,
        ⟨⟨false,12250755308⟩,⟨false,12269350609⟩⟩, ⟨⟨true,1285414547⟩,⟨true,1282592820⟩⟩,
        ⟨⟨false,135078935⟩,⟨false,135474304⟩⟩, ⟨⟨true,14360024⟩,⟨true,14307080⟩⟩,
        ⟨⟨false,1523551⟩,⟨false,1530467⟩⟩, ⟨⟨true,163974⟩,⟨true,163060⟩⟩,
        ⟨⟨false,17524⟩,⟨false,17669⟩⟩, ⟨⟨true,1931⟩,⟨true,1874⟩⟩,
        ⟨⟨false,180⟩,⟨false,232⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1144807081764⟩,⟨false,1145130670829⟩⟩,
        ⟨⟨true,118482250954⟩,⟨true,118378543391⟩⟩,
        ⟨⟨false,12318556801⟩,⟨false,12337208130⟩⟩, ⟨⟨true,1292607533⟩,⟨true,1289774330⟩⟩,
        ⟨⟨false,135843717⟩,⟨false,136240933⟩⟩, ⟨⟨true,14442158⟩,⟨true,14388940⟩⟩,
        ⟨⟨false,1532359⟩,⟨false,1539309⟩⟩, ⟨⟨true,164926⟩,⟨true,164015⟩⟩,
        ⟨⟨false,17626⟩,⟨false,17769⟩⟩, ⟨⟨true,1942⟩,⟨true,1882⟩⟩,
        ⟨⟨false,182⟩,⟨false,233⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1936864075684⟩,⟨false,1937361098594⟩⟩, [
        ⟨⟨false,1928482356760⟩,⟨false,1928985092976⟩⟩,
        ⟨⟨true,176841837672⟩,⟨true,176676272035⟩⟩,
        ⟨⟨false,16703589313⟩,⟨false,16730910039⟩⟩, ⟨⟨true,1626752023⟩,⟨true,1622927042⟩⟩,
        ⟨⟨false,161376159⟩,⟨false,161877137⟩⟩, ⟨⟨true,16423220⟩,⟨true,16359650⟩⟩,
        ⟨⟨false,1685240⟩,⟨false,1693219⟩⟩, ⟨⟨true,176936⟩,⟨true,175891⟩⟩,
        ⟨⟨false,18531⟩,⟨false,18729⟩⟩, ⟨⟨true,2040⟩,⟨true,1932⟩⟩,
        ⟨⟨false,166⟩,⟨false,266⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1936864075684⟩,⟨false,1937361098594⟩⟩,
        ⟨⟨true,177656346779⟩,⟨true,177490706937⟩⟩,
        ⟨⟨false,16784578572⟩,⟨false,16811970390⟩⟩, ⟨⟨true,1634976742⟩,⟨true,1631137932⟩⟩,
        ⟨⟨false,162222037⟩,⟨false,162725151⟩⟩, ⟨⟨true,16511827⟩,⟨true,16447956⟩⟩,
        ⟨⟨false,1694563⟩,⟨false,1702577⟩⟩, ⟨⟨true,177930⟩,⟨true,176888⟩⟩,
        ⟨⟨false,18635⟩,⟨false,18832⟩⟩, ⟨⟨true,2051⟩,⟨true,1941⟩⟩,
        ⟨⟨false,168⟩,⟨false,267⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2468823730814⟩,⟨false,2469403665459⟩⟩, [
        ⟨⟨false,2459867992562⟩,⟨false,2460454542681⟩⟩,
        ⟨⟨true,201140554082⟩,⟨true,200938003754⟩⟩,
        ⟨⟨false,17848273855⟩,⟨false,17879109707⟩⟩, ⟨⟨true,1682610312⟩,⟨true,1678519344⟩⟩,
        ⟨⟨false,164143860⟩,⟨false,164663312⟩⟩, ⟨⟨true,16565162⟩,⟨true,16500336⟩⟩,
        ⟨⟨false,1692501⟩,⟨false,1700595⟩⟩, ⟨⟨true,177346⟩,⟨true,176250⟩⟩,
        ⟨⟨false,18531⟩,⟨false,18777⟩⟩, ⟨⟨true,2072⟩,⟨true,1916⟩⟩,
        ⟨⟨false,150⟩,⟨false,298⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2468823730814⟩,⟨false,2469403665459⟩⟩,
        ⟨⟨true,201982946517⟩,⟨true,201780315888⟩⟩,
        ⟨⟨false,17930651008⟩,⟨false,17961560924⟩⟩, ⟨⟨true,1690905883⟩,⟨true,1686800793⟩⟩,
        ⟨⟨false,164993388⟩,⟨false,165514997⟩⟩, ⟨⟨true,16653963⟩,⟨true,16588835⟩⟩,
        ⟨⟨false,1701835⟩,⟨false,1709961⟩⟩, ⟨⟨true,178341⟩,⟨true,177247⟩⟩,
        ⟨⟨false,18635⟩,⟨false,18880⟩⟩, ⟨⟨true,2083⟩,⟨true,1925⟩⟩,
        ⟨⟨false,152⟩,⟨false,299⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2815639676992⟩,⟨false,2816251984035⟩⟩, [
        ⟨⟨false,2806624233435⟩,⟨false,2807243321447⟩⟩,
        ⟨⟨true,206883096553⟩,⟨true,206658173822⟩⟩,
        ⟨⟨false,17967034857⟩,⟨false,17998805451⟩⟩, ⟨⟨true,1685375295⟩,⟨true,1681250964⟩⟩,
        ⟨⟨false,164210332⟩,⟨false,164730970⟩⟩, ⟨⟨true,16566901⟩,⟨true,16501997⟩⟩,
        ⟨⟨false,1692524⟩,⟨false,1700666⟩⟩, ⟨⟨true,177378⟩,⟨true,176234⟩⟩,
        ⟨⟨false,18515⟩,⟨false,18809⟩⟩, ⟨⟨true,2104⟩,⟨true,1900⟩⟩,
        ⟨⟨false,134⟩,⟨false,330⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2815639676992⟩,⟨false,2816251984035⟩⟩,
        ⟨⟨true,207726864824⟩,⟨true,207501858827⟩⟩,
        ⟨⟨false,18049445423⟩,⟨false,18081290329⟩⟩, ⟨⟨true,1693671721⟩,⟨true,1689533258⟩⟩,
        ⟨⟨false,165059880⟩,⟨false,165582676⟩⟩, ⟨⟨true,16655702⟩,⟨true,16590496⟩⟩,
        ⟨⟨false,1701858⟩,⟨false,1710032⟩⟩, ⟨⟨true,178373⟩,⟨true,177231⟩⟩,
        ⟨⟨false,18619⟩,⟨false,18912⟩⟩, ⟨⟨true,2115⟩,⟨true,1909⟩⟩,
        ⟨⟨false,136⟩,⟨false,331⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3035123854251⟩,⟨false,3035757470104⟩⟩, [
        ⟨⟨false,3026082469857⟩,⟨false,3026722983423⟩⟩,
        ⟨⟨true,204076203132⟩,⟨true,203837396150⟩⟩,
        ⟨⟨false,18018597947⟩,⟨false,18050759991⟩⟩, ⟨⟨true,1684293722⟩,⟨true,1680156814⟩⟩,
        ⟨⟨false,164234692⟩,⟨false,164755776⟩⟩, ⟨⟨true,16566346⟩,⟨true,16501386⟩⟩,
        ⟨⟨false,1692519⟩,⟨false,1700709⟩⟩, ⟨⟨true,177394⟩,⟨true,176202⟩⟩,
        ⟨⟨false,18499⟩,⟨false,18841⟩⟩, ⟨⟨true,2120⟩,⟨true,1868⟩⟩,
        ⟨⟨false,118⟩,⟨false,362⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3035123854251⟩,⟨false,3035757470104⟩⟩,
        ⟨⟨true,204919425767⟩,⟨true,204680538793⟩⟩,
        ⟨⟨false,18101020776⟩,⟨false,18133257194⟩⟩, ⟨⟨true,1692589860⟩,⟨true,1688438818⟩⟩,
        ⟨⟨false,165084249⟩,⟨false,165607489⟩⟩, ⟨⟨true,16655147⟩,⟨true,16589885⟩⟩,
        ⟨⟨false,1701853⟩,⟨false,1710075⟩⟩, ⟨⟨true,178389⟩,⟨true,177199⟩⟩,
        ⟨⟨false,18603⟩,⟨false,18944⟩⟩, ⟨⟨true,2131⟩,⟨true,1877⟩⟩,
        ⟨⟨false,120⟩,⟨false,363⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3169954519515⟩,⟨false,3170612188671⟩⟩, [
        ⟨⟨false,3160787226390⟩,⟨false,3161452099641⟩⟩,
        ⟨⟨true,198375048001⟩,⟨true,198127364072⟩⟩,
        ⟨⟨false,18269636804⟩,⟨false,18302472275⟩⟩, ⟨⟨true,1672831823⟩,⟨true,1668648322⟩⟩,
        ⟨⟨false,164775057⟩,⟨false,165299286⟩⟩, ⟨⟨true,16540172⟩,⟨true,16474979⟩⟩,
        ⟨⟨false,1693797⟩,⟨false,1702045⟩⟩, ⟨⟨true,177352⟩,⟨true,176112⟩⟩,
        ⟨⟨false,18483⟩,⟨false,18873⟩⟩, ⟨⟨true,2136⟩,⟨true,1836⟩⟩,
        ⟨⟨false,102⟩,⟨false,394⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3169954519515⟩,⟨false,3170612188671⟩⟩,
        ⟨⟨true,199212520692⟩,⟨true,198964764906⟩⟩,
        ⟨⟨false,18352330842⟩,⟨false,18385240533⟩⟩, ⟨⟨true,1681114824⟩,⟨true,1676917154⟩⟩,
        ⟨⟨false,165625264⟩,⟨false,166151654⟩⟩, ⟨⟨true,16628941⟩,⟨true,16563446⟩⟩,
        ⟨⟨false,1703131⟩,⟨false,1711411⟩⟩, ⟨⟨true,178347⟩,⟨true,177109⟩⟩,
        ⟨⟨false,18587⟩,⟨false,18976⟩⟩, ⟨⟨true,2147⟩,⟨true,1845⟩⟩,
        ⟨⟨false,104⟩,⟨false,395⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3250357461457⟩,⟨false,3251036121260⟩⟩, [
        ⟨⟨false,3240978567313⟩,⟨false,3241664728303⟩⟩,
        ⟨⟨true,192598552419⟩,⟨true,192345069329⟩⟩,
        ⟨⟨false,18691578630⟩,⟨false,18725165119⟩⟩, ⟨⟨true,1641585161⟩,⟨true,1637324825⟩⟩,
        ⟨⟨false,167119537⟩,⟨false,167651577⟩⟩, ⟨⟨true,16362069⟩,⟨true,16296071⟩⟩,
        ⟨⟨false,1707472⟩,⟨false,1715828⟩⟩, ⟨⟨true,176311⟩,⟨true,175018⟩⟩,
        ⟨⟨false,18543⟩,⟨false,18981⟩⟩, ⟨⟨true,2151⟩,⟨true,1803⟩⟩, ⟨⟨false,86⟩,⟨false,426⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3250357461457⟩,⟨false,3251036121260⟩⟩,
        ⟨⟨true,193420355902⟩,⟨true,193166809635⟩⟩,
        ⟨⟨false,18775448578⟩,⟨false,18809109287⟩⟩, ⟨⟨true,1649778805⟩,⟨true,1645504240⟩⟩,
        ⟨⟨false,167976613⟩,⟨false,168510828⟩⟩, ⟨⟨true,16450305⟩,⟨true,16384004⟩⟩,
        ⟨⟨false,1716849⟩,⟨false,1725237⟩⟩, ⟨⟨true,177302⟩,⟨true,176012⟩⟩,
        ⟨⟨false,18647⟩,⟨false,19084⟩⟩, ⟨⟨true,2162⟩,⟨true,1812⟩⟩, ⟨⟨false,88⟩,⟨false,427⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3296900309586⟩,⟨false,3297595031479⟩⟩, [
        ⟨⟨false,3287278345171⟩,⟨false,3287980781086⟩⟩,
        ⟨⟨true,187879888302⟩,⟨true,187622576119⟩⟩,
        ⟨⟨false,19175861776⟩,⟨false,19210124708⟩⟩, ⟨⟨true,1591530398⟩,⟨true,1587173677⟩⟩,
        ⟨⟨false,172329231⟩,⟨false,172873901⟩⟩, ⟨⟨true,15816195⟩,⟨true,15748505⟩⟩,
        ⟨⟨false,1765034⟩,⟨false,1773633⟩⟩, ⟨⟨true,170220⟩,⟨true,168856⟩⟩,
        ⟨⟨false,19171⟩,⟨false,19662⟩⟩, ⟨⟨true,2104⟩,⟨true,1708⟩⟩, ⟨⟨false,71⟩,⟨false,459⟩⟩,
        ⟨⟨true,208⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3296900309586⟩,⟨false,3297595031479⟩⟩,
        ⟨⟨true,188676568865⟩,⟨true,188419199477⟩⟩,
        ⟨⟨false,19262346627⟩,⟨false,19296684427⟩⟩, ⟨⟨true,1599450005⟩,⟨true,1595078875⟩⟩,
        ⟨⟨false,173215214⟩,⟨false,173762093⟩⟩, ⟨⟨true,15901363⟩,⟨true,15833362⟩⟩,
        ⟨⟨false,1774740⟩,⟨false,1783370⟩⟩, ⟨⟨true,171179⟩,⟨true,169817⟩⟩,
        ⟨⟨false,19280⟩,⟨false,19769⟩⟩, ⟨⟨true,2115⟩,⟨true,1717⟩⟩, ⟨⟨false,73⟩,⟨false,460⟩⟩,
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
    ⟨true, ⟨⟨false,3063859893406⟩,⟨false,3065156087905⟩⟩, [
        ⟨⟨false,3046622531774⟩,⟨false,3047926226789⟩⟩,
        ⟨⟨true,322810238375⟩,⟨true,322452985651⟩⟩,
        ⟨⟨false,34336374669⟩,⟨false,34399275821⟩⟩, ⟨⟨true,3687376988⟩,⟨true,3677814411⟩⟩,
        ⟨⟨false,396156412⟩,⟨false,397508394⟩⟩, ⟨⟨true,43084421⟩,⟨true,42901192⟩⟩,
        ⟨⟨false,4669541⟩,⟨false,4693731⟩⟩, ⟨⟨true,513832⟩,⟨true,510677⟩⟩,
        ⟨⟨false,56086⟩,⟨false,56521⟩⟩, ⟨⟨true,6260⟩,⟨true,6170⟩⟩,
        ⟨⟨false,661⟩,⟨false,716⟩⟩, ⟨⟨true,102⟩,⟨true,53⟩⟩], [
        ⟨⟨false,3063859893406⟩,⟨false,3065156087905⟩⟩,
        ⟨⟨true,324657228285⟩,⟨true,324299359221⟩⟩,
        ⟨⟨false,34535263256⟩,⟨false,34598392079⟩⟩, ⟨⟨true,3708959046⟩,⟨true,3699353431⟩⟩,
        ⟨⟨false,398500893⟩,⟨false,399859651⟩⟩, ⟨⟨true,43341815⟩,⟨true,43157608⟩⟩,
        ⟨⟨false,4697712⟩,⟨false,4722039⟩⟩, ⟨⟨true,516963⟩,⟨true,513783⟩⟩,
        ⟨⟨false,56431⟩,⟨false,56866⟩⟩, ⟨⟨true,6300⟩,⟨true,6210⟩⟩,
        ⟨⟨false,665⟩,⟨false,721⟩⟩, ⟨⟨true,102⟩,⟨true,53⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4677127187758⟩,⟨false,4678991251466⟩⟩, [
        ⟨⟨false,4655082153049⟩,⟨false,4656957447486⟩⟩,
        ⟨⟨true,446413739783⟩,⟨true,445896013379⟩⟩,
        ⟨⟨false,43921882801⟩,⟨false,44007053888⟩⟩, ⟨⟨true,4442536860⟩,⟨true,4430396882⟩⟩,
        ⟨⟨false,455852620⟩,⟨false,457479504⟩⟩, ⟨⟨true,47892585⟩,⟨true,47681293⟩⟩,
        ⟨⟨false,5055600⟩,⟨false,5082601⟩⟩, ⟨⟨true,545545⟩,⟨true,542087⟩⟩,
        ⟨⟨false,58641⟩,⟨false,59143⟩⟩, ⟨⟨true,6499⟩,⟨true,6360⟩⟩,
        ⟨⟨false,657⟩,⟨false,761⟩⟩, ⟨⟨true,134⟩,⟨true,37⟩⟩], [
        ⟨⟨false,4677127187758⟩,⟨false,4678991251466⟩⟩,
        ⟨⟨true,448638327984⟩,⟨true,448119859105⟩⟩,
        ⟨⟨false,44150713978⟩,⟨false,44236158108⟩⟩, ⟨⟨true,4466523249⟩,⟨true,4454333594⟩⟩,
        ⟨⟨false,458390758⟩,⟨false,460025216⟩⟩, ⟨⟨true,48165833⟩,⟨true,47953467⟩⟩,
        ⟨⟨false,5085061⟩,⟨false,5112213⟩⟩, ⟨⟨true,548785⟩,⟨true,545298⟩⟩,
        ⟨⟨false,58997⟩,⟨false,59498⟩⟩, ⟨⟨true,6540⟩,⟨true,6400⟩⟩,
        ⟨⟨false,661⟩,⟨false,766⟩⟩, ⟨⟨true,134⟩,⟨true,37⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5498924896440⟩,⟨false,5501020438993⟩⟩, [
        ⟨⟨false,5475926652391⟩,⟨false,5478034745701⟩⟩,
        ⟨⟨true,485374914555⟩,⟨true,484786147851⟩⟩,
        ⟨⟨false,45822387153⟩,⟨false,45914286447⟩⟩, ⟨⟨true,4538468244⟩,⟨true,4525811401⟩⟩,
        ⟨⟨false,460754044⟩,⟨false,462417526⟩⟩, ⟨⟨true,48151756⟩,⟨true,47937942⟩⟩,
        ⟨⟨false,5069239⟩,⟨false,5096441⟩⟩, ⟨⟨true,546315⟩,⟨true,542800⟩⟩,
        ⟨⟨false,58660⟩,⟨false,59211⟩⟩, ⟨⟨true,6531⟩,⟨true,6344⟩⟩,
        ⟨⟨false,641⟩,⟨false,793⟩⟩, ⟨⟨true,166⟩,⟨true,21⟩⟩], [
        ⟨⟨false,5498924896440⟩,⟨false,5501020438993⟩⟩,
        ⟨⟨true,487647384573⟩,⟨true,487057849066⟩⟩,
        ⟨⟨false,46053676689⟩,⟨false,46145855453⟩⟩, ⟨⟨true,4562583995⟩,⟨true,4549876847⟩⟩,
        ⟨⟨false,463299032⟩,⟨false,464970137⟩⟩, ⟨⟨true,48425378⟩,⟨true,48210488⟩⟩,
        ⟨⟨false,5098721⟩,⟨false,5126073⟩⟩, ⟨⟨true,549556⟩,⟨true,546012⟩⟩,
        ⟨⟨false,59017⟩,⟨false,59566⟩⟩, ⟨⟨true,6572⟩,⟨true,6384⟩⟩,
        ⟨⟨false,645⟩,⟨false,798⟩⟩, ⟨⟨true,166⟩,⟨true,21⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5903915181308⟩,⟨false,5906096614947⟩⟩, [
        ⟨⟨false,5880838258396⟩,⟨false,5883032444909⟩⟩,
        ⟨⟨true,492588987043⟩,⟨true,491968845574⟩⟩,
        ⟨⟨false,45978846400⟩,⟨false,46072090912⟩⟩, ⟨⟨true,4542260251⟩,⟨true,4529553780⟩⟩,
        ⟨⟨false,460848352⟩,⟨false,462513633⟩⟩, ⟨⟨true,48154296⟩,⟨true,47940382⟩⟩,
        ⟨⟨false,5069286⟩,⟨false,5096536⟩⟩, ⟨⟨true,546347⟩,⟨true,542784⟩⟩,
        ⟨⟨false,58644⟩,⟨false,59243⟩⟩, ⟨⟨true,6563⟩,⟨true,6328⟩⟩,
        ⟨⟨false,625⟩,⟨false,825⟩⟩, ⟨⟨true,198⟩,⟨true,5⟩⟩], [
        ⟨⟨false,5903915181308⟩,⟨false,5906096614947⟩⟩,
        ⟨⟨true,494863343404⟩,⟨true,494242428239⟩⟩,
        ⟨⟨false,46210183359⟩,⟨false,46303707719⟩⟩, ⟨⟨true,4566377257⟩,⟨true,4553620462⟩⟩,
        ⟨⟨false,463393376⟩,⟨false,465066277⟩⟩, ⟨⟨true,48427920⟩,⟨true,48212929⟩⟩,
        ⟨⟨false,5098768⟩,⟨false,5126168⟩⟩, ⟨⟨true,549588⟩,⟨true,545996⟩⟩,
        ⟨⟨false,59001⟩,⟨false,59598⟩⟩, ⟨⟨true,6604⟩,⟨true,6368⟩⟩,
        ⟨⟨false,629⟩,⟨false,830⟩⟩, ⟨⟨true,198⟩,⟨true,5⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6096991489610⟩,⟨false,6099215062578⟩⟩, [
        ⟨⟨false,6073893237860⟩,⟨false,6076129680604⟩⟩,
        ⟨⟨true,490253877081⟩,⟨true,489619662446⟩⟩,
        ⟨⟨false,46021208951⟩,⟨false,46114799889⟩⟩, ⟨⟨true,4541374754⟩,⟨true,4528657518⟩⟩,
        ⟨⟨false,460868330⟩,⟨false,462533990⟩⟩, ⟨⟨true,48153844⟩,⟨true,47939875⟩⟩,
        ⟨⟨false,5069278⟩,⟨false,5096576⟩⟩, ⟨⟨true,546364⟩,⟨true,542753⟩⟩,
        ⟨⟨false,58628⟩,⟨false,59275⟩⟩, ⟨⟨true,6580⟩,⟨true,6297⟩⟩,
        ⟨⟨false,609⟩,⟨false,857⟩⟩, ⟨⟨true,215⟩,⟨false,26⟩⟩], [
        ⟨⟨false,6096991489610⟩,⟨false,6099215062578⟩⟩,
        ⟨⟨true,492527786621⟩,⟨true,491892800942⟩⟩,
        ⟨⟨false,46252555991⟩,⟨false,46346426781⟩⟩, ⟨⟨true,4565491522⟩,⟨true,4552723961⟩⟩,
        ⟨⟨false,463413359⟩,⟨false,465086640⟩⟩, ⟨⟨true,48427468⟩,⟨true,48212422⟩⟩,
        ⟨⟨false,5098760⟩,⟨false,5126208⟩⟩, ⟨⟨true,549605⟩,⟨true,545965⟩⟩,
        ⟨⟨false,58985⟩,⟨false,59630⟩⟩, ⟨⟨true,6621⟩,⟨true,6337⟩⟩,
        ⟨⟨false,613⟩,⟨false,862⟩⟩, ⟨⟨true,215⟩,⟨false,26⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6186037254671⟩,⟨false,6188289487909⟩⟩, [
        ⟨⟨false,6162855936348⟩,⟨false,6165121271072⟩⟩,
        ⟨⟨true,486493381610⟩,⟨true,485852674147⟩⟩,
        ⟨⟨false,46186765605⟩,⟨false,46280866394⟩⟩, ⟨⟨true,4533802548⟩,⟨true,4521052781⟩⟩,
        ⟨⟨false,461226634⟩,⟨false,462894465⟩⟩, ⟨⟨true,48136393⟩,⟨true,47922256⟩⟩,
        ⟨⟨false,5070128⟩,⟨false,5097479⟩⟩, ⟨⟨true,546342⟩,⟨true,542683⟩⟩,
        ⟨⟨false,58612⟩,⟨false,59307⟩⟩, ⟨⟨true,6596⟩,⟨true,6265⟩⟩,
        ⟨⟨false,593⟩,⟨false,889⟩⟩, ⟨⟨true,231⟩,⟨false,58⟩⟩], [
        ⟨⟨false,6186037254671⟩,⟨false,6188289487909⟩⟩,
        ⟨⟨true,488763492259⟩,⟨true,488122018696⟩⟩,
        ⟨⟨false,46418292495⟩,⟨false,46512673046⟩⟩, ⟨⟨true,4557910546⟩,⟨true,4545110445⟩⟩,
        ⟨⟨false,463772101⟩,⟨false,465447553⟩⟩, ⟨⟨true,48409994⟩,⟨true,48194780⟩⟩,
        ⟨⟨false,5099612⟩,⟨false,5127112⟩⟩, ⟨⟨true,549583⟩,⟨true,545894⟩⟩,
        ⟨⟨false,58969⟩,⟨false,59662⟩⟩, ⟨⟨true,6637⟩,⟨true,6305⟩⟩,
        ⟨⟨false,597⟩,⟨false,894⟩⟩, ⟨⟨true,231⟩,⟨false,58⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6225767212128⟩,⟨false,6228036424942⟩⟩, [
        ⟨⟨false,6202479358028⟩,⟨false,6204761835398⟩⟩,
        ⟨⟨true,483612610792⟩,⟨true,482968798998⟩⟩,
        ⟨⟨false,46399161334⟩,⟨false,46493684084⟩⟩, ⟨⟨true,4517920955⟩,⟨true,4505126856⟩⟩,
        ⟨⟨false,462430539⟩,⟨false,464102648⟩⟩, ⟨⟨true,48043952⟩,⟨true,47829364⟩⟩,
        ⟨⟨false,5077297⟩,⟨false,5104730⟩⟩, ⟨⟨true,545801⟩,⟨true,542091⟩⟩,
        ⟨⟨false,58632⟩,⟨false,59375⟩⟩, ⟨⟨true,6612⟩,⟨true,6233⟩⟩,
        ⟨⟨false,577⟩,⟨false,921⟩⟩, ⟨⟨true,247⟩,⟨false,90⟩⟩], [
        ⟨⟨false,6225767212128⟩,⟨false,6228036424942⟩⟩,
        ⟨⟨true,485874755574⟩,⟨true,485230182476⟩⟩,
        ⟨⟨false,46631292090⟩,⟨false,46726094723⟩⟩, ⟨⟨true,4541982565⟩,⟨true,4529138094⟩⟩,
        ⟨⟨false,464979614⟩,⟨false,466659349⟩⟩, ⟨⟨true,48317265⟩,⟨true,48101603⟩⟩,
        ⟨⟨false,5106803⟩,⟨false,5134385⟩⟩, ⟨⟨true,549040⟩,⟨true,545298⟩⟩,
        ⟨⟨false,58989⟩,⟨false,59730⟩⟩, ⟨⟨true,6653⟩,⟨true,6273⟩⟩,
        ⟨⟨false,581⟩,⟨false,926⟩⟩, ⟨⟨true,247⟩,⟨false,90⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6242916392783⟩,⟨false,6245194776975⟩⟩, [
        ⟨⟨false,6219536373371⟩,⟨false,6221828104424⟩⟩,
        ⟨⟨true,481849183580⟩,⟨true,481203673898⟩⟩,
        ⟨⟨false,46582759719⟩,⟨false,46677562529⟩⟩, ⟨⟨true,4498669441⟩,⟨true,4485833794⟩⟩,
        ⟨⟨false,464463627⟩,⟨false,466141322⟩⟩, ⟨⟨true,47827743⟩,⟨true,47612418⟩⟩,
        ⟨⟨false,5100428⟩,⟨false,5127995⟩⟩, ⟨⟨true,543329⟩,⟨true,539560⟩⟩,
        ⟨⟨false,58879⟩,⟨false,59671⟩⟩, ⟨⟨true,6608⟩,⟨true,6181⟩⟩,
        ⟨⟨false,561⟩,⟨false,953⟩⟩, ⟨⟨true,263⟩,⟨false,122⟩⟩], [
        ⟨⟨false,6242916392783⟩,⟨false,6245194776975⟩⟩,
        ⟨⟨true,484101663328⟩,⟨true,483455395883⟩⟩,
        ⟨⟨false,46815911130⟩,⟨false,46910994204⟩⟩, ⟨⟨true,4522622496⟩,⟨true,4509736382⟩⟩,
        ⟨⟨false,467024326⟩,⟨false,468709666⟩⟩, ⟨⟨true,48099800⟩,⟨true,47883398⟩⟩,
        ⟨⟨false,5130071⟩,⟨false,5157786⟩⟩, ⟨⟨true,546552⟩,⟨true,542752⟩⟩,
        ⟨⟨false,59237⟩,⟨false,60027⟩⟩, ⟨⟨true,6649⟩,⟨true,6219⟩⟩,
        ⟨⟨false,565⟩,⟨false,958⟩⟩, ⟨⟨true,263⟩,⟨false,122⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,729483676120⟩,⟨true,718911448930⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,729483676120⟩,⟨true,718911448930⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z17B1
