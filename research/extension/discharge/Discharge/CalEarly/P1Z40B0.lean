import Discharge.CalEarly.P1Z40D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z40B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z40D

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

private def midA : Iv := ⟨⟨false,7301833049831⟩,⟨false,7305093465287⟩⟩
private def halfA : Iv := ⟨⟨false,3666469927789⟩,⟨false,3666509040493⟩⟩
private def midB : Iv := ⟨⟨false,14766714681921⟩,⟨false,14770091741570⟩⟩
private def halfB : Iv := ⟨⟨false,3798411704297⟩,⟨false,3798489235795⟩⟩
private def midDiff : Iv := ⟨⟨true,7464998276286⟩,⟨true,7464881632087⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3707992623781⟩,⟨true,3707929266262⟩⟩,
    ⟨⟨false,128644020289⟩,⟨false,128644107045⟩⟩, ⟨⟨false,438602815⟩,⟨false,438786465⟩⟩,
    ⟨⟨true,20216055⟩,⟨true,20214032⟩⟩, ⟨⟨true,486939⟩,⟨true,486763⟩⟩,
    ⟨⟨false,23758⟩,⟨false,23766⟩⟩, ⟨⟨false,532⟩,⟨false,535⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3707929494871⟩,⟨false,3707992450484⟩⟩,
    ⟨⟨false,129420006459⟩,⟨false,129420696433⟩⟩, ⟨⟨false,822242176⟩,⟨false,822401350⟩⟩,
    ⟨⟨true,15679809⟩,⟨true,15678156⟩⟩, ⟨⟨true,775930⟩,⟨true,775822⟩⟩,
    ⟨⟨false,14926⟩,⟨false,14932⟩⟩, ⟨⟨false,817⟩,⟨false,820⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,941307605686⟩,⟨false,941609485632⟩⟩, [
        ⟨⟨false,937456765917⟩,⟨false,937764044062⟩⟩,
        ⟨⟨true,83453096923⟩,⟨true,83363384960⟩⟩, ⟨⟨false,7670569371⟩,⟨false,7686446772⟩⟩,
        ⟨⟨true,729854864⟩,⟨true,727484552⟩⟩, ⟨⟨false,70815809⟩,⟨false,71143766⟩⟩,
        ⟨⟨true,7090050⟩,⟨true,7046417⟩⟩, ⟨⟨false,714056⟩,⟨false,719752⟩⟩,
        ⟨⟨true,74211⟩,⟨true,73447⟩⟩, ⟨⟨false,7635⟩,⟨false,7762⟩⟩, ⟨⟨true,836⟩,⟨true,784⟩⟩,
        ⟨⟨false,63⟩,⟨false,113⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,941307605686⟩,⟨false,941609485632⟩⟩,
        ⟨⟨true,83818449332⟩,⟨true,83728471971⟩⟩, ⟨⟨false,7706111936⟩,⟨false,7722063478⟩⟩,
        ⟨⟨true,733404602⟩,⟨true,731021528⟩⟩, ⟨⟨false,71174275⟩,⟨false,71504131⟩⟩,
        ⟨⟨true,7127200⟩,⟨true,7083297⟩⟩, ⟨⟨false,717893⟩,⟨false,723632⟩⟩,
        ⟨⟨true,74618⟩,⟨true,73852⟩⟩, ⟨⟨false,7681⟩,⟨false,7805⟩⟩, ⟨⟨true,841⟩,⟨true,789⟩⟩,
        ⟨⟨false,64⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1618942570316⟩,⟨false,1619326378545⟩⟩, [
        ⟨⟨false,1614662507592⟩,⟨false,1615052010363⟩⟩,
        ⟨⟨true,104759245604⟩,⟨true,104617265932⟩⟩, ⟨⟨false,8525886559⟩,⟨false,8546517723⟩⟩,
        ⟨⟨true,768427721⟩,⟨true,765711949⟩⟩, ⟨⟨false,72625742⟩,⟨false,72977881⟩⟩,
        ⟨⟨true,7180611⟩,⟨true,7135286⟩⟩, ⟨⟨false,718512⟩,⟨false,724362⟩⟩,
        ⟨⟨true,74472⟩,⟨true,73659⟩⟩, ⟨⟨false,7628⟩,⟨false,7803⟩⟩, ⟨⟨true,868⟩,⟨true,768⟩⟩,
        ⟨⟨false,47⟩,⟨false,145⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1618942570316⟩,⟨false,1619326378545⟩⟩,
        ⟨⟨true,105143840755⟩,⟨true,105001532691⟩⟩, ⟨⟨false,8562337312⟩,⟨false,8583049392⟩⟩,
        ⟨⟨true,772022624⟩,⟨true,769293534⟩⟩, ⟨⟨false,72986453⟩,⟨false,73340536⟩⟩,
        ⟨⟨true,7217877⟩,⟨true,7172283⟩⟩, ⟨⟨false,722356⟩,⟨false,728247⟩⟩,
        ⟨⟨true,74879⟩,⟨true,74065⟩⟩, ⟨⟨false,7674⟩,⟨false,7846⟩⟩, ⟨⟨true,873⟩,⟨true,773⟩⟩,
        ⟨⟨false,48⟩,⟨false,146⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2055820835488⟩,⟨false,2056265252590⟩⟩, [
        ⟨⟨false,2051325215686⟩,⟨false,2051775720781⟩⟩,
        ⟨⟨true,93187456051⟩,⟨true,93010814359⟩⟩, ⟨⟨false,8955391777⟩,⟨false,8978034885⟩⟩,
        ⟨⟨true,750185154⟩,⟨true,747328349⟩⟩, ⟨⟨false,73459071⟩,⟨false,73820934⟩⟩,
        ⟨⟨true,7140799⟩,⟨true,7094778⟩⟩, ⟨⟨false,720456⟩,⟨false,726390⟩⟩,
        ⟨⟨true,74393⟩,⟨true,73531⟩⟩, ⟨⟨false,7615⟩,⟨false,7838⟩⟩, ⟨⟨true,884⟩,⟨true,736⟩⟩,
        ⟨⟨false,31⟩,⟨false,177⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2055820835488⟩,⟨false,2056265252590⟩⟩,
        ⟨⟨true,93562869370⟩,⟨true,93385939865⟩⟩, ⟨⟨false,8992260880⟩,⟨false,9014986885⟩⟩,
        ⟨⟨true,753760051⟩,⟨true,750889754⟩⟩, ⟨⟨false,73820767⟩,⟨false,74184587⟩⟩,
        ⟨⟨true,7178015⟩,⟨true,7131727⟩⟩, ⟨⟨false,724303⟩,⟨false,730278⟩⟩,
        ⟨⟨true,74800⟩,⟨true,73937⟩⟩, ⟨⟨false,7661⟩,⟨false,7881⟩⟩, ⟨⟨true,889⟩,⟨true,741⟩⟩,
        ⟨⟨false,32⟩,⟨false,178⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2308065253749⟩,⟨false,2308606096351⟩⟩, [
        ⟨⟨false,2302626294887⟩,⟨false,2303174319912⟩⟩,
        ⟨⟨true,71868601787⟩,⟨true,71666497457⟩⟩, ⟨⟨false,10835202254⟩,⟨false,10861260161⟩⟩,
        ⟨⟨true,578386117⟩,⟨true,575099388⟩⟩, ⟨⟨false,89668130⟩,⟨false,90089211⟩⟩,
        ⟨⟨true,5568531⟩,⟨true,5514588⟩⟩, ⟨⟨false,876577⟩,⟨false,883573⟩⟩,
        ⟨⟨true,58595⟩,⟨true,57572⟩⟩, ⟨⟨false,9223⟩,⟨false,9501⟩⟩, ⟨⟨true,738⟩,⟨true,542⟩⟩,
        ⟨⟨false,27⟩,⟨false,222⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2308065253749⟩,⟨false,2308606096351⟩⟩,
        ⟨⟨true,72157788495⟩,⟨true,71955440962⟩⟩, ⟨⟨false,10880212009⟩,⟨false,10906349390⟩⟩,
        ⟨⟨true,581171502⟩,⟨true,577870098⟩⟩, ⟨⟨false,90108218⟩,⟨false,90531529⟩⟩,
        ⟨⟨true,5597805⟩,⟨true,5543555⟩⟩, ⟨⟨false,881244⟩,⟨false,888282⟩⟩,
        ⟨⟨true,58917⟩,⟨true,57891⟩⟩, ⟨⟨false,9278⟩,⟨false,9555⟩⟩, ⟨⟨true,743⟩,⟨true,546⟩⟩,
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
    ⟨true, ⟨⟨false,1968780662625⟩,⟨false,1969780292067⟩⟩, [
        ⟨⟨false,1960253046785⟩,⟨false,1961251972433⟩⟩,
        ⟨⟨true,179943855749⟩,⟨true,179681103823⟩⟩,
        ⟨⟨false,16992442165⟩,⟨false,17036991432⟩⟩, ⟨⟨true,1657642937⟩,⟨true,1651085176⟩⟩,
        ⟨⟨false,164151150⟩,⟨false,165055388⟩⟩, ⟨⟨true,16755593⟩,⟨true,16635187⟩⟩,
        ⟨⟨false,1712716⟩,⟨false,1728450⟩⟩, ⟨⟨true,180700⟩,⟨true,178648⟩⟩,
        ⟨⟨false,18821⟩,⟨false,19118⟩⟩, ⟨⟨true,2059⟩,⟨true,1984⟩⟩,
        ⟨⟨false,193⟩,⟨false,243⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1968780662625⟩,⟨false,1969780292067⟩⟩,
        ⟨⟨true,180773718796⟩,⟨true,180509785194⟩⟩,
        ⟨⟨false,17074838434⟩,⟨false,17119629214⟩⟩, ⟨⟨true,1666032350⟩,⟨true,1659436137⟩⟩,
        ⟨⟨false,165011037⟩,⟨false,165920836⟩⟩, ⟨⟨true,16846065⟩,⟨true,16724894⟩⟩,
        ⟨⟨false,1722181⟩,⟨false,1738011⟩⟩, ⟨⟨true,181721⟩,⟨true,179653⟩⟩,
        ⟨⟨false,18929⟩,⟨false,19227⟩⟩, ⟨⟨true,2069⟩,⟨true,1995⟩⟩,
        ⟨⟨false,194⟩,⟨false,243⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2852771258375⟩,⟨false,2854073614618⟩⟩, [
        ⟨⟨false,2843605611540⟩,⟨false,2844906949988⟩⟩,
        ⟨⟨true,210229348275⟩,⟨true,209874743981⟩⟩,
        ⟨⟨false,18264048345⟩,⟨false,18316704904⟩⟩, ⟨⟨true,1716870459⟩,⟨true,1709713826⟩⟩,
        ⟨⟨false,166994612⟩,⟨false,167941294⟩⟩, ⟨⟨true,16901014⟩,⟨true,16777636⟩⟩,
        ⟨⟨false,1720000⟩,⟨false,1735974⟩⟩, ⟨⟨true,181117⟩,⟨true,179011⟩⟩,
        ⟨⟨false,18822⟩,⟨false,19167⟩⟩, ⟨⟨true,2091⟩,⟨true,1968⟩⟩,
        ⟨⟨false,177⟩,⟨false,275⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2852771258375⟩,⟨false,2854073614618⟩⟩,
        ⟨⟨true,211088757080⟩,⟨true,210732843563⟩⟩,
        ⟨⟨false,18347871623⟩,⟨false,18400782205⟩⟩, ⟨⟨true,1725332383⟩,⟨true,1718136309⟩⟩,
        ⟨⟨false,167858163⟩,⟨false,168810481⟩⟩, ⟨⟨true,16991681⟩,⟨true,16867534⟩⟩,
        ⟨⟨false,1729476⟩,⟨false,1745544⟩⟩, ⟨⟨true,182139⟩,⟨true,180016⟩⟩,
        ⟨⟨false,18930⟩,⟨false,19276⟩⟩, ⟨⟨true,2101⟩,⟨true,1979⟩⟩,
        ⟨⟨false,178⟩,⟨false,275⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3205397293149⟩,⟨false,3206834236559⟩⟩, [
        ⟨⟨false,3196081010022⟩,⟨false,3197517330966⟩⟩,
        ⟨⟨true,201779505809⟩,⟨true,201391862366⟩⟩,
        ⟨⟨false,18564029515⟩,⟨false,18618197870⟩⟩, ⟨⟨true,1704455810⟩,⟨true,1697206147⟩⟩,
        ⟨⟨false,167552342⟩,⟨false,168505355⟩⟩, ⟨⟨true,16874670⟩,⟨true,16750832⟩⟩,
        ⟨⟨false,1721271⟩,⟨false,1737313⟩⟩, ⟨⟨true,181071⟩,⟨true,178917⟩⟩,
        ⟨⟨false,18807⟩,⟨false,19200⟩⟩, ⟨⟨true,2107⟩,⟨true,1936⟩⟩,
        ⟨⟨false,161⟩,⟨false,307⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3205397293149⟩,⟨false,3206834236559⟩⟩,
        ⟨⟨true,202632668408⟩,⟨true,202243740373⟩⟩,
        ⟨⟨false,18648133738⟩,⟨false,18702555444⟩⟩, ⟨⟨true,1712904488⟩,⟨true,1705615288⟩⟩,
        ⟨⟨false,168416543⟩,⟨false,169375195⟩⟩, ⟨⟨true,16965305⟩,⟨true,16840698⟩⟩,
        ⟨⟨false,1730748⟩,⟨false,1746885⟩⟩, ⟨⟨true,182093⟩,⟨true,179922⟩⟩,
        ⟨⟨false,18915⟩,⟨false,19309⟩⟩, ⟨⟨true,2117⟩,⟨true,1947⟩⟩,
        ⟨⟨false,162⟩,⟨false,307⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3330358787584⟩,⟨false,3331883113485⟩⟩, [
        ⟨⟨false,3320595033642⟩,⟨false,3322119343972⟩⟩,
        ⟨⟨true,191450094011⟩,⟨true,191049584743⟩⟩,
        ⟨⟨false,19455559672⟩,⟨false,19511612850⟩⟩, ⟨⟨true,1624505898⟩,⟨true,1617038513⟩⟩,
        ⟨⟨false,174977106⟩,⟨false,175956175⟩⟩, ⟨⟨true,16163579⟩,⟨true,16036334⟩⟩,
        ⟨⟨false,1791198⟩,⟨false,1807709⟩⟩, ⟨⟨true,174052⟩,⟨true,171808⟩⟩,
        ⟨⟨false,19507⟩,⟨false,19950⟩⟩, ⟨⟨true,2055⟩,⟨true,1836⟩⟩,
        ⟨⟨false,149⟩,⟨false,343⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3330358787584⟩,⟨false,3331883113485⟩⟩,
        ⟨⟨true,192263132899⟩,⟨true,191861349247⟩⟩,
        ⟨⟨false,19543391481⟩,⟨false,19599698191⟩⟩, ⟨⟨true,1632597361⟩,⟨true,1625090302⟩⟩,
        ⟨⟨false,175876444⟩,⟨false,176861219⟩⟩, ⟨⟨true,16250681⟩,⟨true,16122650⟩⟩,
        ⟨⟨false,1801037⟩,⟨false,1817646⟩⟩, ⟨⟨true,175036⟩,⟨true,172773⟩⟩,
        ⟨⟨false,19618⟩,⟨false,20064⟩⟩, ⟨⟨true,2065⟩,⟨true,1846⟩⟩,
        ⟨⟨false,150⟩,⟨false,343⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨false,68719476736⟩,⟨false,85899345920⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,68719476736⟩,⟨false,85899345920⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z40B0
