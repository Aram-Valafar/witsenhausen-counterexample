import Discharge.CalEarly.P1Z10D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z10B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z10D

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

private def midA : Iv := ⟨⟨false,7112787272986⟩,⟨false,7114418333457⟩⟩
private def halfA : Iv := ⟨⟨false,3664230788855⟩,⟨false,3664250775062⟩⟩
private def midB : Iv := ⟨⟨false,14570960298818⟩,⟨false,14572650511288⟩⟩
private def halfB : Iv := ⟨⟨false,3793942236972⟩,⟨false,3793981402773⟩⟩
private def midDiff : Iv := ⟨⟨true,7458232177832⟩,⟨true,7458173025828⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3704336230772⟩,⟨true,3704305221849⟩⟩,
    ⟨⟨false,128639233415⟩,⟨false,128639280360⟩⟩, ⟨⟨false,427936967⟩,⟨false,428029098⟩⟩,
    ⟨⟨true,20332495⟩,⟨true,20331470⟩⟩, ⟨⟨true,476878⟩,⟨true,476787⟩⟩,
    ⟨⟨false,24022⟩,⟨false,24029⟩⟩, ⟨⟨false,521⟩,⟨false,525⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3704303296657⟩,⟨false,3704338169800⟩⟩,
    ⟨⟨false,129380617277⟩,⟨false,129380971459⟩⟩, ⟨⟨false,813002642⟩,⟨false,813082399⟩⟩,
    ⟨⟨true,15775959⟩,⟨true,15775116⟩⟩, ⟨⟨true,769897⟩,⟨true,769840⟩⟩,
    ⟨⟨false,15089⟩,⟨false,15094⟩⟩, ⟨⟨false,809⟩,⟨false,813⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,924797801413⟩,⟨false,924953445300⟩⟩, [
        ⟨⟨false,921019055605⟩,⟨false,921178164548⟩⟩,
        ⟨⟨true,81924242957⟩,⟨true,81877136622⟩⟩, ⟨⟨false,7531885768⟩,⟨false,7541297154⟩⟩,
        ⟨⟨true,715716789⟩,⟨true,714191526⟩⟩, ⟨⟨false,69512702⟩,⟨false,69736440⟩⟩,
        ⟨⟨true,6947394⟩,⟨true,6916279⟩⟩, ⟨⟨false,700856⟩,⟨false,705073⟩⟩,
        ⟨⟨true,72675⟩,⟨true,72095⟩⟩, ⟨⟨false,7498⟩,⟨false,7601⟩⟩, ⟨⟨true,819⟩,⟨true,770⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩], [
        ⟨⟨false,924797801413⟩,⟨false,924953445300⟩⟩,
        ⟨⟨true,82282740921⟩,⟨true,82235328689⟩⟩, ⟨⟨false,7566753041⟩,⟨false,7576230494⟩⟩,
        ⟨⟨true,719197170⟩,⟨true,717661108⟩⟩, ⟨⟨false,69864335⟩,⟨false,70089662⟩⟩,
        ⟨⟨true,6983794⟩,⟨true,6952460⟩⟩, ⟨⟨false,704628⟩,⟨false,708870⟩⟩,
        ⟨⟨true,73076⟩,⟨true,72491⟩⟩, ⟨⟨false,7538⟩,⟨false,7645⟩⟩, ⟨⟨true,825⟩,⟨true,774⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1598238853634⟩,⟨false,1598437884093⟩⟩, [
        ⟨⟨false,1594034721181⟩,⟨false,1594237210028⟩⟩,
        ⟨⟨true,103053059145⟩,⟨true,102975722714⟩⟩, ⟨⟨false,8380522530⟩,⟨false,8393317415⟩⟩,
        ⟨⟨true,753902695⟩,⟨true,752114701⟩⟩, ⟨⟨false,71308284⟩,⟨false,71551260⟩⟩,
        ⟨⟨true,7036966⟩,⟨true,7004453⟩⟩, ⟨⟨false,705280⟩,⟨false,709631⟩⟩,
        ⟨⟨true,72934⟩,⟨true,72306⟩⟩, ⟨⟨false,7491⟩,⟨false,7642⟩⟩, ⟨⟨true,851⟩,⟨true,754⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1598238853634⟩,⟨false,1598437884093⟩⟩,
        ⟨⟨true,103430631716⟩,⟨true,103352916924⟩⟩, ⟨⟨false,8416289694⟩,⟨false,8429157194⟩⟩,
        ⟨⟨true,757427793⟩,⟨true,755628496⟩⟩, ⟨⟨false,71662146⟩,⟨false,71906746⟩⟩,
        ⟨⟨true,7073485⟩,⟨true,7040748⟩⟩, ⟨⟨false,709057⟩,⟨false,713433⟩⟩,
        ⟨⟨true,73336⟩,⟨true,72702⟩⟩, ⟨⟨false,7531⟩,⟨false,7686⟩⟩, ⟨⟨true,857⟩,⟨true,758⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2037507907440⟩,⟨false,2037745758248⟩⟩, [
        ⟨⟨false,2033086608523⟩,⟨false,2033327981404⟩⟩,
        ⟨⟨true,91389508687⟩,⟨true,91291206941⟩⟩, ⟨⟨false,8813925369⟩,⟨false,8828030140⟩⟩,
        ⟨⟨true,735481492⟩,⟨true,733590992⟩⟩, ⟨⟨false,72150186⟩,⟨false,72400727⟩⟩,
        ⟨⟨true,6996727⟩,⟨true,6963645⟩⟩, ⟨⟨false,707247⟩,⟨false,711673⟩⟩,
        ⟨⟨true,72854⟩,⟨true,72178⟩⟩, ⟨⟨false,7478⟩,⟨false,7677⟩⟩, ⟨⟨true,867⟩,⟨true,722⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2037507907440⟩,⟨false,2037745758248⟩⟩,
        ⟨⟨true,91757822271⟩,⟨true,91659177558⟩⟩, ⟨⟨false,8850114633⟩,⟨false,8864294001⟩⟩,
        ⟨⟨true,738986396⟩,⟨true,737084436⟩⟩, ⟨⟨false,72505041⟩,⟨false,72757223⟩⟩,
        ⟨⟨true,7033194⟩,⟨true,6999890⟩⟩, ⟨⟨false,711026⟩,⟨false,715476⟩⟩,
        ⟨⟨true,73256⟩,⟨true,72574⟩⟩, ⟨⟨false,7518⟩,⟨false,7721⟩⟩, ⟨⟨true,873⟩,⟨true,726⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2294157209666⟩,⟨false,2294453955962⟩⟩, [
        ⟨⟨false,2288775568185⟩,⟨false,2289076457097⟩⟩,
        ⟨⟨true,69684674742⟩,⟨true,69571426427⟩⟩, ⟨⟨false,10728910552⟩,⟨false,10744887539⟩⟩,
        ⟨⟨true,560376090⟩,⟨true,558246120⟩⟩, ⟨⟨false,88678611⟩,⟨false,88966099⟩⟩,
        ⟨⟨true,5392884⟩,⟨true,5354436⟩⟩, ⟨⟨false,866548⟩,⟨false,871744⟩⟩,
        ⟨⟨true,56733⟩,⟨true,55924⟩⟩, ⟨⟨false,9121⟩,⟨false,9372⟩⟩, ⟨⟨true,718⟩,⟨true,524⟩⟩,
        ⟨⟨false,27⟩,⟨false,221⟩⟩, ⟨⟨true,101⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2294157209666⟩,⟨false,2294453955962⟩⟩,
        ⟨⟨true,69965158421⟩,⟨true,69851599530⟩⟩, ⟨⟨false,10773395756⟩,⟨false,10789442348⟩⟩,
        ⟨⟨true,563076162⟩,⟨true,560933820⟩⟩, ⟨⟨false,89113406⟩,⟨false,89402763⟩⟩,
        ⟨⟨true,5421253⟩,⟨true,5382550⟩⟩, ⟨⟨false,871164⟩,⟨false,876386⟩⟩,
        ⟨⟨true,57045⟩,⟨true,56232⟩⟩, ⟨⟨false,9169⟩,⟨false,9424⟩⟩, ⟨⟨true,723⟩,⟨true,526⟩⟩,
        ⟨⟨false,29⟩,⟨false,221⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1928785912714⟩,⟨false,1929404310389⟩⟩, [
        ⟨⟨false,1920451262461⟩,⟨false,1921066154893⟩⟩,
        ⟨⟨true,176037423863⟩,⟨true,175865066616⟩⟩,
        ⟨⟨false,16617092717⟩,⟨false,16648067702⟩⟩, ⟨⟨true,1618112134⟩,⟨true,1613349944⟩⟩,
        ⟨⟨false,160287192⟩,⟨false,160966035⟩⟩, ⟨⟨true,16326242⟩,⟨true,16233431⟩⟩,
        ⟨⟨false,1670413⟩,⟨false,1682804⟩⟩, ⟨⟨true,175798⟩,⟨true,174143⟩⟩,
        ⟨⟨false,18341⟩,⟨false,18585⟩⟩, ⟨⟨true,1998⟩,⟨true,1930⟩⟩,
        ⟨⟨false,186⟩,⟨false,238⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1928785912714⟩,⟨false,1929404310389⟩⟩,
        ⟨⟨true,176847925074⟩,⟨true,176674373419⟩⟩,
        ⟨⟨false,16697507125⟩,⟨false,16728699783⟩⟩, ⟨⟨true,1626290727⟩,⟨true,1621495007⟩⟩,
        ⟨⟨false,161125415⟩,⟨false,161809043⟩⟩, ⟨⟨true,16414302⟩,⟨true,16320834⟩⟩,
        ⟨⟨false,1679625⟩,⟨false,1692108⟩⟩, ⟨⟨true,176789⟩,⟨true,175126⟩⟩,
        ⟨⟨false,18446⟩,⟨false,18690⟩⟩, ⟨⟨true,2012⟩,⟨true,1940⟩⟩,
        ⟨⟨false,188⟩,⟨false,239⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2806110023814⟩,⟨false,2806964161544⟩⟩, [
        ⟨⟨false,2797145244289⟩,⟨false,2797994868382⟩⟩,
        ⟨⟨true,205998759739⟩,⟨true,205760987328⟩⟩,
        ⟨⟨false,17874488764⟩,⟨false,17911792881⟩⟩, ⟨⟨true,1676516578⟩,⟨true,1671268097⟩⟩,
        ⟨⟨false,163094029⟩,⟨false,163808332⟩⟩, ⟨⟨true,16469306⟩,⟨true,16373950⟩⟩,
        ⟨⟨false,1677593⟩,⟨false,1690196⟩⟩, ⟨⟨true,176208⟩,⟨true,174500⟩⟩,
        ⟨⟨false,18342⟩,⟨false,18634⟩⟩, ⟨⟨true,2030⟩,⟨true,1914⟩⟩,
        ⟨⟨false,170⟩,⟨false,270⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2806110023814⟩,⟨false,2806964161544⟩⟩,
        ⟨⟨true,206838428580⟩,⟨true,206599323226⟩⟩,
        ⟨⟨false,17956310287⟩,⟨false,17993844232⟩⟩, ⟨⟨true,1684766580⟩,⟨true,1679483636⟩⟩,
        ⟨⟨false,163935862⟩,⟨false,164655018⟩⟩, ⟨⟨true,16557556⟩,⟨true,16461543⟩⟩,
        ⟨⟨false,1686813⟩,⟨false,1699510⟩⟩, ⟨⟨true,177199⟩,⟨true,175483⟩⟩,
        ⟨⟨false,18447⟩,⟨false,18739⟩⟩, ⟨⟨true,2044⟩,⟨true,1924⟩⟩,
        ⟨⟨false,172⟩,⟨false,271⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3160755380319⟩,⟨false,3161724453101⟩⟩, [
        ⟨⟨false,3151638519436⟩,⟨false,3152603267586⟩⟩,
        ⟨⟨true,197468301976⟩,⟨true,197207160941⟩⟩,
        ⟨⟨false,18177792619⟩,⟨false,18216152697⟩⟩, ⟨⟨true,1663951593⟩,⟨true,1658633677⟩⟩,
        ⟨⟨false,163658943⟩,⟨false,164378296⟩⟩, ⟨⟨true,16442605⟩,⟨true,16346862⟩⟩,
        ⟨⟨false,1678883⟩,⟨false,1691550⟩⟩, ⟨⟨true,176162⟩,⟨true,174406⟩⟩,
        ⟨⟨false,18327⟩,⟨false,18667⟩⟩, ⟨⟨true,2046⟩,⟨true,1882⟩⟩,
        ⟨⟨false,154⟩,⟨false,302⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3160755380319⟩,⟨false,3161724453101⟩⟩,
        ⟨⟨true,198301656798⟩,⟨true,198039204435⟩⟩,
        ⟨⟨false,18259898283⟩,⟨false,18298487682⟩⟩, ⟨⟨true,1672188180⟩,⟨true,1666835718⟩⟩,
        ⟨⟨false,164501436⟩,⟨false,165225644⟩⟩, ⟨⟨true,16530821⟩,⟨true,16434423⟩⟩,
        ⟨⟨false,1688104⟩,⟨false,1700866⟩⟩, ⟨⟨true,177153⟩,⟨true,175388⟩⟩,
        ⟨⟨false,18432⟩,⟨false,18772⟩⟩, ⟨⟨true,2060⟩,⟨true,1892⟩⟩,
        ⟨⟨false,156⟩,⟨false,303⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3288156580125⟩,⟨false,3289192347185⟩⟩, [
        ⟨⟨false,3278583075331⟩,⟨false,3279614944418⟩⟩,
        ⟨⟨true,186928846478⟩,⟨true,186659689067⟩⟩,
        ⟨⟨false,19088146429⟩,⟨false,19127715551⟩⟩, ⟨⟨true,1582257399⟩,⟨true,1576803837⟩⟩,
        ⟨⟨false,171250177⟩,⟨false,171986210⟩⟩, ⟨⟨true,15715211⟩,⟨true,15617114⟩⟩,
        ⟨⟨false,1750440⟩,⟨false,1763460⟩⟩, ⟨⟨true,168974⟩,⟨true,167144⟩⟩,
        ⟨⟨false,19043⟩,⟨false,19433⟩⟩, ⟨⟨true,1992⟩,⟨true,1780⟩⟩,
        ⟨⟨false,142⟩,⟨false,338⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3288156580125⟩,⟨false,3289192347185⟩⟩,
        ⟨⟨true,187721225833⟩,⟨true,187450763582⟩⟩,
        ⟨⟨false,19174061156⟩,⟨false,19213859006⟩⟩, ⟨⟨true,1590128782⟩,⟨true,1584640706⟩⟩,
        ⟨⟨false,172128610⟩,⟨false,172869537⟩⟩, ⟨⟨true,15799811⟩,⟨true,15701049⟩⟩,
        ⟨⟨false,1760034⟩,⟨false,1773150⟩⟩, ⟨⟨true,169930⟩,⟨true,168086⟩⟩,
        ⟨⟨false,19153⟩,⟨false,19542⟩⟩, ⟨⟨true,2006⟩,⟨true,1790⟩⟩,
        ⟨⟨false,144⟩,⟨false,339⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨true,927712935936⟩,⟨true,919123001344⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,927712935936⟩,⟨true,919123001344⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z10B0
