import Discharge.CalEarly.P1Z40D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z40B1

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

private def midA : Iv := ⟨⟨false,7305093465279⟩,⟨false,7308353915361⟩⟩
private def halfA : Iv := ⟨⟨false,3666509040485⟩,⟨false,3666548170643⟩⟩
private def midB : Iv := ⟨⟨false,14770091741534⟩,⟨false,14773468869488⟩⟩
private def halfB : Iv := ⟨⟨false,3798489235766⟩,⟨false,3798566783490⟩⟩
private def midDiff : Iv := ⟨⟨true,7465114954130⟩,⟨true,7464998276253⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3708055634663⟩,⟨true,3707992238629⟩⟩,
    ⟨⟨false,128644106920⟩,⟨false,128644193820⟩⟩, ⟨⟨false,438786336⟩,⟨false,438969998⟩⟩,
    ⟨⟨true,20214037⟩,⟨true,20212013⟩⟩, ⟨⟨true,487110⟩,⟨true,486934⟩⟩,
    ⟨⟨false,23753⟩,⟨false,23762⟩⟩, ⟨⟨false,532⟩,⟨false,536⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3707992450435⟩,⟨false,3708055478169⟩⟩,
    ⟨⟨false,129420696361⟩,⟨false,129421386709⟩⟩, ⟨⟨false,822401271⟩,⟨false,822560452⟩⟩,
    ⟨⟨true,15678168⟩,⟨true,15676516⟩⟩, ⟨⟨true,776033⟩,⟨true,775925⟩⟩,
    ⟨⟨false,14923⟩,⟨false,14930⟩⟩, ⟨⟨false,817⟩,⟨false,820⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,941595244437⟩,⟨false,941897199562⟩⟩, [
        ⟨⟨false,937738363938⟩,⟨false,938045724653⟩⟩,
        ⟨⟨true,83532826384⟩,⟨true,83443026563⟩⟩, ⟨⟨false,7682584194⟩,⟨false,7698484359⟩⟩,
        ⟨⟨true,731417892⟩,⟨true,729043060⟩⟩, ⟨⟨false,71006466⟩,⟨false,71335200⟩⟩,
        ⟨⟨true,7112892⟩,⟨true,7069131⟩⟩, ⟨⟨false,716725⟩,⟨false,722446⟩⟩,
        ⟨⟨true,74526⟩,⟨true,73759⟩⟩, ⟨⟨false,7673⟩,⟨false,7797⟩⟩, ⟨⟨true,841⟩,⟨true,788⟩⟩,
        ⟨⟨false,64⟩,⟨false,113⟩⟩, ⟨⟨true,39⟩,⟨false,11⟩⟩], [
        ⟨⟨false,941595244437⟩,⟨false,941897199562⟩⟩,
        ⟨⟨true,83898962169⟩,⟨true,83808896668⟩⟩, ⟨⟨false,7718222544⟩,⟨false,7734196999⟩⟩,
        ⟨⟨true,734979072⟩,⟨true,732591452⟩⟩, ⟨⟨false,71366272⟩,⟨false,71696917⟩⟩,
        ⟨⟨true,7150198⟩,⟨true,7106171⟩⟩, ⟨⟨false,720588⟩,⟨false,726342⟩⟩,
        ⟨⟨true,74935⟩,⟨true,74167⟩⟩, ⟨⟨false,7716⟩,⟨false,7844⟩⟩, ⟨⟨true,846⟩,⟨true,792⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,39⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1619302896011⟩,⟨false,1619686827663⟩⟩, [
        ⟨⟨false,1615015504188⟩,⟨false,1615405135711⟩⟩,
        ⟨⟨true,104880791025⟩,⟨true,104738682942⟩⟩, ⟨⟨false,8540473635⟩,⟨false,8561136071⟩⟩,
        ⟨⟨true,770145400⟩,⟨true,767424117⟩⟩, ⟨⟨false,72825487⟩,⟨false,73178511⟩⟩,
        ⟨⟨true,7203997⟩,⟨true,7158537⟩⟩, ⟨⟨false,721216⟩,⟨false,727087⟩⟩,
        ⟨⟨true,74789⟩,⟨true,73972⟩⟩, ⟨⟨false,7666⟩,⟨false,7838⟩⟩, ⟨⟨true,873⟩,⟨true,772⟩⟩,
        ⟨⟨false,48⟩,⟨false,145⟩⟩, ⟨⟨true,71⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1619302896011⟩,⟨false,1619686827663⟩⟩,
        ⟨⟨true,105266246754⟩,⟨true,105123809882⟩⟩, ⟨⟨false,8577024735⟩,⟨false,8597768264⟩⟩,
        ⟨⟨true,773752010⟩,⟨true,771017392⟩⟩, ⟨⟨false,73187556⟩,⟨false,73542530⟩⟩,
        ⟨⟨true,7241420⟩,⟨true,7195695⟩⟩, ⟨⟨false,725085⟩,⟨false,730990⟩⟩,
        ⟨⟨true,75198⟩,⟨true,74380⟩⟩, ⟨⟨false,7709⟩,⟨false,7885⟩⟩, ⟨⟨true,878⟩,⟨true,776⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,71⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2056140397640⟩,⟨false,2056584961603⟩⟩, [
        ⟨⟨false,2051638145811⟩,⟨false,2052088801721⟩⟩,
        ⟨⟨true,93335561527⟩,⟨true,93158777938⟩⟩, ⟨⟨false,8968588045⟩,⟨false,8991260674⟩⟩,
        ⟨⟨true,751979540⟩,⟨true,749117541⟩⟩, ⟨⟨false,73654498⟩,⟨false,74017217⟩⟩,
        ⟨⟨true,7164431⟩,⟨true,7118279⟩⟩, ⟨⟨false,723147⟩,⟨false,729100⟩⟩,
        ⟨⟨true,74711⟩,⟨true,73845⟩⟩, ⟨⟨false,7653⟩,⟨false,7873⟩⟩, ⟨⟨true,889⟩,⟨true,740⟩⟩,
        ⟨⟨false,32⟩,⟨false,177⟩⟩, ⟨⟨true,87⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2056140397640⟩,⟨false,2056584961603⟩⟩,
        ⟨⟨true,93711873931⟩,⟨true,93534802044⟩⟩, ⟨⟨false,9005555328⟩,⟨false,9028311029⟩⟩,
        ⟨⟨true,755566264⟩,⟨true,752690763⟩⟩, ⟨⟨false,74017549⟩,⟨false,74382228⟩⟩,
        ⟨⟨true,7201806⟩,⟨true,7155386⟩⟩, ⟨⟨false,727017⟩,⟨false,733005⟩⟩,
        ⟨⟨true,75120⟩,⟨true,74253⟩⟩, ⟨⟨false,7696⟩,⟨false,7920⟩⟩, ⟨⟨true,894⟩,⟨true,744⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,87⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2308310104572⟩,⟨false,2308851088709⟩⟩, [
        ⟨⟨false,2302866033915⟩,⟨false,2303414204254⟩⟩,
        ⟨⟨true,72037540365⟩,⟨true,71835295307⟩⟩, ⟨⟨false,10845370534⟩,⟨false,10871455738⟩⟩,
        ⟨⟨true,580558468⟩,⟨true,577267015⟩⟩, ⟨⟨false,89818908⟩,⟨false,90240746⟩⟩,
        ⟨⟨true,5597325⟩,⟨true,5543268⟩⟩, ⟨⟨false,878675⟩,⟨false,885687⟩⟩,
        ⟨⟨true,58983⟩,⟨true,57953⟩⟩, ⟨⟨false,9254⟩,⟨false,9530⟩⟩, ⟨⟨true,744⟩,⟨true,546⟩⟩,
        ⟨⟨false,28⟩,⟨false,222⟩⟩, ⟨⟨true,103⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2308310104572⟩,⟨false,2308851088709⟩⟩,
        ⟨⟨true,72327815903⟩,⟨true,72125327163⟩⟩, ⟨⟨false,10890456049⟩,⟨false,10916620897⟩⟩,
        ⟨⟨true,583358279⟩,⟨true,580052135⟩⟩, ⟨⟨false,90260050⟩,⟨false,90684133⟩⟩,
        ⟨⟨true,5626795⟩,⟨true,5572428⟩⟩, ⟨⟨false,883360⟩,⟨false,890410⟩⟩,
        ⟨⟨true,59303⟩,⟨true,58275⟩⟩, ⟨⟨false,9305⟩,⟨false,9585⟩⟩, ⟨⟨true,748⟩,⟨true,549⟩⟩,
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
    ⟨true, ⟨⟨false,1969479172086⟩,⟨false,1970479433655⟩⟩, [
        ⟨⟨false,1960958562213⟩,⟨false,1961958130840⟩⟩,
        ⟨⟨true,179899270875⟩,⟨true,179636307092⟩⟩,
        ⟨⟨false,16978489083⟩,⟨false,17023054583⟩⟩, ⟨⟨true,1655388535⟩,⟨true,1648831780⟩⟩,
        ⟨⟨false,163841151⟩,⟨false,164744774⟩⟩, ⟨⟨true,16715548⟩,⟨true,16595276⟩⟩,
        ⟨⟨false,1707749⟩,⟨false,1723456⟩⟩, ⟨⟨true,180087⟩,⟨true,178041⟩⟩,
        ⟨⟨false,18749⟩,⟨false,19043⟩⟩, ⟨⟨true,2050⟩,⟨true,1973⟩⟩,
        ⟨⟨false,191⟩,⟨false,243⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1969479172086⟩,⟨false,1970479433655⟩⟩,
        ⟨⟨true,180728001384⟩,⟨true,180463857070⟩⟩,
        ⟨⟨false,17060729705⟩,⟨false,17105536459⟩⟩, ⟨⟨true,1663757855⟩,⟨true,1657162704⟩⟩,
        ⟨⟨false,164698543⟩,⟨false,165607717⟩⟩, ⟨⟨true,16805715⟩,⟨true,16684680⟩⟩,
        ⟨⟨false,1717175⟩,⟨false,1732981⟩⟩, ⟨⟨true,181102⟩,⟨true,179044⟩⟩,
        ⟨⟨false,18855⟩,⟨false,19153⟩⟩, ⟨⟨true,2061⟩,⟨true,1985⟩⟩,
        ⟨⟨false,194⟩,⟨false,243⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2853585505568⟩,⟨false,2854888661636⟩⟩, [
        ⟨⟨false,2844428472244⟩,⟨false,2845730622279⟩⟩,
        ⟨⟨true,210139406542⟩,⟨true,209784524212⟩⟩,
        ⟨⟨false,18246884676⟩,⟨false,18299553059⟩⟩, ⟨⟨true,1714409069⟩,⟨true,1707254424⟩⟩,
        ⟨⟨false,166671832⟩,⟨false,167617786⟩⟩, ⟨⟨true,16860179⟩,⟨true,16736943⟩⟩,
        ⟨⟨false,1714986⟩,⟨false,1730930⟩⟩, ⟨⟨true,180502⟩,⟨true,178399⟩⟩,
        ⟨⟨false,18750⟩,⟨false,19092⟩⟩, ⟨⟨true,2082⟩,⟨true,1957⟩⟩,
        ⟨⟨false,175⟩,⟨false,275⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2853585505568⟩,⟨false,2854888661636⟩⟩,
        ⟨⟨true,210997579331⟩,⟨true,210641389189⟩⟩,
        ⟨⟨false,18330545898⟩,⟨false,18383468013⟩⟩, ⟨⟨true,1722850510⟩,⟨true,1715656474⟩⟩,
        ⟨⟨false,167532867⟩,⟨false,168484446⟩⟩, ⟨⟨true,16950541⟩,⟨true,16826539⟩⟩,
        ⟨⟨false,1724423⟩,⟨false,1740466⟩⟩, ⟨⟨true,181517⟩,⟨true,179405⟩⟩,
        ⟨⟨false,18856⟩,⟨false,19202⟩⟩, ⟨⟨true,2093⟩,⟨true,1969⟩⟩,
        ⟨⟨false,178⟩,⟨false,275⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3206177090478⟩,⟨false,3207614875543⟩⟩, [
        ⟨⟨false,3196868958519⟩,⟨false,3198306135177⟩⟩,
        ⟨⟨true,201670604088⟩,⟨true,201282663568⟩⟩,
        ⟨⟨false,18547786079⟩,⟨false,18601969210⟩⟩, ⟨⟨true,1701944965⟩,⟨true,1694697020⟩⟩,
        ⟨⟨false,167232309⟩,⟨false,168184617⟩⟩, ⟨⟨true,16833680⟩,⟨true,16709981⟩⟩,
        ⟨⟨false,1716266⟩,⟨false,1732279⟩⟩, ⟨⟨true,180456⟩,⟨true,178305⟩⟩,
        ⟨⟨false,18735⟩,⟨false,19125⟩⟩, ⟨⟨true,2098⟩,⟨true,1925⟩⟩,
        ⟨⟨false,159⟩,⟨false,307⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3206177090478⟩,⟨false,3207614875543⟩⟩,
        ⟨⟨true,202522505830⟩,⟨true,202133282187⟩⟩,
        ⟨⟨false,18631729629⟩,⟨false,18686165815⟩⟩, ⟨⟨true,1710373085⟩,⟨true,1703085649⟩⟩,
        ⟨⟨false,168093998⟩,⟨false,169051937⟩⟩, ⟨⟨true,16924010⟩,⟨true,16799544⟩⟩,
        ⟨⟨false,1725706⟩,⟨false,1741815⟩⟩, ⟨⟨true,181471⟩,⟨true,179311⟩⟩,
        ⟨⟨false,18841⟩,⟨false,19235⟩⟩, ⟨⟨true,2109⟩,⟨true,1937⟩⟩,
        ⟨⟨false,162⟩,⟨false,307⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3331097212157⟩,⟨false,3332622375361⟩⟩, [
        ⟨⟨false,3321341171849⟩,⟨false,3322866334352⟩⟩,
        ⟨⟨true,191337615123⟩,⟨true,190936804653⟩⟩,
        ⟨⟨false,19440185425⟩,⟨false,19496255670⟩⟩, ⟨⟨true,1621870550⟩,⟨true,1614404464⟩⟩,
        ⟨⟨false,174672690⟩,⟨false,175651111⟩⟩, ⟨⟨true,16120726⟩,⟨true,15993609⟩⟩,
        ⟨⟨false,1786412⟩,⟨false,1802897⟩⟩, ⟨⟨true,173409⟩,⟨true,171171⟩⟩,
        ⟨⟨false,19437⟩,⟨false,19879⟩⟩, ⟨⟨true,2046⟩,⟨true,1824⟩⟩,
        ⟨⟨false,147⟩,⟨false,343⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3331097212157⟩,⟨false,3332622375361⟩⟩,
        ⟨⟨true,192149330557⟩,⟨true,191747247186⟩⟩,
        ⟨⟨false,19527864411⟩,⟨false,19584187895⟩⟩, ⟨⟨true,1629940521⟩,⟨true,1622434800⟩⟩,
        ⟨⟨false,175569625⟩,⟨false,176553749⟩⟩, ⟨⟨true,16207510⟩,⟨true,16079609⟩⟩,
        ⟨⟨false,1796213⟩,⟨false,1812798⟩⟩, ⟨⟨true,174388⟩,⟨true,172140⟩⟩,
        ⟨⟨false,19548⟩,⟨false,19993⟩⟩, ⟨⟨true,2056⟩,⟨true,1836⟩⟩,
        ⟨⟨false,150⟩,⟨false,343⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨false,85899345920⟩,⟨false,103079215104⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,85899345920⟩,⟨false,103079215104⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z40B1
