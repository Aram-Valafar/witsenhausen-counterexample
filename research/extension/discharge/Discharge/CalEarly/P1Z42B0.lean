import Discharge.CalEarly.P1Z42D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z42B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z42D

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

private def midA : Iv := ⟨⟨false,7314874919370⟩,⟨false,7318135473332⟩⟩
private def halfA : Iv := ⟨⟨false,3666626483284⟩,⟨false,3666665665803⟩⟩
private def midB : Iv := ⟨⟨false,14780223330113⟩,⟨false,14783600662986⟩⟩
private def halfB : Iv := ⟨⟨false,3798721927454⟩,⟨false,3798799523857⟩⟩
private def midDiff : Iv := ⟨⟨true,7465465189657⟩,⟨true,7465348410741⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3708244878677⟩,⟨true,3708181145863⟩⟩,
    ⟨⟨false,128644367674⟩,⟨false,128644455003⟩⟩, ⟨⟨false,439336825⟩,⟨false,439520524⟩⟩,
    ⟨⟨true,20207977⟩,⟨true,20205952⟩⟩, ⟨⟨true,487621⟩,⟨true,487445⟩⟩,
    ⟨⟨false,23740⟩,⟨false,23748⟩⟩, ⟨⟨false,533⟩,⟨false,536⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3708181528493⟩,⟨false,3708244551359⟩⟩,
    ⟨⟨false,129422768302⟩,⟨false,129423459766⟩⟩, ⟨⟨false,822878516⟩,⟨false,823037718⟩⟩,
    ⟨⟨true,15673251⟩,⟨true,15671596⟩⟩, ⟨⟨true,776342⟩,⟨true,776234⟩⟩,
    ⟨⟨false,14915⟩,⟨false,14921⟩⟩, ⟨⟨false,818⟩,⟨false,821⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,942458771958⟩,⟨false,942760952530⟩⟩, [
        ⟨⟨false,938602890862⟩,⟨false,938910507704⟩⟩,
        ⟨⟨true,83558939514⟩,⟨true,83468748770⟩⟩, ⟨⟨false,7680547654⟩,⟨false,7696509080⟩⟩,
        ⟨⟨true,730836145⟩,⟨true,728453993⟩⟩, ⟨⟨false,70912052⟩,⟨false,71241550⟩⟩,
        ⟨⟨true,7099973⟩,⟨true,7056140⟩⟩, ⟨⟨false,715051⟩,⟨false,720777⟩⟩,
        ⟨⟨true,74317⟩,⟨true,73550⟩⟩, ⟨⟨false,7648⟩,⟨false,7773⟩⟩, ⟨⟨true,837⟩,⟨true,784⟩⟩,
        ⟨⟨false,64⟩,⟨false,113⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,942458771958⟩,⟨false,942760952530⟩⟩,
        ⟨⟨true,83924780532⟩,⟨true,83834324983⟩⟩, ⟨⟨false,7716138778⟩,⟨false,7732174490⟩⟩,
        ⟨⟨true,734390829⟩,⟨true,731995876⟩⟩, ⟨⟨false,71271025⟩,⟨false,71602422⟩⟩,
        ⟨⟨true,7137173⟩,⟨true,7093079⟩⟩, ⟨⟨false,718900⟩,⟨false,724654⟩⟩,
        ⟨⟨true,74725⟩,⟨true,73955⟩⟩, ⟨⟨false,7691⟩,⟨false,7817⟩⟩, ⟨⟨true,841⟩,⟨true,789⟩⟩,
        ⟨⟨false,64⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1620384562091⟩,⟨false,1620768864039⟩⟩, [
        ⟨⟨false,1616099187899⟩,⟨false,1616489212082⟩⟩,
        ⟨⟨true,104877375092⟩,⟨true,104734636223⟩⟩, ⟨⟨false,8536405807⟩,⟨false,8557139682⟩⟩,
        ⟨⟨true,769435982⟩,⟨true,766707178⟩⟩, ⟨⟨false,72723256⟩,⟨false,73077019⟩⟩,
        ⟨⟨true,7190601⟩,⟨true,7145074⟩⟩, ⟨⟨false,719511⟩,⟨false,725391⟩⟩,
        ⟨⟨true,74578⟩,⟨true,73762⟩⟩, ⟨⟨false,7641⟩,⟨false,7814⟩⟩, ⟨⟨true,869⟩,⟨true,768⟩⟩,
        ⟨⟨false,48⟩,⟨false,145⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1620384562091⟩,⟨false,1620768864039⟩⟩,
        ⟨⟨true,105262472025⟩,⟨true,105119405410⟩⟩, ⟨⟨false,8572905772⟩,⟨false,8593720717⟩⟩,
        ⟨⟨true,773035862⟩,⟨true,770293704⟩⟩, ⟨⟨false,73084481⟩,⟨false,73440181⟩⟩,
        ⟨⟨true,7227920⟩,⟨true,7182128⟩⟩, ⟨⟨false,723368⟩,⟨false,729274⟩⟩,
        ⟨⟨true,74986⟩,⟨true,74168⟩⟩, ⟨⟨false,7684⟩,⟨false,7858⟩⟩, ⟨⟨true,873⟩,⟨true,773⟩⟩,
        ⟨⟨false,48⟩,⟨false,146⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2057099794182⟩,⟨false,2057544798782⟩⟩, [
        ⟨⟨false,2052598993490⟩,⟨false,2053050117795⟩⟩,
        ⟨⟨true,93311892190⟩,⟨true,93134343975⟩⟩, ⟨⟨false,8965642724⟩,⟨false,8988395085⟩⟩,
        ⟨⟨true,751205733⟩,⟨true,748335556⟩⟩, ⟨⟨false,73555994⟩,⟨false,73919494⟩⟩,
        ⟨⟨true,7150819⟩,⟨true,7104594⟩⟩, ⟨⟨false,721454⟩,⟨false,727417⟩⟩,
        ⟨⟨true,74499⟩,⟨true,73634⟩⟩, ⟨⟨false,7628⟩,⟨false,7849⟩⟩, ⟨⟨true,885⟩,⟨true,736⟩⟩,
        ⟨⟨false,32⟩,⟨false,177⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2057099794182⟩,⟨false,2057544798782⟩⟩,
        ⟨⟨true,93687813350⟩,⟨true,93509978005⟩⟩, ⟨⟨false,9002560756⟩,⟨false,9025396153⟩⟩,
        ⟨⟨true,754785623⟩,⟨true,751901917⟩⟩, ⟨⟨false,73918203⟩,⟨false,74283659⟩⟩,
        ⟨⟨true,7188087⟩,⟨true,7141597⟩⟩, ⟨⟨false,725313⟩,⟨false,731302⟩⟩,
        ⟨⟨true,74907⟩,⟨true,74040⟩⟩, ⟨⟨false,7671⟩,⟨false,7893⟩⟩, ⟨⟨true,889⟩,⟨true,741⟩⟩,
        ⟨⟨false,32⟩,⟨false,178⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2309045484761⟩,⟨false,2309586893563⟩⟩, [
        ⟨⟨false,2303602536017⟩,⟨false,2304151165277⟩⟩,
        ⟨⟨true,72019231356⟩,⟨true,71816161817⟩⟩, ⟨⟨false,10843064607⟩,⟨false,10869243100⟩⟩,
        ⟨⟨true,579631343⟩,⟨true,576329891⟩⟩, ⟨⟨false,89743340⟩,⟨false,90166209⟩⟩,
        ⟨⟨true,5580697⟩,⟨true,5526536⟩⟩, ⟨⟨false,877359⟩,⟨false,884384⟩⟩,
        ⟨⟨true,58724⟩,⟨true,57697⟩⟩, ⟨⟨false,9234⟩,⟨false,9511⟩⟩, ⟨⟨true,739⟩,⟨true,542⟩⟩,
        ⟨⟨false,28⟩,⟨false,222⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2309045484761⟩,⟨false,2309586893563⟩⟩,
        ⟨⟨true,72309038056⟩,⟨true,72105726204⟩⟩, ⟨⟨false,10888112436⟩,⟨false,10914370561⟩⟩,
        ⟨⟨true,582422798⟩,⟨true,579106630⟩⟩, ⟨⟨false,90183836⟩,⟨false,90608934⟩⟩,
        ⟨⟨true,5610039⟩,⟨true,5555566⟩⟩, ⟨⟨false,882034⟩,⟨false,889091⟩⟩,
        ⟨⟨true,59048⟩,⟨true,58015⟩⟩, ⟨⟨false,9285⟩,⟨false,9564⟩⟩, ⟨⟨true,743⟩,⟨true,546⟩⟩,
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
    ⟨true, ⟨⟨false,1971576530957⟩,⟨false,1972578691404⟩⟩, [
        ⟨⟨false,1963035737046⟩,⟨false,1964037193573⟩⟩,
        ⟨⟨true,180211264816⟩,⟨true,179947839140⟩⟩,
        ⟨⟨false,17018674698⟩,⟨false,17063335777⟩⟩, ⟨⟨true,1660296096⟩,⟨true,1653722162⟩⟩,
        ⟨⟨false,164421144⟩,⟨false,165327591⟩⟩, ⟨⟨true,16783957⟩,⟨true,16663256⟩⟩,
        ⟨⟨false,1715671⟩,⟨false,1731445⟩⟩, ⟨⟨true,181021⟩,⟨true,178960⟩⟩,
        ⟨⟨false,18856⟩,⟨false,19152⟩⟩, ⟨⟨true,2062⟩,⟨true,1987⟩⟩,
        ⟨⟨false,194⟩,⟨false,244⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1971576530957⟩,⟨false,1972578691404⟩⟩,
        ⟨⟨true,181042455202⟩,⟨true,180777845297⟩⟩,
        ⟨⟨false,17101206623⟩,⟨false,17146109747⟩⟩, ⟨⟨true,1668699699⟩,⟨true,1662087226⟩⟩,
        ⟨⟨false,165282522⟩,⟨false,166194530⟩⟩, ⟨⟨true,16874588⟩,⟨true,16753123⟩⟩,
        ⟨⟨false,1725151⟩,⟨false,1741023⟩⟩, ⟨⟨true,182043⟩,⟨true,179967⟩⟩,
        ⟨⟨false,18963⟩,⟨false,19262⟩⟩, ⟨⟨true,2074⟩,⟨true,1999⟩⟩,
        ⟨⟨false,194⟩,⟨false,245⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2856030240502⟩,⟨false,2857335799248⟩⟩, [
        ⟨⟨false,2846850921053⟩,⟨false,2848155462386⟩⟩,
        ⟨⟨true,210517510730⟩,⟨true,210162077575⟩⟩,
        ⟨⟨false,18291262702⟩,⟨false,18344043305⟩⟩, ⟨⟨true,1719573538⟩,⟨true,1712399851⟩⟩,
        ⟨⟨false,167267131⟩,⟨false,168216084⟩⟩, ⟨⟨true,16929513⟩,⟨true,16805838⟩⟩,
        ⟨⟨false,1722963⟩,⟨false,1738975⟩⟩, ⟨⟨true,181438⟩,⟨true,179323⟩⟩,
        ⟨⟨false,18857⟩,⟨false,19201⟩⟩, ⟨⟨true,2094⟩,⟨true,1971⟩⟩,
        ⟨⟨false,178⟩,⟨false,276⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2856030240502⟩,⟨false,2857335799248⟩⟩,
        ⟨⟨true,211378271696⟩,⟨true,211021526637⟩⟩,
        ⟨⟨false,18375222908⟩,⟨false,18428258078⟩⟩, ⟨⟨true,1728049724⟩,⟨true,1720836496⟩⟩,
        ⟨⟨false,168132174⟩,⟨false,169086766⟩⟩, ⟨⟨true,17020342⟩,⟨true,16895894⟩⟩,
        ⟨⟨false,1732454⟩,⟨false,1748563⟩⟩, ⟨⟨true,182461⟩,⟨true,180330⟩⟩,
        ⟨⟨false,18964⟩,⟨false,19311⟩⟩, ⟨⟨true,2106⟩,⟨true,1983⟩⟩,
        ⟨⟨false,178⟩,⟨false,277⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3208518489784⟩,⟨false,3209958802964⟩⟩, [
        ⟨⟨false,3199188631446⟩,⟨false,3200628323028⟩⟩,
        ⟨⟨true,202072521941⟩,⟨true,201684031237⟩⟩,
        ⟨⟨false,18591048434⟩,⟨false,18645341325⟩⟩, ⟨⟨true,1707167473⟩,⟨true,1699900772⟩⟩,
        ⟨⟨false,167824462⟩,⟨false,168779742⟩⟩, ⟨⟨true,16903187⟩,⟨true,16779052⟩⟩,
        ⟨⟨false,1724233⟩,⟨false,1740313⟩⟩, ⟨⟨true,181392⟩,⟨true,179229⟩⟩,
        ⟨⟨false,18842⟩,⟨false,19234⟩⟩, ⟨⟨true,2110⟩,⟨true,1939⟩⟩,
        ⟨⟨false,162⟩,⟨false,308⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3208518489784⟩,⟨false,3209958802964⟩⟩,
        ⟨⟨true,202927041008⟩,⟨true,202537263016⟩⟩,
        ⟨⟨false,18675289382⟩,⟨false,18729836170⟩⟩, ⟨⟨true,1715630423⟩,⟨true,1708324084⟩⟩,
        ⟨⟨false,168690152⟩,⟨false,169651078⟩⟩, ⟨⟨true,16993985⟩,⟨true,16869075⟩⟩,
        ⟨⟨false,1733726⟩,⟨false,1749903⟩⟩, ⟨⟨true,182415⟩,⟨true,180236⟩⟩,
        ⟨⟨false,18949⟩,⟨false,19344⟩⟩, ⟨⟨true,2122⟩,⟨true,1951⟩⟩,
        ⟨⟨false,162⟩,⟨false,309⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3333314559904⟩,⟨false,3334842238177⟩⟩, [
        ⟨⟨false,3323537850915⟩,⟨false,3325065514400⟩⟩,
        ⟨⟨true,191757116265⟩,⟨true,191355769068⟩⟩,
        ⟨⟨false,19481341459⟩,⟨false,19537518293⟩⟩, ⟨⟨true,1627330746⟩,⟨true,1619846407⟩⟩,
        ⟨⟨false,175238544⟩,⟨false,176219870⟩⟩, ⟨⟨true,16193130⟩,⟨true,16065591⟩⟩,
        ⟨⟨false,1794058⟩,⟨false,1810606⟩⟩, ⟨⟨true,174384⟩,⟨true,172130⟩⟩,
        ⟨⟨false,19540⟩,⟨false,19984⟩⟩, ⟨⟨true,2058⟩,⟨true,1839⟩⟩,
        ⟨⟨false,150⟩,⟨false,344⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3333314559904⟩,⟨false,3334842238177⟩⟩,
        ⟨⟨true,192571568371⟩,⟨true,192168944082⟩⟩,
        ⟨⟨false,19569304635⟩,⟨false,19625735550⟩⟩, ⟨⟨true,1635437004⟩,⟨true,1627912887⟩⟩,
        ⟨⟨false,176139319⟩,⟨false,177126360⟩⟩, ⟨⟨true,16280399⟩,⟨true,16152071⟩⟩,
        ⟨⟨false,1803911⟩,⟨false,1820559⟩⟩, ⟨⟨true,175368⟩,⟨true,173100⟩⟩,
        ⟨⟨false,19650⟩,⟨false,20097⟩⟩, ⟨⟨true,2070⟩,⟨true,1850⟩⟩,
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
        (hz : (⟨⟨false,137438953472⟩,⟨false,154618822656⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,137438953472⟩,⟨false,154618822656⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z42B0
