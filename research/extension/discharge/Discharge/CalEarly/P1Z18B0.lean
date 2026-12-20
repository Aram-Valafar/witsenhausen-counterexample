import Discharge.CalEarly.P1Z18D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z18B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z18D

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

private def midA : Iv := ⟨⟨false,7158407683955⟩,⟨false,7161669311372⟩⟩
private def halfA : Iv := ⟨⟨false,3664765559914⟩,⟨false,3664805283520⟩⟩
private def midB : Iv := ⟨⟨false,14618188997388⟩,⟨false,14621568448076⟩⟩
private def halfB : Iv := ⟨⟨false,3795015753512⟩,⟨false,3795093853189⟩⟩
private def midDiff : Iv := ⟨⟨true,7459899136707⟩,⟨true,7459781313429⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3705237098617⟩,⟨true,3705174827396⟩⟩,
    ⟨⟨false,128640343194⟩,⟨false,128640434981⟩⟩, ⟨⟨false,430515259⟩,⟨false,430699340⟩⟩,
    ⟨⟨true,20304519⟩,⟨true,20302482⟩⟩, ⟨⟨true,479387⟩,⟨true,479210⟩⟩,
    ⟨⟨false,23958⟩,⟨false,23967⟩⟩, ⟨⟨false,525⟩,⟨false,528⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3705172033276⟩,⟨false,3705239948060⟩⟩,
    ⟨⟨false,129390003867⟩,⟨false,129390706884⟩⟩, ⟨⟨false,815235001⟩,⟨false,815394413⟩⟩,
    ⟨⟨true,15752575⟩,⟨true,15750902⟩⟩, ⟨⟨true,771394⟩,⟨true,771286⟩⟩,
    ⟨⟨false,15048⟩,⟨false,15054⟩⟩, ⟨⟨false,810⟩,⟨false,814⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,928751428245⟩,⟨false,929050467995⟩⟩, [
        ⟨⟨false,924955428130⟩,⟨false,925259679579⟩⟩,
        ⟨⟨true,82300343080⟩,⟨true,82213194714⟩⟩, ⟨⟨false,7561565627⟩,⟨false,7576994233⟩⟩,
        ⟨⟨true,719193010⟩,⟨true,716887496⟩⟩, ⟨⟨false,69763127⟩,⟨false,70082403⟩⟩,
        ⟨⟨true,6982455⟩,⟨true,6939943⟩⟩, ⟨⟨false,703122⟩,⟨false,708678⟩⟩,
        ⟨⟨true,73050⟩,⟨true,72312⟩⟩, ⟨⟨false,7517⟩,⟨false,7640⟩⟩, ⟨⟨true,824⟩,⟨true,771⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,928751428245⟩,⟨false,929050467995⟩⟩,
        ⟨⟨true,82660365412⟩,⟨true,82572955555⟩⟩, ⟨⟨false,7596579072⟩,⟨false,7612080280⟩⟩,
        ⟨⟨true,722688946⟩,⟨true,720370957⟩⟩, ⟨⟨false,70116099⟩,⟨false,70437230⟩⟩,
        ⟨⟨true,7019027⟩,⟨true,6976253⟩⟩, ⟨⟨false,706905⟩,⟨false,712498⟩⟩,
        ⟨⟨true,73453⟩,⟨true,72710⟩⟩, ⟨⟨false,7560⟩,⟨false,7684⟩⟩, ⟨⟨true,829⟩,⟨true,777⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1603200794181⟩,⟨false,1603579936030⟩⟩, [
        ⟨⟨false,1598978481134⟩,⟨false,1599363336556⟩⟩,
        ⟨⟨true,103472917819⟩,⟨true,103334695000⟩⟩, ⟨⟨false,8410904063⟩,⟨false,8430999882⟩⟩,
        ⟨⟨true,757474292⟩,⟨true,754829198⟩⟩, ⟨⟨false,71558904⟩,⟨false,71901976⟩⟩,
        ⟨⟨true,7072272⟩,⟨true,7028093⟩⟩, ⟨⟨false,707541⟩,⟨false,713250⟩⟩,
        ⟨⟨true,73310⟩,⟨true,72522⟩⟩, ⟨⟨false,7510⟩,⟨false,7681⟩⟩, ⟨⟨true,856⟩,⟨true,755⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1603200794181⟩,⟨false,1603579936030⟩⟩,
        ⟨⟨true,103852038095⟩,⟨true,103713491568⟩⟩, ⟨⟨false,8446818571⟩,⟨false,8466993660⟩⟩,
        ⟨⟨true,761015018⟩,⟨true,758356906⟩⟩, ⟨⟨false,71914103⟩,⟨false,72259074⟩⟩,
        ⟨⟨true,7108961⟩,⟨true,7064517⟩⟩, ⟨⟨false,711330⟩,⟨false,717077⟩⟩,
        ⟨⟨true,73713⟩,⟨true,72921⟩⟩, ⟨⟨false,7553⟩,⟨false,7725⟩⟩, ⟨⟨true,861⟩,⟨true,761⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2041876111813⟩,⟨false,2042314912111⟩⟩, [
        ⟨⟨false,2037436784489⟩,⟨false,2037881679603⟩⟩,
        ⟨⟨true,91832166656⟩,⟨true,91659691581⟩⟩, ⟨⟨false,8843338098⟩,⟨false,8865438214⟩⟩,
        ⟨⟨true,739097532⟩,⟨true,736311534⟩⟩, ⟨⟨false,72398670⟩,⟨false,72751475⟩⟩,
        ⟨⟨true,7032138⟩,⟨true,6987269⟩⟩, ⟨⟨false,709503⟩,⟨false,715292⟩⟩,
        ⟨⟨true,73230⟩,⟨true,72394⟩⟩, ⟨⟨false,7497⟩,⟨false,7716⟩⟩, ⟨⟨true,872⟩,⟨true,723⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2041876111813⟩,⟨false,2042314912111⟩⟩,
        ⟨⟨true,92202037907⟩,⟨true,92029279876⟩⟩, ⟨⟨false,8879674168⟩,⟨false,8901855562⟩⟩,
        ⟨⟨true,742618098⟩,⟨true,739818899⟩⟩, ⟨⟨false,72754863⟩,⟨false,73109579⟩⟩,
        ⟨⟨true,7068780⟩,⟨true,7023641⟩⟩, ⟨⟨false,713294⟩,⟨false,719123⟩⟩,
        ⟨⟨true,73633⟩,⟨true,72793⟩⟩, ⟨⟨false,7540⟩,⟨false,7760⟩⟩, ⟨⟨true,877⟩,⟨true,729⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2297427252728⟩,⟨false,2297962861351⟩⟩, [
        ⟨⟨false,2292031364913⟩,⟨false,2292574151593⟩⟩,
        ⟨⟨true,70223627937⟩,⟨true,70025623352⟩⟩, ⟨⟨false,10749545195⟩,⟨false,10775054859⟩⟩,
        ⟨⟨true,564817493⟩,⟨true,561600732⟩⟩, ⟨⟨false,88847343⟩,⟨false,89259658⟩⟩,
        ⟨⟨true,5436182⟩,⟨true,5383340⟩⟩, ⟨⟨false,868010⟩,⟨false,874869⟩⟩,
        ⟨⟨true,57187⟩,⟨true,56189⟩⟩, ⟨⟨false,9130⟩,⟨false,9406⟩⟩, ⟨⟨true,725⟩,⟨true,526⟩⟩,
        ⟨⟨false,27⟩,⟨false,220⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2297427252728⟩,⟨false,2297962861351⟩⟩,
        ⟨⟨true,70506028792⟩,⟨true,70307786070⟩⟩, ⟨⟨false,10794142159⟩,⟨false,10819729559⟩⟩,
        ⟨⟨true,567536678⟩,⟨true,564305499⟩⟩, ⟨⟨false,89283126⟩,⟨false,89697634⟩⟩,
        ⟨⟨true,5464762⟩,⟨true,5411609⟩⟩, ⟨⟨false,872631⟩,⟨false,879535⟩⟩,
        ⟨⟨true,57504⟩,⟨true,56499⟩⟩, ⟨⟨false,9183⟩,⟨false,9459⟩⟩, ⟨⟨true,728⟩,⟨true,530⟩⟩,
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
    ⟨true, ⟨⟨false,1938344817078⟩,⟨false,1939319034009⟩⟩, [
        ⟨⟨false,1929960057212⟩,⟨false,1930934482792⟩⟩,
        ⟨⟨true,177039595207⟩,⟨true,176773824899⟩⟩,
        ⟨⟨false,16706227577⟩,⟨false,16751433475⟩⟩, ⟨⟨true,1628934553⟩,⟨true,1622288084⟩⟩,
        ⟨⟨false,161200244⟩,⟨false,162114755⟩⟩, ⟨⟨true,16449650⟩,⟨true,16328145⟩⟩,
        ⟨⟨false,1680361⟩,⟨false,1696205⟩⟩, ⟨⟨true,177262⟩,⟨true,175200⟩⟩,
        ⟨⟨false,18451⟩,⟨false,18749⟩⟩, ⟨⟨true,2018⟩,⟨true,1941⟩⟩,
        ⟨⟨false,188⟩,⟨false,240⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1938344817078⟩,⟨false,1939319034009⟩⟩,
        ⟨⟨true,177855008338⟩,⟨true,177588126565⟩⟩,
        ⟨⟨false,16787149766⟩,⟨false,16832591463⟩⟩, ⟨⟨true,1637170035⟩,⟨true,1630485622⟩⟩,
        ⟨⟨false,162043961⟩,⟨false,162963980⟩⟩, ⟨⟨true,16538395⟩,⟨true,16416132⟩⟩,
        ⟨⟨false,1689639⟩,⟨false,1705583⟩⟩, ⟨⟨true,178264⟩,⟨true,176190⟩⟩,
        ⟨⟨false,18557⟩,⟨false,18854⟩⟩, ⟨⟨true,2030⟩,⟨true,1954⟩⟩,
        ⟨⟨false,188⟩,⟨false,241⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2817269542105⟩,⟨false,2818539513816⟩⟩, [
        ⟨⟨false,2808252075136⟩,⟨false,2809522091536⟩⟩,
        ⟨⟨true,207100550468⟩,⟨true,206740039835⟩⟩,
        ⟨⟨false,17966953244⟩,⟨false,18020445827⟩⟩, ⟨⟨true,1687627023⟩,⟨true,1680371526⟩⟩,
        ⟨⟨false,164015541⟩,⟨false,164973045⟩⟩, ⟨⟨true,16593612⟩,⟨true,16469107⟩⟩,
        ⟨⟨false,1687564⟩,⟨false,1703650⟩⟩, ⟨⟨true,177676⟩,⟨true,175558⟩⟩,
        ⟨⟨false,18452⟩,⟨false,18798⟩⟩, ⟨⟨true,2050⟩,⟨true,1925⟩⟩,
        ⟨⟨false,172⟩,⟨false,272⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2817269542105⟩,⟨false,2818539513816⟩⟩,
        ⟨⟨true,207945236753⟩,⟨true,207583491804⟩⟩,
        ⟨⟨false,18049288567⟩,⟨false,18103029297⟩⟩, ⟨⟨true,1695934277⟩,⟨true,1688639845⟩⟩,
        ⟨⟨false,164862886⟩,⟨false,165825974⟩⟩, ⟨⟨true,16682552⟩,⟨true,16557282⟩⟩,
        ⟨⟨false,1696853⟩,⟨false,1713039⟩⟩, ⟨⟨true,178678⟩,⟨true,176548⟩⟩,
        ⟨⟨false,18558⟩,⟨false,18903⟩⟩, ⟨⟨true,2062⟩,⟨true,1938⟩⟩,
        ⟨⟨false,172⟩,⟨false,273⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3171413616157⟩,⟨false,3172816443695⟩⟩, [
        ⟨⟨false,3162244415884⟩,⟨false,3163647722166⟩⟩,
        ⟨⟨true,198598097349⟩,⟨true,198202908511⟩⟩,
        ⟨⟨false,18269046858⟩,⟨false,18324134747⟩⟩, ⟨⟨true,1675119934⟩,⟨true,1667766549⟩⟩,
        ⟨⟨false,164577532⟩,⟨false,165541649⟩⟩, ⟨⟨true,16567065⟩,⟨true,16442083⟩⟩,
        ⟨⟨false,1688846⟩,⟨false,1704999⟩⟩, ⟨⟨true,177630⟩,⟨true,175464⟩⟩,
        ⟨⟨false,18437⟩,⟨false,18831⟩⟩, ⟨⟨true,2066⟩,⟨true,1893⟩⟩,
        ⟨⟨false,156⟩,⟨false,304⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3171413616157⟩,⟨false,3172816443695⟩⟩,
        ⟨⟨true,199436489506⟩,⟨true,199040091915⟩⟩,
        ⟨⟨false,18351665230⟩,⟨false,18407000791⟩⟩, ⟨⟨true,1683413838⟩,⟨true,1676021416⟩⟩,
        ⟨⟨false,165425531⟩,⟨false,166395238⟩⟩, ⟨⟨true,16655971⟩,⟨true,16530227⟩⟩,
        ⟨⟨false,1698136⟩,⟨false,1714390⟩⟩, ⟨⟨true,178632⟩,⟨true,176454⟩⟩,
        ⟨⟨false,18543⟩,⟨false,18936⟩⟩, ⟨⟨true,2078⟩,⟨true,1906⟩⟩,
        ⟨⟨false,156⟩,⟨false,305⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3298206494974⟩,⟨false,3299697021640⟩⟩, [
        ⟨⟨false,3288582926028⟩,⟨false,3290074593414⟩⟩,
        ⟨⟨true,188113900692⟩,⟨true,187705070570⟩⟩,
        ⟨⟨false,19174227853⟩,⟨false,19231320865⟩⟩, ⟨⟨true,1593922796⟩,⟨true,1586336493⟩⟩,
        ⟨⟨false,172119823⟩,⟨false,173111872⟩⟩, ⟨⟨true,15844601⟩,⟨true,15715984⟩⟩,
        ⟨⟨false,1759897⟩,⟨false,1776546⟩⟩, ⟨⟨true,170498⟩,⟨true,168237⟩⟩,
        ⟨⟨false,19147⟩,⟨false,19594⟩⟩, ⟨⟨true,2012⟩,⟨true,1791⟩⟩,
        ⟨⟨false,144⟩,⟨false,340⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3298206494974⟩,⟨false,3299697021640⟩⟩,
        ⟨⟨true,188911539107⟩,⟨true,188501512812⟩⟩,
        ⟨⟨false,19260633201⟩,⟨false,19317974036⟩⟩, ⟨⟨true,1601853737⟩,⟨true,1594228246⟩⟩,
        ⟨⟨false,173003526⟩,⟨false,174001243⟩⟩, ⟨⟨true,15929917⟩,⟨true,15800519⟩⟩,
        ⟨⟨false,1769554⟩,⟨false,1786311⟩⟩, ⟨⟨true,171464⟩,⟨true,169189⟩⟩,
        ⟨⟨false,19258⟩,⟨false,19702⟩⟩, ⟨⟨true,2024⟩,⟨true,1804⟩⟩,
        ⟨⟨false,144⟩,⟨false,341⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨true,687194767360⟩,⟨true,670014898176⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,687194767360⟩,⟨true,670014898176⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z18B0
