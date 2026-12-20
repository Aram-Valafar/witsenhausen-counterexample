import Discharge.CalEarly.P1Z83D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z83B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z83D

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

private def midA : Iv := ⟨⟨false,7471420561358⟩,⟨false,7472236112161⟩⟩
private def halfA : Iv := ⟨⟨false,3668526924743⟩,⟨false,3668536928218⟩⟩
private def midB : Iv := ⟨⟨false,14942412295097⟩,⟨false,14943257441950⟩⟩
private def halfB : Iv := ⟨⟨false,3802464808993⟩,⟨false,3802484401577⟩⟩
private def midDiff : Iv := ⟨⟨true,7471021329792⟩,⟨true,7470991733738⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3711243330353⟩,⟨true,3711226285352⟩⟩,
    ⟨⟨false,128648717956⟩,⟨false,128648741520⟩⟩, ⟨⟨false,448130049⟩,⟨false,448176126⟩⟩,
    ⟨⟨true,20110584⟩,⟨true,20110069⟩⟩, ⟨⟨true,495621⟩,⟨true,495573⟩⟩,
    ⟨⟨false,23526⟩,⟨false,23532⟩⟩, ⟨⟨false,539⟩,⟨false,543⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3711226828665⟩,⟨false,3711242790497⟩⟩,
    ⟨⟨false,129456376676⟩,⟨false,129456553994⟩⟩, ⟨⟨false,830506602⟩,⟨false,830546489⟩⟩,
    ⟨⟨true,15595255⟩,⟨true,15594830⟩⟩, ⟨⟨true,781205⟩,⟨true,781174⟩⟩,
    ⟨⟨false,14786⟩,⟨false,14791⟩⟩, ⟨⟨false,825⟩,⟨false,829⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,956401834865⟩,⟨false,956485898268⟩⟩, [
        ⟨⟨false,952485040494⟩,⟨false,952571899898⟩⟩,
        ⟨⟨true,84819187446⟩,⟨true,84788338389⟩⟩, ⟨⟨false,7809133964⟩,⟨false,7816236624⟩⟩,
        ⟨⟨true,742504697⟩,⟨true,741263677⟩⟩, ⟨⟨false,72212907⟩,⟨false,72403626⟩⟩,
        ⟨⟨true,7217820⟩,⟨true,7190436⟩⟩, ⟨⟨false,729109⟩,⟨false,732909⟩⟩,
        ⟨⟨true,75580⟩,⟨true,75039⟩⟩, ⟨⟨false,7806⟩,⟨false,7907⟩⟩, ⟨⟨true,855⟩,⟨true,803⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,956401834865⟩,⟨false,956485898268⟩⟩,
        ⟨⟨true,85191204408⟩,⟨true,85160009755⟩⟩, ⟨⟨false,7845346315⟩,⟨false,7852515616⟩⟩,
        ⟨⟨true,746121483⟩,⟨true,744869883⟩⟩, ⟨⟨false,72578627⟩,⟨false,72770884⟩⟩,
        ⟨⟨true,7255684⟩,⟨true,7228090⟩⟩, ⟨⟨false,733035⟩,⟨false,736864⟩⟩,
        ⟨⟨true,75995⟩,⟨true,75454⟩⟩, ⟨⟨false,7852⟩,⟨false,7952⟩⟩, ⟨⟨true,858⟩,⟨true,809⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1637833899573⟩,⟨false,1637947145741⟩⟩, [
        ⟨⟨false,1633484344541⟩,⟨false,1633599680959⟩⟩,
        ⟨⟨true,106282468096⟩,⟨true,106229756429⟩⟩, ⟨⟨false,8673452780⟩,⟨false,8683450395⟩⟩,
        ⟨⟨true,781421233⟩,⟨true,779945123⟩⟩, ⟨⟨false,74046487⟩,⟨false,74254904⟩⟩,
        ⟨⟨true,7309258⟩,⟨true,7280564⟩⟩, ⟨⟨false,733636⟩,⟨false,737564⟩⟩,
        ⟨⟨true,75843⟩,⟨true,75254⟩⟩, ⟨⟨false,7799⟩,⟨false,7948⟩⟩, ⟨⟨true,887⟩,⟨true,787⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1637833899573⟩,⟨false,1637947145741⟩⟩,
        ⟨⟨true,106673935915⟩,⟨true,106620798626⟩⟩, ⟨⟨false,8710583531⟩,⟨false,8720654559⟩⟩,
        ⟨⟨true,785083699⟩,⟨true,783596492⟩⟩, ⟨⟨false,74414484⟩,⟨false,74624476⟩⟩,
        ⟨⟨true,7347242⟩,⟨true,7318336⟩⟩, ⟨⟨false,737570⟩,⟨false,741524⟩⟩,
        ⟨⟨true,76258⟩,⟨true,75669⟩⟩, ⟨⟨false,7845⟩,⟨false,7993⟩⟩, ⟨⟨true,890⟩,⟨true,793⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2072627548833⟩,⟨false,2072772183132⟩⟩, [
        ⟨⟨false,2068064624187⟩,⟨false,2068211280137⟩⟩,
        ⟨⟨true,94790594921⟩,⟨true,94722748443⟩⟩, ⟨⟨false,9099566769⟩,⟨false,9110537399⟩⟩,
        ⟨⟨true,763333891⟩,⟨true,761774577⟩⟩, ⟨⟨false,74872380⟩,⟨false,75087230⟩⟩,
        ⟨⟨true,7269813⟩,⟨true,7240613⟩⟩, ⟨⟨false,735561⟩,⟨false,739562⟩⟩,
        ⟨⟨true,75765⟩,⟨true,75128⟩⟩, ⟨⟨false,7786⟩,⟨false,7983⟩⟩, ⟨⟨true,903⟩,⟨true,755⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2072627548833⟩,⟨false,2072772183132⟩⟩,
        ⟨⟨true,95172977232⟩,⟨true,95104737285⟩⟩, ⟨⟨false,9137111372⟩,⟨false,9148157311⟩⟩,
        ⟨⟨true,766976576⟩,⟨true,765406007⟩⟩, ⟨⟨false,75241348⟩,⟨false,75457791⟩⟩,
        ⟨⟨true,7307748⟩,⟨true,7278336⟩⟩, ⟨⟨false,739500⟩,⟨false,743524⟩⟩,
        ⟨⟨true,76180⟩,⟨true,75543⟩⟩, ⟨⟨false,7832⟩,⟨false,8028⟩⟩, ⟨⟨true,906⟩,⟨true,761⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2321068157732⟩,⟨false,2321253647085⟩⟩, [
        ⟨⟨false,2315577997078⟩,⟨false,2315765925601⟩⟩,
        ⟨⟨true,73804697550⟩,⟨true,73727128345⟩⟩, ⟨⟨false,10949054188⟩,⟨false,10961172816⟩⟩,
        ⟨⟨true,594383498⟩,⟨true,592678830⟩⟩, ⟨⟨false,90806442⟩,⟨false,91046648⟩⟩,
        ⟨⟨true,5724719⟩,⟨true,5691534⟩⟩, ⟨⟨false,888943⟩,⟨false,893552⟩⟩,
        ⟨⟨true,60249⟩,⟨true,59500⟩⟩, ⟨⟨false,9366⟩,⟨false,9615⟩⟩, ⟨⟨true,761⟩,⟨true,564⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2321068157732⟩,⟨false,2321253647085⟩⟩,
        ⟨⟨true,74102362030⟩,⟨true,74024424530⟩⟩, ⟨⟨false,10994594065⟩,⟨false,11006782678⟩⟩,
        ⟨⟨true,597250999⟩,⟨true,595534454⟩⟩, ⟨⟨false,91252359⟩,⟨false,91494347⟩⟩,
        ⟨⟨true,5754859⟩,⟨true,5721436⟩⟩, ⟨⟨false,893682⟩,⟨false,898320⟩⟩,
        ⟨⟨true,60581⟩,⟨true,59831⟩⟩, ⟨⟨false,9420⟩,⟨false,9666⟩⟩, ⟨⟨true,763⟩,⟨true,569⟩⟩,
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
    ⟨true, ⟨⟨false,2005515883502⟩,⟨false,2006003274568⟩⟩, [
        ⟨⟨false,1996822999606⟩,⟨false,1997304133846⟩⟩,
        ⟨⟨true,183319987604⟩,⟨true,183188429975⟩⟩,
        ⟨⟨false,17337552388⟩,⟨false,17362351505⟩⟩, ⟨⟨true,1689763354⟩,⟨true,1685793773⟩⟩,
        ⟨⟨false,167706613⟩,⟨false,168290377⟩⟩, ⟨⟨true,17086807⟩,⟨true,17005013⟩⟩,
        ⟨⟨false,1751676⟩,⟨false,1762825⟩⟩, ⟨⟨true,184309⟩,⟨true,182792⟩⟩,
        ⟨⟨false,19268⟩,⟨false,19497⟩⟩, ⟨⟨true,2099⟩,⟨true,2033⟩⟩,
        ⟨⟨false,197⟩,⟨false,247⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,2005515883502⟩,⟨false,2006003274568⟩⟩,
        ⟨⟨true,184166684280⟩,⟨true,184033780932⟩⟩,
        ⟨⟨false,17421660265⟩,⟨false,17446682238⟩⟩, ⟨⟨true,1698325901⟩,⟨true,1694323109⟩⟩,
        ⟨⟨false,168585320⟩,⟨false,169173776⟩⟩, ⟨⟨true,17179160⟩,⟨true,17096730⟩⟩,
        ⟨⟨false,1761353⟩,⟨false,1772588⟩⟩, ⟨⟨true,185349⟩,⟨true,183826⟩⟩,
        ⟨⟨false,19379⟩,⟨false,19610⟩⟩, ⟨⟨true,2112⟩,⟨true,2044⟩⟩,
        ⟨⟨false,199⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2895561428464⟩,⟨false,2896271675888⟩⟩, [
        ⟨⟨false,2886225374458⟩,⟨false,2886927808494⟩⟩,
        ⟨⟨true,213834338762⟩,⟨true,213651660695⟩⟩,
        ⟨⟨false,18622018601⟩,⟨false,18652231897⟩⟩, ⟨⟨true,1749466667⟩,⟨true,1745065288⟩⟩,
        ⟨⟨false,170583214⟩,⟨false,171199284⟩⟩, ⟨⟨true,17233365⟩,⟨true,17149206⟩⟩,
        ⟨⟨false,1759055⟩,⟨false,1770403⟩⟩, ⟨⟨true,184729⟩,⟨true,183160⟩⟩,
        ⟨⟨false,19269⟩,⟨false,19546⟩⟩, ⟨⟨true,2131⟩,⟨true,2017⟩⟩,
        ⟨⟨false,181⟩,⟨false,279⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2895561428464⟩,⟨false,2896271675888⟩⟩,
        ⟨⟨true,214710873891⟩,⟨true,214526696969⟩⟩,
        ⟨⟨false,18707567546⟩,⟨false,18738016185⟩⟩, ⟨⟨true,1758102422⟩,⟨true,1753666893⟩⟩,
        ⟨⟨false,171465626⟩,⟨false,172086457⟩⟩, ⟨⟨true,17325915⟩,⟨true,17241117⟩⟩,
        ⟨⟨false,1768742⟩,⟨false,1780178⟩⟩, ⟨⟨true,185770⟩,⟨true,184194⟩⟩,
        ⟨⟨false,19380⟩,⟨false,19659⟩⟩, ⟨⟨true,2144⟩,⟨true,2028⟩⟩,
        ⟨⟨false,183⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3246424895389⟩,⟨false,3247246140665⟩⟩, [
        ⟨⟨false,3236939449857⟩,⟨false,3237752934189⟩⟩,
        ⟨⟨true,205431217056⟩,⟨true,205231524729⟩⟩,
        ⟨⟨false,18920238046⟩,⟨false,18951195194⟩⟩, ⟨⟨true,1737122505⟩,⟨true,1732669192⟩⟩,
        ⟨⟨false,171138026⟩,⟨false,171758157⟩⟩, ⟨⟨true,17207143⟩,⟨true,17122649⟩⟩,
        ⟨⟨false,1760321⟩,⟨false,1771729⟩⟩, ⟨⟨true,184683⟩,⟨true,183066⟩⟩,
        ⟨⟨false,19254⟩,⟨false,19579⟩⟩, ⟨⟨true,2147⟩,⟨true,1985⟩⟩,
        ⟨⟨false,165⟩,⟨false,311⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3246424895389⟩,⟨false,3247246140665⟩⟩,
        ⟨⟨true,206301554444⟩,⟨true,206100382015⟩⟩,
        ⟨⟨false,19006065925⟩,⟨false,19037257711⟩⟩, ⟨⟨true,1745745096⟩,⟨true,1741257552⟩⟩,
        ⟨⟨false,172021084⟩,⟨false,172645978⟩⟩, ⟨⟨true,17299659⟩,⟨true,17214528⟩⟩,
        ⟨⟨false,1770009⟩,⟨false,1781505⟩⟩, ⟨⟨true,185724⟩,⟨true,184100⟩⟩,
        ⟨⟨false,19365⟩,⟨false,19692⟩⟩, ⟨⟨true,2160⟩,⟨true,1996⟩⟩,
        ⟨⟨false,167⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3369280315267⟩,⟨false,3370158095668⟩⟩, [
        ⟨⟨false,3359355289511⟩,⟨false,3360225586475⟩⟩,
        ⟨⟨true,195274685072⟩,⟨true,195070294715⟩⟩,
        ⟨⟨false,19796920650⟩,⟨false,19828618882⟩⟩, ⟨⟨true,1658496658⟩,⟨true,1653964623⟩⟩,
        ⟨⟨false,178440816⟩,⟨false,179070836⟩⟩, ⟨⟨true,16507598⟩,⟨true,16421552⟩⟩,
        ⟨⟨false,1829129⟩,⟨false,1840795⟩⟩, ⟨⟨true,177776⟩,⟨true,176093⟩⟩,
        ⟨⟨false,19943⟩,⟨false,20317⟩⟩, ⟨⟨true,2097⟩,⟨true,1886⟩⟩,
        ⟨⟨false,152⟩,⟨false,346⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3369280315267⟩,⟨false,3370158095668⟩⟩,
        ⟨⟨true,196105600412⟩,⟨true,195899733476⟩⟩,
        ⟨⟨false,19886411449⟩,⟨false,19918343479⟩⟩, ⟨⟨true,1666768157⟩,⟨true,1662202014⟩⟩,
        ⟨⟨false,179358419⟩,⟨false,179993225⟩⟩, ⟨⟨true,16596641⟩,⟨true,16509947⟩⟩,
        ⟨⟨false,1839174⟩,⟨false,1850930⟩⟩, ⟨⟨true,178779⟩,⟨true,177089⟩⟩,
        ⟨⟨false,20057⟩,⟨false,20433⟩⟩, ⟨⟨true,2108⟩,⟨true,1896⟩⟩,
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
        (hz : (⟨⟨false,962072674304⟩,⟨false,966367641600⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,962072674304⟩,⟨false,966367641600⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z83B0
