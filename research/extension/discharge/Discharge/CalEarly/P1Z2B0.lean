import Discharge.CalEarly.P1Z2D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z2B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z2D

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

private def midA : Iv := ⟨⟨false,7086721126252⟩,⟨false,7088352325275⟩⟩
private def halfA : Iv := ⟨⟨false,3663926546291⟩,⟨false,3663946602356⟩⟩
private def midB : Iv := ⟨⟨false,14543977723544⟩,⟨false,14545668209662⟩⟩
private def halfB : Iv := ⟨⟨false,3793330050996⟩,⟨false,3793369282036⟩⟩
private def midDiff : Iv := ⟨⟨true,7457315884389⟩,⟨true,7457256597289⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3703840719975⟩,⟨true,3703809778246⟩⟩,
    ⟨⟨false,128638609689⟩,⟨false,128638657233⟩⟩, ⟨⟨false,426462586⟩,⟨false,426554768⟩⟩,
    ⟨⟨true,20348450⟩,⟨true,20347422⟩⟩, ⟨⟨true,475490⟩,⟨true,475397⟩⟩,
    ⟨⟨false,24057⟩,⟨false,24064⟩⟩, ⟨⟨false,520⟩,⟨false,524⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3703807564218⟩,⟨false,3703842947843⟩⟩,
    ⟨⟨false,129375281787⟩,⟨false,129375637471⟩⟩, ⟨⟨false,811726392⟩,⟨false,811806179⟩⟩,
    ⟨⟨true,15789371⟩,⟨true,15788523⟩⟩, ⟨⟨true,769070⟩,⟨true,769013⟩⟩,
    ⟨⟨false,15111⟩,⟨false,15117⟩⟩, ⟨⟨false,808⟩,⟨false,812⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,922546894074⟩,⟨false,922702387389⟩⟩, [
        ⟨⟨false,918777967076⟩,⟨false,918936906081⟩⟩,
        ⟨⟨true,81717762639⟩,⟨true,81670904425⟩⟩, ⟨⟨false,7512337629⟩,⟨false,7521703594⟩⟩,
        ⟨⟨true,713809156⟩,⟨true,712290754⟩⟩, ⟨⟨false,69323849⟩,⟨false,69546626⟩⟩,
        ⟨⟨true,6928159⟩,⟨true,6897172⟩⟩, ⟨⟨false,698893⟩,⟨false,703095⟩⟩,
        ⟨⟨true,72468⟩,⟨true,71891⟩⟩, ⟨⟨false,7476⟩,⟨false,7580⟩⟩, ⟨⟨true,818⟩,⟨true,768⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩], [
        ⟨⟨false,922546894074⟩,⟨false,922702387389⟩⟩,
        ⟨⟨true,82075305481⟩,⟨true,82028142616⟩⟩, ⟨⟨false,7547110108⟩,⟨false,7556541896⟩⟩,
        ⟨⟨true,717279905⟩,⟨true,715750749⟩⟩, ⟨⟨false,69674496⟩,⟨false,69898857⟩⟩,
        ⟨⟨true,6964459⟩,⟨true,6933250⟩⟩, ⟨⟨false,702655⟩,⟨false,706883⟩⟩,
        ⟨⟨true,72868⟩,⟨true,72287⟩⟩, ⟨⟨false,7517⟩,⟨false,7623⟩⟩, ⟨⟨true,823⟩,⟨true,771⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1595412825376⟩,⟨false,1595611463727⟩⟩, [
        ⟨⟨false,1591219039995⟩,⟨false,1591421148914⟩⟩,
        ⟨⟨true,102822506284⟩,⟨true,102745534804⟩⟩, ⟨⟨false,8359891525⟩,⟨false,8372631874⟩⟩,
        ⟨⟨true,751942607⟩,⟨true,750162141⟩⟩, ⟨⟨false,71116862⟩,⟨false,71358832⟩⟩,
        ⟨⟨true,7017597⟩,⟨true,6985217⟩⟩, ⟨⟨false,703308⟩,⟨false,707646⟩⟩,
        ⟨⟨true,72727⟩,⟨true,72100⟩⟩, ⟨⟨false,7469⟩,⟨false,7621⟩⟩, ⟨⟨true,850⟩,⟨true,752⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1595412825376⟩,⟨false,1595611463727⟩⟩,
        ⟨⟨true,103199097540⟩,⟨true,103121749178⟩⟩, ⟨⟨false,8395562603⟩,⟨false,8408375307⟩⟩,
        ⟨⟨true,755458009⟩,⟨true,753666279⟩⟩, ⟨⟨false,71469735⟩,⟨false,71713323⟩⟩,
        ⟨⟨true,7054013⟩,⟨true,7021410⟩⟩, ⟨⟨false,707077⟩,⟨false,711440⟩⟩,
        ⟨⟨true,73127⟩,⟨true,72498⟩⟩, ⟨⟨false,7510⟩,⟨false,7664⟩⟩, ⟨⟨true,855⟩,⟨true,755⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2035009767566⟩,⟨false,2035247036190⟩⟩, [
        ⟨⟨false,2030598548611⟩,⟨false,2030839350282⟩⟩,
        ⟨⟨true,91146369819⟩,⟨true,91048466228⟩⟩, ⟨⟨false,8793829188⟩,⟨false,8807880039⟩⟩,
        ⟨⟨true,733496890⟩,⟨true,731613839⟩⟩, ⟨⟨false,71959939⟩,⟨false,72209481⟩⟩,
        ⟨⟨true,6977300⟩,⟨true,6944351⟩⟩, ⟨⟨false,705278⟩,⟨false,709690⟩⟩,
        ⟨⟨true,72647⟩,⟨true,71972⟩⟩, ⟨⟨false,7456⟩,⟨false,7656⟩⟩, ⟨⟨true,866⟩,⟨true,720⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2035009767566⟩,⟨false,2035247036190⟩⟩,
        ⟨⟨true,91513689779⟩,⟨true,91415444752⟩⟩, ⟨⟨false,8829922956⟩,⟨false,8844048147⟩⟩,
        ⟨⟨true,736992071⟩,⟨true,735097592⟩⟩, ⟨⟨false,72313812⟩,⟨false,72564984⟩⟩,
        ⟨⟨true,7013666⟩,⟨true,6980493⟩⟩, ⟨⟨false,709050⟩,⟨false,713487⟩⟩,
        ⟨⟨true,73047⟩,⟨true,72370⟩⟩, ⟨⟨false,7497⟩,⟨false,7699⟩⟩, ⟨⟨true,871⟩,⟨true,723⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2292266723345⟩,⟨false,2292562866645⟩⟩, [
        ⟨⟨false,2286892729345⟩,⟨false,2287193025560⟩⟩,
        ⟨⟨true,69388281235⟩,⟨true,69275414545⟩⟩, ⟨⟨false,10713668819⟩,⟨false,10729592158⟩⟩,
        ⟨⟨true,557935079⟩,⟨true,555812219⟩⟩, ⟨⟨false,88532455⟩,⟨false,88819024⟩⟩,
        ⟨⟨true,5369097⟩,⟨true,5330773⟩⟩, ⟨⟨false,865023⟩,⟨false,870205⟩⟩,
        ⟨⟨true,56481⟩,⟨true,55672⟩⟩, ⟨⟨false,9103⟩,⟨false,9355⟩⟩, ⟨⟨true,717⟩,⟨true,521⟩⟩,
        ⟨⟨false,27⟩,⟨false,221⟩⟩, ⟨⟨true,101⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2292266723345⟩,⟨false,2292562866645⟩⟩,
        ⟨⟨true,69667542394⟩,⟨true,69554366778⟩⟩, ⟨⟨false,10758080662⟩,⟨false,10774073320⟩⟩,
        ⟨⟨true,560623253⟩,⟨true,558488022⟩⟩, ⟨⟨false,88966493⟩,⟨false,89254911⟩⟩,
        ⟨⟨true,5397340⟩,⟨true,5358761⟩⟩, ⟨⟨false,869631⟩,⟨false,874842⟩⟩,
        ⟨⟨true,56791⟩,⟨true,55985⟩⟩, ⟨⟨false,9152⟩,⟨false,9407⟩⟩, ⟨⟨true,720⟩,⟨true,523⟩⟩,
        ⟨⟨false,28⟩,⟨false,221⟩⟩, ⟨⟨true,101⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1923347737930⟩,⟨false,1923962698921⟩⟩, [
        ⟨⟨false,1915038582069⟩,⟨false,1915650147441⟩⟩,
        ⟨⟨true,175518918487⟩,⟨true,175346443990⟩⟩,
        ⟨⟨false,16566109271⟩,⟨false,16597116900⟩⟩, ⟨⟨true,1612992767⟩,⟨true,1608226983⟩⟩,
        ⟨⟨false,159762855⟩,⟨false,160441933⟩⟩, ⟨⟨true,16271742⟩,⟨true,16178933⟩⟩,
        ⟨⟨false,1664676⟩,⟨false,1677066⟩⟩, ⟨⟨true,175185⟩,⟨true,173534⟩⟩,
        ⟨⟨false,18272⟩,⟨false,18518⟩⟩, ⟨⟨true,1992⟩,⟨true,1923⟩⟩,
        ⟨⟨false,185⟩,⟨false,237⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1923347737930⟩,⟨false,1923962698921⟩⟩,
        ⟨⟨true,176326847428⟩,⟨true,176153188246⟩⟩,
        ⟨⟨false,16646261326⟩,⟨false,16677485676⟩⟩, ⟨⟨true,1621143983⟩,⟨true,1616344773⟩⟩,
        ⟨⟨false,160598204⟩,⟨false,161282063⟩⟩, ⟨⟨true,16359495⟩,⟨true,16266031⟩⟩,
        ⟨⟨false,1673857⟩,⟨false,1686335⟩⟩, ⟨⟨true,176171⟩,⟨true,174510⟩⟩,
        ⟨⟨false,18379⟩,⟨false,18625⟩⟩, ⟨⟨true,2001⟩,⟨true,1936⟩⟩,
        ⟨⟨false,187⟩,⟨false,238⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2799759370446⟩,⟨false,2800608911943⟩⟩, [
        ⟨⟨false,2790821045214⟩,⟨false,2791666200122⟩⟩,
        ⟨⟨true,205439765804⟩,⟨true,205201635207⟩⟩,
        ⟨⟨false,17821562543⟩,⟨false,17858912940⟩⟩, ⟨⟨true,1671300774⟩,⟨true,1666048038⟩⟩,
        ⟨⟨false,162564691⟩,⟨false,163279251⟩⟩, ⟨⟨true,16414543⟩,⟨true,16319187⟩⟩,
        ⟨⟨false,1671841⟩,⟨false,1684445⟩⟩, ⟨⟨true,175594⟩,⟨true,173889⟩⟩,
        ⟨⟨false,18273⟩,⟨false,18567⟩⟩, ⟨⟨true,2024⟩,⟨true,1907⟩⟩,
        ⟨⟨false,169⟩,⟨false,269⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2799759370446⟩,⟨false,2800608911943⟩⟩,
        ⟨⟨true,206276813644⟩,⟨true,206037360452⟩⟩,
        ⟨⟨false,17903119233⟩,⟨false,17940698472⟩⟩, ⟨⟨true,1679523273⟩,⟨true,1674236169⟩⟩,
        ⟨⟨false,163403641⟩,⟨false,164123056⟩⟩, ⟨⟨true,16502488⟩,⟨true,16406473⟩⟩,
        ⟨⟨false,1681034⟩,⟨false,1693725⟩⟩, ⟨⟨true,176581⟩,⟨true,174866⟩⟩,
        ⟨⟨false,18380⟩,⟨false,18674⟩⟩, ⟨⟨true,2033⟩,⟨true,1920⟩⟩,
        ⟨⟨false,171⟩,⟨false,270⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3154681490365⟩,⟨false,3155645637223⟩⟩, [
        ⟨⟨false,3145590885004⟩,⟨false,3146550838065⟩⟩,
        ⟨⟨true,196899639592⟩,⟨true,196637976020⟩⟩,
        ⟨⟨false,18125255612⟩,⟨false,18163670662⟩⟩, ⟨⟨true,1658718708⟩,⟨true,1653396010⟩⟩,
        ⟨⟨false,163130399⟩,⟨false,163850035⟩⟩, ⟨⟨true,16387804⟩,⟨true,16292060⟩⟩,
        ⟨⟨false,1673132⟩,⟨false,1685801⟩⟩, ⟨⟨true,175548⟩,⟨true,173794⟩⟩,
        ⟨⟨false,18258⟩,⟨false,18600⟩⟩, ⟨⟨true,2040⟩,⟨true,1875⟩⟩,
        ⟨⟨false,153⟩,⟨false,301⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3154681490365⟩,⟨false,3155645637223⟩⟩,
        ⟨⟨true,197730364687⟩,⟨true,197467400233⟩⟩,
        ⟨⟨false,18207096845⟩,⟨false,18245740227⟩⟩, ⟨⟨true,1666927775⟩,⟨true,1661570618⟩⟩,
        ⟨⟨false,163970007⟩,⟨false,164694504⟩⟩, ⟨⟨true,16475716⟩,⟨true,16379310⟩⟩,
        ⟨⟨false,1682327⟩,⟨false,1695082⟩⟩, ⟨⟨true,176535⟩,⟨true,174771⟩⟩,
        ⟨⟨false,18365⟩,⟨false,18707⟩⟩, ⟨⟨true,2049⟩,⟨true,1888⟩⟩,
        ⟨⟨false,155⟩,⟨false,302⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3282419308786⟩,⟨false,3283450151999⟩⟩, [
        ⟨⟨false,3272870792363⟩,⟨false,3273897874246⟩⟩,
        ⟨⟨true,186331688160⟩,⟨true,186061925418⟩⟩,
        ⟨⟨false,19038126186⟩,⟨false,19077762818⟩⟩, ⟨⟨true,1576794272⟩,⟨true,1571334359⟩⟩,
        ⟨⟨false,170743357⟩,⟨false,171479867⟩⟩, ⟨⟨true,15658309⟩,⟨true,15560181⟩⟩,
        ⟨⟨false,1744899⟩,⟨false,1757924⟩⟩, ⟨⟨true,168341⟩,⟨true,166509⟩⟩,
        ⟨⟨false,18976⟩,⟨false,19369⟩⟩, ⟨⟨true,1986⟩,⟨true,1773⟩⟩,
        ⟨⟨false,141⟩,⟨false,337⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3282419308786⟩,⟨false,3283450151999⟩⟩,
        ⟨⟨true,187121321882⟩,⟨true,186850265000⟩⟩,
        ⟨⟨false,19123787418⟩,⟨false,19163651793⟩⟩, ⟨⟨true,1584637071⟩,⟨true,1579142730⟩⟩,
        ⟨⟨false,171619007⟩,⟨false,172360427⟩⟩, ⟨⟨true,15742593⟩,⟨true,15643795⟩⟩,
        ⟨⟨false,1754466⟩,⟨false,1767578⟩⟩, ⟨⟨true,169291⟩,⟨true,167448⟩⟩,
        ⟨⟨false,19087⟩,⟨false,19478⟩⟩, ⟨⟨true,1995⟩,⟨true,1786⟩⟩,
        ⟨⟨false,143⟩,⟨false,338⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨true,1065151889408⟩,⟨true,1056561954816⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,1065151889408⟩,⟨true,1056561954816⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z2B0
