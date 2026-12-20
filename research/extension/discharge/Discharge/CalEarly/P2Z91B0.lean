import Discharge.CalEarly.P2Z91D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z91B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z91D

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

private def midA : Iv := ⟨⟨false,14915369883608⟩,⟨false,14917449916035⟩⟩
private def halfA : Iv := ⟨⟨false,3801838408339⟩,⟨false,3801886557815⟩⟩
private def midB : Iv := ⟨⟨false,22733822216896⟩,⟨false,22736018682293⟩⟩
private def halfB : Iv := ⟨⟨false,4016613924945⟩,⟨false,4016682208449⟩⟩
private def midDiff : Iv := ⟨⟨true,7818568766261⟩,⟨true,7818452333286⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3894247473819⟩,⟨true,3894182917758⟩⟩,
    ⟨⟨false,129450715363⟩,⟨false,129451150019⟩⟩, ⟨⟨false,829236193⟩,⟨false,829334331⟩⟩,
    ⟨⟨true,15608171⟩,⟨true,15607136⟩⟩, ⟨⟨true,780419⟩,⟨true,780351⟩⟩,
    ⟨⟨false,14807⟩,⟨false,14812⟩⟩, ⟨⟨false,824⟩,⟨false,828⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3894185091045⟩,⟨false,3894245332926⟩⟩,
    ⟨⟨false,132070240011⟩,⟨false,132071241223⟩⟩, ⟨⟨false,1181928596⟩,⟨false,1182026525⟩⟩,
    ⟨⟨true,13611151⟩,⟨true,13611006⟩⟩, ⟨⟨true,1049929⟩,⟨true,1049831⟩⟩,
    ⟨⟨false,10875⟩,⟨false,10880⟩⟩, ⟨⟨false,1368⟩,⟨false,1372⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1187018896117⟩,⟨false,1187358370151⟩⟩, [
        ⟨⟨false,1180641663616⟩,⟨false,1180985413803⟩⟩,
        ⟨⟨true,122200750065⟩,⟨true,122087130469⟩⟩,
        ⟨⟨false,12704788428⟩,⟨false,12725297319⟩⟩, ⟨⟨true,1333358937⟩,⟨true,1330243481⟩⟩,
        ⟨⟨false,140108796⟩,⟨false,140545122⟩⟩, ⟨⟨true,14899307⟩,⟨true,14840937⟩⟩,
        ⟨⟨false,1580511⟩,⟨false,1588119⟩⟩, ⟨⟨true,170164⟩,⟨true,169169⟩⟩,
        ⟨⟨false,18180⟩,⟨false,18335⟩⟩, ⟨⟨true,2001⟩,⟨true,1944⟩⟩,
        ⟨⟨false,189⟩,⟨false,238⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩], [
        ⟨⟨false,1187018896117⟩,⟨false,1187358370151⟩⟩,
        ⟨⟨true,122868533454⟩,⟨true,122754872275⟩⟩,
        ⟨⟨false,12775120841⟩,⟨false,12795688596⟩⟩, ⟨⟨true,1340821401⟩,⟨true,1337693622⟩⟩,
        ⟨⟨false,140902240⟩,⟨false,141340563⟩⟩, ⟨⟨true,14984530⟩,⟨true,14925874⟩⟩,
        ⟨⟨false,1589647⟩,⟨false,1597295⟩⟩, ⟨⟨true,171158⟩,⟨true,170158⟩⟩,
        ⟨⟨false,18289⟩,⟨false,18443⟩⟩, ⟨⟨true,2017⟩,⟨true,1955⟩⟩,
        ⟨⟨false,190⟩,⟨false,239⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,2000031499164⟩,⟨false,2000551679927⟩⟩, [
        ⟨⟨false,1991361626106⟩,⟨false,1991888491999⟩⟩,
        ⟨⟨true,182773881086⟩,⟨true,182592573008⟩⟩,
        ⟨⟨false,17276110725⟩,⟨false,17306177763⟩⟩, ⟨⟨true,1683870486⟩,⟨true,1679657435⟩⟩,
        ⟨⟨false,167109148⟩,⟨false,167660782⟩⟩, ⟨⟨true,17018425⟩,⟨true,16948486⟩⟩,
        ⟨⟨false,1746531⟩,⟨false,1755298⟩⟩, ⟨⟨true,183478⟩,⟨true,182343⟩⟩,
        ⟨⟨false,19213⟩,⟨false,19424⟩⟩, ⟨⟨true,2110⟩,⟨true,2004⟩⟩,
        ⟨⟨false,175⟩,⟨false,272⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩], [
        ⟨⟨false,2000031499164⟩,⟨false,2000551679927⟩⟩,
        ⟨⟨true,183616911661⟩,⟨true,183435559006⟩⟩,
        ⟨⟨false,17359985147⟩,⟨false,17390126695⟩⟩, ⟨⟨true,1692392522⟩,⟨true,1688164647⟩⟩,
        ⟨⟨false,167985875⟩,⟨false,168539805⟩⟩, ⟨⟨true,17110301⟩,⟨true,17040038⟩⟩,
        ⟨⟨false,1756199⟩,⟨false,1765004⟩⟩, ⟨⟨true,184518⟩,⟨true,183378⟩⟩,
        ⟨⟨false,19326⟩,⟨false,19536⟩⟩, ⟨⟨true,2126⟩,⟨true,2015⟩⟩,
        ⟨⟨false,176⟩,⟨false,273⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2540521227328⟩,⟨false,2541127420655⟩⟩, [
        ⟨⟨false,2531268048957⟩,⟨false,2531881951547⟩⟩,
        ⟨⟨true,207464122688⟩,⟨true,207242546033⟩⟩,
        ⟨⟨false,18439084603⟩,⟨false,18472965807⟩⟩, ⟨⟨true,1740636263⟩,⟨true,1736135825⟩⟩,
        ⟨⟨false,169920777⟩,⟨false,170492294⟩⟩, ⟨⟨true,17162679⟩,⟨true,17091386⟩⟩,
        ⟨⟨false,1753906⟩,⟨false,1762793⟩⟩, ⟨⟨true,183894⟩,⟨true,182708⟩⟩,
        ⟨⟨false,19213⟩,⟨false,19472⟩⟩, ⟨⟨true,2142⟩,⟨true,1988⟩⟩,
        ⟨⟨false,159⟩,⟨false,304⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩], [
        ⟨⟨false,2540521227328⟩,⟨false,2541127420655⟩⟩,
        ⟨⟨true,208335484183⟩,⟨true,208113859012⟩⟩,
        ⟨⟨false,18524369217⟩,⟨false,18558327971⟩⟩, ⟨⟨true,1749230291⟩,⟨true,1744714719⟩⟩,
        ⟨⟨false,170801213⟩,⟨false,171375049⟩⟩, ⟨⟨true,17254752⟩,⟨true,17183134⟩⟩,
        ⟨⟨false,1763583⟩,⟨false,1772508⟩⟩, ⟨⟨true,184935⟩,⟨true,183744⟩⟩,
        ⟨⟨false,19326⟩,⟨false,19584⟩⟩, ⟨⟨true,2158⟩,⟨true,1999⟩⟩,
        ⟨⟨false,160⟩,⟨false,305⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2889282371700⟩,⟨false,2889922255006⟩⟩, [
        ⟨⟨false,2879969189746⟩,⟨false,2880616973936⟩⟩,
        ⟨⟨true,213236473924⟩,⟨true,212990696533⟩⟩,
        ⟨⟨false,18558385370⟩,⟨false,18593262551⟩⟩, ⟨⟨true,1743413951⟩,⟨true,1738878222⟩⟩,
        ⟨⟨false,169987461⟩,⟨false,170560223⟩⟩, ⟨⟨true,17164423⟩,⟨true,17093048⟩⟩,
        ⟨⟨false,1753929⟩,⟨false,1762865⟩⟩, ⟨⟨true,183926⟩,⟨true,182692⟩⟩,
        ⟨⟨false,19197⟩,⟨false,19504⟩⟩, ⟨⟨true,2174⟩,⟨true,1972⟩⟩,
        ⟨⟨false,143⟩,⟨false,336⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩], [
        ⟨⟨false,2889282371700⟩,⟨false,2889922255006⟩⟩,
        ⟨⟨true,214109217016⟩,⟨true,213863388366⟩⟩,
        ⟨⟨false,18643703522⟩,⟨false,18678658498⟩⟩, ⟨⟨true,1752008836⟩,⟨true,1747457961⟩⟩,
        ⟨⟨false,170867918⟩,⟨false,171443003⟩⟩, ⟨⟨true,17256497⟩,⟨true,17184796⟩⟩,
        ⟨⟨false,1763606⟩,⟨false,1772580⟩⟩, ⟨⟨true,184967⟩,⟨true,183728⟩⟩,
        ⟨⟨false,19310⟩,⟨false,19616⟩⟩, ⟨⟨true,2190⟩,⟨true,1983⟩⟩,
        ⟨⟨false,144⟩,⟨false,337⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3107708655866⟩,⟨false,3108370478836⟩⟩, [
        ⟨⟨false,3098369582700⟩,⟨false,3099039436533⟩⟩,
        ⟨⟨true,210438631759⟩,⟨true,210177989883⟩⟩,
        ⟨⟨false,18609824045⟩,⟨false,18645116527⟩⟩, ⟨⟨true,1742333574⟩,⟨true,1737784606⟩⟩,
        ⟨⟨false,170011834⟩,⟨false,170585056⟩⟩, ⟨⟨true,17163865⟩,⟨true,17092434⟩⟩,
        ⟨⟨false,1753924⟩,⟨false,1762908⟩⟩, ⟨⟨true,183942⟩,⟨true,182660⟩⟩,
        ⟨⟨false,19181⟩,⟨false,19536⟩⟩, ⟨⟨true,2190⟩,⟨true,1940⟩⟩,
        ⟨⟨false,127⟩,⟨false,368⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩], [
        ⟨⟨false,3107708655866⟩,⟨false,3108370478836⟩⟩,
        ⟨⟨true,211310829599⟩,⟨true,211050139833⟩⟩,
        ⟨⟨false,18695154469⟩,⟨false,18730524808⟩⟩, ⟨⟨true,1750928169⟩,⟨true,1746364053⟩⟩,
        ⟨⟨false,170892299⟩,⟨false,171467841⟩⟩, ⟨⟨true,17255939⟩,⟨true,17184181⟩⟩,
        ⟨⟨false,1763601⟩,⟨false,1772623⟩⟩, ⟨⟨true,184983⟩,⟨true,183696⟩⟩,
        ⟨⟨false,19294⟩,⟨false,19648⟩⟩, ⟨⟨true,2206⟩,⟨true,1951⟩⟩,
        ⟨⟨false,128⟩,⟨false,369⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3240483345510⟩,⟨false,3241169368437⟩⟩, [
        ⟨⟨false,3231020043080⟩,⟨false,3231714425608⟩⟩,
        ⟨⟨true,204819456117⟩,⟨true,204549446529⟩⟩,
        ⟨⟨false,18857461434⟩,⟨false,18893470900⟩⟩, ⟨⟨true,1731017446⟩,⟨true,1726419155⟩⟩,
        ⟨⟨false,170545785⟩,⟨false,171122315⟩⟩, ⟨⟨true,17137978⟩,⟨true,17066305⟩⟩,
        ⟨⟨false,1755190⟩,⟨false,1764230⟩⟩, ⟨⟨true,183900⟩,⟨true,182570⟩⟩,
        ⟨⟨false,19165⟩,⟨false,19568⟩⟩, ⟨⟨true,2206⟩,⟨true,1908⟩⟩,
        ⟨⟨false,111⟩,⟨false,400⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩], [
        ⟨⟨false,3240483345510⟩,⟨false,3241169368437⟩⟩,
        ⟨⟨true,205685976046⟩,⟨true,205415927114⟩⟩,
        ⟨⟨false,18943059895⟩,⟨false,18979147070⟩⟩, ⟨⟨true,1739599046⟩,⟨true,1734985572⟩⟩,
        ⟨⟨false,171426895⟩,⟨false,172005747⟩⟩, ⟨⟨true,17230022⟩,⟨true,17158017⟩⟩,
        ⟨⟨false,1764867⟩,⟨false,1773946⟩⟩, ⟨⟨true,184941⟩,⟨true,183606⟩⟩,
        ⟨⟨false,19278⟩,⟨false,19680⟩⟩, ⟨⟨true,2222⟩,⟨true,1919⟩⟩,
        ⟨⟨false,112⟩,⟨false,401⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3318821957578⟩,⟨false,3319528775585⟩⟩, [
        ⟨⟨false,3309152133343⟩,⟨false,3309867627025⟩⟩,
        ⟨⟨true,199186787665⟩,⟨true,198910763945⟩⟩,
        ⟨⟨false,19269221612⟩,⟨false,19306016986⟩⟩, ⟨⟨true,1700500794⟩,⟨true,1695821708⟩⟩,
        ⟨⟨false,172837308⟩,⟨false,173422024⟩⟩, ⟨⟨true,16963755⟩,⟨true,16891249⟩⟩,
        ⟨⟨false,1768578⟩,⟨false,1777726⟩⟩, ⟨⟨true,182882⟩,⟨true,181496⟩⟩,
        ⟨⟨false,19224⟩,⟨false,19675⟩⟩, ⟨⟨true,2221⟩,⟨true,1875⟩⟩, ⟨⟨false,95⟩,⟨false,432⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩], [
        ⟨⟨false,3318821957578⟩,⟨false,3319528775585⟩⟩,
        ⟨⟨true,200038002552⟩,⟨true,199761948840⟩⟩,
        ⟨⟨false,19355969558⟩,⟨false,19392842647⟩⟩, ⟨⟨true,1708994980⟩,⟨true,1704300642⟩⟩,
        ⟨⟨false,173725145⟩,⟨false,174312191⟩⟩, ⟨⟨true,17055276⟩,⟨true,16982432⟩⟩,
        ⟨⟨false,1778296⟩,⟨false,1787487⟩⟩, ⟨⟨true,183920⟩,⟨true,182529⟩⟩,
        ⟨⟨false,19337⟩,⟨false,19787⟩⟩, ⟨⟨true,2237⟩,⟨true,1886⟩⟩, ⟨⟨false,96⟩,⟨false,433⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3363684778817⟩,⟨false,3364407299257⟩⟩, [
        ⟨⟨false,3353780265730⟩,⟨false,3354511688051⟩⟩,
        ⟨⟨true,194634860083⟩,⟨true,194354936853⟩⟩,
        ⟨⟨false,19736762008⟩,⟨false,19774253010⟩⟩, ⟨⟨true,1652138375⟩,⟨true,1647359536⟩⟩,
        ⟨⟨false,177874854⟩,⟨false,178472682⟩⟩, ⟨⟨true,16435498⟩,⟨true,16361243⟩⟩,
        ⟨⟨false,1824328⟩,⟨false,1833728⟩⟩, ⟨⟨true,176980⟩,⟨true,175520⟩⟩,
        ⟨⟨false,19835⟩,⟨false,20336⟩⟩, ⟨⟨true,2176⟩,⟨true,1781⟩⟩, ⟨⟨false,80⟩,⟨false,465⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩], [
        ⟨⟨false,3363684778817⟩,⟨false,3364407299257⟩⟩,
        ⟨⟨true,195461799070⟩,⟨true,195181852848⟩⟩,
        ⟨⟨false,19826038680⟩,⟨false,19863608036⟩⟩, ⟨⟨true,1660367346⟩,⟨true,1655573066⟩⟩,
        ⟨⟨false,178790689⟩,⟨false,179390882⟩⟩, ⟨⟨true,16524045⟩,⟨true,16449443⟩⟩,
        ⟨⟨false,1834363⟩,⟨false,1843808⟩⟩, ⟨⟨true,177985⟩,⟨true,176522⟩⟩,
        ⟨⟨false,19950⟩,⟨false,20451⟩⟩, ⟨⟨true,2191⟩,⟨true,1791⟩⟩, ⟨⟨false,81⟩,⟨false,466⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩, ⟨⟨true,192⟩,⟨false,192⟩⟩,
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
    ⟨true, ⟨⟨false,3200333117228⟩,⟨false,3201707785900⟩⟩, [
        ⟨⟨false,3182263626405⟩,⟨false,3183644581512⟩⟩,
        ⟨⟨true,337791457439⟩,⟨true,337428019013⟩⟩,
        ⟨⟨false,35996366205⟩,⟨false,36059883892⟩⟩, ⟨⟨true,3872204355⟩,⟨true,3862561312⟩⟩,
        ⟨⟨false,416797676⟩,⟨false,418161984⟩⟩, ⟨⟨true,45401242⟩,⟨true,45216045⟩⟩,
        ⟨⟨false,4930079⟩,⟨false,4954582⟩⟩, ⟨⟨true,543307⟩,⟨true,540099⟩⟩,
        ⟨⟨false,59418⟩,⟨false,59864⟩⟩, ⟨⟨true,6638⟩,⟨true,6550⟩⟩,
        ⟨⟨false,704⟩,⟨false,759⟩⟩, ⟨⟨true,106⟩,⟨true,56⟩⟩], [
        ⟨⟨false,3200333117228⟩,⟨false,3201707785900⟩⟩,
        ⟨⟨true,339731195161⟩,⟨true,339367012195⟩⟩,
        ⟨⟨false,36205603838⟩,⟨false,36269363866⟩⟩, ⟨⟨true,3894948922⟩,⟨true,3885261047⟩⟩,
        ⟨⟨false,419272796⟩,⟨false,420644127⟩⟩, ⟨⟨true,45673429⟩,⟨true,45487214⟩⟩,
        ⟨⟨false,4959920⟩,⟨false,4984562⟩⟩, ⟨⟨true,546626⟩,⟨true,543398⟩⟩,
        ⟨⟨false,59787⟩,⟨false,60230⟩⟩, ⟨⟨true,6680⟩,⟨true,6591⟩⟩,
        ⟨⟨false,709⟩,⟨false,765⟩⟩, ⟨⟨true,106⟩,⟨true,56⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4865314140688⟩,⟨false,4867285603585⟩⟩, [
        ⟨⟨false,4842261370993⟩,⟨false,4844242400370⟩⟩,
        ⟨⟨true,465635593448⟩,⟨true,465111915099⟩⟩,
        ⟨⟨false,45932987322⟩,⟨false,46018645352⟩⟩, ⟨⟨true,4656600520⟩,⟨true,4644392779⟩⟩,
        ⟨⟨false,478945067⟩,⟨false,480583586⟩⟩, ⟨⟨true,50416010⟩,⟨true,50202738⟩⟩,
        ⟨⟨false,5333641⟩,⟨false,5360970⟩⟩, ⟨⟨true,576514⟩,⟨true,573000⟩⟩,
        ⟨⟨false,62102⟩,⟨false,62613⟩⟩, ⟨⟨true,6891⟩,⟨true,6748⟩⟩,
        ⟨⟨false,701⟩,⟨false,804⟩⟩, ⟨⟨true,138⟩,⟨true,40⟩⟩], [
        ⟨⟨false,4865314140688⟩,⟨false,4867285603585⟩⟩,
        ⟨⟨true,467967592075⟩,⟨true,467443012232⟩⟩,
        ⟨⟨false,46173393983⟩,⟨false,46259342081⟩⟩, ⟨⟨true,4681853005⟩,⟨true,4669593591⟩⟩,
        ⟨⟨false,481622610⟩,⟨false,483268957⟩⟩, ⟨⟨true,50704796⟩,⟨true,50490422⟩⟩,
        ⟨⟨false,5364840⟩,⟨false,5392314⟩⟩, ⟨⟨true,579944⟩,⟨true,576413⟩⟩,
        ⟨⟨false,62481⟩,⟨false,62990⟩⟩, ⟨⟨true,6933⟩,⟨true,6792⟩⟩,
        ⟨⟨false,706⟩,⟨false,810⟩⟩, ⟨⟨true,138⟩,⟨true,40⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5703177043602⟩,⟨false,5705389878426⟩⟩, [
        ⟨⟨false,5679146741371⟩,⟨false,5681370316568⟩⟩,
        ⟨⟨true,505477725232⟩,⟨true,504884485098⟩⟩,
        ⟨⟨false,47882312602⟩,⟨false,47974565412⟩⟩, ⟨⟨true,4755247762⟩,⟨true,4742531272⟩⟩,
        ⟨⟨false,483999865⟩,⟨false,485674575⟩⟩, ⟨⟨true,50683871⟩,⟨true,50468104⟩⟩,
        ⟨⟨false,5347781⟩,⟨false,5375306⟩⟩, ⟨⟨true,577311⟩,⟨true,573744⟩⟩,
        ⟨⟨false,62122⟩,⟨false,62681⟩⟩, ⟨⟨true,6923⟩,⟨true,6732⟩⟩,
        ⟨⟨false,685⟩,⟨false,836⟩⟩, ⟨⟨true,170⟩,⟨true,24⟩⟩], [
        ⟨⟨false,5703177043602⟩,⟨false,5705389878426⟩⟩,
        ⟨⟨true,507858969542⟩,⟨true,507264795967⟩⟩,
        ⟨⟨false,48125254147⟩,⟨false,48217803698⟩⟩, ⟨⟨true,4780633972⟩,⟨true,4767865164⟩⟩,
        ⟨⟨false,486684506⟩,⟨false,488367096⟩⟩, ⟨⟨true,50973047⟩,⟨true,50756169⟩⟩,
        ⟨⟨false,5379001⟩,⟨false,5406670⟩⟩, ⟨⟨true,580742⟩,⟨true,577158⟩⟩,
        ⟨⟨false,62501⟩,⟨false,63058⟩⟩, ⟨⟨true,6965⟩,⟨true,6776⟩⟩,
        ⟨⟨false,690⟩,⟨false,842⟩⟩, ⟨⟨true,170⟩,⟨true,24⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6111013569839⟩,⟨false,6113315501965⟩⟩, [
        ⟨⟨false,6086903192924⟩,⟨false,6089216039204⟩⟩,
        ⟨⟨true,512788873638⟩,⟨true,512165512873⟩⟩,
        ⟨⟨false,48041609343⟩,⟨false,48135171151⟩⟩, ⟨⟨true,4759121587⟩,⟨true,4746356379⟩⟩,
        ⟨⟨false,484096614⟩,⟨false,485773100⟩⟩, ⟨⟨true,50686482⟩,⟨true,50470617⟩⟩,
        ⟨⟨false,5347828⟩,⟨false,5375403⟩⟩, ⟨⟨true,577343⟩,⟨true,573728⟩⟩,
        ⟨⟨false,62106⟩,⟨false,62713⟩⟩, ⟨⟨true,6955⟩,⟨true,6716⟩⟩,
        ⟨⟨false,669⟩,⟨false,868⟩⟩, ⟨⟨true,202⟩,⟨true,8⟩⟩], [
        ⟨⟨false,6111013569839⟩,⟨false,6113315501965⟩⟩,
        ⟨⟨true,515172045669⟩,⟨true,514547746109⟩⟩,
        ⟨⟨false,48284599520⟩,⟨false,48378458460⟩⟩, ⟨⟨true,4784509086⟩,⟨true,4771691540⟩⟩,
        ⟨⟨false,486781290⟩,⟨false,488465657⟩⟩, ⟨⟨true,50975659⟩,⟨true,50758683⟩⟩,
        ⟨⟨false,5379048⟩,⟨false,5406767⟩⟩, ⟨⟨true,580774⟩,⟨true,577142⟩⟩,
        ⟨⟨false,62485⟩,⟨false,63090⟩⟩, ⟨⟨true,6997⟩,⟨true,6760⟩⟩,
        ⟨⟨false,674⟩,⟨false,874⟩⟩, ⟨⟨true,202⟩,⟨true,8⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6303027324199⟩,⟨false,6305372417472⟩⟩, [
        ⟨⟨false,6278895924803⟩,⟨false,6281252038595⟩⟩,
        ⟨⟨true,510482239806⟩,⟨true,509845614127⟩⟩,
        ⟨⟨false,48083380768⟩,⟨false,48177267064⟩⟩, ⟨⟨true,4758249917⟩,⟨true,4745474602⟩⟩,
        ⟨⟨false,484116251⟩,⟨false,485793095⟩⟩, ⟨⟨true,50686036⟩,⟨true,50470119⟩⟩,
        ⟨⟨false,5347819⟩,⟨false,5375443⟩⟩, ⟨⟨true,577360⟩,⟨true,573697⟩⟩,
        ⟨⟨false,62090⟩,⟨false,62745⟩⟩, ⟨⟨true,6972⟩,⟨true,6685⟩⟩,
        ⟨⟨false,653⟩,⟨false,900⟩⟩, ⟨⟨true,219⟩,⟨false,23⟩⟩], [
        ⟨⟨false,6303027324199⟩,⟨false,6305372417472⟩⟩,
        ⟨⟨true,512864972154⟩,⟨true,512227410211⟩⟩,
        ⟨⟨false,48326380852⟩,⟨false,48420564288⟩⟩, ⟨⟨true,4783637185⟩,⟨true,4770809528⟩⟩,
        ⟨⟨false,486800931⟩,⟨false,488485659⟩⟩, ⟨⟨true,50975213⟩,⟨true,50758185⟩⟩,
        ⟨⟨false,5379039⟩,⟨false,5406807⟩⟩, ⟨⟨true,580791⟩,⟨true,577111⟩⟩,
        ⟨⟨false,62469⟩,⟨false,63122⟩⟩, ⟨⟨true,7014⟩,⟨true,6729⟩⟩,
        ⟨⟨false,658⟩,⟨false,906⟩⟩, ⟨⟨true,219⟩,⟨false,23⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6390466634487⟩,⟨false,6392840509051⟩⟩, [
        ⟨⟨false,6366253846241⟩,⟨false,6368638954179⟩⟩,
        ⟨⟨true,506793575322⟩,⟨true,506150922375⟩⟩,
        ⟨⟨false,48245621983⟩,⟨false,48339979703⟩⟩, ⟨⟨true,4750835139⟩,⟨true,4738029899⟩⟩,
        ⟨⟨false,484466887⟩,⟨false,486145735⟩⟩, ⟨⟨true,50668968⟩,⟨true,50452895⟩⟩,
        ⟨⟨false,5348646⟩,⟨false,5376328⟩⟩, ⟨⟨true,577341⟩,⟨true,573629⟩⟩,
        ⟨⟨false,62074⟩,⟨false,62777⟩⟩, ⟨⟨true,6988⟩,⟨true,6653⟩⟩,
        ⟨⟨false,637⟩,⟨false,932⟩⟩, ⟨⟨true,235⟩,⟨false,55⟩⟩], [
        ⟨⟨false,6390466634487⟩,⟨false,6392840509051⟩⟩,
        ⟨⟨true,509172588418⟩,⟨true,508529003695⟩⟩,
        ⟨⟨false,48488798037⟩,⟨false,48583452809⟩⟩, ⟨⟨true,4776213833⟩,⟨true,4763356238⟩⟩,
        ⟨⟨false,487151994⟩,⟨false,488838727⟩⟩, ⟨⟨true,50958124⟩,⟨true,50740935⟩⟩,
        ⟨⟨false,5379869⟩,⟨false,5407694⟩⟩, ⟨⟨true,580772⟩,⟨true,577043⟩⟩,
        ⟨⟨false,62453⟩,⟨false,63154⟩⟩, ⟨⟨true,7030⟩,⟨true,6697⟩⟩,
        ⟨⟨false,642⟩,⟨false,938⟩⟩, ⟨⟨true,235⟩,⟨false,55⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6428981647142⟩,⟨false,6431372293166⟩⟩, [
        ⟨⟨false,6404665609499⟩,⟨false,6407067635698⟩⟩,
        ⟨⟨true,504001161969⟩,⟨true,503355651883⟩⟩,
        ⟨⟨false,48451488071⟩,⟨false,48546232690⟩⟩, ⟨⟨true,4735442452⟩,⟨true,4722596647⟩⟩,
        ⟨⟨false,485633724⟩,⟨false,487316480⟩⟩, ⟨⟨true,50579366⟩,⟨true,50362881⟩⟩,
        ⟨⟨false,5355594⟩,⟨false,5383355⟩⟩, ⟨⟨true,576817⟩,⟨true,573052⟩⟩,
        ⟨⟨false,62093⟩,⟨false,62844⟩⟩, ⟨⟨true,7004⟩,⟨true,6621⟩⟩,
        ⟨⟨false,621⟩,⟨false,964⟩⟩, ⟨⟨true,251⟩,⟨false,87⟩⟩], [
        ⟨⟨false,6428981647142⟩,⟨false,6431372293166⟩⟩,
        ⟨⟨true,506372455238⟩,⟨true,505726017597⟩⟩,
        ⟨⟨false,48695249335⟩,⟨false,48790291124⟩⟩, ⟨⟨true,4760776192⟩,⟨true,4747877997⟩⟩,
        ⟨⟨false,488322331⟩,⟨false,490012971⟩⟩, ⟨⟨true,50868249⟩,⟨true,50650646⟩⟩,
        ⟨⟨false,5386839⟩,⟨false,5414743⟩⟩, ⟨⟨true,580245⟩,⟨true,576464⟩⟩,
        ⟨⟨false,62472⟩,⟨false,63221⟩⟩, ⟨⟨true,7046⟩,⟨true,6665⟩⟩,
        ⟨⟨false,626⟩,⟨false,970⟩⟩, ⟨⟨true,251⟩,⟨false,87⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6445391405997⟩,⟨false,6447790973519⟩⟩, [
        ⟨⟨false,6420987123598⟩,⟨false,6423398142998⟩⟩,
        ⟨⟨true,502313203791⟩,⟨true,501666124431⟩⟩,
        ⟨⟨false,48627290103⟩,⟨false,48722289135⟩⟩, ⟨⟨true,4717001928⟩,⟨true,4704118421⟩⟩,
        ⟨⟨false,487581876⟩,⟨false,489269701⟩⟩, ⟨⟨true,50372108⟩,⟨true,50154955⟩⟩,
        ⟨⟨false,5377777⟩,⟨false,5405661⟩⟩, ⟨⟨true,574445⟩,⟨true,570624⟩⟩,
        ⟨⟨false,62329⟩,⟨false,63128⟩⟩, ⟨⟨true,7000⟩,⟨true,6569⟩⟩,
        ⟨⟨false,605⟩,⟨false,996⟩⟩, ⟨⟨true,267⟩,⟨false,119⟩⟩], [
        ⟨⟨false,6445391405997⟩,⟨false,6447790973519⟩⟩,
        ⟨⟨true,504675239863⟩,⟨true,504027235976⟩⟩,
        ⟨⟨false,48872029302⟩,⟨false,48967325890⟩⟩, ⟨⟨true,4742231617⟩,⟨true,4729295627⟩⟩,
        ⟨⟨false,490281628⟩,⟨false,491977357⟩⟩, ⟨⟨true,50659790⟩,⟨true,50441515⟩⟩,
        ⟨⟨false,5409151⟩,⟨false,5437182⟩⟩, ⟨⟨true,577859⟩,⟨true,574022⟩⟩,
        ⟨⟨false,62708⟩,⟨false,63508⟩⟩, ⟨⟨true,7042⟩,⟨true,6613⟩⟩,
        ⟨⟨false,610⟩,⟨false,1002⟩⟩, ⟨⟨true,267⟩,⟨false,119⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,824633720832⟩,⟨false,835205948022⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,824633720832⟩,⟨false,835205948022⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z91B0
