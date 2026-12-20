import Discharge.CalEarly.P1Z18D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z18B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z18D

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

private def midA : Iv := ⟨⟨false,7161666610348⟩,⟨false,7164928203137⟩⟩
private def halfA : Iv := ⟨⟨false,3664803921999⟩,⟨false,3664843628151⟩⟩
private def midB : Iv := ⟨⟨false,14621563118664⟩,⟨false,14624942501028⟩⟩
private def halfB : Iv := ⟨⟨false,3795092586311⟩,⟨false,3795170669746⟩⟩
private def midDiff : Iv := ⟨⟨true,7460014297894⟩,⟨true,7459896508313⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3705299330497⟩,⟨true,3705237097798⟩⟩,
    ⟨⟨false,128640423768⟩,⟨false,128640515413⟩⟩, ⟨⟨false,430699331⟩,⟨false,430883401⟩⟩,
    ⟨⟨true,20302517⟩,⟨true,20300480⟩⟩, ⟨⟨true,479560⟩,⟨true,479383⟩⟩,
    ⟨⟨false,23953⟩,⟨false,23962⟩⟩, ⟨⟨false,525⟩,⟨false,529⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3705234320492⟩,⟨false,3705302163128⟩⟩,
    ⟨⟨false,129390677816⟩,⟨false,129391380460⟩⟩, ⟨⟨false,815394403⟩,⟨false,815553808⟩⟩,
    ⟨⟨true,15750909⟩,⟨true,15749237⟩⟩, ⟨⟨true,771497⟩,⟨true,771390⟩⟩,
    ⟨⟨false,15045⟩,⟨false,15051⟩⟩, ⟨⟨false,810⟩,⟨false,814⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,929034634886⟩,⟨false,929333738233⟩⟩, [
        ⟨⟨false,925232739224⟩,⟨false,925537055590⟩⟩,
        ⟨⟨true,82378287832⟩,⟨true,82291120295⟩⟩, ⟨⟨false,7573303503⟩,⟨false,7588742475⟩⟩,
        ⟨⟨true,720717018⟩,⟨true,718408757⟩⟩, ⟨⟨false,69949111⟩,⟨false,70268936⟩⟩,
        ⟨⟨true,7004703⟩,⟨true,6962095⟩⟩, ⟨⟨false,705729⟩,⟨false,711300⟩⟩,
        ⟨⟨true,73358⟩,⟨true,72616⟩⟩, ⟨⟨false,7551⟩,⟨false,7676⟩⟩, ⟨⟨true,828⟩,⟨true,776⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,39⟩,⟨false,11⟩⟩], [
        ⟨⟨false,929034634886⟩,⟨false,929333738233⟩⟩,
        ⟨⟨true,82739074543⟩,⟨true,82651644961⟩⟩, ⟨⟨false,7608410336⟩,⟨false,7623922047⟩⟩,
        ⟨⟨true,724224108⟩,⟨true,721903338⟩⟩, ⟨⟨false,70303390⟩,⟨false,70625078⟩⟩,
        ⟨⟨true,7041423⟩,⟨true,6998558⟩⟩, ⟨⟨false,709529⟩,⟨false,715135⟩⟩,
        ⟨⟨true,73761⟩,⟨true,73016⟩⟩, ⟨⟨false,7594⟩,⟨false,7719⟩⟩, ⟨⟨true,832⟩,⟨true,780⟩⟩,
        ⟨⟨false,63⟩,⟨false,112⟩⟩, ⟨⟨true,39⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1603556125408⟩,⟨false,1603935370600⟩⟩, [
        ⟨⟨false,1599326653650⟩,⟨false,1599711606370⟩⟩,
        ⟨⟨true,103591992596⟩,⟨true,103453758038⟩⟩, ⟨⟨false,8425170751⟩,⟨false,8445282229⟩⟩,
        ⟨⟨true,759150020⟩,⟨true,756501393⟩⟩, ⟨⟨false,71753815⟩,⟨false,72097521⟩⟩,
        ⟨⟨true,7095052⟩,⟨true,7050770⟩⟩, ⟨⟨false,710183⟩,⟨false,715901⟩⟩,
        ⟨⟨true,73619⟩,⟨true,72828⟩⟩, ⟨⟨false,7544⟩,⟨false,7717⟩⟩, ⟨⟨true,860⟩,⟨true,760⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,71⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1603556125408⟩,⟨false,1603935370600⟩⟩,
        ⟨⟨true,103971953057⟩,⟨true,103833394085⟩⟩, ⟨⟨false,8461183127⟩,⟨false,8481374029⟩⟩,
        ⟨⟨true,762702170⟩,⟨true,760040485⟩⟩, ⟨⟨false,72110336⟩,⟨false,72455950⟩⟩,
        ⟨⟨true,7131890⟩,⟨true,7087350⟩⟩, ⟨⟨false,713989⟩,⟨false,719742⟩⟩,
        ⟨⟨true,74022⟩,⟨true,73228⟩⟩, ⟨⟨false,7587⟩,⟨false,7760⟩⟩, ⟨⟨true,864⟩,⟨true,764⟩⟩,
        ⟨⟨false,47⟩,⟨false,144⟩⟩, ⟨⟨true,71⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2042190524987⟩,⟨false,2042629449848⟩⟩, [
        ⟨⟨false,2037744732728⟩,⟨false,2038189744190⟩⟩,
        ⟨⟨true,91977601878⟩,⟨true,91805132377⟩⟩, ⟨⟨false,8856222147⟩,⟨false,8878334602⟩⟩,
        ⟨⟨true,740849571⟩,⟨true,738060452⟩⟩, ⟨⟨false,72589285⟩,⟨false,72942687⟩⟩,
        ⟨⟨true,7055165⟩,⟨true,7010190⟩⟩, ⟨⟨false,712130⟩,⟨false,717931⟩⟩,
        ⟨⟨true,73540⟩,⟨true,72700⟩⟩, ⟨⟨false,7531⟩,⟨false,7752⟩⟩, ⟨⟨true,876⟩,⟨true,728⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,87⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2042190524987⟩,⟨false,2042629449848⟩⟩,
        ⟨⟨true,92348351659⟩,⟨true,92175598389⟩⟩, ⟨⟨false,8892653929⟩,⟨false,8914847807⟩⟩,
        ⟨⟨true,744381679⟩,⟨true,741579329⟩⟩, ⟨⟨false,72946792⟩,⟨false,73302117⟩⟩,
        ⟨⟨true,7091952⟩,⟨true,7046722⟩⟩, ⟨⟨false,715937⟩,⟨false,721774⟩⟩,
        ⟨⟨true,73943⟩,⟨true,73100⟩⟩, ⟨⟨false,7574⟩,⟨false,7795⟩⟩, ⟨⟨true,880⟩,⟨true,732⟩⟩,
        ⟨⟨false,31⟩,⟨false,176⟩⟩, ⟨⟨true,87⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2297666088232⟩,⟨false,2298201812258⟩⟩, [
        ⟨⟨false,2292265262301⟩,⟨false,2292808154531⟩⟩,
        ⟨⟨true,70389984016⟩,⟨true,70192004445⟩⟩, ⟨⟨false,10759391116⟩,⟨false,10784907869⟩⟩,
        ⟨⟨true,566948724⟩,⟨true,563729703⟩⟩, ⟨⟨false,88993165⟩,⟨false,89405926⟩⟩,
        ⟨⟨true,5464391⟩,⟨true,5411465⟩⟩, ⟨⟨false,870043⟩,⟨false,876911⟩⟩,
        ⟨⟨true,57568⟩,⟨true,56563⟩⟩, ⟨⟨false,9157⟩,⟨false,9433⟩⟩, ⟨⟨true,729⟩,⟨true,532⟩⟩,
        ⟨⟨false,28⟩,⟨false,220⟩⟩, ⟨⟨true,103⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2297666088232⟩,⟨false,2298201812258⟩⟩,
        ⟨⟨true,70673453894⟩,⟨true,70475235309⟩⟩, ⟨⟨false,10804061286⟩,⟨false,10829655909⟩⟩,
        ⟨⟨true,569682055⟩,⟨true,566448585⟩⟩, ⟨⟨false,89429962⟩,⟨false,89844928⟩⟩,
        ⟨⟨true,5493149⟩,⟨true,5439928⟩⟩, ⟨⟨false,874676⟩,⟨false,881584⟩⟩,
        ⟨⟨true,57884⟩,⟨true,56874⟩⟩, ⟨⟨false,9209⟩,⟨false,9488⟩⟩, ⟨⟨true,733⟩,⟨true,535⟩⟩,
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
    ⟨true, ⟨⟨false,1939030086656⟩,⟨false,1940004867642⟩⟩, [
        ⟨⟨false,1930652127222⟩,⟨false,1931627104196⟩⟩,
        ⟨⟨true,176996561054⟩,⟨true,176730840640⟩⟩,
        ⟨⟨false,16692730523⟩,⟨false,16737905020⟩⟩, ⟨⟨true,1626745184⟩,⟨true,1620106469⟩⟩,
        ⟨⟨false,160900103⟩,⟨false,161813134⟩⟩, ⟨⟨true,16410774⟩,⟨true,16289520⟩⟩,
        ⟨⟨false,1675556⟩,⟨false,1691355⟩⟩, ⟨⟨true,176670⟩,⟨true,174617⟩⟩,
        ⟨⟨false,18381⟩,⟨false,18673⟩⟩, ⟨⟨true,2010⟩,⟨true,1935⟩⟩,
        ⟨⟨false,187⟩,⟨false,239⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1939030086656⟩,⟨false,1940004867642⟩⟩,
        ⟨⟨true,177810876582⟩,⟨true,177544044696⟩⟩,
        ⟨⟨false,16773501789⟩,⟨false,16818911837⟩⟩, ⟨⟨true,1634961180⟩,⟨true,1628284587⟩⟩,
        ⟨⟨false,161741409⟩,⟨false,162659925⟩⟩, ⟨⟨true,16499219⟩,⟨true,16377210⟩⟩,
        ⟨⟨false,1684799⟩,⟨false,1700699⟩⟩, ⟨⟨true,177665⟩,⟨true,175597⟩⟩,
        ⟨⟨false,18488⟩,⟨false,18782⟩⟩, ⟨⟨true,2023⟩,⟨true,1944⟩⟩,
        ⟨⟨false,188⟩,⟨false,240⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2818069367210⟩,⟨false,2819340058890⟩⟩, [
        ⟨⟨false,2809060278762⟩,⟨false,2810330999220⟩⟩,
        ⟨⟨true,207012921699⟩,⟨true,206652510381⟩⟩,
        ⟨⟨false,17950312670⟩,⟨false,18003761318⟩⟩, ⟨⟨true,1685234634⟩,⟨true,1677988390⟩⟩,
        ⟨⟨false,163702903⟩,⟨false,164658790⟩⟩, ⟨⟨true,16553961⟩,⟨true,16429721⟩⟩,
        ⟨⟨false,1682715⟩,⟨false,1698753⟩⟩, ⟨⟨true,177080⟩,⟨true,174972⟩⟩,
        ⟨⟨false,18382⟩,⟨false,18722⟩⟩, ⟨⟨true,2042⟩,⟨true,1919⟩⟩,
        ⟨⟨false,171⟩,⟨false,271⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2818069367210⟩,⟨false,2819340058890⟩⟩,
        ⟨⟨true,207856409071⟩,⟨true,207494763591⟩⟩,
        ⟨⟨false,18032490794⟩,⟨false,18086187313⟩⟩, ⟨⟨true,1693522023⟩,⟨true,1686236907⟩⟩,
        ⟨⟨false,164547812⟩,⟨false,165509260⟩⟩, ⟨⟨true,16642601⟩,⟨true,16517600⟩⟩,
        ⟨⟨false,1691967⟩,⟨false,1708106⟩⟩, ⟨⟨true,178076⟩,⟨true,175952⟩⟩,
        ⟨⟨false,18489⟩,⟨false,18831⟩⟩, ⟨⟨true,2055⟩,⟨true,1928⟩⟩,
        ⟨⟨false,172⟩,⟨false,272⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3172178890612⟩,⟨false,3173582477023⟩⟩, [
        ⟨⟨false,3163017609872⟩,⟨false,3164421660368⟩⟩,
        ⟨⟨true,198491642661⟩,⟨true,198096580648⟩⟩,
        ⟨⟨false,18253321959⟩,⟨false,18308366652⟩⟩, ⟨⟨true,1672678301⟩,⟨true,1665333997⟩⟩,
        ⟨⟨false,164267638⟩,⟨false,165230148⟩⟩, ⟨⟨true,16527257⟩,⟨true,16402543⟩⟩,
        ⟨⟨false,1684006⟩,⟨false,1700112⟩⟩, ⟨⟨true,177034⟩,⟨true,174877⟩⟩,
        ⟨⟨false,18367⟩,⟨false,18755⟩⟩, ⟨⟨true,2058⟩,⟨true,1887⟩⟩,
        ⟨⟨false,155⟩,⟨false,303⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3172178890612⟩,⟨false,3173582477023⟩⟩,
        ⟨⟨true,199328811204⟩,⟨true,198932540621⟩⟩,
        ⟨⟨false,18335784507⟩,⟨false,18391076595⟩⟩, ⟨⟨true,1680952262⟩,⟨true,1673568983⟩⟩,
        ⟨⟨false,165113206⟩,⟨false,166081281⟩⟩, ⟨⟨true,16615864⟩,⟨true,16490388⟩⟩,
        ⟨⟨false,1693258⟩,⟨false,1709468⟩⟩, ⟨⟨true,178030⟩,⟨true,175857⟩⟩,
        ⟨⟨false,18474⟩,⟨false,18864⟩⟩, ⟨⟨true,2071⟩,⟨true,1896⟩⟩,
        ⟨⟨false,156⟩,⟨false,304⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3298929906616⟩,⟨false,3300421184633⟩⟩, [
        ⟨⟨false,3289313820568⟩,⟨false,3290806224107⟩⟩,
        ⟨⟨true,188003885011⟩,⟨true,187595194700⟩⟩,
        ⟨⟨false,19159373070⟩,⟨false,19216422422⟩⟩, ⟨⟨true,1591356352⟩,⟨true,1583779058⟩⟩,
        ⟨⟨false,171825594⟩,⟨false,172816058⟩⟩, ⟨⟨true,15802920⟩,⟨true,15674565⟩⟩,
        ⟨⟨false,1755277⟩,⟨false,1771881⟩⟩, ⟨⟨true,169876⟩,⟨true,167626⟩⟩,
        ⟨⟨false,19080⟩,⟨false,19520⟩⟩, ⟨⟨true,2004⟩,⟨true,1785⟩⟩,
        ⟨⟨false,143⟩,⟨false,339⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3298929906616⟩,⟨false,3300421184633⟩⟩,
        ⟨⟨true,188800237177⟩,⟨true,188390350830⟩⟩,
        ⟨⟨false,19245630457⟩,⟨false,19302927361⟩⟩, ⟨⟨true,1599266409⟩,⟨true,1591649987⟩⟩,
        ⟨⟨false,172706980⟩,⟨false,173703084⟩⟩, ⟨⟨true,15887925⟩,⟨true,15758793⟩⟩,
        ⟨⟨false,1764898⟩,⟨false,1781609⟩⟩, ⟨⟨true,170835⟩,⟨true,168567⟩⟩,
        ⟨⟨false,19192⟩,⟨false,19633⟩⟩, ⟨⟨true,2017⟩,⟨true,1794⟩⟩,
        ⟨⟨false,144⟩,⟨false,340⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨true,670014898176⟩,⟨true,652835028992⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,670014898176⟩,⟨true,652835028992⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z18B1
