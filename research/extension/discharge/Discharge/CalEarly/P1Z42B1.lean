import Discharge.CalEarly.P1Z42D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z42B1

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

private def midA : Iv := ⟨⟨false,7318135473316⟩,⟨false,7321396061904⟩⟩
private def halfA : Iv := ⟨⟨false,3666665665787⟩,⟨false,3666704865759⟩⟩
private def midB : Iv := ⟨⟨false,14783600662880⟩,⟨false,14786978064059⟩⟩
private def halfB : Iv := ⟨⟨false,3798799523773⟩,⟨false,3798877136402⟩⟩
private def midDiff : Iv := ⟨⟨true,7465582002158⟩,⟨true,7465465189561⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3708307956721⟩,⟨true,3708244185391⟩⟩,
    ⟨⟨false,128644454880⟩,⟨false,128644542352⟩⟩, ⟨⟨false,439520296⟩,⟨false,439704009⟩⟩,
    ⟨⟨true,20205958⟩,⟨true,20203931⟩⟩, ⟨⟨true,487792⟩,⟨true,487615⟩⟩,
    ⟨⟨false,23735⟩,⟨false,23744⟩⟩, ⟨⟨false,533⟩,⟨false,536⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3708244551219⟩,⟨false,3708307646207⟩⟩,
    ⟨⟨false,129423459694⟩,⟨false,129424151530⟩⟩, ⟨⟨false,823037584⟩,⟨false,823196792⟩⟩,
    ⟨⟨true,15671613⟩,⟨true,15669957⟩⟩, ⟨⟨true,776445⟩,⟨true,776337⟩⟩,
    ⟨⟨false,14912⟩,⟨false,14919⟩⟩, ⟨⟨false,818⟩,⟨false,821⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,942746818321⟩,⟨false,943049074119⟩⟩, [
        ⟨⟨false,938884883409⟩,⟨false,939192582902⟩⟩,
        ⟨⟨true,83638829893⟩,⟨true,83548551026⟩⟩, ⟨⟨false,7692588446⟩,⟨false,7708572735⟩⟩,
        ⟨⟨true,732402688⟩,⟨true,730015993⟩⟩, ⟨⟨false,71103145⟩,⟨false,71433432⟩⟩,
        ⟨⟨true,7122869⟩,⟨true,7078911⟩⟩, ⟨⟨false,717728⟩,⟨false,723475⟩⟩,
        ⟨⟨true,74634⟩,⟨true,73861⟩⟩, ⟨⟨false,7685⟩,⟨false,7810⟩⟩, ⟨⟨true,843⟩,⟨true,789⟩⟩,
        ⟨⟨false,64⟩,⟨false,113⟩⟩, ⟨⟨true,39⟩,⟨false,11⟩⟩], [
        ⟨⟨false,942746818321⟩,⟨false,943049074119⟩⟩,
        ⟨⟨true,84005456048⟩,⟨true,83914912094⟩⟩, ⟨⟨false,7728275573⟩,⟨false,7744334299⟩⟩,
        ⟨⟨true,735968840⟩,⟨true,733569318⟩⟩, ⟨⟨false,71463456⟩,⟨false,71795656⟩⟩,
        ⟨⟨true,7160227⟩,⟨true,7116006⟩⟩, ⟨⟨false,721598⟩,⟨false,727377⟩⟩,
        ⟨⟨true,75045⟩,⟨true,74269⟩⟩, ⟨⟨false,7726⟩,⟨false,7854⟩⟩, ⟨⟨true,848⟩,⟨true,793⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,39⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1620745347245⟩,⟨false,1621129772735⟩⟩, [
        ⟨⟨false,1616452628807⟩,⟨false,1616842781924⟩⟩,
        ⟨⟨true,104999141846⟩,⟨true,104856274245⟩⟩, ⟨⟨false,8551022948⟩,⟨false,8571788233⟩⟩,
        ⟨⟨true,771157435⟩,⟨true,768423098⟩⟩, ⟨⟨false,72923462⟩,⟨false,73278103⟩⟩,
        ⟨⟨true,7214044⟩,⟨true,7168383⟩⟩, ⟨⟨false,722223⟩,⟨false,728120⟩⟩,
        ⟨⟨true,74897⟩,⟨true,74074⟩⟩, ⟨⟨false,7678⟩,⟨false,7851⟩⟩, ⟨⟨true,875⟩,⟨true,773⟩⟩,
        ⟨⟨false,48⟩,⟨false,145⟩⟩, ⟨⟨true,71⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1620745347245⟩,⟨false,1621129772735⟩⟩,
        ⟨⟨true,105385101259⟩,⟨true,105241905489⟩⟩, ⟨⟨false,8587623487⟩,⟨false,8608470017⟩⟩,
        ⟨⟨true,774769055⟩,⟨true,772021335⟩⟩, ⟨⟨false,73286036⟩,⟨false,73642634⟩⟩,
        ⟨⟨true,7251521⟩,⟨true,7205594⟩⟩, ⟨⟨false,726098⟩,⟨false,732028⟩⟩,
        ⟨⟨true,75308⟩,⟨true,74482⟩⟩, ⟨⟨false,7719⟩,⟨false,7895⟩⟩, ⟨⟨true,880⟩,⟨true,777⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,71⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2057419829858⟩,⟨false,2057864981454⟩⟩, [
        ⟨⟨false,2052912382339⟩,⟨false,2053363657625⟩⟩,
        ⟨⟨true,93460235578⟩,⟨true,93282545159⟩⟩, ⟨⟨false,8978868401⟩,⟨false,9001650407⟩⟩,
        ⟨⟨true,753003923⟩,⟨true,750128535⟩⟩, ⟨⟨false,73751880⟩,⟨false,74116235⟩⟩,
        ⟨⟨true,7174508⟩,⟨true,7128153⟩⟩, ⟨⟨false,724152⟩,⟨false,730131⟩⟩,
        ⟨⟨true,74819⟩,⟨true,73947⟩⟩, ⟨⟨false,7665⟩,⟨false,7886⟩⟩, ⟨⟨true,891⟩,⟨true,741⟩⟩,
        ⟨⟨false,32⟩,⟨false,177⟩⟩, ⟨⟨true,87⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2057419829858⟩,⟨false,2057864981454⟩⟩,
        ⟨⟨true,93837057740⟩,⟨true,93659079684⟩⟩, ⟨⟨false,9015884838⟩,⟨false,9038750057⟩⟩,
        ⟨⟨true,756595672⟩,⟨true,753706735⟩⟩, ⟨⟨false,74115434⟩,⟨false,74481754⟩⟩,
        ⟨⟨true,7211936⟩,⟨true,7165314⟩⟩, ⟨⟨false,728030⟩,⟨false,734042⟩⟩,
        ⟨⟨true,75230⟩,⟨true,74355⟩⟩, ⟨⟨false,7706⟩,⟨false,7930⟩⟩, ⟨⟨true,896⟩,⟨true,745⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,87⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2309290887519⟩,⟨false,2309832437997⟩⟩, [
        ⟨⟨false,2303842811648⟩,⟨false,2304391586387⟩⟩,
        ⟨⟨true,72188398925⟩,⟨true,71985188378⟩⟩, ⟨⟨false,10853263385⟩,⟨false,10879469282⟩⟩,
        ⟨⟨true,581807371⟩,⟨true,578501173⟩⟩, ⟨⟨false,89894601⟩,⟨false,90318216⟩⟩,
        ⟨⟨true,5609548⟩,⟨true,5555271⟩⟩, ⟨⟨false,879463⟩,⟨false,886502⟩⟩,
        ⟨⟨true,59113⟩,⟨true,58078⟩⟩, ⟨⟨false,9263⟩,⟨false,9540⟩⟩, ⟨⟨true,746⟩,⟨true,547⟩⟩,
        ⟨⟨false,28⟩,⟨false,222⟩⟩, ⟨⟨true,103⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2309290887519⟩,⟨false,2309832437997⟩⟩,
        ⟨⟨true,72479296306⟩,⟨true,72275842948⟩⟩, ⟨⟨false,10898387209⟩,⟨false,10924672907⟩⟩,
        ⟨⟨true,584613276⟩,⟨true,581292344⟩⟩, ⟨⟨false,90336135⟩,⟨false,90762001⟩⟩,
        ⟨⟨true,5639078⟩,⟨true,5584497⟩⟩, ⟨⟨false,884155⟩,⟨false,891230⟩⟩,
        ⟨⟨true,59436⟩,⟨true,58401⟩⟩, ⟨⟨false,9314⟩,⟨false,9592⟩⟩, ⟨⟨true,750⟩,⟨true,551⟩⟩,
        ⟨⟨false,28⟩,⟨false,224⟩⟩, ⟨⟨true,103⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1972276261289⟩,⟨false,1973279055643⟩⟩, [
        ⟨⟨false,1963742493302⟩,⟨false,1964744594635⟩⟩,
        ⟨⟨true,180166525443⟩,⟨true,179902887546⟩⟩,
        ⟨⟨false,17004681828⟩,⟨false,17049359127⟩⟩, ⟨⟨true,1658035385⟩,⟨true,1651462465⟩⟩,
        ⟨⟨false,164110281⟩,⟨false,165016105⟩⟩, ⟨⟨true,16743801⟩,⟨true,16623237⟩⟩,
        ⟨⟨false,1710692⟩,⟨false,1726437⟩⟩, ⟨⟨true,180409⟩,⟨true,178351⟩⟩,
        ⟨⟨false,18780⟩,⟨false,19077⟩⟩, ⟨⟨true,2055⟩,⟨true,1979⟩⟩,
        ⟨⟨false,192⟩,⟨false,243⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1972276261289⟩,⟨false,1973279055643⟩⟩,
        ⟨⟨true,180996580129⟩,⟨true,180731759150⟩⟩,
        ⟨⟨false,17087057670⟩,⟨false,17131976756⟩⟩, ⟨⟨true,1666418842⟩,⟨true,1659807436⟩⟩,
        ⟨⟨false,164969151⟩,⟨false,165880538⟩⟩, ⟨⟨true,16834119⟩,⟨true,16712801⟩⟩,
        ⟨⟨false,1720134⟩,⟨false,1735979⟩⟩, ⟨⟨true,181426⟩,⟨true,179356⟩⟩,
        ⟨⟨false,18889⟩,⟨false,19187⟩⟩, ⟨⟨true,2065⟩,⟨true,1990⟩⟩,
        ⟨⟨false,194⟩,⟨false,244⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2856845817242⟩,⟨false,2858152177959⟩⟩, [
        ⟨⟨false,2847675134160⟩,⟨false,2848980489243⟩⟩,
        ⟨⟨true,210427339645⟩,⟨true,210071628066⟩⟩,
        ⟨⟨false,18274053492⟩,⟨false,18326845886⟩⟩, ⟨⟨true,1717105452⟩,⟨true,1709933761⟩⟩,
        ⟨⟨false,166943460⟩,⟨false,167891683⟩⟩, ⟨⟨true,16888568⟩,⟨true,16765036⟩⟩,
        ⟨⟨false,1717937⟩,⟨false,1733918⟩⟩, ⟨⟨true,180824⟩,⟨true,178711⟩⟩,
        ⟨⟨false,18781⟩,⟨false,19126⟩⟩, ⟨⟨true,2087⟩,⟨true,1963⟩⟩,
        ⟨⟨false,176⟩,⟨false,275⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2856845817242⟩,⟨false,2858152177959⟩⟩,
        ⟨⟨true,211286861241⟩,⟨true,210929839166⟩⟩,
        ⟨⟨false,18357851188⟩,⟨false,18410897870⟩⟩, ⟨⟨true,1725561096⟩,⟨true,1718349924⟩⟩,
        ⟨⟨false,167805975⟩,⟨false,168759835⟩⟩, ⟨⟨true,16979080⟩,⟨true,16854791⟩⟩,
        ⟨⟨false,1727390⟩,⟨false,1743470⟩⟩, ⟨⟨true,181842⟩,⟨true,179717⟩⟩,
        ⟨⟨false,18890⟩,⟨false,19236⟩⟩, ⟨⟨true,2097⟩,⟨true,1974⟩⟩,
        ⟨⟨false,178⟩,⟨false,276⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3209299625935⟩,⟨false,3210740782940⟩⟩, [
        ⟨⟨false,3199977941361⟩,⟨false,3201418490853⟩⟩,
        ⟨⟨true,201963376690⟩,⟨true,201574588547⟩⟩,
        ⟨⟨false,18574759960⟩,⟨false,18629067599⟩⟩, ⟨⟨true,1704649916⟩,⟨true,1697384930⟩⟩,
        ⟨⟨false,167503541⟩,⟨false,168458114⟩⟩, ⟨⟨true,16862088⟩,⟨true,16738095⟩⟩,
        ⟨⟨false,1719216⟩,⟨false,1735265⟩⟩, ⟨⟨true,180778⟩,⟨true,178617⟩⟩,
        ⟨⟨false,18766⟩,⟨false,19159⟩⟩, ⟨⟨true,2103⟩,⟨true,1931⟩⟩,
        ⟨⟨false,160⟩,⟨false,307⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3209299625935⟩,⟨false,3210740782940⟩⟩,
        ⟨⟨true,202816631534⟩,⟨true,202426557568⟩⟩,
        ⟨⟨false,18658839781⟩,⟨false,18713401037⟩⟩, ⟨⟨true,1713092244⟩,⟨true,1705787680⟩⟩,
        ⟨⟨false,168366707⟩,⟨false,169326927⟩⟩, ⟨⟨true,16952567⟩,⟨true,16827815⟩⟩,
        ⟨⟨false,1728671⟩,⟨false,1744819⟩⟩, ⟨⟨true,181796⟩,⟨true,179623⟩⟩,
        ⟨⟨false,18875⟩,⟨false,19269⟩⟩, ⟨⟨true,2113⟩,⟨true,1942⟩⟩,
        ⟨⟨false,162⟩,⟨false,308⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3334054367777⟩,⟨false,3335582885512⟩⟩, [
        ⟨⟨false,3324285395011⟩,⟨false,3325813912851⟩⟩,
        ⟨⟨true,191644391694⟩,⟨true,191242742947⟩⟩,
        ⟨⟨false,19465922202⟩,⟨false,19522116069⟩⟩, ⟨⟨true,1624688699⟩,⟨true,1617205659⟩⟩,
        ⟨⟨false,174933238⟩,⟨false,175913912⟩⟩, ⟨⟨true,16150163⟩,⟨true,16022762⟩⟩,
        ⟨⟨false,1789257⟩,⟨false,1805776⟩⟩, ⟨⟨true,173744⟩,⟨true,171493⟩⟩,
        ⟨⟨false,19467⟩,⟨false,19910⟩⟩, ⟨⟨true,2051⟩,⟨true,1830⟩⟩,
        ⟨⟨false,148⟩,⟨false,343⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3334054367777⟩,⟨false,3335582885512⟩⟩,
        ⟨⟨true,192457516985⟩,⟨true,192054592624⟩⟩,
        ⟨⟨false,19553732098⟩,⟨false,19610179772⟩⟩, ⟨⟨true,1632773398⟩,⟨true,1625250640⟩⟩,
        ⟨⟨false,175831601⟩,⟨false,176817989⟩⟩, ⟨⟨true,16237103⟩,⟨true,16108925⟩⟩,
        ⟨⟨false,1799077⟩,⟨false,1815697⟩⟩, ⟨⟨true,174724⟩,⟨true,172461⟩⟩,
        ⟨⟨false,19579⟩,⟨false,20026⟩⟩, ⟨⟨true,2060⟩,⟨true,1841⟩⟩,
        ⟨⟨false,150⟩,⟨false,344⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨false,154618822656⟩,⟨false,171798691840⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,154618822656⟩,⟨false,171798691840⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z42B1
