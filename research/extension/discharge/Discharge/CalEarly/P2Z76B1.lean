import Discharge.CalEarly.P2Z76D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z76B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z76D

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

private def midA : Iv := ⟨⟨false,14855060238044⟩,⟨false,14857139519983⟩⟩
private def halfA : Iv := ⟨⟨false,3800444780118⟩,⟨false,3800492751131⟩⟩
private def midB : Iv := ⟨⟨false,22670140879984⟩,⟨false,22672336276224⟩⟩
private def halfB : Iv := ⟨⟨false,4014635861817⟩,⟨false,4014704005115⟩⟩
private def midDiff : Iv := ⟨⟨true,7815196756243⟩,⟨true,7815080641937⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3892501451463⟩,⟨true,3892438660064⟩⟩,
    ⟨⟨false,129438172754⟩,⟨false,129438603308⟩⟩, ⟨⟨false,826401007⟩,⟨false,826499072⟩⟩,
    ⟨⟨true,15637091⟩,⟨true,15636062⟩⟩, ⟨⟨true,778583⟩,⟨true,778514⟩⟩,
    ⟨⟨false,14854⟩,⟨false,14861⟩⟩, ⟨⟨false,821⟩,⟨false,824⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3892440011280⟩,⟨false,3892500132701⟩⟩,
    ⟨⟨false,132041273420⟩,⟨false,132042270152⟩⟩, ⟨⟨false,1179089965⟩,⟨false,1179187823⟩⟩,
    ⟨⟨true,13614243⟩,⟨true,13614104⟩⟩, ⟨⟨true,1047201⟩,⟨true,1047101⟩⟩,
    ⟨⟨false,10899⟩,⟨false,10903⟩⟩, ⟨⟨false,1361⟩,⟨false,1365⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1178547758583⟩,⟨false,1178883850313⟩⟩, [
        ⟨⟨false,1172211108269⟩,⟨false,1172551261025⟩⟩,
        ⟨⟨true,121375621008⟩,⟨true,121264848030⟩⟩,
        ⟨⟨false,12624309709⟩,⟨false,12644269328⟩⟩, ⟨⟨true,1325376479⟩,⟨true,1322344519⟩⟩,
        ⟨⟨false,139331896⟩,⟨false,139756747⟩⟩, ⟨⟨true,14821310⟩,⟨true,14764435⟩⟩,
        ⟨⟨false,1572977⟩,⟨false,1580396⟩⟩, ⟨⟨true,169400⟩,⟨true,168428⟩⟩,
        ⟨⟨false,18109⟩,⟨false,18259⟩⟩, ⟨⟨true,1995⟩,⟨true,1935⟩⟩,
        ⟨⟨false,187⟩,⟨false,238⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩], [
        ⟨⟨false,1178547758583⟩,⟨false,1178883850313⟩⟩,
        ⟨⟨true,122039428731⟩,⟨true,121928605486⟩⟩,
        ⟨⟨false,12694250108⟩,⟨false,12714268074⟩⟩, ⟨⟨true,1332800124⟩,⟨true,1329756043⟩⟩,
        ⟨⟨false,140121535⟩,⟨false,140548347⟩⟩, ⟨⟨true,14906155⟩,⟨true,14848994⟩⟩,
        ⟨⟨false,1582074⟩,⟨false,1589534⟩⟩, ⟨⟨true,170389⟩,⟨true,169411⟩⟩,
        ⟨⟨false,18214⟩,⟨false,18368⟩⟩, ⟨⟨true,2007⟩,⟨true,1948⟩⟩,
        ⟨⟨false,188⟩,⟨false,239⟩⟩, ⟨⟨true,49⟩,⟨true,0⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1987371556843⟩,⟨false,1987886804539⟩⟩, [
        ⟨⟨false,1978751579672⟩,⟨false,1979273193190⟩⟩,
        ⟨⟨true,181669844908⟩,⟨true,181493106482⟩⟩,
        ⟨⟨false,17177252009⟩,⟨false,17206523511⟩⟩, ⟨⟨true,1674647630⟩,⟨true,1670545380⟩⟩,
        ⟨⟨false,166253084⟩,⟨false,166790502⟩⟩, ⟨⟨true,16935113⟩,⟨true,16866924⟩⟩,
        ⟨⟨false,1738689⟩,⟨false,1747239⟩⟩, ⟨⟨true,182696⟩,⟨true,181585⟩⟩,
        ⟨⟨false,19142⟩,⟨false,19347⟩⟩, ⟨⟨true,2104⟩,⟨true,1995⟩⟩,
        ⟨⟨false,173⟩,⟨false,272⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩], [
        ⟨⟨false,1987371556843⟩,⟨false,1987886804539⟩⟩,
        ⟨⟨true,182508287428⟩,⟨true,182331492488⟩⟩,
        ⟨⟨false,17260694153⟩,⟨false,17290039558⟩⟩, ⟨⟨true,1683128232⟩,⟨true,1679011401⟩⟩,
        ⟨⟨false,167125843⟩,⟨false,167665523⟩⟩, ⟨⟨true,17026596⟩,⟨true,16958093⟩⟩,
        ⟨⟨false,1748315⟩,⟨false,1756911⟩⟩, ⟨⟨true,183726⟩,⟨true,182612⟩⟩,
        ⟨⟨false,19251⟩,⟨false,19460⟩⟩, ⟨⟨true,2116⟩,⟨true,2008⟩⟩,
        ⟨⟨false,174⟩,⟨false,273⟩⟩, ⟨⟨true,81⟩,⟨false,16⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2526162949628⟩,⟨false,2526763552168⟩⟩, [
        ⟨⟨false,2516960444167⟩,⟨false,2517568396265⟩⟩,
        ⟨⟨true,206305519936⟩,⟨true,206089541788⟩⟩,
        ⟨⟨false,18338757278⟩,⟨false,18371752337⟩⟩, ⟨⟨true,1731384654⟩,⟨true,1727001234⟩⟩,
        ⟨⟨false,169065936⟩,⟨false,169622849⟩⟩, ⟨⟨true,17079523⟩,⟨true,17010003⟩⟩,
        ⟨⟨false,1746078⟩,⟨false,1754747⟩⟩, ⟨⟨true,183114⟩,⟨true,181951⟩⟩,
        ⟨⟨false,19142⟩,⟨false,19395⟩⟩, ⟨⟨true,2136⟩,⟨true,1979⟩⟩,
        ⟨⟨false,157⟩,⟨false,304⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩], [
        ⟨⟨false,2526162949628⟩,⟨false,2526763552168⟩⟩,
        ⟨⟨true,207172280990⟩,⟨true,206956241565⟩⟩,
        ⟨⟨false,18423610134⟩,⟨false,18456682128⟩⟩, ⟨⟨true,1739937331⟩,⟨true,1735539025⟩⟩,
        ⟨⟨false,169942412⟩,⟨false,170501608⟩⟩, ⟨⟨true,17171204⟩,⟨true,17101368⟩⟩,
        ⟨⟨false,1755716⟩,⟨false,1764430⟩⟩, ⟨⟨true,184144⟩,⟨true,182979⟩⟩,
        ⟨⟨false,19251⟩,⟨false,19508⟩⟩, ⟨⟨true,2148⟩,⟨true,1992⟩⟩,
        ⟨⟨false,158⟩,⟨false,305⟩⟩, ⟨⟨true,113⟩,⟨false,32⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2874538230506⟩,⟨false,2875172251317⟩⟩, [
        ⟨⟨false,2865275529070⟩,⟨false,2865917082612⟩⟩,
        ⟨⟨true,212087140608⟩,⟨true,211847564805⟩⟩,
        ⟨⟨false,18458460190⟩,⟨false,18492433163⟩⟩, ⟨⟨true,1734175568⟩,⟨true,1729757361⟩⟩,
        ⟨⟨false,169133069⟩,⟨false,169691213⟩⟩, ⟨⟨true,17081281⟩,⟨true,17011681⟩⟩,
        ⟨⟨false,1746101⟩,⟨false,1754820⟩⟩, ⟨⟨true,183146⟩,⟨true,181935⟩⟩,
        ⟨⟨false,19126⟩,⟨false,19427⟩⟩, ⟨⟨true,2168⟩,⟨true,1963⟩⟩,
        ⟨⟨false,141⟩,⟨false,336⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩], [
        ⟨⟨false,2874538230506⟩,⟨false,2875172251317⟩⟩,
        ⟨⟨true,212955290046⟩,⟨true,212715650129⟩⟩,
        ⟨⟨false,18543346799⟩,⟨false,18577396958⟩⟩, ⟨⟨true,1742729108⟩,⟨true,1738296004⟩⟩,
        ⟨⟨false,170009565⟩,⟨false,170569992⟩⟩, ⟨⟨true,17172963⟩,⟨true,17103046⟩⟩,
        ⟨⟨false,1755739⟩,⟨false,1764503⟩⟩, ⟨⟨true,184176⟩,⟨true,182963⟩⟩,
        ⟨⟨false,19235⟩,⟨false,19540⟩⟩, ⟨⟨true,2180⟩,⟨true,1976⟩⟩,
        ⟨⟨false,142⟩,⟨false,337⟩⟩, ⟨⟨true,145⟩,⟨false,48⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3093173214332⟩,⟨false,3093829044895⟩⟩, [
        ⟨⟨false,3083884736463⟩,⟨false,3084548224557⟩⟩,
        ⟨⟨true,209297051268⟩,⟨true,209042955173⟩⟩,
        ⟨⟨false,18509679316⟩,⟨false,18544058040⟩⟩, ⟨⟨true,1733101676⟩,⟨true,1728670520⟩⟩,
        ⟨⟨false,169157254⟩,⟨false,169715848⟩⟩, ⟨⟨true,17080729⟩,⟨true,17011073⟩⟩,
        ⟨⟨false,1746095⟩,⟨false,1754863⟩⟩, ⟨⟨true,183162⟩,⟨true,181903⟩⟩,
        ⟨⟨false,19110⟩,⟨false,19459⟩⟩, ⟨⟨true,2184⟩,⟨true,1931⟩⟩,
        ⟨⟨false,125⟩,⟨false,368⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩], [
        ⟨⟨false,3093173214332⟩,⟨false,3093829044895⟩⟩,
        ⟨⟨true,210164658799⟩,⟨true,209910501907⟩⟩,
        ⟨⟨false,18594578099⟩,⟨false,18629034073⟩⟩, ⟨⟨true,1741654929⟩,⟨true,1737208876⟩⟩,
        ⟨⟨false,170033754⟩,⟨false,170594634⟩⟩, ⟨⟨true,17172411⟩,⟨true,17102438⟩⟩,
        ⟨⟨false,1755733⟩,⟨false,1764546⟩⟩, ⟨⟨true,184192⟩,⟨true,182931⟩⟩,
        ⟨⟨false,19219⟩,⟨false,19572⟩⟩, ⟨⟨true,2196⟩,⟨true,1944⟩⟩,
        ⟨⟨false,126⟩,⟨false,369⟩⟩, ⟨⟨true,161⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3226352006397⟩,⟨false,3227031999249⟩⟩, [
        ⟨⟨false,3216939219254⟩,⟨false,3217627189767⟩⟩,
        ⟨⟨true,203667559082⟩,⟨true,203404283889⟩⟩,
        ⟨⟨false,18757494058⟩,⟨false,18792572660⟩⟩, ⟨⟨true,1721789358⟩,⟨true,1717310020⟩⟩,
        ⟨⟨false,169690489⟩,⟨false,170252318⟩⟩, ⟨⟨true,17054903⟩,⟨true,16985007⟩⟩,
        ⟨⟨false,1747354⟩,⟨false,1756183⟩⟩, ⟨⟨true,183121⟩,⟨true,181813⟩⟩,
        ⟨⟨false,19094⟩,⟨false,19491⟩⟩, ⟨⟨true,2200⟩,⟨true,1899⟩⟩,
        ⟨⟨false,109⟩,⟨false,400⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩], [
        ⟨⟨false,3226352006397⟩,⟨false,3227031999249⟩⟩,
        ⟨⟨true,204529490995⟩,⟨true,204266163364⟩⟩,
        ⟨⟨false,18842660505⟩,⟨false,18877816202⟩⟩, ⟨⟨true,1730329646⟩,⟨true,1725835379⟩⟩,
        ⟨⟨false,170567633⟩,⟨false,171131749⟩⟩, ⟨⟨true,17146553⟩,⟨true,17076341⟩⟩,
        ⟨⟨false,1756994⟩,⟨false,1765866⟩⟩, ⟨⟨true,184151⟩,⟨true,182841⟩⟩,
        ⟨⟨false,19203⟩,⟨false,19604⟩⟩, ⟨⟨true,2212⟩,⟨true,1912⟩⟩,
        ⟨⟨false,110⟩,⟨false,401⟩⟩, ⟨⟨true,177⟩,⟨false,112⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3305094677448⟩,⟨false,3305795495020⟩⟩, [
        ⟨⟨false,3295474625232⟩,⟨false,3296183728815⟩⟩,
        ⟨⟨true,198010145807⟩,⟨true,197740953519⟩⟩,
        ⟨⟨false,19170754841⟩,⟨false,19206604181⟩⟩, ⟨⟨true,1691183826⟩,⟨true,1686625425⟩⟩,
        ⟨⟨false,171987045⟩,⟨false,172556881⟩⟩, ⟨⟨true,16880423⟩,⟨true,16809706⟩⟩,
        ⟨⟨false,1760750⟩,⟨false,1769691⟩⟩, ⟨⟨true,182102⟩,⟨true,180740⟩⟩,
        ⟨⟨false,19153⟩,⟨false,19598⟩⟩, ⟨⟨true,2215⟩,⟨true,1866⟩⟩, ⟨⟨false,93⟩,⟨false,432⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩], [
        ⟨⟨false,3305094677448⟩,⟨false,3305795495020⟩⟩,
        ⟨⟨true,198856728785⟩,⟨true,198587493126⟩⟩,
        ⟨⟨false,19257073247⟩,⟨false,19292999687⟩⟩, ⟨⟨true,1699636571⟩,⟨true,1695063174⟩⟩,
        ⟨⟨false,172870916⟩,⟨false,173443056⟩⟩, ⟨⟨true,16971549⟩,⟨true,16900518⟩⟩,
        ⟨⟨false,1770433⟩,⟨false,1779416⟩⟩, ⟨⟨true,183130⟩,⟨true,181764⟩⟩,
        ⟨⟨false,19262⟩,⟨false,19711⟩⟩, ⟨⟨true,2227⟩,⟨true,1879⟩⟩, ⟨⟨false,94⟩,⟨false,433⟩⟩,
        ⟨⟨true,193⟩,⟨false,144⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3350284935129⟩,⟨false,3351001518244⟩⟩, [
        ⟨⟨false,3340428763305⟩,⟨false,3341153852880⟩⟩,
        ⟨⟨true,193427657499⟩,⟨true,193154611540⟩⟩,
        ⟨⟨false,19641161466⟩,⟨false,19677696001⟩⟩, ⟨⟨true,1642552814⟩,⟨true,1637896383⟩⟩,
        ⟨⟨false,177049691⟩,⟨false,177632391⟩⟩, ⟨⟨true,16349832⟩,⟨true,16277398⟩⟩,
        ⟨⟨false,1816715⟩,⟨false,1825902⟩⟩, ⟨⟨true,176182⟩,⟨true,174745⟩⟩,
        ⟨⟨false,19765⟩,⟨false,20260⟩⟩, ⟨⟨true,2170⟩,⟨true,1772⟩⟩, ⟨⟨false,78⟩,⟨false,465⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩], [
        ⟨⟨false,3350284935129⟩,⟨false,3351001518244⟩⟩,
        ⟨⟨true,194249830579⟩,⟨true,193976747929⟩⟩,
        ⟨⟨false,19730021115⟩,⟨false,19766633384⟩⟩, ⟨⟨true,1650739182⟩,⟨true,1646067570⟩⟩,
        ⟨⟨false,177961667⟩,⟨false,178546709⟩⟩, ⟨⟨true,16437975⟩,⟨true,16365219⟩⟩,
        ⟨⟨false,1826715⟩,⟨false,1835946⟩⟩, ⟨⟨true,177175⟩,⟨true,175736⟩⟩,
        ⟨⟨false,19877⟩,⟨false,20376⟩⟩, ⟨⟨true,2181⟩,⟨true,1784⟩⟩, ⟨⟨false,79⟩,⟨false,466⟩⟩,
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
    ⟨true, ⟨⟨false,3172849193999⟩,⟨false,3174207314432⟩⟩, [
        ⟨⟨false,3154962414930⟩,⟨false,3156326771522⟩⟩,
        ⟨⟨true,334633253102⟩,⟨true,334274062752⟩⟩,
        ⟨⟨false,35632590088⟩,⟨false,35695339983⟩⟩, ⟨⟨true,3830150921⟩,⟨true,3820629643⟩⟩,
        ⟨⟨false,411963929⟩,⟨false,413310207⟩⟩, ⟨⟨true,44841147⟩,⟨true,44658503⟩⟩,
        ⟨⟨false,4865708⟩,⟨false,4889862⟩⟩, ⟨⟨true,535822⟩,⟨true,532656⟩⟩,
        ⟨⟨false,58558⟩,⟨false,58995⟩⟩, ⟨⟨true,6536⟩,⟨true,6452⟩⟩,
        ⟨⟨false,692⟩,⟨false,748⟩⟩, ⟨⟨true,105⟩,⟨true,55⟩⟩], [
        ⟨⟨false,3172849193999⟩,⟨false,3174207314432⟩⟩,
        ⟨⟨true,336551918921⟩,⟨true,336191995296⟩⟩,
        ⟨⟨false,35839399922⟩,⟨false,35902388823⟩⟩, ⟨⟨true,3852614833⟩,⟨true,3843049347⟩⟩,
        ⟨⟨false,414406715⟩,⟨false,415759922⟩⟩, ⟨⟨true,45109576⟩,⟨true,44925938⟩⟩,
        ⟨⟨false,4895120⟩,⟨false,4919407⟩⟩, ⟨⟨true,539086⟩,⟨true,535906⟩⟩,
        ⟨⟨false,58918⟩,⟨false,59356⟩⟩, ⟨⟨true,6577⟩,⟨true,6488⟩⟩,
        ⟨⟨false,696⟩,⟨false,754⟩⟩, ⟨⟨true,105⟩,⟨true,56⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4827464884535⟩,⟨false,4829413718379⟩⟩, [
        ⟨⟨false,4804635728994⟩,⟨false,4806594055211⟩⟩,
        ⟨⟨true,461553682876⟩,⟨true,461035747533⟩⟩,
        ⟨⟨false,45487697156⟩,⟨false,45572368747⟩⟩, ⟨⟨true,4607355865⟩,⟨true,4595297061⟩⟩,
        ⟨⟨false,473483410⟩,⟨false,475100781⟩⟩, ⟨⟨true,49800589⟩,⟨true,49590210⟩⟩,
        ⟨⟨false,5264451⟩,⟨false,5291400⟩⟩, ⟨⟨true,568600⟩,⟨true,565134⟩⟩,
        ⟨⟨false,61205⟩,⟨false,61710⟩⟩, ⟨⟨true,6783⟩,⟨true,6647⟩⟩,
        ⟨⟨false,688⟩,⟨false,793⟩⟩, ⟨⟨true,137⟩,⟨true,39⟩⟩], [
        ⟨⟨false,4827464884535⟩,⟨false,4829413718379⟩⟩,
        ⟨⟨true,463861012864⟩,⟨true,463342189328⟩⟩,
        ⟨⟨false,45725360958⟩,⟨false,45810318722⟩⟩, ⟨⟨true,4632300020⟩,⟨true,4620190253⟩⟩,
        ⟨⟨false,476126198⟩,⟨false,477751303⟩⟩, ⟨⟨true,50085404⟩,⟨true,49873947⟩⟩,
        ⟨⟨false,5295203⟩,⟨false,5322290⟩⟩, ⟨⟨true,571976⟩,⟨true,568493⟩⟩,
        ⟨⟨false,61576⟩,⟨false,62080⟩⟩, ⟨⟨true,6824⟩,⟨true,6684⟩⟩,
        ⟨⟨false,693⟩,⟨false,799⟩⟩, ⟨⟨true,137⟩,⟨true,40⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5662122990552⟩,⟨false,5664311132978⟩⟩, [
        ⟨⟨false,5638322926555⟩,⟨false,5640521727781⟩⟩,
        ⟨⟨true,501182895059⟩,⟨true,500595872386⟩⟩,
        ⟨⟨false,47423819321⟩,⟨false,47515034465⟩⟩, ⟨⟨true,4705200493⟩,⟨true,4692637447⟩⟩,
        ⟨⟨false,478490515⟩,⟨false,480143718⟩⟩, ⟨⟨true,50065587⟩,⟨true,49852737⟩⟩,
        ⟨⟨false,5278422⟩,⟨false,5305564⟩⟩, ⟨⟨true,569387⟩,⟨true,565868⟩⟩,
        ⟨⟨false,61225⟩,⟨false,61778⟩⟩, ⟨⟨true,6815⟩,⟨true,6631⟩⟩,
        ⟨⟨false,672⟩,⟨false,825⟩⟩, ⟨⟨true,169⟩,⟨true,23⟩⟩], [
        ⟨⟨false,5662122990552⟩,⟨false,5664311132978⟩⟩,
        ⟨⟨true,503539070043⟩,⟨true,502951127524⟩⟩,
        ⟨⟨false,47663994079⟩,⟨false,47755502010⟩⟩, ⟨⟨true,4730276937⟩,⟨true,4717662303⟩⟩,
        ⟨⟨false,481140318⟩,⟨false,482801301⟩⟩, ⟨⟨true,50350783⟩,⟨true,50136853⟩⟩,
        ⟨⟨false,5309194⟩,⟨false,5336473⟩⟩, ⟨⟨true,572765⟩,⟨true,569228⟩⟩,
        ⟨⟨false,61596⟩,⟨false,62148⟩⟩, ⟨⟨true,6856⟩,⟨true,6668⟩⟩,
        ⟨⟨false,677⟩,⟨false,831⟩⟩, ⟨⟨true,169⟩,⟨true,24⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6069394259397⟩,⟨false,6071670844640⟩⟩, [
        ⟨⟨false,6045514721943⟩,⟨false,6047802138168⟩⟩,
        ⟨⟨true,508456656751⟩,⟨true,507839637672⟩⟩,
        ⟨⟨false,47581919772⟩,⟨false,47674435321⟩⟩, ⟨⟨true,4709036713⟩,⟨true,4696425373⟩⟩,
        ⟨⟨false,478586114⟩,⟨false,480241079⟩⟩, ⟨⟨true,50068164⟩,⟨true,49855214⟩⟩,
        ⟨⟨false,5278469⟩,⟨false,5305659⟩⟩, ⟨⟨true,569419⟩,⟨true,565852⟩⟩,
        ⟨⟨false,61209⟩,⟨false,61810⟩⟩, ⟨⟨true,6847⟩,⟨true,6615⟩⟩,
        ⟨⟨false,656⟩,⟨false,857⟩⟩, ⟨⟨true,201⟩,⟨true,7⟩⟩], [
        ⟨⟨false,6069394259397⟩,⟨false,6071670844640⟩⟩,
        ⟨⟨true,510814740739⟩,⟨true,510196796486⟩⟩,
        ⟨⟨false,47822142586⟩,⟨false,47914951309⟩⟩, ⟨⟨true,4734114428⟩,⟨true,4721451482⟩⟩,
        ⟨⟨false,481235950⟩,⟨false,482898697⟩⟩, ⟨⟨true,50353361⟩,⟨true,50139331⟩⟩,
        ⟨⟨false,5309241⟩,⟨false,5336568⟩⟩, ⟨⟨true,572797⟩,⟨true,569212⟩⟩,
        ⟨⟨false,61580⟩,⟨false,62180⟩⟩, ⟨⟨true,6888⟩,⟨true,6652⟩⟩,
        ⟨⟨false,661⟩,⟨false,863⟩⟩, ⟨⟨true,201⟩,⟨true,8⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6261617640449⟩,⟨false,6263937178997⟩⟩, [
        ⟨⟨false,6237716918982⟩,⟨false,6240047395333⟩⟩,
        ⟨⟨true,506135877488⟩,⟨true,505505609906⟩⟩,
        ⟨⟨false,47624013403⟩,⟨false,47716854143⟩⟩, ⟨⟨true,4708156736⟩,⟨true,4695535228⟩⟩,
        ⟨⟨false,478605974⟩,⟨false,480261298⟩⟩, ⟨⟨true,50067714⟩,⟨true,49854710⟩⟩,
        ⟨⟨false,5278461⟩,⟨false,5305699⟩⟩, ⟨⟨true,569436⟩,⟨true,565821⟩⟩,
        ⟨⟨false,61193⟩,⟨false,61842⟩⟩, ⟨⟨true,6864⟩,⟨true,6584⟩⟩,
        ⟨⟨false,640⟩,⟨false,889⟩⟩, ⟨⟨true,218⟩,⟨false,24⟩⟩], [
        ⟨⟨false,6261617640449⟩,⟨false,6263937178997⟩⟩,
        ⟨⟨true,508493517619⟩,⟨true,507862327404⟩⟩,
        ⟨⟨false,47864246237⟩,⟨false,47957380158⟩⟩, ⟨⟨true,4733234212⟩,⟨true,4720561098⟩⟩,
        ⟨⟨false,481255814⟩,⟨false,482918923⟩⟩, ⟨⟨true,50352910⟩,⟨true,50138827⟩⟩,
        ⟨⟨false,5309233⟩,⟨false,5336608⟩⟩, ⟨⟨true,572814⟩,⟨true,569181⟩⟩,
        ⟨⟨false,61564⟩,⟨false,62212⟩⟩, ⟨⟨true,6905⟩,⟨true,6621⟩⟩,
        ⟨⟨false,645⟩,⟨false,895⟩⟩, ⟨⟨true,218⟩,⟨false,23⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6349372475423⟩,⟨false,6351720764143⟩⟩, [
        ⟨⟨false,6325389874665⟩,⟨false,6327749314581⟩⟩,
        ⟨⟨true,502429228053⟩,⟨true,501792922592⟩⟩,
        ⟨⟨false,47787233609⟩,⟨false,47880547054⟩⟩, ⟨⟨true,4700689389⟩,⟨true,4688037832⟩⟩,
        ⟨⟨false,478959437⟩,⟨false,480616773⟩⟩, ⟨⟨true,50050495⟩,⟨true,49837327⟩⟩,
        ⟨⟨false,5279301⟩,⟨false,5306591⟩⟩, ⟨⟨true,569416⟩,⟨true,565751⟩⟩,
        ⟨⟨false,61177⟩,⟨false,61874⟩⟩, ⟨⟨true,6880⟩,⟨true,6552⟩⟩,
        ⟨⟨false,624⟩,⟨false,921⟩⟩, ⟨⟨true,234⟩,⟨false,56⟩⟩], [
        ⟨⟨false,6349372475423⟩,⟨false,6351720764143⟩⟩,
        ⟨⟨true,504783122585⟩,⟨true,504145899006⟩⟩,
        ⟨⟨false,48027643829⟩,⟨false,48121250365⟩⟩, ⟨⟨true,4725758211⟩,⟨true,4713055042⟩⟩,
        ⟨⟨false,481609709⟩,⟨false,483274833⟩⟩, ⟨⟨true,50335667⟩,⟨true,50121424⟩⟩,
        ⟨⟨false,5310074⟩,⟨false,5337501⟩⟩, ⟨⟨true,572794⟩,⟨true,569111⟩⟩,
        ⟨⟨false,61548⟩,⟨false,62244⟩⟩, ⟨⟨true,6921⟩,⟨true,6589⟩⟩,
        ⟨⟨false,629⟩,⟨false,927⟩⟩, ⟨⟨true,234⟩,⟨false,55⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6388124913765⟩,⟨false,6390490009342⟩⟩, [
        ⟨⟨false,6364038299360⟩,⟨false,6366414693614⟩⟩,
        ⟨⟨true,499617844454⟩,⟨true,498978669399⟩⟩,
        ⟨⟨false,47994624072⟩,⟨false,48088326304⟩⟩, ⟨⟨true,4685173663⟩,⟨true,4672481331⟩⟩,
        ⟨⟨false,480136261⟩,⟨false,481797528⟩⟩, ⟨⟨true,49960077⟩,⟨true,49746495⟩⟩,
        ⟨⟨false,5286317⟩,⟨false,5313685⟩⟩, ⟨⟨true,568885⟩,⟨true,565168⟩⟩,
        ⟨⟨false,61196⟩,⟨false,61942⟩⟩, ⟨⟨true,6896⟩,⟨true,6520⟩⟩,
        ⟨⟨false,608⟩,⟨false,953⟩⟩, ⟨⟨true,250⟩,⟨false,88⟩⟩], [
        ⟨⟨false,6388124913765⟩,⟨false,6390490009342⟩⟩,
        ⟨⟨true,501963957474⟩,⟨true,501323868540⟩⟩,
        ⟨⟨false,48235624509⟩,⟨false,48329619952⟩⟩, ⟨⟨true,4710197121⟩,⟨true,4697453143⟩⟩,
        ⟨⟨false,482790066⟩,⟨false,484459122⟩⟩, ⟨⟨true,50244973⟩,⟨true,50030315⟩⟩,
        ⟨⟨false,5317109⟩,⟨false,5344618⟩⟩, ⟨⟨true,572261⟩,⟨true,568527⟩⟩,
        ⟨⟨false,61567⟩,⟨false,62312⟩⟩, ⟨⟨true,6937⟩,⟨true,6557⟩⟩,
        ⟨⟨false,613⟩,⟨false,959⟩⟩, ⟨⟨true,250⟩,⟨false,87⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6404678421942⟩,⟨false,6407052484473⟩⟩, [
        ⟨⟨false,6380502726504⟩,⟨false,6382888159930⟩⟩,
        ⟨⟨true,497914491131⟩,⟨true,497273737127⟩⟩,
        ⟨⟨false,48172092218⟩,⟨false,48266050766⟩⟩, ⟨⟨true,4666551928⟩,⟨true,4653821612⟩⟩,
        ⟨⟨false,482104222⟩,⟨false,483770595⟩⟩, ⟨⟨true,49750644⟩,⟨true,49536387⟩⟩,
        ⟨⟨false,5308740⟩,⟨false,5336233⟩⟩, ⟨⟨true,566485⟩,⟨true,562713⟩⟩,
        ⟨⟨false,61435⟩,⟨false,62230⟩⟩, ⟨⟨true,6892⟩,⟨true,6468⟩⟩,
        ⟨⟨false,592⟩,⟨false,985⟩⟩, ⟨⟨true,266⟩,⟨false,120⟩⟩], [
        ⟨⟨false,6404678421942⟩,⟨false,6407052484473⟩⟩,
        ⟨⟨true,500251255996⟩,⟨true,499609591160⟩⟩,
        ⟨⟨false,48414080537⟩,⟨false,48508332678⟩⟩, ⟨⟨true,4691470242⟩,⟨true,4678688188⟩⟩,
        ⟨⟨false,484769293⟩,⟨false,486443472⟩⟩, ⟨⟨true,50034323⟩,⟨true,49818988⟩⟩,
        ⟨⟨false,5339665⟩,⟨false,5367298⟩⟩, ⟨⟨true,569848⟩,⟨true,566058⟩⟩,
        ⟨⟨false,61807⟩,⟨false,62603⟩⟩, ⟨⟨true,6933⟩,⟨true,6505⟩⟩,
        ⟨⟨false,597⟩,⟨false,991⟩⟩, ⟨⟨true,266⟩,⟨false,119⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,518039132318⟩,⟨false,528611359508⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,518039132318⟩,⟨false,528611359508⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z76B1
