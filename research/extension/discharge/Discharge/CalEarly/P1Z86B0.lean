import Discharge.CalEarly.P1Z86D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z86B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z86D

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

private def midA : Iv := ⟨⟨false,7476313897844⟩,⟨false,7477129461636⟩⟩
private def halfA : Iv := ⟨⟨false,3668586961164⟩,⟨false,3668596971188⟩⟩
private def midB : Iv := ⟨⟨false,14947483233051⟩,⟨false,14948328405558⟩⟩
private def halfB : Iv := ⟨⟨false,3802582374038⟩,⟨false,3802601972737⟩⟩
private def midDiff : Iv := ⟨⟨true,7471198943924⟩,⟨true,7471169335205⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3711339138867⟩,⟨true,3711322058682⟩⟩,
    ⟨⟨false,128648859380⟩,⟨false,128648883001⟩⟩, ⟨⟨false,448404375⟩,⟨false,448450456⟩⟩,
    ⟨⟨true,20107528⟩,⟨true,20107013⟩⟩, ⟨⟨true,495874⟩,⟨true,495825⟩⟩,
    ⟨⟨false,23519⟩,⟨false,23525⟩⟩, ⟨⟨false,539⟩,⟨false,543⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3711322616400⟩,⟨false,3711338584607⟩⟩,
    ⟨⟨false,129457440847⟩,⟨false,129457618305⟩⟩, ⟨⟨false,830744735⟩,⟨false,830784624⟩⟩,
    ⟨⟨true,15592840⟩,⟨true,15592414⟩⟩, ⟨⟨true,781359⟩,⟨true,781328⟩⟩,
    ⟨⟨false,14782⟩,⟨false,14787⟩⟩, ⟨⟨false,826⟩,⟨false,830⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,956841361832⟩,⟨false,956925425356⟩⟩, [
        ⟨⟨false,952922646883⟩,⟨false,953009504880⟩⟩,
        ⟨⟨true,84859577163⟩,⟨true,84828667451⟩⟩, ⟨⟨false,7812961732⟩,⟨false,7820075590⟩⟩,
        ⟨⟨true,742879002⟩,⟨true,741636310⟩⟩, ⟨⟨false,72249967⟩,⟨false,72440919⟩⟩,
        ⟨⟨true,7221601⟩,⟨true,7194190⟩⟩, ⟨⟨false,729495⟩,⟨false,733298⟩⟩,
        ⟨⟨true,75622⟩,⟨true,75079⟩⟩, ⟨⟨false,7813⟩,⟨false,7913⟩⟩, ⟨⟨true,855⟩,⟨true,805⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,956841361832⟩,⟨false,956925425356⟩⟩,
        ⟨⟨true,85231781426⟩,⟨true,85200525932⟩⟩, ⟨⟨false,7849192693⟩,⟨false,7856373244⟩⟩,
        ⟨⟨true,746497676⟩,⟨true,745244402⟩⟩, ⟨⟨false,72615880⟩,⟨false,72808370⟩⟩,
        ⟨⟨true,7259489⟩,⟨true,7231861⟩⟩, ⟨⟨false,733422⟩,⟨false,737254⟩⟩,
        ⟨⟨true,76036⟩,⟨true,75496⟩⟩, ⟨⟨false,7854⟩,⟨false,7959⟩⟩, ⟨⟨true,859⟩,⟨true,809⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1638383479390⟩,⟨false,1638496785379⟩⟩, [
        ⟨⟨false,1634031898941⟩,⟨false,1634147293987⟩⟩,
        ⟨⟨true,106327484698⟩,⟨true,106274677309⟩⟩, ⟨⟨false,8677488488⟩,⟨false,8687499827⟩⟩,
        ⟨⟨true,781805670⟩,⟨true,780327713⟩⟩, ⟨⟨false,74084042⟩,⟨false,74292701⟩⟩,
        ⟨⟨true,7313065⟩,⟨true,7284344⟩⟩, ⟨⟨false,734023⟩,⟨false,737953⟩⟩,
        ⟨⟨true,75885⟩,⟨true,75294⟩⟩, ⟨⟨false,7806⟩,⟨false,7954⟩⟩, ⟨⟨true,887⟩,⟨true,789⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1638383479390⟩,⟨false,1638496785379⟩⟩,
        ⟨⟨true,106719144850⟩,⟨true,106665911643⟩⟩, ⟨⟨false,8714638103⟩,⟨false,8724722902⟩⟩,
        ⟨⟨true,785470039⟩,⟨true,783980984⟩⟩, ⟨⟨false,74452234⟩,⟨false,74662467⟩⟩,
        ⟨⟨true,7351072⟩,⟨true,7322132⟩⟩, ⟨⟨false,737957⟩,⟨false,741915⟩⟩,
        ⟨⟨true,76299⟩,⟨true,75711⟩⟩, ⟨⟨false,7847⟩,⟨false,8000⟩⟩, ⟨⟨true,891⟩,⟨true,793⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2073116253739⟩,⟨false,2073260987611⟩⟩, [
        ⟨⟨false,2068551352860⟩,⟨false,2068698107677⟩⟩,
        ⟨⟨true,94837945460⟩,⟨true,94769987309⟩⟩, ⟨⟨false,9103503465⟩,⟨false,9114488250⟩⟩,
        ⟨⟨true,763722859⟩,⟨true,762161686⟩⟩, ⟨⟨false,74909713⟩,⟨false,75124811⟩⟩,
        ⟨⟨true,7273629⟩,⟨true,7244405⟩⟩, ⟨⟨false,735948⟩,⟨false,739950⟩⟩,
        ⟨⟨true,75807⟩,⟨true,75168⟩⟩, ⟨⟨false,7793⟩,⟨false,7989⟩⟩, ⟨⟨true,903⟩,⟨true,757⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2073116253739⟩,⟨false,2073260987611⟩⟩,
        ⟨⟨true,95220522368⟩,⟨true,95152170546⟩⟩, ⟨⟨false,9141066822⟩,⟨false,9152126965⟩⟩,
        ⟨⟨true,767367453⟩,⟨true,765795022⟩⟩, ⟨⟨false,75278881⟩,⟨false,75495563⟩⟩,
        ⟨⟨true,7311588⟩,⟨true,7282144⟩⟩, ⟨⟨false,739887⟩,⟨false,743914⟩⟩,
        ⟨⟨true,76221⟩,⟨true,75585⟩⟩, ⟨⟨false,7834⟩,⟨false,8035⟩⟩, ⟨⟨true,907⟩,⟨true,761⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2321446300533⟩,⟨false,2321631903442⟩⟩, [
        ⟨⟨false,2315954604679⟩,⟨false,2316142646668⟩⟩,
        ⟨⟨true,73861726134⟩,⟨true,73784040918⟩⟩, ⟨⟨false,10952109642⟩,⟨false,10964243558⟩⟩,
        ⟨⟨true,594855244⟩,⟨true,593148618⟩⟩, ⟨⟨false,90835782⟩,⟨false,91076247⟩⟩,
        ⟨⟨true,5729320⟩,⟨true,5696118⟩⟩, ⟨⟨false,889251⟩,⟨false,893861⟩⟩,
        ⟨⟨true,60299⟩,⟨true,59547⟩⟩, ⟨⟨false,9372⟩,⟨false,9619⟩⟩, ⟨⟨true,761⟩,⟨true,566⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2321446300533⟩,⟨false,2321631903442⟩⟩,
        ⟨⟨true,74159626682⟩,⟨true,74081572957⟩⟩, ⟨⟨false,10997664265⟩,⟨false,11009868223⟩⟩,
        ⟨⟨true,597725050⟩,⟨true,596006543⟩⟩, ⟨⟨false,91281861⟩,⟨false,91524097⟩⟩,
        ⟨⟨true,5759494⟩,⟨true,5726039⟩⟩, ⟨⟨false,893991⟩,⟨false,898630⟩⟩,
        ⟨⟨true,60631⟩,⟨true,59881⟩⟩, ⟨⟨false,9421⟩,⟨false,9672⟩⟩, ⟨⟨true,765⟩,⟨true,569⟩⟩,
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
    ⟨true, ⟨⟨false,2006587875606⟩,⟨false,2007075888733⟩⟩, [
        ⟨⟨false,1997889936078⟩,⟨false,1998371686387⟩⟩,
        ⟨⟨true,183422513571⟩,⟨true,183290812985⟩⟩,
        ⟨⟨false,17347631463⟩,⟨false,17372454791⟩⟩, ⟨⟨true,1690781104⟩,⟨true,1686807878⟩⟩,
        ⟨⟨false,167810530⟩,⟨false,168394819⟩⟩, ⟨⟨true,17097691⟩,⟨true,17015825⟩⟩,
        ⟨⟨false,1752817⟩,⟨false,1763973⟩⟩, ⟨⟨true,184430⟩,⟨true,182915⟩⟩,
        ⟨⟨false,19281⟩,⟨false,19511⟩⟩, ⟨⟨true,2100⟩,⟨true,2033⟩⟩,
        ⟨⟨false,198⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,2006587875606⟩,⟨false,2007075888733⟩⟩,
        ⟨⟨true,184269720159⟩,⟨true,184136672672⟩⟩,
        ⟨⟨false,17431791477⟩,⟨false,17456837850⟩⟩, ⟨⟨true,1699349103⟩,⟨true,1695342645⟩⟩,
        ⟨⟨false,168689812⟩,⟨false,169278789⟩⟩, ⟨⟨true,17190106⟩,⟨true,17107602⟩⟩,
        ⟨⟨false,1762502⟩,⟨false,1773742⟩⟩, ⟨⟨true,185475⟩,⟨true,183946⟩⟩,
        ⟨⟨false,19393⟩,⟨false,19622⟩⟩, ⟨⟨true,2115⟩,⟨true,2044⟩⟩,
        ⟨⟨false,199⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2896809173088⟩,⟨false,2897520269367⟩⟩, [
        ⟨⟨false,2887467876066⟩,⟨false,2888171152327⟩⟩,
        ⟨⟨true,213944729496⟩,⟨true,213761873911⟩⟩,
        ⟨⟨false,18632471412⟩,⟨false,18662711778⟩⟩, ⟨⟨true,1750503319⟩,⟨true,1746098084⟩⟩,
        ⟨⟨false,170688095⟩,⟨false,171304700⟩⟩, ⟨⟨true,17244299⟩,⟨true,17160069⟩⟩,
        ⟨⟨false,1760200⟩,⟨false,1771554⟩⟩, ⟨⟨true,184850⟩,⟨true,183283⟩⟩,
        ⟨⟨false,19282⟩,⟨false,19560⟩⟩, ⟨⟨true,2132⟩,⟨true,2017⟩⟩,
        ⟨⟨false,182⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2896809173088⟩,⟨false,2897520269367⟩⟩,
        ⟨⟨true,214821783975⟩,⟨true,214637428283⟩⟩,
        ⟨⟨false,18718072982⟩,⟨false,18748548874⟩⟩, ⟨⟨true,1759144552⟩,⟨true,1754705142⟩⟩,
        ⟨⟨false,171571082⟩,⟨false,172192448⟩⟩, ⟨⟨true,17336916⟩,⟨true,17252039⟩⟩,
        ⟨⟨false,1769894⟩,⟨false,1781336⟩⟩, ⟨⟨true,185896⟩,⟨true,184314⟩⟩,
        ⟨⟨false,19394⟩,⟨false,19671⟩⟩, ⟨⟨true,2147⟩,⟨true,2028⟩⟩,
        ⟨⟨false,183⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3247621144134⟩,⟨false,3248443304161⟩⟩, [
        ⟨⟨false,3238130491867⟩,⟨false,3238944884427⟩⟩,
        ⟨⟨true,205543414114⟩,⟨true,205343541128⟩⟩,
        ⟨⟨false,18930618200⟩,⟨false,18961602466⟩⟩, ⟨⟨true,1738162344⟩,⟨true,1733705185⟩⟩,
        ⟨⟨false,171242761⟩,⟨false,171863423⟩⟩, ⟨⟨true,17218082⟩,⟨true,17133519⟩⟩,
        ⟨⟨false,1761466⟩,⟨false,1772879⟩⟩, ⟨⟨true,184804⟩,⟨true,183189⟩⟩,
        ⟨⟨false,19267⟩,⟨false,19593⟩⟩, ⟨⟨true,2148⟩,⟨true,1985⟩⟩,
        ⟨⟨false,166⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3247621144134⟩,⟨false,3248443304161⟩⟩,
        ⟨⟨true,206414272451⟩,⟨true,206212918112⟩⟩,
        ⟨⟨false,19016498625⟩,⟨false,19047717719⟩⟩, ⟨⟨true,1746790416⟩,⟨true,1742299007⟩⟩,
        ⟨⟨false,172126392⟩,⟨false,172751823⟩⟩, ⟨⟨true,17310669⟩,⟨true,17225458⟩⟩,
        ⟨⟨false,1771160⟩,⟨false,1782663⟩⟩, ⟨⟨true,185850⟩,⟨true,184220⟩⟩,
        ⟨⟨false,19379⟩,⟨false,19704⟩⟩, ⟨⟨true,2163⟩,⟨true,1996⟩⟩,
        ⟨⟨false,167⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3370415359624⟩,⟨false,3371294060521⟩⟩, [
        ⟨⟨false,3360485356263⟩,⟨false,3361356567150⟩⟩,
        ⟨⟨true,195392060877⟩,⟨true,195187491594⟩⟩,
        ⟨⟨false,19806843653⟩,⟨false,19838568860⟩⟩, ⟨⟨true,1659578303⟩,⟨true,1655042426⟩⟩,
        ⟨⟨false,178541607⟩,⟨false,179172157⟩⟩, ⟨⟨true,16518919⟩,⟨true,16432809⟩⟩,
        ⟨⟨false,1830236⟩,⟨false,1841904⟩⟩, ⟨⟨true,177899⟩,⟨true,176220⟩⟩,
        ⟨⟨false,19956⟩,⟨false,20331⟩⟩, ⟨⟨true,2098⟩,⟨true,1886⟩⟩,
        ⟨⟨false,153⟩,⟨false,347⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3370415359624⟩,⟨false,3371294060521⟩⟩,
        ⟨⟨true,196223518121⟩,⟨true,196017470998⟩⟩,
        ⟨⟨false,19896385018⟩,⟨false,19928344215⟩⟩, ⟨⟨true,1667855480⟩,⟨true,1663285470⟩⟩,
        ⟨⟨false,179459768⟩,⟨false,180095109⟩⟩, ⟨⟨true,16608032⟩,⟨true,16521264⟩⟩,
        ⟨⟨false,1840288⟩,⟨false,1852046⟩⟩, ⟨⟨true,178909⟩,⟨true,177213⟩⟩,
        ⟨⟨false,20071⟩,⟨false,20444⟩⟩, ⟨⟨true,2111⟩,⟨true,1896⟩⟩,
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
        (hz : (⟨⟨false,987842478080⟩,⟨false,992137445376⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,987842478080⟩,⟨false,992137445376⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z86B0
