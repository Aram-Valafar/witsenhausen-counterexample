import Discharge.CalEarly.P1Z96D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z96B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z96D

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

private def midA : Iv := ⟨⟨false,7492625581932⟩,⟨false,7493441189024⟩⟩
private def halfA : Iv := ⟨⟨false,3668787365977⟩,⟨false,3668797397833⟩⟩
private def midB : Iv := ⟨⟨false,14964387467616⟩,⟨false,14965232725644⟩⟩
private def halfB : Iv := ⟨⟨false,3802974519701⟩,⟨false,3802994138793⟩⟩
private def midDiff : Iv := ⟨⟨true,7471791536623⟩,⟨true,7471761885681⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3711658772058⟩,⟨true,3711641574591⟩⟩,
    ⟨⟨false,128649333226⟩,⟨false,128649357036⟩⟩, ⟨⟨false,449318593⟩,⟨false,449364690⟩⟩,
    ⟨⟨true,20097334⟩,⟨true,20096817⟩⟩, ⟨⟨true,496714⟩,⟨true,496664⟩⟩,
    ⟨⟨false,23496⟩,⟨false,23502⟩⟩, ⟨⟨false,540⟩,⟨false,544⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3711642180319⟩,⟨false,3711658169785⟩⟩,
    ⟨⟨false,129460994189⟩,⟨false,129461172118⟩⟩, ⟨⟨false,831538408⟩,⟨false,831578306⟩⟩,
    ⟨⟨true,15584797⟩,⟨true,15584369⟩⟩, ⟨⟨true,781874⟩,⟨true,781842⟩⟩,
    ⟨⟨false,14768⟩,⟨false,14774⟩⟩, ⟨⟨false,826⟩,⟨false,830⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,958308145729⟩,⟨false,958392209077⟩⟩, [
        ⟨⟨false,954383021001⟩,⟨false,954469873602⟩⟩,
        ⟨⟨true,84994371098⟩,⟨true,84963258814⟩⟩, ⟨⟨false,7825736753⟩,⟨false,7832887997⟩⟩,
        ⟨⟨true,744128270⟩,⟨true,742880005⟩⟩, ⟨⟨false,72373673⟩,⟨false,72565383⟩⟩,
        ⟨⟨true,7234226⟩,⟨true,7206717⟩⟩, ⟨⟨false,730782⟩,⟨false,734596⟩⟩,
        ⟨⟨true,75756⟩,⟨true,75212⟩⟩, ⟨⟨false,7826⟩,⟨false,7925⟩⟩, ⟨⟨true,857⟩,⟨true,805⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,958308145729⟩,⟨false,958392209077⟩⟩,
        ⟨⟨true,85367200501⟩,⟨true,85335741785⟩⟩, ⟨⟨false,7862029830⟩,⟨false,7869247942⟩⟩,
        ⟨⟨true,747753265⟩,⟨true,746494385⟩⟩, ⟨⟨false,72740229⟩,⟨false,72933490⟩⟩,
        ⟨⟨true,7272183⟩,⟨true,7244452⟩⟩, ⟨⟨false,734716⟩,⟨false,738559⟩⟩,
        ⟨⟨true,76173⟩,⟨true,75628⟩⟩, ⟨⟨false,7869⟩,⟨false,7970⟩⟩, ⟨⟨true,860⟩,⟨true,811⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,39⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1640217319817⟩,⟨false,1640330825165⟩⟩, [
        ⟨⟨false,1635858979907⟩,⟨false,1635974570202⟩⟩,
        ⟨⟨true,106477711653⟩,⟨true,106424584707⟩⟩, ⟨⟨false,8690957138⟩,⟨false,8701014285⟩⟩,
        ⟨⟨true,783088741⟩,⟨true,781604630⟩⟩, ⟨⟨false,74209398⟩,⟨false,74418853⟩⟩,
        ⟨⟨true,7325777⟩,⟨true,7296956⟩⟩, ⟨⟨false,735315⟩,⟨false,739256⟩⟩,
        ⟨⟨true,76020⟩,⟨true,75427⟩⟩, ⟨⟨false,7819⟩,⟨false,7966⟩⟩, ⟨⟨true,889⟩,⟨true,789⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1640217319817⟩,⟨false,1640330825165⟩⟩,
        ⟨⟨true,106870013744⟩,⟨true,106816460271⟩⟩, ⟨⟨false,8728169698⟩,⟨false,8738300492⟩⟩,
        ⟨⟨true,786759468⟩,⟨true,785264232⟩⟩, ⟨⟨false,74578231⟩,⟨false,74789280⟩⟩,
        ⟨⟨true,7363853⟩,⟨true,7334808⟩⟩, ⟨⟨false,739257⟩,⟨false,743225⟩⟩,
        ⟨⟨true,76437⟩,⟨true,75843⟩⟩, ⟨⟨false,7862⟩,⟨false,8011⟩⟩, ⟨⟨true,892⟩,⟨true,795⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,71⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2074747234384⟩,⟨false,2074892300196⟩⟩, [
        ⟨⟨false,2070175737914⟩,⟨false,2070322822168⟩⟩,
        ⟨⟨true,94995949219⟩,⟨true,94927618375⟩⟩, ⟨⟨false,9116642231⟩,⟨false,9127674249⟩⟩,
        ⟨⟨true,765021035⟩,⟨true,763453656⟩⟩, ⟨⟨false,75034347⟩,⟨false,75250240⟩⟩,
        ⟨⟨true,7286378⟩,⟨true,7257053⟩⟩, ⟨⟨false,737239⟩,⟨false,741251⟩⟩,
        ⟨⟨true,75942⟩,⟨true,75301⟩⟩, ⟨⟨false,7806⟩,⟨false,8001⟩⟩, ⟨⟨true,905⟩,⟨true,757⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2074747234384⟩,⟨false,2074892300196⟩⟩,
        ⟨⟨true,95379175615⟩,⟨true,95310450379⟩⟩, ⟨⟨false,9154268171⟩,⟨false,9165375730⟩⟩,
        ⟨⟨true,768671999⟩,⟨true,767093345⟩⟩, ⟨⟨false,75404153⟩,⟨false,75621653⟩⟩,
        ⟨⟨true,7324404⟩,⟨true,7294855⟩⟩, ⟨⟨false,741183⟩,⟨false,745223⟩⟩,
        ⟨⟨true,76359⟩,⟨true,75717⟩⟩, ⟨⟨false,7849⟩,⟨false,8046⟩⟩, ⟨⟨true,908⟩,⟨true,763⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,87⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2322709055083⟩,⟨false,2322895036512⟩⟩, [
        ⟨⟨false,2317212232347⟩,⟨false,2317400652434⟩⟩,
        ⟨⟨true,74051961126⟩,⟨true,73973888781⟩⟩, ⟨⟨false,10962313685⟩,⟨false,10974498612⟩⟩,
        ⟨⟨true,596429068⟩,⟨true,594715918⟩⟩, ⟨⟨false,90933805⟩,⟨false,91175088⟩⟩,
        ⟨⟨true,5744699⟩,⟨true,5711392⟩⟩, ⟨⟨false,890276⟩,⟨false,894896⟩⟩,
        ⟨⟨true,60460⟩,⟨true,59708⟩⟩, ⟨⟨false,9379⟩,⟨false,9628⟩⟩, ⟨⟨true,763⟩,⟨true,566⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2322709055083⟩,⟨false,2322895036512⟩⟩,
        ⟨⟨true,74350649235⟩,⟨true,74272207661⟩⟩, ⟨⟨false,11007917552⟩,⟨false,11020172722⟩⟩,
        ⟨⟨true,599306566⟩,⟨true,597581518⟩⟩, ⟨⟨false,91380394⟩,⟨false,91623462⟩⟩,
        ⟨⟨true,5774952⟩,⟨true,5741392⟩⟩, ⟨⟨false,895022⟩,⟨false,899672⟩⟩,
        ⟨⟨true,60795⟩,⟨true,60042⟩⟩, ⟨⟨false,9434⟩,⟨false,9681⟩⟩, ⟨⟨true,766⟩,⟨true,572⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,103⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,2010166278851⟩,⟨false,2010656370869⟩⟩, [
        ⟨⟨false,2001451460890⟩,⟨false,2001935270027⟩⟩,
        ⟨⟨true,183764778335⟩,⟨true,183632600133⟩⟩,
        ⟨⟨false,17381280771⟩,⟨false,17406184998⟩⟩, ⟨⟨true,1694179104⟩,⟨true,1690193703⟩⟩,
        ⟨⟨false,168157507⟩,⟨false,168743525⟩⟩, ⟨⟨true,17134033⟩,⟨true,17051932⟩⟩,
        ⟨⟨false,1756623⟩,⟨false,1767809⟩⟩, ⟨⟨true,184840⟩,⟨true,183320⟩⟩,
        ⟨⟨false,19325⟩,⟨false,19554⟩⟩, ⟨⟨true,2104⟩,⟨true,2039⟩⟩,
        ⟨⟨false,198⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩], [
        ⟨⟨false,2010166278851⟩,⟨false,2010656370869⟩⟩,
        ⟨⟨true,184613687391⟩,⟨true,184480158342⟩⟩,
        ⟨⟨false,17465614867⟩,⟨false,17490742771⟩⟩, ⟨⟨true,1702765309⟩,⟨true,1698746583⟩⟩,
        ⟨⟨false,169038701⟩,⟨false,169629416⟩⟩, ⟨⟨true,17226653⟩,⟨true,17143909⟩⟩,
        ⟨⟨false,1766327⟩,⟨false,1777601⟩⟩, ⟨⟨true,185885⟩,⟨true,184353⟩⟩,
        ⟨⟨false,19436⟩,⟨false,19667⟩⟩, ⟨⟨true,2117⟩,⟨true,2051⟩⟩,
        ⟨⟨false,199⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2900973866985⟩,⟨false,2901687799356⟩⟩, [
        ⟨⟨false,2891615066340⟩,⟨false,2892321156458⟩⟩,
        ⟨⟨true,214313233106⟩,⟨true,214129784545⟩⟩,
        ⟨⟨false,18667367719⟩,⟨false,18697698490⟩⟩, ⟨⟨true,1753964403⟩,⟨true,1749546265⟩⟩,
        ⟨⟨false,171038286⟩,⟨false,171656676⟩⟩, ⟨⟨true,17280817⟩,⟨true,17196345⟩⟩,
        ⟨⟨false,1764013⟩,⟨false,1775401⟩⟩, ⟨⟨true,185261⟩,⟨true,183688⟩⟩,
        ⟨⟨false,19326⟩,⟨false,19603⟩⟩, ⟨⟨true,2136⟩,⟨true,2023⟩⟩,
        ⟨⟨false,182⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩], [
        ⟨⟨false,2900973866985⟩,⟨false,2901687799356⟩⟩,
        ⟨⟨true,215192021547⟩,⟨true,215007068707⟩⟩,
        ⟨⟨false,18753144981⟩,⟨false,18783711931⟩⟩, ⟨⟨true,1762623925⟩,⟨true,1758171518⟩⟩,
        ⟨⟨false,171923191⟩,⟨false,172546350⟩⟩, ⟨⟨true,17373634⟩,⟨true,17288517⟩⟩,
        ⟨⟨false,1773726⟩,⟨false,1785204⟩⟩, ⟨⟨true,186306⟩,⟨true,184721⟩⟩,
        ⟨⟨false,19437⟩,⟨false,19716⟩⟩, ⟨⟨true,2149⟩,⟨true,2035⟩⟩,
        ⟨⟨false,183⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3251614222720⟩,⟨false,3252439438601⟩⟩, [
        ⟨⟨false,3242106187714⟩,⟨false,3242923614262⟩⟩,
        ⟨⟨true,205917936654⟩,⟨true,205717460241⟩⟩,
        ⟨⟨false,18965272409⟩,⟨false,18996347259⟩⟩, ⟨⟨true,1741634054⟩,⟨true,1737164026⟩⟩,
        ⟨⟨false,171592460⟩,⟨false,172214904⟩⟩, ⟨⟨true,17254625⟩,⟨true,17169821⟩⟩,
        ⟨⟨false,1765278⟩,⟨false,1776725⟩⟩, ⟨⟨true,185215⟩,⟨true,183594⟩⟩,
        ⟨⟨false,19311⟩,⟨false,19636⟩⟩, ⟨⟨true,2152⟩,⟨true,1991⟩⟩,
        ⟨⟨false,166⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩], [
        ⟨⟨false,3251614222720⟩,⟨false,3252439438601⟩⟩,
        ⟨⟨true,206790534280⟩,⟨true,206588572327⟩⟩,
        ⟨⟨false,19051328282⟩,⟨false,19082638615⟩⟩, ⟨⟨true,1750280430⟩,⟨true,1745776051⟩⟩,
        ⟨⟨false,172478008⟩,⟨false,173105228⟩⟩, ⟨⟨true,17347410⟩,⟨true,17261958⟩⟩,
        ⟨⟨false,1774992⟩,⟨false,1786531⟩⟩, ⟨⟨true,186260⟩,⟨true,184627⟩⟩,
        ⟨⟨false,19422⟩,⟨false,19749⟩⟩, ⟨⟨true,2165⟩,⟨true,2003⟩⟩,
        ⟨⟨false,167⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3374204602358⟩,⟨false,3375086378211⟩⟩, [
        ⟨⟨false,3364257979274⟩,⟨false,3365132243113⟩⟩,
        ⟨⟨true,195783829955⟩,⟨true,195578662997⟩⟩,
        ⟨⟨false,19839975488⟩,⟨false,19871790821⟩⟩, ⟨⟨true,1663189222⟩,⟨true,1658640506⟩⟩,
        ⟨⟨false,178878177⟩,⟨false,179510499⟩⟩, ⟨⟨true,16556733⟩,⟨true,16470382⟩⟩,
        ⟨⟨false,1833922⟩,⟨false,1845627⟩⟩, ⟨⟨true,178324⟩,⟨true,176636⟩⟩,
        ⟨⟨false,19997⟩,⟨false,20371⟩⟩, ⟨⟨true,2102⟩,⟨true,1893⟩⟩,
        ⟨⟨false,153⟩,⟨false,347⟩⟩, ⟨⟨true,116⟩,⟨false,77⟩⟩], [
        ⟨⟨false,3374204602358⟩,⟨false,3375086378211⟩⟩,
        ⟨⟨true,196617096267⟩,⟨true,196410447270⟩⟩,
        ⟨⟨false,19929685720⟩,⟨false,19961735692⟩⟩, ⟨⟨true,1671485340⟩,⟨true,1666902391⟩⟩,
        ⟨⟨false,179798186⟩,⟨false,180435310⟩⟩, ⟨⟨true,16646053⟩,⟨true,16559041⟩⟩,
        ⟨⟨false,1843992⟩,⟨false,1855791⟩⟩, ⟨⟨true,179333⟩,⟨true,177632⟩⟩,
        ⟨⟨false,20112⟩,⟨false,20487⟩⟩, ⟨⟨true,2114⟩,⟨true,1903⟩⟩,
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
        (hz : (⟨⟨false,1073741824000⟩,⟨false,1078036791296⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,1073741824000⟩,⟨false,1078036791296⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z96B0
