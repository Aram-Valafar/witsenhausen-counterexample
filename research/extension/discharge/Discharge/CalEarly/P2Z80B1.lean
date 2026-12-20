import Discharge.CalEarly.P2Z80D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z80B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z80D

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

private def midA : Iv := ⟨⟨false,14871695211259⟩,⟨false,14873774700187⟩⟩
private def halfA : Iv := ⟨⟨false,3800828715057⟩,⟨false,3800876735266⟩⟩
private def midB : Iv := ⟨⟨false,22687705059673⟩,⟨false,22689900750714⟩⟩
private def halfB : Iv := ⟨⟨false,4015181133353⟩,⟨false,4015249315265⟩⟩
private def midDiff : Iv := ⟨⟨true,7816126050528⟩,⟨true,7816009848411⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3892982677168⟩,⟨true,3892919407869⟩⟩,
    ⟨⟨false,129441620869⟩,⟨false,129442052554⟩⟩, ⟨⟨false,827183336⟩,⟨false,827281421⟩⟩,
    ⟨⟨true,15629095⟩,⟨true,15628063⟩⟩, ⟨⟨true,779089⟩,⟨true,779021⟩⟩,
    ⟨⟨false,14842⟩,⟨false,14847⟩⟩, ⟨⟨false,821⟩,⟨false,825⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3892920977069⟩,⟨false,3892981140423⟩⟩,
    ⟨⟨false,132049251328⟩,⟨false,132050249293⟩⟩, ⟨⟨false,1179872829⟩,⟨false,1179970707⟩⟩,
    ⟨⟨true,13613372⟩,⟨true,13613231⟩⟩, ⟨⟨true,1047953⟩,⟨true,1047852⟩⟩,
    ⟨⟨false,10893⟩,⟨false,10897⟩⟩, ⟨⟨false,1363⟩,⟨false,1366⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1180877467878⟩,⟨false,1181214488745⟩⟩, [
        ⟨⟨false,1174527818063⟩,⟨false,1174868958445⟩⟩,
        ⟨⟨true,121620125580⟩,⟨true,121508575524⟩⟩,
        ⟨⟨false,12650100176⟩,⟨false,12670212013⟩⟩, ⟨⟨true,1328144431⟩,⟨true,1325088935⟩⟩,
        ⟨⟨false,139625512⟩,⟨false,140053654⟩⟩, ⟨⟨true,14853320⟩,⟨true,14796007⟩⟩,
        ⟨⟨false,1576387⟩,⟨false,1583864⟩⟩, ⟨⟨true,169777⟩,⟨true,168799⟩⟩,
        ⟨⟨false,18149⟩,⟨false,18301⟩⟩, ⟨⟨true,2000⟩,⟨true,1942⟩⟩,
        ⟨⟨false,188⟩,⟨false,238⟩⟩, ⟨⟨true,49⟩,⟨true,0⟩⟩], [
        ⟨⟨false,1180877467878⟩,⟨false,1181214488745⟩⟩,
        ⟨⟨true,122285314214⟩,⟨true,122173716205⟩⟩,
        ⟨⟨false,12720188554⟩,⟨false,12740358903⟩⟩, ⟨⟨true,1335584048⟩,⟨true,1332516373⟩⟩,
        ⟨⟨false,140416870⟩,⟨false,140846987⟩⟩, ⟨⟨true,14938354⟩,⟨true,14880756⟩⟩,
        ⟨⟨false,1585509⟩,⟨false,1593024⟩⟩, ⟨⟨true,170768⟩,⟨true,169786⟩⟩,
        ⟨⟨false,18256⟩,⟨false,18408⟩⟩, ⟨⟨true,2011⟩,⟨true,1953⟩⟩,
        ⟨⟨false,189⟩,⟨false,239⟩⟩, ⟨⟨true,49⟩,⟨true,0⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1990854080083⟩,⟨false,1991370683100⟩⟩, [
        ⟨⟨false,1982217627635⟩,⟨false,1982740683531⟩⟩,
        ⟨⟨true,182003255312⟩,⟨true,181825270030⟩⟩,
        ⟨⟨false,17209920305⟩,⟨false,17239412767⟩⟩, ⟨⟨true,1677963715⟩,⟨true,1673830108⟩⟩,
        ⟨⟨false,166589543⟩,⟨false,167131063⟩⟩, ⟨⟨true,16970633⟩,⟨true,16901921⟩⟩,
        ⟨⟨false,1742376⟩,⟨false,1750992⟩⟩, ⟨⟨true,183096⟩,⟨true,181978⟩⟩,
        ⟨⟨false,19185⟩,⟨false,19391⟩⟩, ⟨⟨true,2109⟩,⟨true,2002⟩⟩,
        ⟨⟨false,174⟩,⟨false,272⟩⟩, ⟨⟨true,81⟩,⟨false,16⟩⟩], [
        ⟨⟨false,1990854080083⟩,⟨false,1991370683100⟩⟩,
        ⟨⟨true,182843350853⟩,⟨true,182665312234⟩⟩,
        ⟨⟨false,17293532073⟩,⟨false,17323098635⟩⟩, ⟨⟨true,1686462034⟩,⟨true,1682313769⟩⟩,
        ⟨⟨false,167464163⟩,⟨false,168007955⟩⟩, ⟨⟨true,17062316⟩,⟨true,16993292⟩⟩,
        ⟨⟨false,1752028⟩,⟨false,1760684⟩⟩, ⟨⟨true,184129⟩,⟨true,183009⟩⟩,
        ⟨⟨false,19295⟩,⟨false,19501⟩⟩, ⟨⟨true,2120⟩,⟨true,2013⟩⟩,
        ⟨⟨false,175⟩,⟨false,273⟩⟩, ⟨⟨true,81⟩,⟨false,16⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2530113209265⟩,⟨false,2530715347990⟩⟩, [
        ⟨⟨false,2520893642091⟩,⟨false,2521503228689⟩⟩,
        ⟨⟨true,206662084583⟩,⟨true,206444579473⟩⟩,
        ⟨⟨false,18372573533⟩,⟨false,18405815300⟩⟩, ⟨⟨true,1734761466⟩,⟨true,1730344834⟩⟩,
        ⟨⟨false,169405473⟩,⟨false,169966605⟩⟩, ⟨⟨true,17115214⟩,⟨true,17045165⟩⟩,
        ⟨⟨false,1749776⟩,⟨false,1758510⟩⟩, ⟨⟨true,183514⟩,⟨true,182345⟩⟩,
        ⟨⟨false,19185⟩,⟨false,19439⟩⟩, ⟨⟨true,2141⟩,⟨true,1986⟩⟩,
        ⟨⟨false,158⟩,⟨false,304⟩⟩, ⟨⟨true,113⟩,⟨false,32⟩⟩], [
        ⟨⟨false,2530113209265⟩,⟨false,2530715347990⟩⟩,
        ⟨⟨true,207530528464⟩,⟨true,207312965475⟩⟩,
        ⟨⟨false,18457597576⟩,⟨false,18490916487⟩⟩, ⟨⟨true,1743331943⟩,⟨true,1738900341⟩⟩,
        ⟨⟨false,170283811⟩,⟨false,170847244⟩⟩, ⟨⟨true,17207095⟩,⟨true,17136731⟩⟩,
        ⟨⟨false,1759437⟩,⟨false,1768211⟩⟩, ⟨⟨true,184548⟩,⟨true,183376⟩⟩,
        ⟨⟨false,19295⟩,⟨false,19549⟩⟩, ⟨⟨true,2152⟩,⟨true,1997⟩⟩,
        ⟨⟨false,159⟩,⟨false,305⟩⟩, ⟨⟨true,113⟩,⟨false,32⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2878594830501⟩,⟨false,2879230462254⟩⟩, [
        ⟨⟨false,2869315033150⟩,⟨false,2869958298478⟩⟩,
        ⟨⟨true,212446413530⟩,⟨true,212205146856⟩⟩,
        ⟨⟨false,18492339503⟩,⟨false,18526564799⟩⟩, ⟨⟨true,1737554195⟩,⟨true,1733102594⟩⟩,
        ⟨⟨false,169472647⟩,⟨false,170035016⟩⟩, ⟨⟨true,17116974⟩,⟨true,17046844⟩⟩,
        ⟨⟨false,1749799⟩,⟨false,1758583⟩⟩, ⟨⟨true,183546⟩,⟨true,182329⟩⟩,
        ⟨⟨false,19169⟩,⟨false,19471⟩⟩, ⟨⟨true,2173⟩,⟨true,1970⟩⟩,
        ⟨⟨false,142⟩,⟨false,336⟩⟩, ⟨⟨true,145⟩,⟨false,48⟩⟩], [
        ⟨⟨false,2878594830501⟩,⟨false,2879230462254⟩⟩,
        ⟨⟨true,213316246645⟩,⟨true,213074919277⟩⟩,
        ⟨⟨false,18577397322⟩,⟨false,18611700013⟩⟩, ⟨⟨true,1746125538⟩,⟨true,1741658954⟩⟩,
        ⟨⟨false,170351005⟩,⟨false,170915678⟩⟩, ⟨⟨true,17208855⟩,⟨true,17138412⟩⟩,
        ⟨⟨false,1759460⟩,⟨false,1768284⟩⟩, ⟨⟨true,184580⟩,⟨true,183360⟩⟩,
        ⟨⟨false,19279⟩,⟨false,19581⟩⟩, ⟨⟨true,2184⟩,⟨true,1981⟩⟩,
        ⟨⟨false,143⟩,⟨false,337⟩⟩, ⟨⟨true,145⟩,⟨false,48⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3097172241897⟩,⟨false,3097829719176⟩⟩, [
        ⟨⟨false,3087866678890⟩,⟨false,3088531915734⟩⟩,
        ⟨⟨true,209657486012⟩,⟨true,209401605700⟩⟩,
        ⟨⟨false,18543534753⟩,⟨false,18578168057⟩⟩, ⟨⟨true,1736480839⟩,⟨true,1732016230⟩⟩,
        ⟨⟨false,169496819⟩,⟨false,170059639⟩⟩, ⟨⟨true,17116422⟩,⟨true,17046236⟩⟩,
        ⟨⟨false,1749793⟩,⟨false,1758626⟩⟩, ⟨⟨true,183562⟩,⟨true,182297⟩⟩,
        ⟨⟨false,19153⟩,⟨false,19503⟩⟩, ⟨⟨true,2189⟩,⟨true,1938⟩⟩,
        ⟨⟨false,126⟩,⟨false,368⟩⟩, ⟨⟨true,161⟩,⟨false,80⟩⟩], [
        ⟨⟨false,3097172241897⟩,⟨false,3097829719176⟩⟩,
        ⟨⟨true,210526777467⟩,⟨true,210270839787⟩⟩,
        ⟨⟨false,18628604744⟩,⟨false,18663315496⟩⟩, ⟨⟨true,1745051897⟩,⟨true,1740572300⟩⟩,
        ⟨⟨false,170375184⟩,⟨false,170940310⟩⟩, ⟨⟨true,17208303⟩,⟨true,17137804⟩⟩,
        ⟨⟨false,1759454⟩,⟨false,1768327⟩⟩, ⟨⟨true,184596⟩,⟨true,183328⟩⟩,
        ⟨⟨false,19263⟩,⟨false,19613⟩⟩, ⟨⟨true,2200⟩,⟨true,1949⟩⟩,
        ⟨⟨false,127⟩,⟨false,369⟩⟩, ⟨⟨true,161⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3230239483722⟩,⟨false,3230921133691⟩⟩, [
        ⟨⟨false,3220809718652⟩,⟨false,3221499450529⟩⟩,
        ⟨⟨true,204032844754⟩,⟨true,203767734331⟩⟩,
        ⟨⟨false,18791130802⟩,⟨false,18826468350⟩⟩, ⟨⟨true,1725178685⟩,⟨true,1720665618⟩⟩,
        ⟨⟨false,170029567⟩,⟨false,170595641⟩⟩, ⟨⟨true,17090621⟩,⟨true,17020194⟩⟩,
        ⟨⟨false,1751050⟩,⟨false,1759944⟩⟩, ⟨⟨true,183521⟩,⟨true,182207⟩⟩,
        ⟨⟨false,19137⟩,⟨false,19535⟩⟩, ⟨⟨true,2205⟩,⟨true,1906⟩⟩,
        ⟨⟨false,110⟩,⟨false,400⟩⟩, ⟨⟨true,177⟩,⟨false,112⟩⟩], [
        ⟨⟨false,3230239483722⟩,⟨false,3230921133691⟩⟩,
        ⟨⟨true,204896465583⟩,⟨true,204631306201⟩⟩,
        ⟨⟨false,18876468217⟩,⟨false,18911883060⟩⟩, ⟨⟨true,1733736795⟩,⟨true,1729208699⟩⟩,
        ⟨⟨false,170908578⟩,⟨false,171476957⟩⟩, ⟨⟨true,17182467⟩,⟨true,17111730⟩⟩,
        ⟨⟨false,1760714⟩,⟨false,1769647⟩⟩, ⟨⟨true,184555⟩,⟨true,183238⟩⟩,
        ⟨⟨false,19247⟩,⟨false,19645⟩⟩, ⟨⟨true,2216⟩,⟨true,1917⟩⟩,
        ⟨⟨false,111⟩,⟨false,401⟩⟩, ⟨⟨true,177⟩,⟨false,112⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3308870533979⟩,⟨false,3309573000500⟩⟩, [
        ⟨⟨false,3299233794531⟩,⟨false,3299944653335⟩⟩,
        ⟨⟨true,198383443969⟩,⟨true,198112390314⟩⟩,
        ⟨⟨false,19203807018⟩,⟨false,19239919230⟩⟩, ⟨⟨true,1694616361⟩,⟨true,1690023791⟩⟩,
        ⟨⟨false,172322890⟩,⟨false,172897012⟩⟩, ⟨⟨true,16916386⟩,⟨true,16845134⟩⟩,
        ⟨⟨false,1764429⟩,⟨false,1773435⟩⟩, ⟨⟨true,182503⟩,⟨true,181137⟩⟩,
        ⟨⟨false,19196⟩,⟨false,19642⟩⟩, ⟨⟨true,2220⟩,⟨true,1873⟩⟩, ⟨⟨false,94⟩,⟨false,432⟩⟩,
        ⟨⟨true,193⟩,⟨false,144⟩⟩], [
        ⟨⟨false,3308870533979⟩,⟨false,3309573000500⟩⟩,
        ⟨⟨true,199231737352⟩,⟨true,198960643875⟩⟩,
        ⟨⟨false,19290294780⟩,⟨false,19326484302⟩⟩, ⟨⟨true,1703087050⟩,⟨true,1698479391⟩⟩,
        ⟨⟨false,173208619⟩,⟨false,173785064⟩⟩, ⟨⟨true,17007711⟩,⟨true,16936143⟩⟩,
        ⟨⟨false,1774133⟩,⟨false,1783177⟩⟩, ⟨⟨true,183534⟩,⟨true,182162⟩⟩,
        ⟨⟨false,19306⟩,⟨false,19752⟩⟩, ⟨⟨true,2231⟩,⟨true,1884⟩⟩, ⟨⟨false,95⟩,⟨false,433⟩⟩,
        ⟨⟨true,193⟩,⟨false,144⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3353970269237⟩,⟨false,3354688483873⟩⟩, [
        ⟨⟨false,3344097874742⟩,⟨false,3344824703643⟩⟩,
        ⟨⟨true,193810073486⟩,⟨true,193535153919⟩⟩,
        ⟨⟨false,19673284100⟩,⟨false,19710084218⟩⟩, ⟨⟨true,1646080766⟩,⟨true,1641389730⟩⟩,
        ⟨⟨false,177375678⟩,⟨false,177962725⟩⟩, ⟨⟨true,16386823⟩,⟨true,16313844⟩⟩,
        ⟨⟨false,1820285⟩,⟨false,1829539⟩⟩, ⟨⟨true,176591⟩,⟨true,175156⟩⟩,
        ⟨⟨false,19808⟩,⟨false,20302⟩⟩, ⟨⟨true,2175⟩,⟨true,1779⟩⟩, ⟨⟨false,79⟩,⟨false,465⟩⟩,
        ⟨⟨true,209⟩,⟨false,176⟩⟩], [
        ⟨⟨false,3353970269237⟩,⟨false,3354688483873⟩⟩,
        ⟨⟨true,194634004655⟩,⟨true,194359052030⟩⟩,
        ⟨⟨false,19762308179⟩,⟨false,19799186238⟩⟩, ⟨⟨true,1654285589⟩,⟨true,1649579280⟩⟩,
        ⟨⟨false,178289455⟩,⟨false,178878868⟩⟩, ⟨⟨true,16475170⟩,⟨true,16401867⟩⟩,
        ⟨⟨false,1830307⟩,⟨false,1839602⟩⟩, ⟨⟨true,177591⟩,⟨true,176146⟩⟩,
        ⟨⟨false,19919⟩,⟨false,20417⟩⟩, ⟨⟨true,2185⟩,⟨true,1789⟩⟩, ⟨⟨false,80⟩,⟨false,466⟩⟩,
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
    ⟨true, ⟨⟨false,3180402967618⟩,⟨false,3181765630770⟩⟩, [
        ⟨⟨false,3162471064008⟩,⟨false,3163839979829⟩⟩,
        ⟨⟨true,335453774509⟩,⟨true,335093412753⟩⟩,
        ⟨⟨false,35722444810⟩,⟨false,35785400020⟩⟩, ⟨⟨true,3840083836⟩,⟨true,3830531125⟩⟩,
        ⟨⟨false,413060047⟩,⟨false,414410830⟩⟩, ⟨⟨true,44963644⟩,⟨true,44780382⟩⟩,
        ⟨⟨false,4879319⟩,⟨false,4903550⟩⟩, ⟨⟨true,537359⟩,⟨true,534181⟩⟩,
        ⟨⟨false,58730⟩,⟨false,59167⟩⟩, ⟨⟨true,6556⟩,⟨true,6469⟩⟩,
        ⟨⟨false,695⟩,⟨false,749⟩⟩, ⟨⟨true,105⟩,⟨true,56⟩⟩], [
        ⟨⟨false,3180402967618⟩,⟨false,3181765630770⟩⟩,
        ⟨⟨true,337377415567⟩,⟨true,337016317867⟩⟩,
        ⟨⟨false,35929805133⟩,⟨false,35993000164⟩⟩, ⟨⟨true,3862609108⟩,⟨true,3853012038⟩⟩,
        ⟨⟨false,415509676⟩,⟨false,416867397⟩⟩, ⟨⟨true,45232841⟩,⟨true,45048582⟩⟩,
        ⟨⟨false,4908812⟩,⟨false,4933186⟩⟩, ⟨⟨true,540633⟩,⟨true,537443⟩⟩,
        ⟨⟨false,59093⟩,⟨false,59533⟩⟩, ⟨⟨true,6598⟩,⟨true,6509⟩⟩,
        ⟨⟨false,699⟩,⟨false,754⟩⟩, ⟨⟨true,105⟩,⟨true,56⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4837869931897⟩,⟨false,4839824978921⟩⟩, [
        ⟨⟨false,4814986327914⟩,⟨false,4816950890988⟩⟩,
        ⟨⟨true,462603388568⟩,⟨true,462083866703⟩⟩,
        ⟨⟨false,45596132322⟩,⟨false,45681066536⟩⟩, ⟨⟨true,4618817331⟩,⟨true,4606720389⟩⟩,
        ⟨⟨false,474705159⟩,⟨false,476327758⟩⟩, ⟨⟨true,49933609⟩,⟨true,49722537⟩⟩,
        ⟨⟨false,5278938⟩,⟨false,5305968⟩⟩, ⟨⟨true,570212⟩,⟨true,566734⟩⟩,
        ⟨⟨false,61385⟩,⟨false,61888⟩⟩, ⟨⟨true,6803⟩,⟨true,6665⟩⟩,
        ⟨⟨false,692⟩,⟨false,794⟩⟩, ⟨⟨true,137⟩,⟨true,40⟩⟩], [
        ⟨⟨false,4837869931897⟩,⟨false,4839824978921⟩⟩,
        ⟨⟨true,464916457934⟩,⟨true,464396044753⟩⟩,
        ⟨⟨false,45834409657⟩,⟨false,45919630986⟩⟩, ⟨⟨true,4643828109⟩,⟨true,4631680033⟩⟩,
        ⟨⟨false,477355229⟩,⟨false,478985574⟩⟩, ⟨⟨true,50219228⟩,⟨true,50007070⟩⟩,
        ⟨⟨false,5309772⟩,⟨false,5336957⟩⟩, ⟨⟨true,573601⟩,⟨true,570105⟩⟩,
        ⟨⟨false,61755⟩,⟨false,62261⟩⟩, ⟨⟨true,6846⟩,⟨true,6706⟩⟩,
        ⟨⟨false,696⟩,⟨false,799⟩⟩, ⟨⟨true,137⟩,⟨true,40⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5673410359974⟩,⟨false,5675605282876⟩⟩, [
        ⟨⟨false,5649554624491⟩,⟨false,5651760231887⟩⟩,
        ⟨⟨true,502278615432⟩,⟨true,501689872699⟩⟩,
        ⟨⟨false,47534690436⟩,⟨false,47626180834⟩⟩, ⟨⟨true,4716794537⟩,⟨true,4704192363⟩⟩,
        ⟨⟨false,479719480⟩,⟨false,481377982⟩⟩, ⟨⟨true,50199011⟩,⟨true,49985466⟩⟩,
        ⟨⟨false,5292932⟩,⟨false,5320155⟩⟩, ⟨⟨true,571001⟩,⟨true,567469⟩⟩,
        ⟨⟨false,61405⟩,⟨false,61956⟩⟩, ⟨⟨true,6835⟩,⟨true,6649⟩⟩,
        ⟨⟨false,676⟩,⟨false,826⟩⟩, ⟨⟨true,169⟩,⟨true,24⟩⟩], [
        ⟨⟨false,5673410359974⟩,⟨false,5675605282876⟩⟩,
        ⟨⟨true,504640595915⟩,⟨true,504050930156⟩⟩,
        ⟨⟨false,47775482352⟩,⟨false,47867266488⟩⟩, ⟨⟨true,4741937809⟩,⟨true,4729283872⟩⟩,
        ⟨⟨false,482376575⟩,⟨false,484042870⟩⟩, ⟨⟨true,50485013⟩,⟨true,50270374⟩⟩,
        ⟨⟨false,5323787⟩,⟨false,5351166⟩⟩, ⟨⟨true,574392⟩,⟨true,570842⟩⟩,
        ⟨⟨false,61775⟩,⟨false,62329⟩⟩, ⟨⟨true,6878⟩,⟨true,6690⟩⟩,
        ⟨⟨false,680⟩,⟨false,831⟩⟩, ⟨⟨true,169⟩,⟨true,24⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6080837376239⟩,⟨false,6083120922040⟩⟩, [
        ⟨⟨false,6056902111741⟩,⟨false,6059196514482⟩⟩,
        ⟨⟨true,509556523505⟩,⟨true,508937748264⟩⟩,
        ⟨⟨false,47692900926⟩,⟨false,47785693304⟩⟩, ⟨⟨true,4720633864⟩,⟨true,4707983329⟩⟩,
        ⟨⟨false,479815164⟩,⟨false,481475430⟩⟩, ⟨⟨true,50201590⟩,⟨true,49987946⟩⟩,
        ⟨⟨false,5292979⟩,⟨false,5320250⟩⟩, ⟨⟨true,571033⟩,⟨true,567453⟩⟩,
        ⟨⟨false,61389⟩,⟨false,61988⟩⟩, ⟨⟨true,6867⟩,⟨true,6633⟩⟩,
        ⟨⟨false,660⟩,⟨false,858⟩⟩, ⟨⟨true,201⟩,⟨true,8⟩⟩], [
        ⟨⟨false,6080837376239⟩,⟨false,6083120922040⟩⟩,
        ⟨⟨true,511920414534⟩,⟨true,511300710930⟩⟩,
        ⟨⟨false,47933740939⟩,⟨false,48026827444⟩⟩, ⟨⟨true,4745778409⟩,⟨true,4733076095⟩⟩,
        ⟨⟨false,482472295⟩,⟨false,484140353⟩⟩, ⟨⟨true,50487593⟩,⟨true,50272856⟩⟩,
        ⟨⟨false,5323834⟩,⟨false,5351261⟩⟩, ⟨⟨true,574424⟩,⟨true,570826⟩⟩,
        ⟨⟨false,61759⟩,⟨false,62361⟩⟩, ⟨⟨true,6910⟩,⟨true,6674⟩⟩,
        ⟨⟨false,664⟩,⟨false,863⟩⟩, ⟨⟨true,201⟩,⟨true,8⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6273002929381⟩,⟨false,6275329485760⟩⟩, [
        ⟨⟨false,6249046490293⟩,⟨false,6251384010487⟩⟩,
        ⟨⟨true,507236745206⟩,⟨true,506604715813⟩⟩,
        ⟨⟨false,47734975624⟩,⟨false,47828093252⟩⟩, ⟨⟨true,4719754280⟩,⟨true,4707093579⟩⟩,
        ⟨⟨false,479835014⟩,⟨false,481495643⟩⟩, ⟨⟨true,50201140⟩,⟨true,49987442⟩⟩,
        ⟨⟨false,5292971⟩,⟨false,5320290⟩⟩, ⟨⟨true,571050⟩,⟨true,567422⟩⟩,
        ⟨⟨false,61373⟩,⟨false,62020⟩⟩, ⟨⟨true,6884⟩,⟨true,6602⟩⟩,
        ⟨⟨false,644⟩,⟨false,890⟩⟩, ⟨⟨true,218⟩,⟨false,23⟩⟩], [
        ⟨⟨false,6273002929381⟩,⟨false,6275329485760⟩⟩,
        ⟨⟨true,509600192574⟩,⟨true,508967237362⟩⟩,
        ⟨⟨false,47975825654⟩,⟨false,48069237411⟩⟩, ⟨⟨true,4744898589⟩,⟨true,4732186107⟩⟩,
        ⟨⟨false,482492151⟩,⟨false,484160571⟩⟩, ⟨⟨true,50487143⟩,⟨true,50272352⟩⟩,
        ⟨⟨false,5323826⟩,⟨false,5351301⟩⟩, ⟨⟨true,574441⟩,⟨true,570795⟩⟩,
        ⟨⟨false,61743⟩,⟨false,62393⟩⟩, ⟨⟨true,6927⟩,⟨true,6643⟩⟩,
        ⟨⟨false,648⟩,⟨false,895⟩⟩, ⟨⟨true,218⟩,⟨false,23⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6360670654319⟩,⟨false,6363025969470⟩⟩, [
        ⟨⟨false,6336632415412⟩,⟨false,6338998907723⟩⟩,
        ⟨⟨true,503533742178⟩,⟨true,502895677223⟩⟩,
        ⟨⟨false,47898037073⟩,⟨false,47991627295⟩⟩, ⟨⟨true,4712294081⟩,⟨true,4699603340⟩⟩,
        ⟨⟨false,480188145⟩,⟨false,481850786⟩⟩, ⟨⟨true,50183935⟩,⟨true,49970077⟩⟩,
        ⟨⟨false,5293811⟩,⟨false,5321182⟩⟩, ⟨⟨true,571030⟩,⟨true,567352⟩⟩,
        ⟨⟨false,61357⟩,⟨false,62052⟩⟩, ⟨⟨true,6900⟩,⟨true,6570⟩⟩,
        ⟨⟨false,628⟩,⟨false,922⟩⟩, ⟨⟨true,234⟩,⟨false,55⟩⟩], [
        ⟨⟨false,6360670654319⟩,⟨false,6363025969470⟩⟩,
        ⟨⟨true,505893447527⟩,⟨true,505254461261⟩⟩,
        ⟨⟨false,48139064324⟩,⟨false,48232948587⟩⟩, ⟨⟨true,4737429750⟩,⟨true,4724687217⟩⟩,
        ⟨⟨false,482845713⟩,⟨false,484516148⟩⟩, ⟨⟨true,50469915⟩,⟨true,50254963⟩⟩,
        ⟨⟨false,5324666⟩,⟨false,5352193⟩⟩, ⟨⟨true,574421⟩,⟨true,570725⟩⟩,
        ⟨⟨false,61727⟩,⟨false,62425⟩⟩, ⟨⟨true,6943⟩,⟨true,6611⟩⟩,
        ⟨⟨false,632⟩,⟨false,927⟩⟩, ⟨⟨true,234⟩,⟨false,55⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6399357485354⟩,⟨false,6401729597595⟩⟩, [
        ⟨⟨false,6375215401636⟩,⟨false,6377598838378⟩⟩,
        ⟨⟨true,500727022091⟩,⟨true,500086090588⟩⟩,
        ⟨⟨false,48105090656⟩,⟨false,48199069279⟩⟩, ⟨⟨true,4696803014⟩,⟨true,4684071536⟩⟩,
        ⟨⟨false,481363143⟩,⟨false,483029708⟩⟩, ⟨⟨true,50093654⟩,⟨true,49879383⟩⟩,
        ⟨⟨false,5300815⟩,⟨false,5328266⟩⟩, ⟨⟨true,570499⟩,⟨true,566770⟩⟩,
        ⟨⟨false,61376⟩,⟨false,62119⟩⟩, ⟨⟨true,6916⟩,⟨true,6538⟩⟩,
        ⟨⟨false,612⟩,⟨false,954⟩⟩, ⟨⟨true,250⟩,⟨false,87⟩⟩], [
        ⟨⟨false,6399357485354⟩,⟨false,6401729597595⟩⟩,
        ⟨⟨true,503078958289⟩,⟨true,502437109708⟩⟩,
        ⟨⟨false,48346707213⟩,⟨false,48440979987⟩⟩, ⟨⟨true,4721893389⟩,⟨true,4709110080⟩⟩,
        ⟨⟨false,484024237⟩,⟨false,485698600⟩⟩, ⟨⟨true,50379357⟩,⟨true,50163991⟩⟩,
        ⟨⟨false,5331693⟩,⟨false,5359299⟩⟩, ⟨⟨true,573889⟩,⟨true,570142⟩⟩,
        ⟨⟨false,61746⟩,⟨false,62493⟩⟩, ⟨⟨true,6959⟩,⟨true,6579⟩⟩,
        ⟨⟨false,616⟩,⟨false,959⟩⟩, ⟨⟨true,250⟩,⟨false,87⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6415871235012⟩,⟨false,6418252301654⟩⟩, [
        ⟨⟨false,6391640275939⟩,⟨false,6394032739172⟩⟩,
        ⟨⟨true,499027682009⟩,⟨true,498385173961⟩⟩,
        ⟨⟨false,48282148904⟩,⟨false,48376383387⟩⟩, ⟨⟨true,4678223428⟩,⟨true,4665454027⟩⟩,
        ⟨⟨false,483326741⟩,⟨false,484998405⟩⟩, ⟨⟨true,49884676⟩,⟨true,49669730⟩⟩,
        ⟨⟨false,5323190⟩,⟨false,5350767⟩⟩, ⟨⟨true,568107⟩,⟨true,564321⟩⟩,
        ⟨⟨false,61613⟩,⟨false,62406⟩⟩, ⟨⟨true,6912⟩,⟨true,6486⟩⟩,
        ⟨⟨false,596⟩,⟨false,986⟩⟩, ⟨⟨true,266⟩,⟨false,119⟩⟩], [
        ⟨⟨false,6415871235012⟩,⟨false,6418252301654⟩⟩,
        ⟨⟨true,501370291199⟩,⟨true,500726869115⟩⟩,
        ⟨⟨false,48524751153⟩,⟨false,48619280167⟩⟩, ⟨⟨true,4703208885⟩,⟨true,4690387563⟩⟩,
        ⟨⟨false,485999079⟩,⟨false,487678556⟩⟩, ⟨⟨true,50169165⟩,⟨true,49953124⟩⟩,
        ⟨⟨false,5354199⟩,⟨false,5381932⟩⟩, ⟨⟨true,571483⟩,⟨true,567677⟩⟩,
        ⟨⟨false,61985⟩,⟨false,62784⟩⟩, ⟨⟨true,6955⟩,⟨true,6527⟩⟩,
        ⟨⟨false,600⟩,⟨false,991⟩⟩, ⟨⟨true,266⟩,⟨false,119⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,602616949839⟩,⟨false,613189177029⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,602616949839⟩,⟨false,613189177029⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z80B1
