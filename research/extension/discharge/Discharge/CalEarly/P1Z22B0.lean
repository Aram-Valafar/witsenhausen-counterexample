import Discharge.CalEarly.P1Z22D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z22B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z22D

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

private def midA : Iv := ⟨⟨false,7184480064809⟩,⟨false,7187741415199⟩⟩
private def halfA : Iv := ⟨⟨false,3665072945461⟩,⟨false,3665112529425⟩⟩
private def midB : Iv := ⟨⟨false,14645183881911⟩,⟨false,14648562786010⟩⟩
private def halfB : Iv := ⟨⟨false,3795630871637⟩,⟨false,3795708841391⟩⟩
private def midDiff : Iv := ⟨⟨true,7460821370814⟩,⟨true,7460703817100⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3705735647125⟩,⟨true,3705673241342⟩⟩,
    ⟨⟨false,128640991672⟩,⟨false,128641082305⟩⟩, ⟨⟨false,431987497⟩,⟨false,432171479⟩⟩,
    ⟨⟨true,20288492⟩,⟨true,20286457⟩⟩, ⟨⟨true,480769⟩,⟨true,480591⟩⟩,
    ⟨⟨false,23921⟩,⟨false,23931⟩⟩, ⟨⟨false,526⟩,⟨false,530⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3705671024458⟩,⟨false,3705737919334⟩⟩,
    ⟨⟨false,129395405806⟩,⟨false,129396105839⟩⟩, ⟨⟨false,816510025⟩,⟨false,816669382⟩⟩,
    ⟨⟨true,15739263⟩,⟨true,15737594⟩⟩, ⟨⟨true,772221⟩,⟨true,772112⟩⟩,
    ⟨⟨false,15025⟩,⟨false,15032⟩⟩, ⟨⟨false,812⟩,⟨false,815⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,931019882164⟩,⟨false,931319430038⟩⟩, [
        ⟨⟨false,927213981309⟩,⟨false,927518769745⟩⟩,
        ⟨⟨true,82508527636⟩,⟨true,82420972192⟩⟩, ⟨⟨false,7581254840⟩,⟨false,7596754677⟩⟩,
        ⟨⟨true,721117340⟩,⟨true,718801469⟩⟩, ⟨⟨false,69953246⟩,⟨false,70273912⟩⟩,
        ⟨⟨true,7001869⟩,⟨true,6959170⟩⟩, ⟨⟨false,705095⟩,⟨false,710676⟩⟩,
        ⟨⟨true,73260⟩,⟨true,72515⟩⟩, ⟨⟨false,7540⟩,⟨false,7663⟩⟩, ⟨⟨true,826⟩,⟨true,774⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,931019882164⟩,⟨false,931319430038⟩⟩,
        ⟨⟨true,82869512424⟩,⟨true,82781694566⟩⟩, ⟨⟨false,7616363802⟩,⟨false,7631936518⟩⟩,
        ⟨⟨true,724622981⟩,⟨true,722294591⟩⟩, ⟨⟨false,70307207⟩,⟨false,70629742⟩⟩,
        ⟨⟨true,7038543⟩,⟨true,6995587⟩⟩, ⟨⟨false,708890⟩,⟨false,714505⟩⟩,
        ⟨⟨true,73666⟩,⟨true,72918⟩⟩, ⟨⟨false,7581⟩,⟨false,7706⟩⟩, ⟨⟨true,831⟩,⟨true,778⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1606046602930⟩,⟨false,1606426571654⟩⟩, [
        ⟨⟨false,1601813866968⟩,⟨false,1602199531176⟩⟩,
        ⟨⟨true,103705282260⟩,⟨true,103566475223⟩⟩, ⟨⟨false,8431677326⟩,⟨false,8451857604⟩⟩,
        ⟨⟨true,759451347⟩,⟨true,756794971⟩⟩, ⟨⟨false,71751590⟩,⟨false,72096114⟩⟩,
        ⟨⟨true,7091821⟩,⟨true,7047448⟩⟩, ⟨⟨false,709521⟩,⟨false,715256⟩⟩,
        ⟨⟨true,73520⟩,⟨true,72726⟩⟩, ⟨⟨false,7533⟩,⟨false,7704⟩⟩, ⟨⟨true,858⟩,⟨true,758⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1606046602930⟩,⟨false,1606426571654⟩⟩,
        ⟨⟨true,104085391216⟩,⟨true,103946259396⟩⟩, ⟨⟨false,8467688650⟩,⟨false,8487948477⟩⟩,
        ⟨⟨true,763001847⟩,⟨true,760332407⟩⟩, ⟨⟨false,72107783⟩,⟨false,72454217⟩⟩,
        ⟨⟨true,7128613⟩,⟨true,7083982⟩⟩, ⟨⟨false,713322⟩,⟨false,719088⟩⟩,
        ⟨⟨true,73927⟩,⟨true,73129⟩⟩, ⟨⟨false,7574⟩,⟨false,7747⟩⟩, ⟨⟨true,863⟩,⟨true,762⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2044394675301⟩,⟨false,2044834472587⟩⟩, [
        ⟨⟨false,2039945190999⟩,⟨false,2040391066569⟩⟩,
        ⟨⟨true,92077083600⟩,⟨true,91903974698⟩⟩, ⟨⟨false,8863578195⟩,⟨false,8885762834⟩⟩,
        ⟨⟨true,741099013⟩,⟨true,738301784⟩⟩, ⟨⟨false,72590185⟩,⟨false,72944434⟩⟩,
        ⟨⟨true,7051746⟩,⟨true,7006682⟩⟩, ⟨⟨false,711478⟩,⟨false,717296⟩⟩,
        ⟨⟨true,73440⟩,⟨true,72598⟩⟩, ⟨⟨false,7520⟩,⟨false,7739⟩⟩, ⟨⟨true,874⟩,⟨true,726⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2044394675301⟩,⟨false,2044834472587⟩⟩,
        ⟨⟨true,92447955791⟩,⟨true,92274562815⟩⟩, ⟨⟨false,8900010493⟩,⟨false,8922276685⟩⟩,
        ⟨⟨true,744629382⟩,⟨true,741818912⟩⟩, ⟨⟨false,72947372⟩,⟨false,73303544⟩⟩,
        ⟨⟨true,7088488⟩,⟨true,7043163⟩⟩, ⟨⟨false,715284⟩,⟨false,721130⟩⟩,
        ⟨⟨true,73847⟩,⟨true,73001⟩⟩, ⟨⟨false,7561⟩,⟨false,7782⟩⟩, ⟨⟨true,879⟩,⟨true,730⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2299341750177⟩,⟨false,2299878282662⟩⟩, [
        ⟨⟨false,2293938122351⟩,⟨false,2294481817198⟩⟩,
        ⟨⟨true,70521469245⟩,⟨true,70322857659⟩⟩, ⟨⟨false,10764962254⟩,⟨false,10790554943⟩⟩,
        ⟨⟨true,567272326⟩,⟨true,564044810⟩⟩, ⟨⟨false,88995075⟩,⟨false,89408735⟩⟩,
        ⟨⟨true,5460122⟩,⟨true,5407095⟩⟩, ⟨⟨false,869547⟩,⟨false,876434⟩⟩,
        ⟨⟨true,57442⟩,⟨true,56437⟩⟩, ⟨⟨false,9150⟩,⟨false,9424⟩⟩, ⟨⟨true,727⟩,⟨true,530⟩⟩,
        ⟨⟨false,27⟩,⟨false,220⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2299341750177⟩,⟨false,2299878282662⟩⟩,
        ⟨⟨true,70805098426⟩,⟨true,70606247491⟩⟩, ⟨⟨false,10809633463⟩,⟨false,10835304183⟩⟩,
        ⟨⟨true,570003476⟩,⟨true,566761528⟩⟩, ⟨⟨false,89431630⟩,⟨false,89847497⟩⟩,
        ⟨⟨true,5488820⟩,⟨true,5435495⟩⟩, ⟨⟨false,874183⟩,⟨false,881102⟩⟩,
        ⟨⟨true,57764⟩,⟨true,56753⟩⟩, ⟨⟨false,9199⟩,⟨false,9477⟩⟩, ⟨⟨true,730⟩,⟨true,532⟩⟩,
        ⟨⟨false,28⟩,⟨false,221⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1943835330536⟩,⟨false,1944814070588⟩⟩, [
        ⟨⟨false,1935424828203⟩,⟨false,1936403594267⟩⟩,
        ⟨⟨true,177563204428⟩,⟨true,177298188412⟩⟩,
        ⟨⟨false,16757840230⟩,⟨false,16802889960⟩⟩, ⟨⟨true,1634105265⟩,⟨true,1627480107⟩⟩,
        ⟨⟨false,161732190⟩,⟨false,162644176⟩⟩, ⟨⟨true,16504708⟩,⟨true,16383490⟩⟩,
        ⟨⟨false,1686195⟩,⟨false,1702004⟩⟩, ⟨⟨true,177881⟩,⟨true,175824⟩⟩,
        ⟨⟨false,18516⟩,⟨false,18814⟩⟩, ⟨⟨true,2027⟩,⟨true,1949⟩⟩,
        ⟨⟨false,188⟩,⟨false,240⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1943835330536⟩,⟨false,1944814070588⟩⟩,
        ⟨⟨true,178381221911⟩,⟨true,178115080940⟩⟩,
        ⟨⟨false,16839027979⟩,⟨false,16884314532⟩⟩, ⟨⟨true,1642368464⟩,⟨true,1635705280⟩⟩,
        ⟨⟨false,162578827⟩,⟨false,163496312⟩⟩, ⟨⟨true,16593762⟩,⟨true,16471784⟩⟩,
        ⟨⟨false,1695505⟩,⟨false,1711414⟩⟩, ⟨⟨true,178885⟩,⟨true,176810⟩⟩,
        ⟨⟨false,18624⟩,⟨false,18920⟩⟩, ⟨⟨true,2038⟩,⟨true,1964⟩⟩,
        ⟨⟨false,190⟩,⟨false,241⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2823677250254⟩,⟨false,2824952994503⟩⟩, [
        ⟨⟨false,2814633079553⟩,⟨false,2815908655521⟩⟩,
        ⟨⟨true,207664740975⟩,⟨true,207305602715⟩⟩,
        ⟨⟨false,18020536962⟩,⟨false,18073834452⟩⟩, ⟨⟨true,1692894257⟩,⟨true,1685662319⟩⟩,
        ⟨⟨false,164552588⟩,⟨false,165507446⟩⟩, ⟨⟨true,16648932⟩,⟨true,16524721⟩⟩,
        ⟨⟨false,1693416⟩,⟨false,1709461⟩⟩, ⟨⟨true,178295⟩,⟨true,176182⟩⟩,
        ⟨⟨false,18517⟩,⟨false,18863⟩⟩, ⟨⟨true,2059⟩,⟨true,1933⟩⟩,
        ⟨⟨false,172⟩,⟨false,272⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2823677250254⟩,⟨false,2824952994503⟩⟩,
        ⟨⟨true,208512080927⟩,⟨true,208151693948⟩⟩,
        ⟨⟨false,18103140351⟩,⟨false,18156687042⟩⟩, ⟨⟨true,1701229367⟩,⟨true,1693958404⟩⟩,
        ⟨⟨false,165402857⟩,⟨false,166363292⟩⟩, ⟨⟨true,16738181⟩,⟨true,16613205⟩⟩,
        ⟨⟨false,1702734⟩,⟨false,1718882⟩⟩, ⟨⟨true,179300⟩,⟨true,177168⟩⟩,
        ⟨⟨false,18625⟩,⟨false,18969⟩⟩, ⟨⟨true,2070⟩,⟨true,1948⟩⟩,
        ⟨⟨false,174⟩,⟨false,273⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3177544984069⟩,⟨false,3178953895736⟩⟩, [
        ⟨⟨false,3168349280473⟩,⟨false,3169758449927⟩⟩,
        ⟨⟨true,199171853059⟩,⟨true,198778373818⟩⟩,
        ⟨⟨false,18322246532⟩,⟨false,18377122153⟩⟩, ⟨⟨true,1680403973⟩,⟨true,1673075130⟩⟩,
        ⟨⟨false,165113805⟩,⟨false,166075217⟩⟩, ⟨⟨true,16622421⟩,⟨true,16497735⟩⟩,
        ⟨⟨false,1694695⟩,⟨false,1710809⟩⟩, ⟨⟨true,178249⟩,⟨true,176088⟩⟩,
        ⟨⟨false,18502⟩,⟨false,18896⟩⟩, ⟨⟨true,2075⟩,⟨true,1901⟩⟩,
        ⟨⟨false,156⟩,⟨false,304⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3177544984069⟩,⟨false,3178953895736⟩⟩,
        ⟨⟨true,200012907631⟩,⟨true,199618205039⟩⟩,
        ⟨⟨false,18405132569⟩,⟨false,18460256918⟩⟩, ⟨⟨true,1688725746⟩,⟨true,1681357791⟩⟩,
        ⟨⟨false,165964727⟩,⟨false,166931723⟩⟩, ⟨⟨true,16711638⟩,⟨true,16586188⟩⟩,
        ⟨⟨false,1704014⟩,⟨false,1720231⟩⟩, ⟨⟨true,179254⟩,⟨true,177074⟩⟩,
        ⟨⟨false,18610⟩,⟨false,19002⟩⟩, ⟨⟨true,2086⟩,⟨true,1916⟩⟩,
        ⟨⟨false,158⟩,⟨false,305⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3304003274476⟩,⟨false,3305499825081⟩⟩, [
        ⟨⟨false,3294354463671⟩,⟨false,3295851922798⟩⟩,
        ⟨⟨true,188715935590⟩,⟨true,188308971386⟩⟩,
        ⟨⟨false,19224933454⟩,⟨false,19281789805⟩⟩, ⟨⟨true,1599434715⟩,⟨true,1591876041⟩⟩,
        ⟨⟨false,172634623⟩,⟨false,173623591⟩⟩, ⟨⟨true,15902036⟩,⟨true,15773760⟩⟩,
        ⟨⟨false,1765540⟩,⟨false,1782146⟩⟩, ⟨⟨true,171139⟩,⟨true,168885⟩⟩,
        ⟨⟨false,19210⟩,⟨false,19657⟩⟩, ⟨⟨true,2022⟩,⟨true,1799⟩⟩,
        ⟨⟨false,144⟩,⟨false,340⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3304003274476⟩,⟨false,3305499825081⟩⟩,
        ⟨⟨true,189516351636⟩,⟨true,189108176172⟩⟩,
        ⟨⟨false,19311595606⟩,⟨false,19368700843⟩⟩, ⟨⟨true,1607394577⟩,⟨true,1599796642⟩⟩,
        ⟨⟨false,173521146⟩,⟨false,174515768⟩⟩, ⟨⟨true,15987670⟩,⟨true,15858618⟩⟩,
        ⟨⟨false,1775226⟩,⟨false,1791937⟩⟩, ⟨⟨true,172105⟩,⟨true,169833⟩⟩,
        ⟨⟨false,19321⟩,⟨false,19766⟩⟩, ⟨⟨true,2032⟩,⟨true,1814⟩⟩,
        ⟨⟨false,146⟩,⟨false,341⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨true,549755813888⟩,⟨true,532575944704⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,549755813888⟩,⟨true,532575944704⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z22B0
