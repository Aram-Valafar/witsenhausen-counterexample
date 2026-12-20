import Discharge.CalEarly.P1Z84D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z84B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z84D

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

private def midA : Iv := ⟨⟨false,7473051664866⟩,⟨false,7473867219999⟩⟩
private def halfA : Iv := ⟨⟨false,3668546932523⟩,⟨false,3668556938181⟩⟩
private def midB : Iv := ⟨⟨false,14944102590701⟩,⟨false,14944947746104⟩⟩
private def halfB : Iv := ⟨⟨false,3802503993307⟩,⟨false,3802523587929⟩⟩
private def midDiff : Iv := ⟨⟨true,7471080526108⟩,⟨true,7471050925832⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3711275262347⟩,⟨true,3711258205618⟩⟩,
    ⟨⟨false,128648765060⟩,⟨false,128648788643⟩⟩, ⟨⟨false,448221495⟩,⟨false,448267572⟩⟩,
    ⟨⟨true,20109566⟩,⟨true,20109051⟩⟩, ⟨⟨true,495706⟩,⟨true,495656⟩⟩,
    ⟨⟨false,23523⟩,⟨false,23529⟩⟩, ⟨⟨false,539⟩,⟨false,543⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3711258753733⟩,⟨false,3711274717688⟩⟩,
    ⟨⟨false,129456731307⟩,⟨false,129456908669⟩⟩, ⟨⟨false,830585982⟩,⟨false,830625869⟩⟩,
    ⟨⟨true,15594450⟩,⟨true,15594024⟩⟩, ⟨⟨true,781256⟩,⟨true,781226⟩⟩,
    ⟨⟨false,14785⟩,⟨false,14790⟩⟩, ⟨⟨false,825⟩,⟨false,829⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,956548317805⟩,⟨false,956632381219⟩⟩, [
        ⟨⟨false,952630883348⟩,⟨false,952717742281⟩⟩,
        ⟨⟨true,84832648198⟩,⟨true,84801778930⟩⟩, ⟨⟨false,7810409645⟩,⟨false,7817516038⟩⟩,
        ⟨⟨true,742629440⟩,⟨true,741387863⟩⟩, ⟨⟨false,72225260⟩,⟨false,72416052⟩⟩,
        ⟨⟨true,7219079⟩,⟨true,7191687⟩⟩, ⟨⟨false,729236⟩,⟨false,733038⟩⟩,
        ⟨⟨true,75591⟩,⟨true,75051⟩⟩, ⟨⟨false,7807⟩,⟨false,7910⟩⟩, ⟨⟨true,855⟩,⟨true,804⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,956548317805⟩,⟨false,956632381219⟩⟩,
        ⟨⟨true,85204727582⟩,⟨true,85173512658⟩⟩, ⟨⟨false,7846628198⟩,⟨false,7853801247⟩⟩,
        ⟨⟨true,746246856⟩,⟨true,744994700⟩⟩, ⟨⟨false,72591039⟩,⟨false,72783377⟩⟩,
        ⟨⟨true,7256951⟩,⟨true,7229344⟩⟩, ⟨⟨false,733163⟩,⟨false,736993⟩⟩,
        ⟨⟨true,76010⟩,⟨true,75468⟩⟩, ⟨⟨false,7853⟩,⟨false,7953⟩⟩, ⟨⟨true,858⟩,⟨true,809⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1638017063513⟩,⟨false,1638130329591⟩⟩, [
        ⟨⟨false,1633666833448⟩,⟨false,1633782189410⟩⟩,
        ⟨⟨true,106297470990⟩,⟨true,106244727419⟩⟩, ⟨⟨false,8674797762⟩,⟨false,8684799959⟩⟩,
        ⟨⟨true,781549355⟩,⟨true,780072625⟩⟩, ⟨⟨false,74059003⟩,⟨false,74267498⟩⟩,
        ⟨⟨true,7310525⟩,⟨true,7281824⟩⟩, ⟨⟨false,733764⟩,⟨false,737693⟩⟩,
        ⟨⟨true,75854⟩,⟨true,75266⟩⟩, ⟨⟨false,7800⟩,⟨false,7951⟩⟩, ⟨⟨true,887⟩,⟨true,788⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1638017063513⟩,⟨false,1638130329591⟩⟩,
        ⟨⟨true,106689002908⟩,⟨true,106635833658⟩⟩, ⟨⟨false,8711934807⟩,⟨false,8722010417⟩⟩,
        ⟨⟨true,785212451⟩,⟨true,783724633⟩⟩, ⟨⟨false,74427060⟩,⟨false,74637136⟩⟩,
        ⟨⟨true,7348517⟩,⟨true,7319600⟩⟩, ⟨⟨false,737698⟩,⟨false,741654⟩⟩,
        ⟨⟨true,76273⟩,⟨true,75683⟩⟩, ⟨⟨false,7846⟩,⟨false,7994⟩⟩, ⟨⟨true,890⟩,⟨true,793⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2072790420255⟩,⟨false,2072935087733⟩⟩, [
        ⟨⟨false,2068226836975⟩,⟨false,2068373525908⟩⟩,
        ⟨⟨true,94806375840⟩,⟨true,94738492143⟩⟩, ⟨⟨false,9100878746⟩,⟨false,9111854098⟩⟩,
        ⟨⟨true,763463523⟩,⟨true,761903584⟩⟩, ⟨⟨false,74884820⟩,⟨false,75099753⟩⟩,
        ⟨⟨true,7271083⟩,⟨true,7241877⟩⟩, ⟨⟨false,735689⟩,⟨false,739690⟩⟩,
        ⟨⟨true,75776⟩,⟨true,75140⟩⟩, ⟨⟨false,7787⟩,⟨false,7986⟩⟩, ⟨⟨true,903⟩,⟨true,756⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2072790420255⟩,⟨false,2072935087733⟩⟩,
        ⟨⟨true,95188823002⟩,⟨true,95120545776⟩⟩, ⟨⟨false,9138429604⟩,⟨false,9149480272⟩⟩,
        ⟨⟨true,767106840⟩,⟨true,765535658⟩⟩, ⟨⟨false,75253854⟩,⟨false,75470379⟩⟩,
        ⟨⟨true,7309026⟩,⟨true,7279603⟩⟩, ⟨⟨false,739628⟩,⟨false,743654⟩⟩,
        ⟨⟨true,76195⟩,⟨true,75557⟩⟩, ⟨⟨false,7833⟩,⟨false,8029⟩⟩, ⟨⟨true,906⟩,⟨true,761⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2321194170286⟩,⟨false,2321379697482⟩⟩, [
        ⟨⟨false,2315703498032⟩,⟨false,2315891464401⟩⟩,
        ⟨⟨true,73823704928⟩,⟨true,73746097060⟩⟩, ⟨⟨false,10950072371⟩,⟨false,10962196105⟩⟩,
        ⟨⟨true,594540728⟩,⟨true,592835397⟩⟩, ⟨⟨false,90816215⟩,⟨false,91056510⟩⟩,
        ⟨⟨true,5726250⟩,⟨true,5693062⟩⟩, ⟨⟨false,889045⟩,⟨false,893653⟩⟩,
        ⟨⟨true,60263⟩,⟨true,59516⟩⟩, ⟨⟨false,9367⟩,⟨false,9617⟩⟩, ⟨⟨true,761⟩,⟨true,565⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2321194170286⟩,⟨false,2321379697482⟩⟩,
        ⟨⟨true,74121448089⟩,⟨true,74043471853⟩⟩, ⟨⟨false,10995617169⟩,⟨false,11007810897⟩⟩,
        ⟨⟨true,597408993⟩,⟨true,595691801⟩⟩, ⟨⟨false,91262188⟩,⟨false,91504259⟩⟩,
        ⟨⟨true,5756402⟩,⟨true,5722968⟩⟩, ⟨⟨false,893786⟩,⟨false,898423⟩⟩,
        ⟨⟨true,60598⟩,⟨true,59848⟩⟩, ⟨⟨false,9421⟩,⟨false,9667⟩⟩, ⟨⟨true,763⟩,⟨true,569⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,2005873135874⟩,⟨false,2006360734311⟩⟩, [
        ⟨⟨false,1997178567154⟩,⟨false,1997659906767⟩⟩,
        ⟨⟨true,183354155068⟩,⟨true,183222549801⟩⟩,
        ⟨⟨false,17340911276⟩,⟨false,17365718457⟩⟩, ⟨⟨true,1690102521⟩,⟨true,1686131722⟩⟩,
        ⟨⟨false,167741242⟩,⟨false,168325184⟩⟩, ⟨⟨true,17090436⟩,⟨true,17008616⟩⟩,
        ⟨⟨false,1752058⟩,⟨false,1763208⟩⟩, ⟨⟨true,184348⟩,⟨true,182832⟩⟩,
        ⟨⟨false,19275⟩,⟨false,19504⟩⟩, ⟨⟨true,2099⟩,⟨true,2033⟩⟩,
        ⟨⟨false,198⟩,⟨false,247⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,2005873135874⟩,⟨false,2006360734311⟩⟩,
        ⟨⟨true,184201021677⟩,⟨true,184068070293⟩⟩,
        ⟨⟨false,17425036526⟩,⟨false,17450066628⟩⟩, ⟨⟨true,1698666883⟩,⟨true,1694662870⟩⟩,
        ⟨⟨false,168620140⟩,⟨false,169208771⟩⟩, ⟨⟨true,17182809⟩,⟨true,17100350⟩⟩,
        ⟨⟨false,1761736⟩,⟨false,1772972⟩⟩, ⟨⟨true,185392⟩,⟨true,183862⟩⟩,
        ⟨⟨false,19384⟩,⟨false,19615⟩⟩, ⟨⟨true,2113⟩,⟨true,2044⟩⟩,
        ⟨⟨false,199⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2895977258106⟩,⟨false,2896687788461⟩⟩, [
        ⟨⟨false,2886639456831⟩,⟨false,2887342171584⟩⟩,
        ⟨⟨true,213871127458⟩,⟨true,213688390242⟩⟩,
        ⟨⟨false,18625502049⟩,⟨false,18655724363⟩⟩, ⟨⟨true,1749812132⟩,⟨true,1745409466⟩⟩,
        ⟨⟨false,170618166⟩,⟨false,171234414⟩⟩, ⟨⟨true,17237009⟩,⟨true,17152825⟩⟩,
        ⟨⟨false,1759438⟩,⟨false,1770787⟩⟩, ⟨⟨true,184768⟩,⟨true,183200⟩⟩,
        ⟨⟨false,19276⟩,⟨false,19553⟩⟩, ⟨⟨true,2131⟩,⟨true,2017⟩⟩,
        ⟨⟨false,182⟩,⟨false,279⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2895977258106⟩,⟨false,2896687788461⟩⟩,
        ⟨⟨true,214747835668⟩,⟨true,214563599171⟩⟩,
        ⟨⟨false,18711068534⟩,⟨false,18741526248⟩⟩, ⟨⟨true,1758449707⟩,⟨true,1754012893⟩⟩,
        ⟨⟨false,171500767⟩,⟨false,172121779⟩⟩, ⟨⟨true,17329585⟩,⟨true,17244750⟩⟩,
        ⟨⟨false,1769126⟩,⟨false,1780564⟩⟩, ⟨⟨true,185813⟩,⟨true,184230⟩⟩,
        ⟨⟨false,19385⟩,⟨false,19664⟩⟩, ⟨⟨true,2145⟩,⟨true,2028⟩⟩,
        ⟨⟨false,183⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3246823559159⟩,⟨false,3247645109323⟩⟩, [
        ⟨⟨false,3237336378452⟩,⟨false,3238150165494⟩⟩,
        ⟨⟨true,205468607893⟩,⟨true,205268855370⟩⟩,
        ⟨⟨false,18923697275⟩,⟨false,18954663450⟩⟩, ⟨⟨true,1737469032⟩,⟨true,1733014432⟩⟩,
        ⟨⟨false,171172930⟩,⟨false,171793237⟩⟩, ⟨⟨true,17210788⟩,⟨true,17126271⟩⟩,
        ⟨⟨false,1760704⟩,⟨false,1772113⟩⟩, ⟨⟨true,184722⟩,⟨true,183106⟩⟩,
        ⟨⟨false,19261⟩,⟨false,19586⟩⟩, ⟨⟨true,2147⟩,⟨true,1985⟩⟩,
        ⟨⟨false,166⟩,⟨false,311⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3246823559159⟩,⟨false,3247645109323⟩⟩,
        ⟨⟨true,206339118892⟩,⟨true,206137885849⟩⟩,
        ⟨⟨false,19009542665⟩,⟨false,19040743548⟩⟩, ⟨⟨true,1746093445⟩,⟨true,1741604624⟩⟩,
        ⟨⟨false,172056175⟩,⟨false,172681252⟩⟩, ⟨⟨true,17303333⟩,⟨true,17218165⟩⟩,
        ⟨⟨false,1770392⟩,⟨false,1781891⟩⟩, ⟨⟨true,185767⟩,⟨true,184136⟩⟩,
        ⟨⟨false,19370⟩,⟨false,19697⟩⟩, ⟨⟨true,2161⟩,⟨true,1996⟩⟩,
        ⟨⟨false,167⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3369658574823⟩,⟨false,3370536662025⟩⟩, [
        ⟨⟨false,3359731890276⟩,⟨false,3360602491850⟩⟩,
        ⟨⟨true,195313802407⟩,⟨true,195109352428⟩⟩,
        ⟨⟨false,19800227474⟩,⟨false,19831934684⟩⟩, ⟨⟨true,1658857122⟩,⟨true,1654323801⟩⟩,
        ⟨⟨false,178474406⟩,⟨false,179104601⟩⟩, ⟨⟨true,16511370⟩,⟨true,16425305⟩⟩,
        ⟨⟨false,1829502⟩,⟨false,1841164⟩⟩, ⟨⟨true,177815⟩,⟨true,176134⟩⟩,
        ⟨⟨false,19950⟩,⟨false,20324⟩⟩, ⟨⟨true,2097⟩,⟨true,1886⟩⟩,
        ⟨⟨false,153⟩,⟨false,346⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3369658574823⟩,⟨false,3370536662025⟩⟩,
        ⟨⟨true,196144898342⟩,⟨true,195938971366⟩⟩,
        ⟨⟨false,19889735122⟩,⟨false,19921676202⟩⟩, ⟨⟨true,1667130510⟩,⟨true,1662563085⟩⟩,
        ⟨⟨false,179392190⟩,⟨false,180027177⟩⟩, ⟨⟨true,16600440⟩,⟨true,16513712⟩⟩,
        ⟨⟨false,1839544⟩,⟨false,1851304⟩⟩, ⟨⟨true,178824⟩,⟨true,177126⟩⟩,
        ⟨⟨false,20062⟩,⟨false,20438⟩⟩, ⟨⟨true,2109⟩,⟨true,1896⟩⟩,
        ⟨⟨false,154⟩,⟨false,347⟩⟩, ⟨⟨true,116⟩,⟨false,77⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨false,970662608896⟩,⟨false,974957576192⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,970662608896⟩,⟨false,974957576192⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z84B0
