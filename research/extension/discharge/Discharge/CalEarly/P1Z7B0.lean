import Discharge.CalEarly.P1Z7D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z7B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z7D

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

private def midA : Iv := ⟨⟨false,7103012208193⟩,⟨false,7104643320619⟩⟩
private def halfA : Iv := ⟨⟨false,3664116566923⟩,⟨false,3664136579325⟩⟩
private def midB : Iv := ⟨⟨false,14560841320054⟩,⟨false,14562531635134⟩⟩
private def halfB : Iv := ⟨⟨false,3793712544934⟩,⟨false,3793751735194⟩⟩
private def midDiff : Iv := ⟨⟨true,7457888314516⟩,⟨true,7457829111858⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3704150287518⟩,⟨true,3704119303795⟩⟩,
    ⟨⟨false,128638998496⟩,⟨false,128639045665⟩⟩, ⟨⟨false,427384165⟩,⟨false,427476315⟩⟩,
    ⟨⟨true,20338481⟩,⟨true,20337455⟩⟩, ⟨⟨true,476358⟩,⟨true,476265⟩⟩,
    ⟨⟨false,24035⟩,⟨false,24042⟩⟩, ⟨⟨false,521⟩,⟨false,525⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3704117270299⟩,⟨false,3704152334857⟩⟩,
    ⟨⟨false,129378613707⟩,⟨false,129378968450⟩⟩, ⟨⟨false,812524100⟩,⟨false,812603870⟩⟩,
    ⟨⟨true,15780985⟩,⟨true,15780140⟩⟩, ⟨⟨true,769586⟩,⟨true,769530⟩⟩,
    ⟨⟨false,15097⟩,⟨false,15103⟩⟩, ⟨⟨false,809⟩,⟨false,813⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,923952967658⟩,⟨false,924108555311⟩⟩, [
        ⟨⟨false,920177907359⟩,⟨false,920336952825⟩⟩,
        ⟨⟨true,81846742137⟩,⟨true,81799728968⟩⟩, ⟨⟨false,7524548317⟩,⟨false,7533942643⟩⟩,
        ⟨⟨true,715000730⟩,⟨true,713478048⟩⟩, ⟨⟨false,69441812⟩,⟨false,69665189⟩⟩,
        ⟨⟨true,6940173⟩,⟨true,6909109⟩⟩, ⟨⟨false,700120⟩,⟨false,704328⟩⟩,
        ⟨⟨true,72598⟩,⟨true,72016⟩⟩, ⟨⟨false,7486⟩,⟨false,7595⟩⟩, ⟨⟨true,819⟩,⟨true,769⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩], [
        ⟨⟨false,923952967658⟩,⟨false,924108555311⟩⟩,
        ⟨⟨true,82204881582⟩,⟨true,82157562991⟩⟩, ⟨⟨false,7559380006⟩,⟨false,7568840311⟩⟩,
        ⟨⟨true,718477498⟩,⟨true,716944033⟩⟩, ⟨⟨false,69793074⟩,⟨false,70018038⟩⟩,
        ⟨⟨true,6976535⟩,⟨true,6945253⟩⟩, ⟨⟨false,703888⟩,⟨false,708125⟩⟩,
        ⟨⟨true,72997⟩,⟨true,72417⟩⟩, ⟨⟨false,7529⟩,⟨false,7638⟩⟩, ⟨⟨true,824⟩,⟨true,774⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1597178254167⟩,⟨false,1597377137647⟩⟩, [
        ⟨⟨false,1592978005465⟩,⟨false,1593180351850⟩⟩,
        ⟨⟨true,102966526650⟩,⟨true,102889327237⟩⟩, ⟨⟨false,8372778788⟩,⟨false,8385553188⟩⟩,
        ⟨⟨true,753166951⟩,⟨true,751381793⟩⟩, ⟨⟨false,71236433⟩,⟨false,71479028⟩⟩,
        ⟨⟨true,7029693⟩,⟨true,6997236⟩⟩, ⟨⟨false,704540⟩,⟨false,708883⟩⟩,
        ⟨⟨true,72857⟩,⟨true,72226⟩⟩, ⟨⟨false,7479⟩,⟨false,7636⟩⟩, ⟨⟨true,851⟩,⟨true,753⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1597178254167⟩,⟨false,1597377137647⟩⟩,
        ⟨⟨true,103343730867⟩,⟨true,103266153670⟩⟩, ⟨⟨false,8408509880⟩,⟨false,8421356805⟩⟩,
        ⟨⟨true,756688419⟩,⟨true,754891962⟩⟩, ⟨⟨false,71589922⟩,⟨false,71834141⟩⟩,
        ⟨⟨true,7066175⟩,⟨true,7033494⟩⟩, ⟨⟨false,708315⟩,⟨false,712685⟩⟩,
        ⟨⟨true,73256⟩,⟨true,72628⟩⟩, ⟨⟨false,7522⟩,⟨false,7679⟩⟩, ⟨⟨true,856⟩,⟨true,758⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2036570239425⟩,⟨false,2036807871916⟩⟩, [
        ⟨⟨false,2032152724124⟩,⟨false,2032393882766⟩⟩,
        ⟨⟨true,91298257832⟩,⟨true,91200105543⟩⟩, ⟨⟨false,8806382113⟩,⟨false,8820466635⟩⟩,
        ⟨⟨true,734736558⟩,⟨true,732848868⟩⟩, ⟨⟨false,72078776⟩,⟨false,72328938⟩⟩,
        ⟨⟨true,6989433⟩,⟨true,6956406⟩⟩, ⟨⟨false,706507⟩,⟨false,710925⟩⟩,
        ⟨⟨true,72777⟩,⟨true,72098⟩⟩, ⟨⟨false,7466⟩,⟨false,7671⟩⟩, ⟨⟨true,867⟩,⟨true,721⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2036570239425⟩,⟨false,2036807871916⟩⟩,
        ⟨⟨true,91666198446⟩,⟨true,91567703789⟩⟩, ⟨⟨false,8842535532⟩,⟨false,8856694557⟩⟩,
        ⟨⟨true,738237822⟩,⟨true,736338669⟩⟩, ⟨⟨false,72433261⟩,⟨false,72685062⟩⟩,
        ⟨⟨true,7025864⟩,⟨true,6992613⟩⟩, ⟨⟨false,710285⟩,⟨false,714729⟩⟩,
        ⟨⟨true,73176⟩,⟨true,72500⟩⟩, ⟨⟨false,7509⟩,⟨false,7714⟩⟩, ⟨⟨true,872⟩,⟨true,726⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2293447262127⟩,⟨false,2293743782282⟩⟩, [
        ⟨⟨false,2288068492737⟩,⟨false,2288369159338⟩⟩,
        ⟨⟨true,69573467165⟩,⟨true,69460362112⟩⟩, ⟨⟨false,10723186404⟩,⟨false,10739143246⟩⟩,
        ⟨⟨true,559460123⟩,⟨true,557332846⟩⟩, ⟨⟨false,88623721⟩,⟨false,88910860⟩⟩,
        ⟨⟨true,5383956⟩,⟨true,5345561⟩⟩, ⟨⟨false,865974⟩,⟨false,871165⟩⟩,
        ⟨⟨true,56637⟩,⟨true,55829⟩⟩, ⟨⟨false,9111⟩,⟨false,9368⟩⟩, ⟨⟨true,718⟩,⟨true,522⟩⟩,
        ⟨⟨false,27⟩,⟨false,221⟩⟩, ⟨⟨true,101⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2293447262127⟩,⟨false,2293743782282⟩⟩,
        ⟨⟨true,69853492108⟩,⟨true,69740077111⟩⟩, ⟨⟨false,10767644058⟩,⟨false,10783670396⟩⟩,
        ⟨⟨true,562155746⟩,⟨true,560016074⟩⟩, ⟨⟨false,89058230⟩,⟨false,89347234⟩⟩,
        ⟨⟨true,5412280⟩,⟨true,5373627⟩⟩, ⟨⟨false,870590⟩,⟨false,875807⟩⟩,
        ⟨⟨true,56949⟩,⟨true,56142⟩⟩, ⟨⟨false,9163⟩,⟨false,9418⟩⟩, ⟨⟨true,722⟩,⟨true,526⟩⟩,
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
    ⟨true, ⟨⟨false,1926744382747⟩,⟨false,1927361489012⟩⟩, [
        ⟨⟨false,1918419304260⟩,⟨false,1919032946457⟩⟩,
        ⟨⟨true,175842762917⟩,⟨true,175670361624⟩⟩,
        ⟨⟨false,16597951210⟩,⟨false,16628938472⟩⟩, ⟨⟨true,1616190009⟩,⟨true,1611426466⟩⟩,
        ⟨⟨false,160090313⟩,⟨false,160769245⟩⟩, ⟨⟨true,16305775⟩,⟨true,16212969⟩⟩,
        ⟨⟨false,1668260⟩,⟨false,1680650⟩⟩, ⟨⟨true,175569⟩,⟨true,173914⟩⟩,
        ⟨⟨false,18313⟩,⟨false,18559⟩⟩, ⟨⟨true,1996⟩,⟨true,1927⟩⟩,
        ⟨⟨false,186⟩,⟨false,237⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1926744382747⟩,⟨false,1927361489012⟩⟩,
        ⟨⟨true,176652298340⟩,⟨true,176478706283⟩⟩,
        ⟨⟨false,16678267109⟩,⟨false,16709471692⟩⟩, ⟨⟨true,1624358324⟩,⟨true,1619561285⟩⟩,
        ⟨⟨false,160927457⟩,⟨false,161611173⟩⟩, ⟨⟨true,16393723⟩,⟨true,16300258⟩⟩,
        ⟨⟨false,1677463⟩,⟨false,1689939⟩⟩, ⟨⟨true,176557⟩,⟨true,174893⟩⟩,
        ⟨⟨false,18418⟩,⟨false,18665⟩⟩, ⟨⟨true,2009⟩,⟨true,1939⟩⟩,
        ⟨⟨false,187⟩,⟨false,239⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2803726114763⟩,⟨false,2804578525653⟩⟩, [
        ⟨⟨false,2794771267222⟩,⟨false,2795619212175⟩⟩,
        ⟨⟨true,205788905461⟩,⟨true,205550998626⟩⟩,
        ⟨⟨false,17854618182⟩,⟨false,17891939692⟩⟩, ⟨⟨true,1674558261⟩,⟨true,1669308178⟩⟩,
        ⟨⟨false,162895275⟩,⟨false,163609671⟩⟩, ⟨⟨true,16448738⟩,⟨true,16353390⟩⟩,
        ⟨⟨false,1675435⟩,⟨false,1688038⟩⟩, ⟨⟨true,175979⟩,⟨true,174270⟩⟩,
        ⟨⟨false,18314⟩,⟨false,18608⟩⟩, ⟨⟨true,2028⟩,⟨true,1911⟩⟩,
        ⟨⟨false,170⟩,⟨false,269⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2803726114763⟩,⟨false,2804578525653⟩⟩,
        ⟨⟨true,206627590229⟩,⟨true,206388354323⟩⟩,
        ⟨⟨false,17936340264⟩,⟨false,17973891240⟩⟩, ⟨⟨true,1682797937⟩,⟨true,1677513422⟩⟩,
        ⟨⟨false,163736026⟩,⟨false,164455277⟩⟩, ⟨⟨true,16536880⟩,⟨true,16440868⟩⟩,
        ⟨⟨false,1684647⟩,⟨false,1697337⟩⟩, ⟨⟨true,176967⟩,⟨true,175250⟩⟩,
        ⟨⟨false,18419⟩,⟨false,18714⟩⟩, ⟨⟨true,2041⟩,⟨true,1923⟩⟩,
        ⟨⟨false,171⟩,⟨false,271⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3158475240130⟩,⟨false,3159442462376⟩⟩, [
        ⟨⟨false,3149368236720⟩,⟨false,3150331183452⟩⟩,
        ⟨⟨true,197254823013⟩,⟨true,196993485955⟩⟩,
        ⟨⟨false,18158067947⟩,⟨false,18196448673⟩⟩, ⟨⟨true,1661986869⟩,⟨true,1656667157⟩⟩,
        ⟨⟨false,163460487⟩,⟨false,164179943⟩⟩, ⟨⟨true,16422023⟩,⟨true,16326289⟩⟩,
        ⟨⟨false,1676726⟩,⟨false,1689393⟩⟩, ⟨⟨true,175933⟩,⟨true,174176⟩⟩,
        ⟨⟨false,18299⟩,⟨false,18641⟩⟩, ⟨⟨true,2044⟩,⟨true,1879⟩⟩,
        ⟨⟨false,154⟩,⟨false,301⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3158475240130⟩,⟨false,3159442462376⟩⟩,
        ⟨⟨true,198087190492⟩,⟨true,197824546018⟩⟩,
        ⟨⟨false,18240074315⟩,⟨false,18278684002⟩⟩, ⟨⟨true,1670213130⟩,⟨true,1664858894⟩⟩,
        ⟨⟨false,164301896⟩,⟨false,165026209⟩⟩, ⟨⟨true,16510131⟩,⟨true,16413731⟩⟩,
        ⟨⟨false,1685940⟩,⟨false,1698693⟩⟩, ⟨⟨true,176921⟩,⟨true,175155⟩⟩,
        ⟨⟨false,18404⟩,⟨false,18747⟩⟩, ⟨⟨true,2057⟩,⟨true,1891⟩⟩,
        ⟨⟨false,155⟩,⟨false,303⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3286002587402⟩,⟨false,3287036504724⟩⟩, [
        ⟨⟨false,3276438465255⟩,⟨false,3277468535894⟩⟩,
        ⟨⟨true,186704689082⟩,⟨true,186435304648⟩⟩,
        ⟨⟨false,19069364845⟩,⟨false,19108959307⟩⟩, ⟨⟨true,1580206402⟩,⟨true,1574750451⟩⟩,
        ⟨⟨false,171059863⟩,⟨false,171796069⟩⟩, ⟨⟨true,15693840⟩,⟨true,15595743⟩⟩,
        ⟨⟨false,1748362⟩,⟨false,1761380⟩⟩, ⟨⟨true,168741⟩,⟨true,166907⟩⟩,
        ⟨⟨false,19016⟩,⟨false,19409⟩⟩, ⟨⟨true,1990⟩,⟨true,1777⟩⟩,
        ⟨⟨false,142⟩,⟨false,337⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3286002587402⟩,⟨false,3287036504724⟩⟩,
        ⟨⟨true,187496037665⟩,⟨true,187225352394⟩⟩,
        ⟨⟨false,19155184374⟩,⟨false,19195007211⟩⟩, ⟨⟨true,1588067062⟩,⟨true,1582576618⟩⟩,
        ⟨⟨false,171937246⟩,⟨false,172678358⟩⟩, ⟨⟨true,15778329⟩,⟨true,15679552⟩⟩,
        ⟨⟨false,1757948⟩,⟨false,1771056⟩⟩, ⟨⟨true,169690⟩,⟨true,167848⟩⟩,
        ⟨⟨false,19125⟩,⟨false,19518⟩⟩, ⟨⟨true,2003⟩,⟨true,1789⟩⟩,
        ⟨⟨false,143⟩,⟨false,339⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨true,979252543488⟩,⟨true,970662608896⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,979252543488⟩,⟨true,970662608896⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z7B0
