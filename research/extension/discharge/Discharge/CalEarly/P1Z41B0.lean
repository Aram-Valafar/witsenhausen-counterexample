import Discharge.CalEarly.P1Z41D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z41B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z41D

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

private def midA : Iv := ⟨⟨false,7308353915352⟩,⟨false,7311614400060⟩⟩
private def halfA : Iv := ⟨⟨false,3666548170633⟩,⟨false,3666587318244⟩⟩
private def midB : Iv := ⟨⟨false,14773468869439⟩,⟨false,14776846065698⟩⟩
private def halfB : Iv := ⟨⟨false,3798566783450⟩,⟨false,3798644347399⟩⟩
private def midDiff : Iv := ⟨⟨true,7465231665641⟩,⟨true,7465114954085⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3708118717648⟩,⟨true,3708055172479⟩⟩,
    ⟨⟨false,128644193695⟩,⟨false,128644280736⟩⟩, ⟨⟨false,438969844⟩,⟨false,439153519⟩⟩,
    ⟨⟨true,20212018⟩,⟨true,20209992⟩⟩, ⟨⟨true,487280⟩,⟨true,487103⟩⟩,
    ⟨⟨false,23749⟩,⟨false,23757⟩⟩, ⟨⟨false,532⟩,⟨false,536⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3708055478101⟩,⟨false,3708118467337⟩⟩,
    ⟨⟨false,129421386636⟩,⟨false,129422077355⟩⟩, ⟨⟨false,822560360⟩,⟨false,822719546⟩⟩,
    ⟨⟨true,15676529⟩,⟨true,15674876⟩⟩, ⟨⟨true,776136⟩,⟨true,776028⟩⟩,
    ⟨⟨false,14920⟩,⟨false,14927⟩⟩, ⟨⟨false,817⟩,⟨false,821⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,941882985066⟩,⟨false,942185015332⟩⟩, [
        ⟨⟨false,938029625563⟩,⟨false,938337073095⟩⟩,
        ⟨⟨true,83505998772⟩,⟨true,83416047550⟩⟩, ⟨⟨false,7675556627⟩,⟨false,7691476017⟩⟩,
        ⟨⟨true,730345316⟩,⟨true,727969084⟩⟩, ⟨⟨false,70863910⟩,⟨false,71192640⟩⟩,
        ⟨⟨true,7095010⟩,⟨true,7051275⟩⟩, ⟨⟨false,714551⟩,⟨false,720262⟩⟩,
        ⟨⟨true,74261⟩,⟨true,73498⟩⟩, ⟨⟨false,7642⟩,⟨false,7766⟩⟩, ⟨⟨true,836⟩,⟨true,784⟩⟩,
        ⟨⟨false,63⟩,⟨false,113⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,941882985066⟩,⟨false,942185015332⟩⟩,
        ⟨⟨true,83871595389⟩,⟨true,83781379070⟩⟩, ⟨⟨false,7711123457⟩,⟨false,7727117068⟩⟩,
        ⟨⟨true,733897526⟩,⟨true,731508513⟩⟩, ⟨⟨false,71222627⟩,⟨false,71553258⟩⟩,
        ⟨⟨true,7132183⟩,⟨true,7088187⟩⟩, ⟨⟨false,718396⟩,⟨false,724144⟩⟩,
        ⟨⟨true,74669⟩,⟨true,73903⟩⟩, ⟨⟨false,7685⟩,⟨false,7812⟩⟩, ⟨⟨true,841⟩,⟨true,789⟩⟩,
        ⟨⟨false,64⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1619663336545⟩,⟨false,1620047391577⟩⟩, [
        ⟨⟨false,1615380619046⟩,⟨false,1615770382503⟩⟩,
        ⟨⟨true,104818289679⟩,⟨true,104675930564⟩⟩, ⟨⟨false,8531144237⟩,⟨false,8551826734⟩⟩,
        ⟨⟨true,768931659⟩,⟨true,766209371⟩⟩, ⟨⟨false,72674477⟩,⟨false,73027433⟩⟩,
        ⟨⟨true,7185604⟩,⟨true,7140177⟩⟩, ⟨⟨false,719008⟩,⟨false,724874⟩⟩,
        ⟨⟨true,74522⟩,⟨true,73710⟩⟩, ⟨⟨false,7635⟩,⟨false,7807⟩⟩, ⟨⟨true,868⟩,⟨true,768⟩⟩,
        ⟨⟨false,47⟩,⟨false,145⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1619663336545⟩,⟨false,1620047391577⟩⟩,
        ⟨⟨true,105203135617⟩,⟨true,105060448446⟩⟩, ⟨⟨false,8567619584⟩,⟨false,8588383079⟩⟩,
        ⟨⟨true,772529049⟩,⟨true,769793426⟩⟩, ⟨⟨false,73035442⟩,⟨false,73390341⟩⟩,
        ⟨⟨true,7222894⟩,⟨true,7177205⟩⟩, ⟨⟨false,722861⟩,⟨false,728762⟩⟩,
        ⟨⟨true,74930⟩,⟨true,74116⟩⟩, ⟨⟨false,7678⟩,⟨false,7853⟩⟩, ⟨⟨true,873⟩,⟨true,773⟩⟩,
        ⟨⟨false,48⟩,⟨false,146⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2056460078141⟩,⟨false,2056904788926⟩⟩, [
        ⟨⟨false,2051961868865⟩,⟨false,2052412683533⟩⟩,
        ⟨⟨true,93249653824⟩,⟨true,93072559012⟩⟩, ⟨⟨false,8960515288⟩,⟨false,8983212997⟩⟩,
        ⟨⟨true,750695251⟩,⟨true,747831759⟩⟩, ⟨⟨false,73507511⟩,⟨false,73870198⟩⟩,
        ⟨⟨true,7145807⟩,⟨true,7099684⟩⟩, ⟨⟨false,720952⟩,⟨false,726902⟩⟩,
        ⟨⟨true,74443⟩,⟨true,73582⟩⟩, ⟨⟨false,7622⟩,⟨false,7842⟩⟩, ⟨⟨true,884⟩,⟨true,736⟩⟩,
        ⟨⟨false,31⟩,⟨false,177⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2056460078141⟩,⟨false,2056904788926⟩⟩,
        ⟨⟨true,93625320959⟩,⟨true,93447938692⟩⟩, ⟨⟨false,8997408840⟩,⟨false,9020189526⟩⟩,
        ⟨⟨true,754272642⟩,⟨true,751395644⟩⟩, ⟨⟨false,73869461⟩,⟨false,74234106⟩⟩,
        ⟨⟨true,7183047⟩,⟨true,7136661⟩⟩, ⟨⟨false,724807⟩,⟨false,730792⟩⟩,
        ⟨⟨true,74851⟩,⟨true,73988⟩⟩, ⟨⟨false,7665⟩,⟨false,7888⟩⟩, ⟨⟨true,889⟩,⟨true,741⟩⟩,
        ⟨⟨false,32⟩,⟨false,178⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2308555093346⟩,⟨false,2309096218986⟩⟩, [
        ⟨⟨false,2303114140688⟩,⟨false,2303662467795⟩⟩,
        ⟨⟨true,71943899892⟩,⟨true,71741313082⟩⟩, ⟨⟨false,10839131122⟩,⟨false,10865249301⟩⟩,
        ⟨⟨true,579008575⟩,⟨true,575714475⟩⟩, ⟨⟨false,89705716⟩,⟨false,90127686⟩⟩,
        ⟨⟨true,5574612⟩,⟨true,5520563⟩⟩, ⟨⟨false,876965⟩,⟨false,883979⟩⟩,
        ⟨⟨true,58657⟩,⟨true,57635⟩⟩, ⟨⟨false,9229⟩,⟨false,9504⟩⟩, ⟨⟨true,738⟩,⟨true,542⟩⟩,
        ⟨⟨false,27⟩,⟨false,222⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2308555093346⟩,⟨false,2309096218986⟩⟩,
        ⟨⟨true,72233396512⟩,⟨true,72030566952⟩⟩, ⟨⟨false,10884159898⟩,⟨false,10910357640⟩⟩,
        ⟨⟨true,581796991⟩,⟨true,578488206⟩⟩, ⟨⟨false,90145997⟩,⟨false,90570212⟩⟩,
        ⟨⟨true,5603917⟩,⟨true,5549561⟩⟩, ⟨⟨false,881636⟩,⟨false,888688⟩⟩,
        ⟨⟨true,58979⟩,⟨true,57951⟩⟩, ⟨⟨false,9280⟩,⟨false,9560⟩⟩, ⟨⟨true,743⟩,⟨true,546⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1970177986533⟩,⟨false,1971178880602⟩⟩, [
        ⟨⟨false,1961643784822⟩,⟨false,1962643974989⟩⟩,
        ⟨⟨true,180077499024⟩,⟨true,179814410438⟩⟩,
        ⟨⟨false,17005552174⟩,⟨false,17050157310⟩⟩, ⟨⟨true,1658968858⟩,⟨true,1652403015⟩⟩,
        ⟨⟨false,164286076⟩,⟨false,165191424⟩⟩, ⟨⟨true,16769772⟩,⟨true,16649210⟩⟩,
        ⟨⟨false,1714194⟩,⟨false,1729948⟩⟩, ⟨⟨true,180861⟩,⟨true,178803⟩⟩,
        ⟨⟨false,18841⟩,⟨false,19135⟩⟩, ⟨⟨true,2061⟩,⟨true,1986⟩⟩,
        ⟨⟨false,193⟩,⟨false,243⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1970177986533⟩,⟨false,1971178880602⟩⟩,
        ⟨⟨true,180908025411⟩,⟨true,180643753872⟩⟩,
        ⟨⟨false,17088016237⟩,⟨false,17132863149⟩⟩, ⟨⟨true,1667365361⟩,⟨true,1660761025⟩⟩,
        ⟨⟨false,165146710⟩,⟨false,166057613⟩⟩, ⟨⟨true,16860319⟩,⟨true,16739000⟩⟩,
        ⟨⟨false,1723665⟩,⟨false,1739516⟩⟩, ⟨⟨true,181884⟩,⟨true,179808⟩⟩,
        ⟨⟨false,18945⟩,⟨false,19244⟩⟩, ⟨⟨true,2072⟩,⟨true,1997⟩⟩,
        ⟨⟨false,194⟩,⟨false,245⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2854400084855⟩,⟨false,2855704041299⟩⟩, [
        ⟨⟨false,2845227604952⟩,⟨false,2846530543744⟩⟩,
        ⟨⟨true,210373365463⟩,⟨true,210018346982⟩⟩,
        ⟨⟨false,18277649123⟩,⟨false,18330367662⟩⟩, ⟨⟨true,1718221330⟩,⟨true,1711056177⟩⟩,
        ⟨⟨false,167130802⟩,⟨false,168078621⟩⟩, ⟨⟨true,16915261⟩,⟨true,16791727⟩⟩,
        ⟨⟨false,1721483⟩,⟨false,1737474⟩⟩, ⟨⟨true,181278⟩,⟨true,179166⟩⟩,
        ⟨⟨false,18842⟩,⟨false,19184⟩⟩, ⟨⟨true,2093⟩,⟨true,1970⟩⟩,
        ⟨⟨false,177⟩,⟨false,275⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2854400084855⟩,⟨false,2855704041299⟩⟩,
        ⟨⟨true,211233450016⟩,⟨true,210877120972⟩⟩,
        ⟨⟨false,18361540825⟩,⟨false,18414513663⟩⟩, ⟨⟨true,1726690385⟩,⟨true,1719485737⟩⟩,
        ⟨⟨false,167995101⟩,⟨false,168948554⟩⟩, ⟨⟨true,17006004⟩,⟨true,16881708⟩⟩,
        ⟨⟨false,1730963⟩,⟨false,1747053⟩⟩, ⟨⟨true,182302⟩,⟨true,180171⟩⟩,
        ⟨⟨false,18946⟩,⟨false,19293⟩⟩, ⟨⟨true,2104⟩,⟨true,1981⟩⟩,
        ⟨⟨false,178⟩,⟨false,277⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3206957222243⟩,⟨false,3208395849466⟩⟩, [
        ⟨⟨false,3197634154746⟩,⟨false,3199072159902⟩⟩,
        ⟨⟨true,201925950106⟩,⟨true,201537883268⟩⟩,
        ⟨⟨false,18577532564⟩,⟨false,18631763139⟩⟩, ⟨⟨true,1705810973⟩,⟨true,1698552799⟩⟩,
        ⟨⟨false,167688332⟩,⟨false,168642480⟩⟩, ⟨⟨true,16888927⟩,⟨true,16764933⟩⟩,
        ⟨⟨false,1722753⟩,⟨false,1738813⟩⟩, ⟨⟨true,181232⟩,⟨true,179072⟩⟩,
        ⟨⟨false,18827⟩,⟨false,19217⟩⟩, ⟨⟨true,2109⟩,⟨true,1938⟩⟩,
        ⟨⟨false,161⟩,⟨false,307⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3206957222243⟩,⟨false,3208395849466⟩⟩,
        ⟨⟨true,202779790606⟩,⟨true,202390437830⟩⟩,
        ⟨⟨false,18661705107⟩,⟨false,18716189316⟩⟩, ⟨⟨true,1714266786⟩,⟨true,1706969022⟩⟩,
        ⟨⟨false,168553280⟩,⟨false,169513067⟩⟩, ⟨⟨true,16979639⟩,⟨true,16854881⟩⟩,
        ⟨⟨false,1732235⟩,⟨false,1748394⟩⟩, ⟨⟨true,182256⟩,⟨true,180077⟩⟩,
        ⟨⟨false,18931⟩,⟨false,19326⟩⟩, ⟨⟨true,2120⟩,⟨true,1949⟩⟩,
        ⟨⟨false,162⟩,⟨false,309⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3331835982282⟩,⟨false,3333361983298⟩⟩, [
        ⟨⟨false,3322065754142⟩,⟨false,3323591739943⟩⟩,
        ⟨⟨true,191603543360⟩,⟨true,191202615361⟩⟩,
        ⟨⟨false,19468443973⟩,⟨false,19524558929⟩⟩, ⟨⟨true,1625917667⟩,⟨true,1618441817⟩⟩,
        ⟨⟨false,175107756⟩,⟨false,176087952⟩⟩, ⟨⟨true,16178352⟩,⟨true,16050953⟩⟩,
        ⟨⟨false,1792627⟩,⟨false,1809160⟩⟩, ⟨⟨true,174219⟩,⟨true,171966⟩⟩,
        ⟨⟨false,19527⟩,⟨false,19967⟩⟩, ⟨⟨true,2057⟩,⟨true,1838⟩⟩,
        ⟨⟨false,149⟩,⟨false,343⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3331835982282⟩,⟨false,3333361983298⟩⟩,
        ⟨⟨true,192417288531⟩,⟨true,192015084799⟩⟩,
        ⟨⟨false,19556341421⟩,⟨false,19612710194⟩⟩, ⟨⟨true,1634016533⟩,⟨true,1626500946⟩⟩,
        ⟨⟨false,176007816⟩,⟨false,176993716⟩⟩, ⟨⟨true,16265536⟩,⟨true,16137354⟩⟩,
        ⟨⟨false,1802471⟩,⟨false,1819101⟩⟩, ⟨⟨true,175202⟩,⟨true,172936⟩⟩,
        ⟨⟨false,19633⟩,⟨false,20081⟩⟩, ⟨⟨true,2068⟩,⟨true,1848⟩⟩,
        ⟨⟨false,150⟩,⟨false,345⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨false,103079215104⟩,⟨false,120259084288⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,103079215104⟩,⟨false,120259084288⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z41B0
