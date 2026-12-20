import Discharge.CalEarly.P1Z88D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z88B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z88D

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

private def midA : Iv := ⟨⟨false,7480391737742⟩,⟨false,7481207312359⟩⟩
private def halfA : Iv := ⟨⟨false,3668637021492⟩,⟨false,3668647036974⟩⟩
private def midB : Iv := ⟨⟨false,14951709131881⟩,⟨false,14952554325768⟩⟩
private def halfB : Iv := ⟨⟨false,3802680372643⟩,⟨false,3802699976439⟩⟩
private def midDiff : Iv := ⟨⟨true,7471347013411⟩,⟨true,7471317394137⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3711419006287⟩,⟨true,3711401900236⟩⟩,
    ⟨⟨false,128648977490⟩,⟨false,128649001159⟩⟩, ⟨⟨false,448632957⟩,⟨false,448679045⟩⟩,
    ⟨⟨true,20104980⟩,⟨true,20104465⟩⟩, ⟨⟨true,496084⟩,⟨true,496035⟩⟩,
    ⟨⟨false,23513⟩,⟨false,23519⟩⟩, ⟨⟨false,540⟩,⟨false,544⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3711402466501⟩,⟨false,3711418443474⟩⟩,
    ⟨⟨false,129458328302⟩,⟨false,129458505878⟩⟩, ⟨⟨false,830943168⟩,⟨false,830983061⟩⟩,
    ⟨⟨true,15590828⟩,⟨true,15590400⟩⟩, ⟨⟨true,781488⟩,⟨true,781457⟩⟩,
    ⟨⟨false,14778⟩,⟨false,14784⟩⟩, ⟨⟨false,826⟩,⟨false,830⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,957207813419⟩,⟨false,957291876921⟩⟩, [
        ⟨⟨false,953286263981⟩,⟨false,953373120621⟩⟩,
        ⟨⟨true,84906987455⟩,⟨true,84876029302⟩⟩, ⟨⟨false,7818608622⟩,⟨false,7825732165⟩⟩,
        ⟨⟨true,743531017⟩,⟨true,742286703⟩⟩, ⟨⟨false,72323899⟩,⟨false,72515100⟩⟩,
        ⟨⟨true,7230014⟩,⟨true,7202559⟩⟩, ⟨⟨false,730441⟩,⟨false,734252⟩⟩,
        ⟨⟨true,75727⟩,⟨true,75185⟩⟩, ⟨⟨false,7824⟩,⟨false,7924⟩⟩, ⟨⟨true,857⟩,⟨true,806⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,957207813419⟩,⟨false,957291876921⟩⟩,
        ⟨⟨true,85279518498⟩,⟨true,85248214308⟩⟩, ⟨⟨false,7854876696⟩,⟨false,7862066998⟩⟩,
        ⟨⟨true,747153908⟩,⟨true,745898995⟩⟩, ⟨⟨false,72690281⟩,⟨false,72883030⟩⟩,
        ⟨⟨true,7267950⟩,⟨true,7240287⟩⟩, ⟨⟨false,734378⟩,⟨false,738213⟩⟩,
        ⟨⟨true,76148⟩,⟨true,75603⟩⟩, ⟨⟨false,7868⟩,⟨false,7969⟩⟩, ⟨⟨true,860⟩,⟨true,811⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1638841664296⟩,⟨false,1638955020054⟩⟩, [
        ⟨⟨false,1634486850181⟩,⟨false,1634602293860⟩⟩,
        ⟨⟨true,106388634892⟩,⟨true,106335751591⟩⟩, ⟨⟨false,8683931600⟩,⟨false,8693955231⟩⟩,
        ⟨⟨true,782503928⟩,⟨true,781024090⟩⟩, ⟨⟨false,74160635⟩,⟨false,74369567⟩⟩,
        ⟨⟨true,7321635⟩,⟨true,7292868⟩⟩, ⟨⟨false,734979⟩,⟨false,738917⟩⟩,
        ⟨⟨true,75991⟩,⟨true,75400⟩⟩, ⟨⟨false,7817⟩,⟨false,7965⟩⟩, ⟨⟨true,889⟩,⟨true,790⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1638841664296⟩,⟨false,1638955020054⟩⟩,
        ⟨⟨true,106780644935⟩,⟨true,106727335493⟩⟩, ⟨⟨false,8721119661⟩,⟨false,8731216828⟩⟩,
        ⟨⟨true,786172588⟩,⟨true,784681635⟩⟩, ⟨⟨false,74529299⟩,⟨false,74739820⟩⟩,
        ⟨⟨true,7359691⟩,⟨true,7330711⟩⟩, ⟨⟨false,738921⟩,⟨false,742884⟩⟩,
        ⟨⟨true,76413⟩,⟨true,75818⟩⟩, ⟨⟨false,7861⟩,⟨false,8010⟩⟩, ⟨⟨true,892⟩,⟨true,795⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2073523715541⟩,⟨false,2073668532303⟩⟩, [
        ⟨⟨false,2068955789047⟩,⟨false,2069102625781⟩⟩,
        ⟨⟨true,94907345586⟩,⟨true,94839299479⟩⟩, ⟨⟨false,9109530469⟩,⟨false,9120527843⟩⟩,
        ⟨⟨true,764443439⟩,⟨true,762880415⟩⟩, ⟨⟨false,74985078⟩,⟨false,75200439⟩⟩,
        ⟨⟨true,7282268⟩,⟨true,7253000⟩⟩, ⟨⟨false,736902⟩,⟨false,740908⟩⟩,
        ⟨⟨true,75913⟩,⟨true,75274⟩⟩, ⟨⟨false,7804⟩,⟨false,8000⟩⟩, ⟨⟨true,905⟩,⟨true,758⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2073523715541⟩,⟨false,2073668532303⟩⟩,
        ⟨⟨true,95290283569⟩,⟨true,95221843450⟩⟩, ⟨⟨false,9147131657⟩,⟨false,9158204460⟩⟩,
        ⟨⟨true,768092353⟩,⟨true,766518064⟩⟩, ⟨⟨false,75354717⟩,⟨false,75571676⟩⟩,
        ⟨⟨true,7320277⟩,⟨true,7290791⟩⟩, ⟨⟨false,740846⟩,⟨false,744880⟩⟩,
        ⟨⟨true,76335⟩,⟨true,75692⟩⟩, ⟨⟨false,7848⟩,⟨false,8045⟩⟩, ⟨⟨true,908⟩,⟨true,763⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2321761660504⟩,⟨false,2321947357948⟩⟩, [
        ⟨⟨false,2316267611161⟩,⟨false,2316455747067⟩⟩,
        ⟨⟨true,73942754220⟩,⟨true,73864978174⟩⟩, ⟨⟨false,10956795895⟩,⟨false,10968942933⟩⟩,
        ⟨⟨true,595725067⟩,⟨true,594016560⟩⟩, ⟨⟨false,90894705⟩,⟨false,91135428⟩⟩,
        ⟨⟨true,5739769⟩,⟨true,5706527⟩⟩, ⟨⟨false,890004⟩,⟨false,894619⟩⟩,
        ⟨⟨true,60426⟩,⟨true,59677⟩⟩, ⟨⟨false,9379⟩,⟨false,9627⟩⟩, ⟨⟨true,763⟩,⟨true,567⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2321761660504⟩,⟨false,2321947357948⟩⟩,
        ⟨⟨true,74241090682⟩,⟨true,74162945791⟩⟩, ⟨⟨false,11002380103⟩,⟨false,11014597256⟩⟩,
        ⟨⟨true,598600103⟩,⟨true,596879709⟩⟩, ⟨⟨false,91341157⟩,⟨false,91583661⟩⟩,
        ⟨⟨true,5770003⟩,⟨true,5736511⟩⟩, ⟨⟨false,894747⟩,⟨false,899394⟩⟩,
        ⟨⟨true,60764⟩,⟨true,60013⟩⟩, ⟨⟨false,9433⟩,⟨false,9680⟩⟩, ⟨⟨true,766⟩,⟨true,572⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,2007481741060⟩,⟨false,2007970273184⟩⟩, [
        ⟨⟨false,1998782249706⟩,⟨false,1999264515657⟩⟩,
        ⟨⟨true,183479216614⟩,⟨true,183347397170⟩⟩,
        ⟨⟨false,17350732470⟩,⟨false,17375573379⟩⟩, ⟨⟨true,1690874938⟩,⟨true,1686899582⟩⟩,
        ⟨⟨false,167799376⟩,⟨false,168383891⟩⟩, ⟨⟨true,17094560⟩,⟨true,17012673⟩⟩,
        ⟨⟨false,1752286⟩,⟨false,1763443⟩⟩, ⟨⟨true,184354⟩,⟨true,182838⟩⟩,
        ⟨⟨false,19270⟩,⟨false,19500⟩⟩, ⟨⟨true,2098⟩,⟨true,2033⟩⟩,
        ⟨⟨false,198⟩,⟨false,247⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩], [
        ⟨⟨false,2007481741060⟩,⟨false,2007970273184⟩⟩,
        ⟨⟨true,184326469487⟩,⟨true,184193302552⟩⟩,
        ⟨⟨false,17434886859⟩,⟨false,17459950887⟩⟩, ⟨⟨true,1699441357⟩,⟨true,1695432764⟩⟩,
        ⟨⟨false,168678392⟩,⟨false,169267594⟩⟩, ⟨⟨true,17186935⟩,⟨true,17104415⟩⟩,
        ⟨⟨false,1761965⟩,⟨false,1773206⟩⟩, ⟨⟨true,185396⟩,⟨true,183867⟩⟩,
        ⟨⟨false,19382⟩,⟨false,19610⟩⟩, ⟨⟨true,2112⟩,⟨true,2044⟩⟩,
        ⟨⟨false,199⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2897849546466⟩,⟨false,2898561350782⟩⟩, [
        ⟨⟨false,2888506984271⟩,⟨false,2889210965080⟩⟩,
        ⟨⟨true,213995080095⟩,⟨true,213812077195⟩⟩,
        ⟨⟨false,18634999406⟩,⟨false,18665258432⟩⟩, ⟨⟨true,1750556738⟩,⟨true,1746149408⟩⟩,
        ⟨⟨false,170674298⟩,⟨false,171291126⟩⟩, ⟨⟨true,17240999⟩,⟨true,17156752⟩⟩,
        ⟨⟨false,1759658⟩,⟨false,1771015⟩⟩, ⟨⟨true,184774⟩,⟨true,183205⟩⟩,
        ⟨⟨false,19271⟩,⟨false,19549⟩⟩, ⟨⟨true,2130⟩,⟨true,2017⟩⟩,
        ⟨⟨false,182⟩,⟨false,279⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩], [
        ⟨⟨false,2897849546466⟩,⟨false,2898561350782⟩⟩,
        ⟨⟨true,214872160626⟩,⟨true,214687657055⟩⟩,
        ⟨⟨false,18720594026⟩,⟨false,18751088652⟩⟩, ⟨⟨true,1759196304⟩,⟨true,1754754801⟩⟩,
        ⟨⟨false,171557018⟩,⟨false,172178600⟩⟩, ⟨⟨true,17333575⟩,⟨true,17248686⟩⟩,
        ⟨⟨false,1769346⟩,⟨false,1780788⟩⟩, ⟨⟨true,185816⟩,⟨true,184234⟩⟩,
        ⟨⟨false,19383⟩,⟨false,19659⟩⟩, ⟨⟨true,2144⟩,⟨true,2028⟩⟩,
        ⟨⟨false,183⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3248618608256⟩,⟨false,3249441531253⟩⟩, [
        ⟨⟨false,3239126598721⟩,⟨false,3239941751124⟩⟩,
        ⟨⟨true,205590179471⟩,⟨true,205390156709⟩⟩,
        ⟨⟨false,18933329816⟩,⟨false,18964332867⟩⟩, ⟨⟨true,1738205429⟩,⟨true,1733746156⟩⟩,
        ⟨⟨false,171229557⟩,⟨false,171850444⟩⟩, ⟨⟨true,17214748⟩,⟨true,17130170⟩⟩,
        ⟨⟨false,1760924⟩,⟨false,1772343⟩⟩, ⟨⟨true,184728⟩,⟨true,183111⟩⟩,
        ⟨⟨false,19256⟩,⟨false,19582⟩⟩, ⟨⟨true,2146⟩,⟨true,1985⟩⟩,
        ⟨⟨false,166⟩,⟨false,311⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩], [
        ⟨⟨false,3248618608256⟩,⟨false,3249441531253⟩⟩,
        ⟨⟨true,206461058684⟩,⟨true,206259554005⟩⟩,
        ⟨⟨false,19019203590⟩,⟨false,19050441546⟩⟩, ⟨⟨true,1746831820⟩,⟨true,1742338294⟩⟩,
        ⟨⟨false,172112921⟩,⟨false,172738573⟩⟩, ⟨⟨true,17307291⟩,⟨true,17222070⟩⟩,
        ⟨⟨false,1770615⟩,⟨false,1782118⟩⟩, ⟨⟨true,185770⟩,⟨true,184140⟩⟩,
        ⟨⟨false,19368⟩,⟨false,19692⟩⟩, ⟨⟨true,2160⟩,⟨true,1996⟩⟩,
        ⟨⟨false,167⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3371361839001⟩,⟨false,3372241307653⟩⟩, [
        ⟨⟨false,3361430521737⟩,⟨false,3362302497288⟩⟩,
        ⟨⟨true,195441375691⟩,⟨true,195236658046⟩⟩,
        ⟨⟨false,19809468139⟩,⟨false,19841212222⟩⟩, ⟨⟨true,1659618140⟩,⟨true,1655080121⟩⟩,
        ⟨⟨false,178529675⟩,⟨false,179160450⟩⟩, ⟨⟨true,16515373⟩,⟨true,16429246⟩⟩,
        ⟨⟨false,1829722⟩,⟨false,1841399⟩⟩, ⟨⟨true,177820⟩,⟨true,176139⟩⟩,
        ⟨⟨false,19946⟩,⟨false,20320⟩⟩, ⟨⟨true,2096⟩,⟨true,1886⟩⟩,
        ⟨⟨false,153⟩,⟨false,346⟩⟩, ⟨⟨true,116⟩,⟨false,77⟩⟩], [
        ⟨⟨false,3371361839001⟩,⟨false,3372241307653⟩⟩,
        ⟨⟨true,196272852152⟩,⟨true,196066656106⟩⟩,
        ⟨⟨false,19899003495⟩,⟨false,19930981640⟩⟩, ⟨⟨true,1667893527⟩,⟨true,1663321376⟩⟩,
        ⟨⟨false,179447580⟩,⟨false,180083146⟩⟩, ⟨⟨true,16604443⟩,⟨true,16517661⟩⟩,
        ⟨⟨false,1839772⟩,⟨false,1851535⟩⟩, ⟨⟨true,178825⟩,⟨true,177127⟩⟩,
        ⟨⟨false,20060⟩,⟨false,20433⟩⟩, ⟨⟨true,2108⟩,⟨true,1896⟩⟩,
        ⟨⟨false,154⟩,⟨false,347⟩⟩, ⟨⟨true,116⟩,⟨false,77⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨false,1009317314560⟩,⟨false,1013612281856⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,1009317314560⟩,⟨false,1013612281856⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z88B1
