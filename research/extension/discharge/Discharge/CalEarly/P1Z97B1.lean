import Discharge.CalEarly.P1Z97D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z97B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z97D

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

private def midA : Iv := ⟨⟨false,7495072409180⟩,⟨false,7495888022766⟩⟩
private def halfA : Iv := ⟨⟨false,3668817464304⟩,⟨false,3668827499435⟩⟩
private def midB : Iv := ⟨⟨false,14966923249820⟩,⟨false,14967768520678⟩⟩
private def halfB : Iv := ⟨⟨false,3803033376332⟩,⟨false,3803052998483⟩⟩
private def midDiff : Iv := ⟨⟨true,7471880497915⟩,⟨true,7471850840638⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3711706751325⟩,⟨true,3711689539721⟩⟩,
    ⟨⟨false,128649404627⟩,⟨false,128649428464⟩⟩, ⟨⟨false,449455697⟩,⟨false,449501798⟩⟩,
    ⟨⟨true,20095804⟩,⟨true,20095287⟩⟩, ⟨⟨true,496840⟩,⟨true,496790⟩⟩,
    ⟨⟨false,23493⟩,⟨false,23499⟩⟩, ⟨⟨false,540⟩,⟨false,544⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3711690149191⟩,⟨false,3711706145303⟩⟩,
    ⟨⟨false,129461528001⟩,⟨false,129461706001⟩⟩, ⟨⟨false,831657444⟩,⟨false,831697344⟩⟩,
    ⟨⟨true,15583591⟩,⟨true,15583163⟩⟩, ⟨⟨true,781951⟩,⟨true,781919⟩⟩,
    ⟨⟨false,14766⟩,⟨false,14772⟩⟩, ⟨⟨false,826⟩,⟨false,830⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,958528388341⟩,⟨false,958612451544⟩⟩, [
        ⟨⟨false,954601064689⟩,⟨false,954687916352⟩⟩,
        ⟨⟨true,85028381884⟩,⟨true,84997241299⟩⟩, ⟨⟨false,7830116910⟩,⟨false,7837274130⟩⟩,
        ⟨⟨true,744656701⟩,⟨true,743407359⟩⟩, ⟨⟨false,72435391⟩,⟨false,72627279⟩⟩,
        ⟨⟨true,7241395⟩,⟨true,7213852⟩⟩, ⟨⟨false,731605⟩,⟨false,735423⟩⟩,
        ⟨⟨true,75849⟩,⟨true,75309⟩⟩, ⟨⟨false,7838⟩,⟨false,7937⟩⟩, ⟨⟨true,858⟩,⟨true,808⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,958528388341⟩,⟨false,958612451544⟩⟩,
        ⟨⟨true,85401476219⟩,⟨true,85369989025⟩⟩, ⟨⟨false,7866440971⟩,⟨false,7873665108⟩⟩,
        ⟨⟨true,748285286⟩,⟨true,747025330⟩⟩, ⟨⟨false,72802361⟩,⟨false,72995795⟩⟩,
        ⟨⟨true,7279397⟩,⟨true,7251639⟩⟩, ⟨⟨false,735543⟩,⟨false,739391⟩⟩,
        ⟨⟨true,76267⟩,⟨true,75723⟩⟩, ⟨⟨false,7880⟩,⟨false,7983⟩⟩, ⟨⟨true,862⟩,⟨true,811⟩⟩,
        ⟨⟨false,65⟩,⟨false,116⟩⟩, ⟨⟨true,39⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1640492649293⟩,⟨false,1640606184442⟩⟩, [
        ⟨⟨false,1636131745613⟩,⟨false,1636247364985⟩⟩,
        ⟨⟨true,106523938256⟩,⟨true,106470767206⟩⟩, ⟨⟨false,8696065425⟩,⟨false,8706130315⟩⟩,
        ⟨⟨true,783660110⟩,⟨true,782174722⟩⟩, ⟨⟨false,74273615⟩,⟨false,74483271⟩⟩,
        ⟨⟨true,7333095⟩,⟨true,7304235⟩⟩, ⟨⟨false,736146⟩,⟨false,740093⟩⟩,
        ⟨⟨true,76114⟩,⟨true,75524⟩⟩, ⟨⟨false,7831⟩,⟨false,7978⟩⟩, ⟨⟨true,890⟩,⟨true,792⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1640492649293⟩,⟨false,1640606184442⟩⟩,
        ⟨⟨true,106916526738⟩,⟨true,106862928932⟩⟩, ⟨⟨false,8733310226⟩,⟨false,8743448814⟩⟩,
        ⟨⟨true,787334503⟩,⟨true,785837986⟩⟩, ⟨⟨false,74642870⟩,⟨false,74854109⟩⟩,
        ⟨⟨true,7371216⟩,⟨true,7342140⟩⟩, ⟨⟨false,740091⟩,⟨false,744066⟩⟩,
        ⟨⟨true,76532⟩,⟨true,75938⟩⟩, ⟨⟨false,7873⟩,⟨false,8024⟩⟩, ⟨⟨true,894⟩,⟨true,795⟩⟩,
        ⟨⟨false,49⟩,⟨false,148⟩⟩, ⟨⟨true,71⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2074992142405⟩,⟨false,2075137257924⟩⟩, [
        ⟨⟨false,2070418273902⟩,⟨false,2070565407145⟩⟩,
        ⟨⟨true,95049652017⟩,⟨true,94981270344⟩⟩, ⟨⟨false,9121367248⟩,⟨false,9132407166⟩⟩,
        ⟨⟨true,765613221⟩,⟨true,764044598⟩⟩, ⟨⟨false,75097405⟩,⟨false,75313491⟩⟩,
        ⟨⟨true,7293762⟩,⟨true,7264397⟩⟩, ⟨⟨false,738067⟩,⟨false,742083⟩⟩,
        ⟨⟨true,76036⟩,⟨true,75398⟩⟩, ⟨⟨false,7818⟩,⟨false,8013⟩⟩, ⟨⟨true,906⟩,⟨true,760⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2074992142405⟩,⟨false,2075137257924⟩⟩,
        ⟨⟨true,95433175237⟩,⟨true,95364398929⟩⟩, ⟨⟨false,9159024851⟩,⟨false,9170140356⟩⟩,
        ⟨⟨true,769267884⟩,⟨true,767687986⟩⟩, ⟨⟨false,75467633⟩,⟨false,75685315⟩⟩,
        ⟨⟨true,7331833⟩,⟨true,7302252⟩⟩, ⟨⟨false,742014⟩,⟨false,746058⟩⟩,
        ⟨⟨true,76454⟩,⟨true,75812⟩⟩, ⟨⟨false,7860⟩,⟨false,8059⟩⟩, ⟨⟨true,910⟩,⟨true,763⟩⟩,
        ⟨⟨false,33⟩,⟨false,180⟩⟩, ⟨⟨true,87⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2322898770856⟩,⟨false,2323084808980⟩⟩, [
        ⟨⟨false,2317400100901⟩,⟨false,2317588577097⟩⟩,
        ⟨⟨true,74114060189⟩,⟨true,74035935593⟩⟩, ⟨⟨false,10965992310⟩,⟨false,10978185286⟩⟩,
        ⟨⟨true,597142840⟩,⟨true,595428447⟩⟩, ⟨⟨false,90983098⟩,⟨false,91224561⟩⟩,
        ⟨⟨true,5753631⟩,⟨true,5720285⟩⟩, ⟨⟨false,890930⟩,⟨false,895554⟩⟩,
        ⟨⟨true,60574⟩,⟨true,59823⟩⟩, ⟨⟨false,9391⟩,⟨false,9636⟩⟩, ⟨⟨true,764⟩,⟨true,569⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2322898770856⟩,⟨false,2323084808980⟩⟩,
        ⟨⟨true,74413106107⟩,⟨true,74334612043⟩⟩, ⟨⟨false,11011620932⟩,⟨false,11023884198⟩⟩,
        ⟨⟨true,600024810⟩,⟨true,598298524⟩⟩, ⟨⟨false,91430017⟩,⟨false,91673258⟩⟩,
        ⟨⟨true,5783939⟩,⟨true,5750347⟩⟩, ⟨⟨false,895676⟩,⟨false,900333⟩⟩,
        ⟨⟨true,60911⟩,⟨true,60154⟩⟩, ⟨⟨false,9443⟩,⟨false,9692⟩⟩, ⟨⟨true,768⟩,⟨true,572⟩⟩,
        ⟨⟨false,29⟩,⟨false,224⟩⟩, ⟨⟨true,103⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,2010703716314⟩,⟨false,2011194120898⟩⟩, [
        ⟨⟨false,2001989034657⟩,⟨false,2002473155046⟩⟩,
        ⟨⟨true,183787316576⟩,⟨true,183655066999⟩⟩,
        ⟨⟨false,17381016225⟩,⟨false,17405929979⟩⟩, ⟨⟨true,1693932450⟩,⟨true,1689946139⟩⟩,
        ⟨⟨false,168111528⟩,⟨false,168697595⟩⟩, ⟨⟨true,17127246⟩,⟨true,17045149⟩⟩,
        ⟨⟨false,1755708⟩,⟨false,1766894⟩⟩, ⟨⟨true,184722⟩,⟨true,183205⟩⟩,
        ⟨⟨false,19310⟩,⟨false,19540⟩⟩, ⟨⟨true,2104⟩,⟨true,2037⟩⟩,
        ⟨⟨false,198⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩], [
        ⟨⟨false,2010703716314⟩,⟨false,2011194120898⟩⟩,
        ⟨⟨true,184636101320⟩,⟨true,184502500712⟩⟩,
        ⟨⟨false,17465327227⟩,⟨false,17490464661⟩⟩, ⟨⟨true,1702515249⟩,⟨true,1698495613⟩⟩,
        ⟨⟨false,168992264⟩,⟨false,169583026⟩⟩, ⟨⟨true,17219811⟩,⟨true,17137071⟩⟩,
        ⟨⟨false,1765404⟩,⟨false,1776676⟩⟩, ⟨⟨true,185765⟩,⟨true,184234⟩⟩,
        ⟨⟨false,19421⟩,⟨false,19650⟩⟩, ⟨⟨true,2116⟩,⟨true,2049⟩⟩,
        ⟨⟨false,199⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2901599307686⟩,⟨false,2902313666301⟩⟩, [
        ⟨⟨false,2892240993183⟩,⟨false,2892947508347⟩⟩,
        ⟨⟨true,214326778526⟩,⟨true,214143241642⟩⟩,
        ⟨⟨false,18666404065⟩,⟨false,18696744496⟩⟩, ⟨⟨true,1753670923⟩,⟨true,1749251991⟩⟩,
        ⟨⟨false,170989337⟩,⟨false,171607766⟩⟩, ⟨⟨true,17273843⟩,⟨true,17189378⟩⟩,
        ⟨⟨false,1763088⟩,⟨false,1774474⟩⟩, ⟨⟨true,185142⟩,⟨true,183573⟩⟩,
        ⟨⟨false,19311⟩,⟨false,19589⟩⟩, ⟨⟨true,2136⟩,⟨true,2021⟩⟩,
        ⟨⟨false,182⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩], [
        ⟨⟨false,2901599307686⟩,⟨false,2902313666301⟩⟩,
        ⟨⟨true,215205419224⟩,⟨true,215020377925⟩⟩,
        ⟨⟨false,18752156748⟩,⟨false,18782733355⟩⟩, ⟨⟨true,1762326948⟩,⟨true,1757873750⟩⟩,
        ⟨⟨false,171873782⟩,⟨false,172496968⟩⟩, ⟨⟨true,17366606⟩,⟨true,17281494⟩⟩,
        ⟨⟨false,1772793⟩,⟨false,1784264⟩⟩, ⟨⟨true,186186⟩,⟨true,184602⟩⟩,
        ⟨⟨false,19422⟩,⟨false,19699⟩⟩, ⟨⟨true,2148⟩,⟨true,2033⟩⟩,
        ⟨⟨false,183⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3252213926119⟩,⟨false,3253039601220⟩⟩, [
        ⟨⟨false,3242706272978⟩,⟨false,3243524157884⟩⟩,
        ⟨⟨true,205927290596⟩,⟨true,205726724449⟩⟩,
        ⟨⟨false,18964516747⟩,⟨false,18995601366⟩⟩, ⟨⟨true,1741329169⟩,⟨true,1736858323⟩⟩,
        ⟨⟨false,171544154⟩,⟨false,172166640⟩⟩, ⟨⟨true,17247614⟩,⟨true,17162818⟩⟩,
        ⟨⟨false,1764354⟩,⟨false,1775800⟩⟩, ⟨⟨true,185096⟩,⟨true,183479⟩⟩,
        ⟨⟨false,19296⟩,⟨false,19622⟩⟩, ⟨⟨true,2152⟩,⟨true,1989⟩⟩,
        ⟨⟨false,166⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩], [
        ⟨⟨false,3252213926119⟩,⟨false,3253039601220⟩⟩,
        ⟨⟨true,206799734767⟩,⟨true,206597682944⟩⟩,
        ⟨⟨false,19050548364⟩,⟨false,19081868461⟩⟩, ⟨⟨true,1749972028⟩,⟨true,1745466837⟩⟩,
        ⟨⟨false,172429243⟩,⟨false,173056495⟩⟩, ⟨⟨true,17340345⟩,⟨true,17254900⟩⟩,
        ⟨⟨false,1774060⟩,⟨false,1785592⟩⟩, ⟨⟨true,186140⟩,⟨true,184508⟩⟩,
        ⟨⟨false,19407⟩,⟨false,19732⟩⟩, ⟨⟨true,2164⟩,⟨true,2001⟩⟩,
        ⟨⟨false,167⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3374773754097⟩,⟨false,3375655992019⟩⟩, [
        ⟨⟨false,3364827479782⟩,⟨false,3365702204888⟩⟩,
        ⟨⟨true,195794004838⟩,⟨true,195588748995⟩⟩,
        ⟨⟨false,19839285243⟩,⟨false,19871110469⟩⟩, ⟨⟨true,1662867147⟩,⟨true,1658317580⟩⟩,
        ⟨⟨false,178832457⟩,⟨false,179464824⟩⟩, ⟨⟨true,16549383⟩,⟨true,16463039⟩⟩,
        ⟨⟨false,1833041⟩,⟨false,1844744⟩⟩, ⟨⟨true,178199⟩,⟨true,176517⟩⟩,
        ⟨⟨false,19983⟩,⟨false,20358⟩⟩, ⟨⟨true,2102⟩,⟨true,1891⟩⟩,
        ⟨⟨false,153⟩,⟨false,347⟩⟩, ⟨⟨true,116⟩,⟨false,77⟩⟩], [
        ⟨⟨false,3374773754097⟩,⟨false,3375655992019⟩⟩,
        ⟨⟨true,196627109049⟩,⟨true,196420371029⟩⟩,
        ⟨⟨false,19928972514⟩,⟨false,19961032390⟩⟩, ⟨⟨true,1671159576⟩,⟨true,1666575783⟩⟩,
        ⟨⟨false,179752032⟩,⟨false,180389190⟩⟩, ⟨⟨true,16638647⟩,⟨true,16551643⟩⟩,
        ⟨⟨false,1843101⟩,⟨false,1854894⟩⟩, ⟨⟨true,179207⟩,⟨true,177509⟩⟩,
        ⟨⟨false,20097⟩,⟨false,20471⟩⟩, ⟨⟨true,2113⟩,⟨true,1901⟩⟩,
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
        (hz : (⟨⟨false,1086626725888⟩,⟨false,1090921693184⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,1086626725888⟩,⟨false,1090921693184⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z97B1
