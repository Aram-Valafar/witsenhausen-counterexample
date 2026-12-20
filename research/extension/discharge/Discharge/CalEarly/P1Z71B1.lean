import Discharge.CalEarly.P1Z71D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z71B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z71D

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

private def midA : Iv := ⟨⟨false,7433907569048⟩,⟨false,7435538473659⟩⟩
private def halfA : Iv := ⟨⟨false,3668067949252⟩,⟨false,3668087856878⟩⟩
private def midB : Iv := ⟨⟨false,14903540201737⟩,⟨false,14905230106445⟩⟩
private def halfB : Iv := ⟨⟨false,3801564683433⟩,⟨false,3801603775914⟩⟩
private def midDiff : Iv := ⟨⟨true,7469691632789⟩,⟨true,7469632632687⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3710526388221⟩,⟨true,3710492842204⟩⟩,
    ⟨⟨false,128647644835⟩,⟨false,128647691113⟩⟩, ⟨⟨false,446025818⟩,⟨false,446117895⟩⟩,
    ⟨⟨true,20133994⟩,⟨true,20132971⟩⟩, ⟨⟨true,493725⟩,⟨true,493634⟩⟩,
    ⟨⟨false,23577⟩,⟨false,23584⟩⟩, ⟨⟨false,538⟩,⟨false,542⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3710493703367⟩,⟨false,3710525540885⟩⟩,
    ⟨⟨false,129448246092⟩,⟨false,129448598585⟩⟩, ⟨⟨false,828680354⟩,⟨false,828760081⟩⟩,
    ⟨⟨true,15613826⟩,⟨true,15612984⟩⟩, ⟨⟨true,780048⟩,⟨true,779991⟩⟩,
    ⟨⟨false,14816⟩,⟨false,14821⟩⟩, ⟨⟨false,823⟩,⟨false,827⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,953039552246⟩,⟨false,953197249310⟩⟩, [
        ⟨⟨false,949134966489⟩,⟨false,949296442112⟩⟩,
        ⟨⟨true,84544756347⟩,⟨true,84492979030⟩⟩, ⟨⟨false,7782211702⟩,⟨false,7792468614⟩⟩,
        ⟨⟨true,740389642⟩,⟨true,738739795⟩⟩, ⟨⟨false,71970765⟩,⟨false,72211473⟩⟩,
        ⟨⟨true,7200105⟩,⟨true,7166766⟩⟩, ⟨⟨false,726760⟩,⟨false,731258⟩⟩,
        ⟨⟨true,75428⟩,⟨true,74800⟩⟩, ⟨⟨false,7784⟩,⟨false,7893⟩⟩, ⟨⟨true,854⟩,⟨true,801⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,953039552246⟩,⟨false,953197249310⟩⟩,
        ⟨⟨true,84915596209⟩,⟨true,84863502765⟩⟩, ⟨⟨false,7818313828⟩,⟨false,7828640167⟩⟩,
        ⟨⟨true,743996461⟩,⟨true,742335218⟩⟩, ⟨⟨false,72335416⟩,⟨false,72577797⟩⟩,
        ⟨⟨true,7237879⟩,⟨true,7204312⟩⟩, ⟨⟨false,730675⟩,⟨false,735206⟩⟩,
        ⟨⟨true,75843⟩,⟨true,75216⟩⟩, ⟨⟨false,7828⟩,⟨false,7937⟩⟩, ⟨⟨true,858⟩,⟨true,807⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1633628817515⟩,⟨false,1633833633725⟩⟩, [
        ⟨⟨false,1629291644253⟩,⟨false,1629499841828⟩⟩,
        ⟨⟨true,105993321879⟩,⟨true,105908788605⟩⟩, ⟨⟨false,8645540096⟩,⟨false,8659363363⟩⟩,
        ⟨⟨true,779306507⟩,⟨true,777381343⟩⟩, ⟨⟨false,73802725⟩,⟨false,74063523⟩⟩,
        ⟨⟨true,7291619⟩,⟨true,7256831⟩⟩, ⟨⟨false,731285⟩,⟨false,735918⟩⟩,
        ⟨⟨true,75692⟩,⟨true,75015⟩⟩, ⟨⟨false,7777⟩,⟨false,7934⟩⟩, ⟨⟨true,886⟩,⟨true,785⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1633628817515⟩,⟨false,1633833633725⟩⟩,
        ⟨⟨true,106383599745⟩,⟨true,106298676229⟩⟩, ⟨⟨false,8682560398⟩,⟨false,8696459885⟩⟩,
        ⟨⟨true,782959017⟩,⟨true,781021926⟩⟩, ⟨⟨false,74169651⟩,⟨false,74432164⟩⟩,
        ⟨⟨true,7329516⟩,⟨true,7294494⟩⟩, ⟨⟨false,735206⟩,⟨false,739873⟩⟩,
        ⟨⟨true,76107⟩,⟨true,75431⟩⟩, ⟨⟨false,7821⟩,⟨false,7978⟩⟩, ⟨⟨true,890⟩,⟨true,791⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2068879278283⟩,⟨false,2069125339042⟩⟩, [
        ⟨⟨false,2064328528092⟩,⟨false,2064578065740⟩⟩,
        ⟨⟨true,94496688797⟩,⟨true,94390107087⟩⟩, ⟨⟨false,9071722089⟩,⟨false,9086883380⟩⟩,
        ⟨⟨true,761222691⟩,⟨true,759194149⟩⟩, ⟨⟨false,74628119⟩,⟨false,74896493⟩⟩,
        ⟨⟨true,7252214⟩,⟨true,7216859⟩⟩, ⟨⟨false,733210⟩,⟨false,737916⟩⟩,
        ⟨⟨true,75614⟩,⟨true,74889⟩⟩, ⟨⟨false,7764⟩,⟨false,7969⟩⟩, ⟨⟨true,902⟩,⟨true,753⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2068879278283⟩,⟨false,2069125339042⟩⟩,
        ⟨⟨true,94877876419⟩,⟨true,94770939534⟩⟩, ⟨⟨false,9109156267⟩,⟨false,9124395695⟩⟩,
        ⟨⟨true,764855424⟩,⟨true,762814796⟩⟩, ⟨⟨false,74996023⟩,⟨false,75266118⟩⟩,
        ⟨⟨true,7290062⟩,⟨true,7254469⟩⟩, ⟨⟨false,737131⟩,⟨false,741874⟩⟩,
        ⟨⟨true,76029⟩,⟨true,75305⟩⟩, ⟨⟨false,7808⟩,⟨false,8013⟩⟩, ⟨⟨true,906⟩,⟨true,759⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2318150491110⟩,⟨false,2318455788897⟩⟩, [
        ⟨⟨false,2312669487729⟩,⟨false,2312978922692⟩⟩,
        ⟨⟨true,73445343766⟩,⟨true,73323625461⟩⟩, ⟨⟨false,10926596852⟩,⟨false,10943691784⟩⟩,
        ⟨⟨true,591813569⟩,⟨true,589541071⟩⟩, ⟨⟨false,90602328⟩,⟨false,90907769⟩⟩,
        ⟨⟨true,5703531⟩,⟨true,5662833⟩⟩, ⟨⟨false,886915⟩,⟨false,892386⟩⟩,
        ⟨⟨true,60069⟩,⟨true,59213⟩⟩, ⟨⟨false,9347⟩,⟨false,9603⟩⟩, ⟨⟨true,760⟩,⟨true,562⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2318150491110⟩,⟨false,2318455788897⟩⟩,
        ⟨⟨true,73741555437⟩,⟨true,73619514295⟩⟩, ⟨⟨false,10972049032⟩,⟨false,10989217424⟩⟩,
        ⟨⟨true,594669074⟩,⟨true,592383680⟩⟩, ⟨⟨false,91047372⟩,⟨false,91354747⟩⟩,
        ⟨⟨true,5733570⟩,⟨true,5692603⟩⟩, ⟨⟨false,891642⟩,⟨false,897154⟩⟩,
        ⟨⟨true,60400⟩,⟨true,59543⟩⟩, ⟨⟨false,9400⟩,⟨false,9655⟩⟩, ⟨⟨true,762⟩,⟨true,566⟩⟩,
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
    ⟨true, ⟨⟨false,1997319055126⟩,⟨false,1997982662779⟩⟩, [
        ⟨⟨false,1988667433496⟩,⟨false,1989326669650⟩⟩,
        ⟨⟨true,182525180213⟩,⟨true,182348313641⟩⟩,
        ⟨⟨false,17249959360⟩,⟨false,17281593679⟩⟩, ⟨⟨true,1681411204⟩,⟨true,1676544561⟩⟩,
        ⟨⟨false,166718120⟩,⟨false,167413085⟩⟩, ⟨⟨true,16993422⟩,⟨true,16898223⟩⟩,
        ⟨⟨false,1740030⟩,⟨false,1752772⟩⟩, ⟨⟨true,183215⟩,⟨true,181514⟩⟩,
        ⟨⟨false,19127⟩,⟨false,19378⟩⟩, ⟨⟨true,2086⟩,⟨true,2015⟩⟩,
        ⟨⟨false,195⟩,⟨false,246⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1997319055126⟩,⟨false,1997982662779⟩⟩,
        ⟨⟨true,183367437512⟩,⟨true,183189278034⟩⟩,
        ⟨⟨false,17333595964⟩,⟨false,17365460036⟩⟩, ⟨⟨true,1689924490⟩,⟨true,1685022767⟩⟩,
        ⟨⟨false,167591235⟩,⟨false,168291189⟩⟩, ⟨⟨true,17085204⟩,⟨true,16989316⟩⟩,
        ⟨⟨false,1749636⟩,⟨false,1762470⟩⟩, ⟨⟨true,184252⟩,⟨true,182534⟩⟩,
        ⟨⟨false,19235⟩,⟨false,19491⟩⟩, ⟨⟨true,2098⟩,⟨true,2027⟩⟩,
        ⟨⟨false,197⟩,⟨false,247⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2886019095690⟩,⟨false,2886933313902⟩⟩, [
        ⟨⟨false,2876726175252⟩,⟨false,2877634885181⟩⟩,
        ⟨⟨true,212967833330⟩,⟨true,212725913148⟩⟩,
        ⟨⟨false,18529805678⟩,⟨false,18567775632⟩⟩, ⟨⟨true,1740917258⟩,⟨true,1735561765⟩⟩,
        ⟨⟨false,169580497⟩,⟨false,170311221⟩⟩, ⟨⟨true,17139380⟩,⟨true,17041613⟩⟩,
        ⟨⟨false,1747363⟩,⟨false,1760316⟩⟩, ⟨⟨true,183633⟩,⟨true,181879⟩⟩,
        ⟨⟨false,19128⟩,⟨false,19427⟩⟩, ⟨⟨true,2118⟩,⟨true,1999⟩⟩,
        ⟨⟨false,179⟩,⟨false,278⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2886019095690⟩,⟨false,2886933313902⟩⟩,
        ⟨⟨true,213839811794⟩,⟨true,213596454158⟩⟩,
        ⟨⟨false,18614877094⟩,⟨false,18653089293⟩⟩, ⟨⟨true,1749503408⟩,⟨true,1744111875⟩⟩,
        ⟨⟨false,170457301⟩,⟨false,171193079⟩⟩, ⟨⟨true,17231359⟩,⟨true,17132899⟩⟩,
        ⟨⟨false,1756979⟩,⟨false,1770025⟩⟩, ⟨⟨true,184671⟩,⟨true,182899⟩⟩,
        ⟨⟨false,19236⟩,⟨false,19540⟩⟩, ⟨⟨true,2130⟩,⟨true,2011⟩⟩,
        ⟨⟨false,181⟩,⟨false,279⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3237268946279⟩,⟨false,3238302255572⟩⟩, [
        ⟨⟨false,3227826117396⟩,⟨false,3228854087027⟩⟩,
        ⟨⟨true,204546092743⟩,⟨true,204281767545⟩⟩,
        ⟨⟨false,18828813182⟩,⟨false,18867785134⟩⟩, ⟨⟨true,1728536263⟩,⟨true,1723115027⟩⟩,
        ⟨⟨false,170137129⟩,⟨false,170872676⟩⟩, ⟨⟨true,17113066⟩,⟨true,17014921⟩⟩,
        ⟨⟨false,1748633⟩,⟨false,1761651⟩⟩, ⟨⟨true,183587⟩,⟨true,181785⟩⟩,
        ⟨⟨false,19113⟩,⟨false,19460⟩⟩, ⟨⟨true,2134⟩,⟨true,1967⟩⟩,
        ⟨⟨false,163⟩,⟨false,310⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3237268946279⟩,⟨false,3238302255572⟩⟩,
        ⟨⟨true,205411850601⟩,⟨true,205146108675⟩⟩,
        ⟨⟨false,18914164624⟩,⟨false,18953378136⟩⟩, ⟨⟨true,1737109196⟩,⟨true,1731651836⟩⟩,
        ⟨⟨false,171014580⟩,⟨false,171755191⟩⟩, ⟨⟨true,17205012⟩,⟨true,17106173⟩⟩,
        ⟨⟨false,1758251⟩,⟨false,1771361⟩⟩, ⟨⟨true,184625⟩,⟨true,182805⟩⟩,
        ⟨⟨false,19221⟩,⟨false,19573⟩⟩, ⟨⟨true,2146⟩,⟨true,1979⟩⟩,
        ⟨⟨false,165⟩,⟨false,311⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3360584187107⟩,⟨false,3361684226102⟩⟩, [
        ⟨⟨false,3350699760824⟩,⟨false,3351794847619⟩⟩,
        ⟨⟨true,194348911376⟩,⟨true,194077185866⟩⟩,
        ⟨⟨false,19709221114⟩,⟨false,19749313922⟩⟩, ⟨⟨true,1649558624⟩,⟨true,1644012427⟩⟩,
        ⟨⟨false,177474054⟩,⟨false,178224865⟩⟩, ⟨⟨true,16410130⟩,⟨true,16309815⟩⟩,
        ⟨⟨false,1817787⟩,⟨false,1831132⟩⟩, ⟨⟨true,176644⟩,⟨true,174768⟩⟩,
        ⟨⟨false,19804⟩,⟨false,20202⟩⟩, ⟨⟨true,2082⟩,⟨true,1867⟩⟩,
        ⟨⟨false,150⟩,⟨false,345⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3360584187107⟩,⟨false,3361684226102⟩⟩,
        ⟨⟨true,195175057873⟩,⟨true,194901921953⟩⟩,
        ⟨⟨false,19798253757⟩,⟨false,19838587631⟩⟩, ⟨⟨true,1657778657⟩,⟨true,1652196369⟩⟩,
        ⟨⟨false,178386234⟩,⟨false,179142144⟩⟩, ⟨⟨true,16498581⟩,⟨true,16397562⟩⟩,
        ⟨⟨false,1827765⟩,⟨false,1841200⟩⟩, ⟨⟨true,177645⟩,⟨true,175749⟩⟩,
        ⟨⟨false,19915⟩,⟨false,20319⟩⟩, ⟨⟨true,2094⟩,⟨true,1879⟩⟩,
        ⟨⟨false,152⟩,⟨false,347⟩⟩, ⟨⟨true,116⟩,⟨false,77⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨false,764504178688⟩,⟨false,773094113280⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,764504178688⟩,⟨false,773094113280⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z71B1
