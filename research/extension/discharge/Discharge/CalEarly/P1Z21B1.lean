import Discharge.CalEarly.P1Z21D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z21B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z21D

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

private def midA : Iv := ⟨⟨false,7181220895990⟩,⟨false,7184482281008⟩⟩
private def halfA : Iv := ⟨⟨false,3665034461160⟩,⟨false,3665074062580⟩⟩
private def midB : Iv := ⟨⟨false,14641809282070⟩,⟨false,14645188254490⟩⟩
private def halfB : Iv := ⟨⟨false,3795553924915⟩,⟨false,3795631910907⟩⟩
private def midDiff : Iv := ⟨⟨true,7460705973485⟩,⟨true,7460588386078⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3705673241891⟩,⟨true,3705610908267⟩⟩,
    ⟨⟨false,128640910125⟩,⟨false,128641000903⟩⟩, ⟨⟨false,431803510⟩,⟨false,431987504⟩⟩,
    ⟨⟨true,20290497⟩,⟨true,20288461⟩⟩, ⟨⟨true,480596⟩,⟨true,480418⟩⟩,
    ⟨⟨false,23926⟩,⟨false,23936⟩⟩, ⟨⟨false,526⟩,⟨false,529⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3705608563892⟩,⟨false,3705675641592⟩⟩,
    ⟨⟨false,129394729268⟩,⟨false,129395429674⟩⟩, ⟨⟨false,816350671⟩,⟨false,816510034⟩⟩,
    ⟨⟨true,15740925⟩,⟨true,15739256⟩⟩, ⟨⟨true,772117⟩,⟨true,772008⟩⟩,
    ⟨⟨false,15029⟩,⟨false,15035⟩⟩, ⟨⟨false,811⟩,⟨false,815⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,930735975051⟩,⟨false,931035459466⟩⟩, [
        ⟨⟨false,926926637399⟩,⟨false,927231356530⟩⟩,
        ⟨⟨true,82534605895⟩,⟨true,82447133063⟩⟩, ⟨⟨false,7588103093⟩,⟨false,7603595521⟩⟩,
        ⟨⟨true,722164867⟩,⟨true,719848828⟩⟩, ⟨⟨false,70092286⟩,⟨false,70413163⟩⟩,
        ⟨⟨true,7019333⟩,⟨true,6976586⟩⟩, ⟨⟨false,707219⟩,⟨false,712806⟩⟩,
        ⟨⟨true,73516⟩,⟨true,72772⟩⟩, ⟨⟨false,7568⟩,⟨false,7694⟩⟩, ⟨⟨true,829⟩,⟨true,778⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,39⟩,⟨false,11⟩⟩], [
        ⟨⟨false,930735975051⟩,⟨false,931035459466⟩⟩,
        ⟨⟨true,82896116745⟩,⟨true,82808381190⟩⟩, ⟨⟨false,7623281861⟩,⟨false,7638847238⟩⟩,
        ⟨⟨true,725679273⟩,⟨true,723350693⟩⟩, ⟨⟨false,70447314⟩,⟨false,70770059⟩⟩,
        ⟨⟨true,7056135⟩,⟨true,7013128⟩⟩, ⟨⟨false,711023⟩,⟨false,716652⟩⟩,
        ⟨⟨true,73923⟩,⟨true,73173⟩⟩, ⟨⟨false,7613⟩,⟨false,7737⟩⟩, ⟨⟨true,835⟩,⟨true,782⟩⟩,
        ⟨⟨false,63⟩,⟨false,112⟩⟩, ⟨⟨true,39⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1605690481681⟩,⟨false,1606070347002⟩⟩, [
        ⟨⟨false,1601453173325⟩,⟨false,1601838732665⟩⟩,
        ⟨⟨true,103766532006⟩,⟨true,103627859304⟩⟩, ⟨⟨false,8440789312⟩,⟨false,8460964183⟩⟩,
        ⟨⟨true,760637783⟩,⟨true,757980694⟩⟩, ⟨⟨false,71898938⟩,⟨false,72243743⟩⟩,
        ⟨⟨true,7109785⟩,⟨true,7065363⟩⟩, ⟨⟨false,711678⟩,⟨false,717412⟩⟩,
        ⟨⟨true,73777⟩,⟨true,72984⟩⟩, ⟨⟨false,7561⟩,⟨false,7735⟩⟩, ⟨⟨true,861⟩,⟨true,762⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,71⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1605690481681⟩,⟨false,1606070347002⟩⟩,
        ⟨⟨true,104147236468⟩,⟨true,104008238548⟩⟩, ⟨⟨false,8476874604⟩,⟨false,8497129124⟩⟩,
        ⟨⟨true,764197300⟩,⟨true,761527123⟩⟩, ⟨⟨false,72256213⟩,⟨false,72602924⟩⟩,
        ⟨⟨true,7146704⟩,⟨true,7102021⟩⟩, ⟨⟨false,715488⟩,⟨false,721265⟩⟩,
        ⟨⟨true,74184⟩,⟨true,73385⟩⟩, ⟨⟨false,7606⟩,⟨false,7778⟩⟩, ⟨⟨true,867⟩,⟨true,766⟩⟩,
        ⟨⟨false,47⟩,⟨false,144⟩⟩, ⟨⟨true,71⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2044079447312⟩,⟨false,2044519119888⟩⟩, [
        ⟨⟨false,2039626018441⟩,⟨false,2040071765287⟩⟩,
        ⟨⟨true,92161582094⟩,⟨true,91988637216⟩⟩, ⟨⟨false,8871439762⟩,⟨false,8893615649⟩⟩,
        ⟨⟨true,742355709⟩,⟨true,739558160⟩⟩, ⟨⟨false,72733527⟩,⟨false,73088025⟩⟩,
        ⟨⟨true,7069943⟩,⟨true,7024827⟩⟩, ⟨⟨false,713623⟩,⟨false,719440⟩⟩,
        ⟨⟨true,73698⟩,⟨true,72856⟩⟩, ⟨⟨false,7548⟩,⟨false,7770⟩⟩, ⟨⟨true,877⟩,⟨true,730⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,87⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2044079447312⟩,⟨false,2044519119888⟩⟩,
        ⟨⟨true,92533085088⟩,⟨true,92359855612⟩⟩, ⟨⟨false,8907944019⟩,⟨false,8930201552⟩⟩,
        ⟨⟨true,745895205⟩,⟨true,743084401⟩⟩, ⟨⟨false,73091788⟩,⟨false,73448206⟩⟩,
        ⟨⟨true,7106811⟩,⟨true,7061435⟩⟩, ⟨⟨false,717436⟩,⟨false,723295⟩⟩,
        ⟨⟨true,74105⟩,⟨true,73257⟩⟩, ⟨⟨false,7593⟩,⟨false,7813⟩⟩, ⟨⟨true,883⟩,⟨true,734⟩⟩,
        ⟨⟨false,31⟩,⟨false,176⟩⟩, ⟨⟨true,87⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2299101961067⟩,⟨false,2299638377958⟩⟩, [
        ⟨⟨false,2293695310982⟩,⟨false,2294238884378⟩⟩,
        ⟨⟨true,70613655380⟩,⟨true,70415220511⟩⟩, ⟨⟨false,10770991973⟩,⟨false,10796571041⟩⟩,
        ⟨⟨true,568794786⟩,⟨true,565567693⟩⟩, ⟨⟨false,89104577⟩,⟨false,89518369⟩⟩,
        ⟨⟨true,5482413⟩,⟨true,5429359⟩⟩, ⟨⟨false,871211⟩,⟨false,878093⟩⟩,
        ⟨⟨true,57758⟩,⟨true,56753⟩⟩, ⟨⟨false,9170⟩,⟨false,9448⟩⟩, ⟨⟨true,730⟩,⟨true,535⟩⟩,
        ⟨⟨false,28⟩,⟨false,220⟩⟩, ⟨⟨true,103⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2299101961067⟩,⟨false,2299638377958⟩⟩,
        ⟨⟨true,70898048957⟩,⟨true,70699374189⟩⟩, ⟨⟨false,10815718136⟩,⟨false,10841375320⟩⟩,
        ⟨⟨true,571537122⟩,⟨true,568295584⟩⟩, ⟨⟨false,89541967⟩,⟨false,89957953⟩⟩,
        ⟨⟨true,5511268⟩,⟨true,5457916⟩⟩, ⟨⟨false,875846⟩,⟨false,882777⟩⟩,
        ⟨⟨true,58080⟩,⟨true,57068⟩⟩, ⟨⟨false,9226⟩,⟨false,9500⟩⟩, ⟨⟨true,736⟩,⟨true,537⟩⟩,
        ⟨⟨false,28⟩,⟨false,221⟩⟩, ⟨⟨true,103⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1943147970668⟩,⟨false,1944126143982⟩⟩, [
        ⟨⟨false,1934750742830⟩,⟨false,1935728975307⟩⟩,
        ⟨⟨true,177388861333⟩,⟨true,177123706704⟩⟩,
        ⟨⟨false,16731363230⟩,⟨false,16776420662⟩⟩, ⟨⟨true,1630612072⟩,⟨true,1623989328⟩⟩,
        ⟨⟨false,161297590⟩,⟨false,162208721⟩⟩, ⟨⟨true,16451880⟩,⟨true,16330840⟩⟩,
        ⟨⟨false,1679904⟩,⟨false,1695687⟩⟩, ⟨⟨true,177130⟩,⟨true,175079⟩⟩,
        ⟨⟨false,18430⟩,⟨false,18726⟩⟩, ⟨⟨true,2017⟩,⟨true,1938⟩⟩,
        ⟨⟨false,188⟩,⟨false,239⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1943147970668⟩,⟨false,1944126143982⟩⟩,
        ⟨⟨true,178205124522⟩,⟨true,177938848323⟩⟩,
        ⟨⟨false,16812332933⟩,⟨false,16857626673⟩⟩, ⟨⟨true,1638848767⟩,⟨true,1632188078⟩⟩,
        ⟨⟨false,162141071⟩,⟨false,163057692⟩⟩, ⟨⟨true,16540556⟩,⟨true,16418761⟩⟩,
        ⟨⟨false,1689172⟩,⟨false,1705053⟩⟩, ⟨⟨true,178131⟩,⟨true,176066⟩⟩,
        ⟨⟨false,18537⟩,⟨false,18833⟩⟩, ⟨⟨true,2029⟩,⟨true,1950⟩⟩,
        ⟨⟨false,189⟩,⟨false,240⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2822875147216⟩,⟨false,2824150168238⟩⟩, [
        ⟨⟨false,2813846073904⟩,⟨false,2815120964158⟩⟩,
        ⟨⟨true,207435538289⟩,⟨true,207076156367⟩⟩,
        ⟨⟨false,17990414676⟩,⟨false,18043717104⟩⟩, ⟨⟨true,1689173324⟩,⟨true,1681944726⟩⟩,
        ⟨⟨false,164104179⟩,⟨false,165058071⟩⟩, ⟨⟨true,16595262⟩,⟨true,16471242⟩⟩,
        ⟨⟨false,1687074⟩,⟨false,1703093⟩⟩, ⟨⟨true,177540⟩,⟨true,175435⟩⟩,
        ⟨⟨false,18431⟩,⟨false,18775⟩⟩, ⟨⟨true,2049⟩,⟨true,1922⟩⟩,
        ⟨⟨false,172⟩,⟨false,271⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2822875147216⟩,⟨false,2824150168238⟩⟩,
        ⟨⟨true,208281010006⟩,⟨true,207920383143⟩⟩,
        ⟨⟨false,18072793100⟩,⟨false,18126344175⟩⟩, ⟨⟨true,1697481505⟩,⟨true,1690213974⟩⟩,
        ⟨⟨false,164951271⟩,⟨false,165910725⟩⟩, ⟨⟨true,16684132⟩,⟨true,16559349⟩⟩,
        ⟨⟨false,1696351⟩,⟨false,1712470⟩⟩, ⟨⟨true,178543⟩,⟨true,176422⟩⟩,
        ⟨⟨false,18538⟩,⟨false,18882⟩⟩, ⟨⟨true,2061⟩,⟨true,1934⟩⟩,
        ⟨⟨false,173⟩,⟨false,272⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3176777415435⟩,⟨false,3178185564904⟩⟩, [
        ⟨⟨false,3167596299767⟩,⟨false,3169004747777⟩⟩,
        ⟨⟨true,198921412320⟩,⟨true,198527632648⟩⟩,
        ⟨⟨false,18293136692⟩,⟨false,18348022246⟩⟩, ⟨⟨true,1676629562⟩,⟨true,1669303640⟩⟩,
        ⟨⟨false,164668332⟩,⟨false,165628805⟩⟩, ⟨⟨true,16568587⟩,⟨true,16444093⟩⟩,
        ⟨⟨false,1688364⟩,⟨false,1704450⟩⟩, ⟨⟨true,177494⟩,⟨true,175340⟩⟩,
        ⟨⟨false,18416⟩,⟨false,18808⟩⟩, ⟨⟨true,2065⟩,⟨true,1890⟩⟩,
        ⟨⟨false,156⟩,⟨false,303⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3176777415435⟩,⟨false,3178185564904⟩⟩,
        ⟨⟨true,199760571749⟩,⟨true,199365572591⟩⟩,
        ⟨⟨false,18375799238⟩,⟨false,18430932966⟩⟩, ⟨⟨true,1684924322⟩,⟨true,1677559380⟩⟩,
        ⟨⟨false,165516083⟩,⟨false,166482124⟩⟩, ⟨⟨true,16657423⟩,⟨true,16532167⟩⟩,
        ⟨⟨false,1697642⟩,⟨false,1713829⟩⟩, ⟨⟨true,178497⟩,⟨true,176327⟩⟩,
        ⟨⟨false,18523⟩,⟨false,18915⟩⟩, ⟨⟨true,2077⟩,⟨true,1902⟩⟩,
        ⟨⟨false,157⟩,⟨false,304⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3303277490144⟩,⟨false,3304773286075⟩⟩, [
        ⟨⟨false,3293642515514⟩,⟨false,3295139262981⟩⟩,
        ⟨⟨true,188454866585⟩,⟨true,188047575876⟩⟩,
        ⟨⟨false,19197316772⟩,⟨false,19254188688⟩⟩, ⟨⟨true,1595478588⟩,⟨true,1587921999⟩⟩,
        ⟨⟨false,172210175⟩,⟨false,173198317⟩⟩, ⟨⟨true,15845809⟩,⟨true,15717712⟩⟩,
        ⟨⟨false,1759482⟩,⟨false,1776061⟩⟩, ⟨⟨true,170352⟩,⟨true,168106⟩⟩,
        ⟨⟨false,19127⟩,⟨false,19572⟩⟩, ⟨⟨true,2011⟩,⟨true,1788⟩⟩,
        ⟨⟨false,144⟩,⟨false,339⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3303277490144⟩,⟨false,3304773286075⟩⟩,
        ⟨⟨true,189253296083⟩,⟨true,188844798055⟩⟩,
        ⟨⟨false,19283766011⟩,⟨false,19340886253⟩⟩, ⟨⟨true,1603410238⟩,⟨true,1595814472⟩⟩,
        ⟨⟨false,173093665⟩,⟨false,174087448⟩⟩, ⟨⟨true,15931050⟩,⟨true,15802175⟩⟩,
        ⟨⟨false,1769128⟩,⟨false,1785811⟩⟩, ⟨⟨true,171316⟩,⟨true,169055⟩⟩,
        ⟨⟨false,19239⟩,⟨false,19683⟩⟩, ⟨⟨true,2023⟩,⟨true,1800⟩⟩,
        ⟨⟨false,145⟩,⟨false,340⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨true,566935683072⟩,⟨true,549755813888⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,566935683072⟩,⟨true,549755813888⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z21B1
