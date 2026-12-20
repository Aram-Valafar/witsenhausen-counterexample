import Discharge.CalEarly.P1Z89D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z89B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z89D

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

private def midA : Iv := ⟨⟨false,7481207312211⟩,⟨false,7482022888993⟩⟩
private def halfA : Iv := ⟨⟨false,3668647036828⟩,⟨false,3668657053401⟩⟩
private def midB : Iv := ⟨⟨false,14952554324433⟩,⟨false,14953399522595⟩⟩
private def halfB : Iv := ⟨⟨false,3802699975389⟩,⟨false,3802719580204⟩⟩
private def midDiff : Iv := ⟨⟨true,7471376633604⟩,⟨true,7471347012219⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3711434984975⟩,⟨true,3711417869605⟩⟩,
    ⟨⟨false,128649001141⟩,⟨false,128649024819⟩⟩, ⟨⟨false,448678673⟩,⟨false,448724760⟩⟩,
    ⟨⟨true,20104471⟩,⟨true,20103955⟩⟩, ⟨⟨true,496126⟩,⟨true,496077⟩⟩,
    ⟨⟨false,23512⟩,⟨false,23518⟩⟩, ⟨⟨false,540⟩,⟨false,544⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3711418441728⟩,⟨false,3711434416308⟩⟩,
    ⟨⟨false,129458505863⟩,⟨false,129458683463⟩⟩, ⟨⟨false,830982854⟩,⟨false,831022746⟩⟩,
    ⟨⟨true,15590426⟩,⟨true,15589998⟩⟩, ⟨⟨true,781514⟩,⟨true,781482⟩⟩,
    ⟨⟨false,14778⟩,⟨false,14783⟩⟩, ⟨⟨false,826⟩,⟨false,830⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,957281123285⟩,⟨false,957365186783⟩⟩, [
        ⟨⟨false,953360486679⟩,⟨false,953447343090⟩⟩,
        ⟨⟨true,84899989238⟩,⟨true,84869018820⟩⟩, ⟨⟨false,7816791685⟩,⟨false,7823916749⟩⟩,
        ⟨⟨true,743253523⟩,⟨true,742009164⟩⟩, ⟨⟨false,72287056⟩,⟨false,72478229⟩⟩,
        ⟨⟨true,7225388⟩,⟨true,7197942⟩⟩, ⟨⟨false,729880⟩,⟨false,733689⟩⟩,
        ⟨⟨true,75661⟩,⟨true,75119⟩⟩, ⟨⟨false,7816⟩,⟨false,7917⟩⟩, ⟨⟨true,857⟩,⟨true,805⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,957281123285⟩,⟨false,957365186783⟩⟩,
        ⟨⟨true,85272380912⟩,⟨true,85241064519⟩⟩, ⟨⟨false,7853041272⟩,⟨false,7860233077⟩⟩,
        ⟨⟨true,746874093⟩,⟨true,745619142⟩⟩, ⟨⟨false,72653159⟩,⟨false,72845879⟩⟩,
        ⟨⟨true,7263295⟩,⟨true,7235632⟩⟩, ⟨⟨false,733806⟩,⟨false,737646⟩⟩,
        ⟨⟨true,76079⟩,⟨true,75533⟩⟩, ⟨⟨false,7859⟩,⟨false,7960⟩⟩, ⟨⟨true,860⟩,⟨true,809⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1638933323252⟩,⟨false,1639046689012⟩⟩, [
        ⟨⟨false,1634579716291⟩,⟨false,1634695169866⟩⟩,
        ⟨⟨true,106372525049⟩,⟨true,106319621878⟩⟩, ⟨⟨false,8681526449⟩,⟨false,8691551523⟩⟩,
        ⟨⟨true,782190326⟩,⟨true,780710534⟩⟩, ⟨⟨false,74121624⟩,⟨false,74330520⟩⟩,
        ⟨⟨true,7316877⟩,⟨true,7288122⟩⟩, ⟨⟨false,734410⟩,⟨false,738347⟩⟩,
        ⟨⟨true,75924⟩,⟨true,75334⟩⟩, ⟨⟨false,7809⟩,⟨false,7958⟩⟩, ⟨⟨true,889⟩,⟨true,789⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1638933323252⟩,⟨false,1639046689012⟩⟩,
        ⟨⟨true,106764377650⟩,⟨true,106711048447⟩⟩, ⟨⟨false,8718694940⟩,⟨false,8728793524⟩⟩,
        ⟨⟨true,785856604⟩,⟨true,784365698⟩⟩, ⟨⟨false,74490007⟩,⟨false,74700485⟩⟩,
        ⟨⟨true,7354906⟩,⟨true,7325928⟩⟩, ⟨⟨false,738344⟩,⟨false,742310⟩⟩,
        ⟨⟨true,76342⟩,⟨true,75748⟩⟩, ⟨⟨false,7852⟩,⟨false,8001⟩⟩, ⟨⟨true,892⟩,⟨true,793⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2073605230519⟩,⟨false,2073750063925⟩⟩, [
        ⟨⟨false,2069038352300⟩,⟨false,2069185205893⟩⟩,
        ⟨⟨true,94885319334⟩,⟨true,94817249454⟩⟩, ⟨⟨false,9107442439⟩,⟨false,9118441385⟩⟩,
        ⟨⟨true,764112049⟩,⟨true,762549022⟩⟩, ⟨⟨false,74947080⟩,⟨false,75162412⟩⟩,
        ⟨⟨true,7277452⟩,⟨true,7248194⟩⟩, ⟨⟨false,736335⟩,⟨false,740343⟩⟩,
        ⟨⟨true,75846⟩,⟨true,75208⟩⟩, ⟨⟨false,7796⟩,⟨false,7993⟩⟩, ⟨⟨true,905⟩,⟨true,757⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2073605230519⟩,⟨false,2073750063925⟩⟩,
        ⟨⟨true,95268090954⟩,⟨true,95199627190⟩⟩, ⟨⟨false,9145024561⟩,⟨false,9156098917⟩⟩,
        ⟨⟨true,767758553⟩,⟨true,766184259⟩⟩, ⟨⟨false,75316436⟩,⟨false,75533364⟩⟩,
        ⟨⟨true,7315434⟩,⟨true,7285950⟩⟩, ⟨⟨false,740273⟩,⟨false,744308⟩⟩,
        ⟨⟨true,76264⟩,⟨true,75622⟩⟩, ⟨⟨false,7839⟩,⟨false,8036⟩⟩, ⟨⟨true,908⟩,⟨true,761⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2321824758748⟩,⟨false,2322010475162⟩⟩, [
        ⟨⟨false,2316331526388⟩,⟨false,2316519681748⟩⟩,
        ⟨⟨true,73918774052⟩,⟨true,73840972766⟩⟩, ⟨⟨false,10955167755⟩,⟨false,10967316966⟩⟩,
        ⟨⟨true,595327169⟩,⟨true,593618598⟩⟩, ⟨⟨false,90865160⟩,⟨false,91105867⟩⟩,
        ⟨⟨true,5733932⟩,⟨true,5700694⟩⟩, ⟨⟨false,889559⟩,⟨false,894172⟩⟩,
        ⟨⟨true,60345⟩,⟨true,59596⟩⟩, ⟨⟨false,9374⟩,⟨false,9622⟩⟩, ⟨⟨true,763⟩,⟨true,566⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2321824758748⟩,⟨false,2322010475162⟩⟩,
        ⟨⟨true,74216910754⟩,⟨true,74138740747⟩⟩, ⟨⟨false,11000737140⟩,⟨false,11012956448⟩⟩,
        ⟨⟨true,598199282⟩,⟨true,596478822⟩⟩, ⟨⟨false,91311387⟩,⟨false,91553875⟩⟩,
        ⟨⟨true,5764133⟩,⟨true,5730639⟩⟩, ⟨⟨false,894295⟩,⟨false,898945⟩⟩,
        ⟨⟨true,60684⟩,⟨true,59927⟩⟩, ⟨⟨false,9426⟩,⟨false,9672⟩⟩, ⟨⟨true,766⟩,⟨true,569⟩⟩,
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
    ⟨true, ⟨⟨false,2007660572921⟩,⟨false,2008149208914⟩⟩, [
        ⟨⟨false,1998957574116⟩,⟨false,1999439941276⟩⟩,
        ⟨⟨true,183525110333⟩,⟨true,183393266625⟩⟩,
        ⟨⟨false,17357717784⟩,⟨false,17382565354⟩⟩, ⟨⟨true,1691799615⟩,⟨true,1687822742⟩⟩,
        ⟨⟨false,167914527⟩,⟨false,168499337⟩⟩, ⟨⟨true,17108582⟩,⟨true,17026648⟩⟩,
        ⟨⟨false,1753957⟩,⟨false,1765122⟩⟩, ⟨⟨true,184553⟩,⟨true,183038⟩⟩,
        ⟨⟨false,19293⟩,⟨false,19524⟩⟩, ⟨⟨true,2101⟩,⟨true,2035⟩⟩,
        ⟨⟨false,198⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩], [
        ⟨⟨false,2007660572921⟩,⟨false,2008149208914⟩⟩,
        ⟨⟨true,184372827215⟩,⟨true,184239635429⟩⟩,
        ⟨⟨false,17441929975⟩,⟨false,17467000782⟩⟩, ⟨⟨true,1700373071⟩,⟨true,1696362934⟩⟩,
        ⟨⟨false,168794388⟩,⟨false,169383882⟩⟩, ⟨⟨true,17201063⟩,⟨true,17118482⟩⟩,
        ⟨⟨false,1763647⟩,⟨false,1774896⟩⟩, ⟨⟨true,185598⟩,⟨true,184067⟩⟩,
        ⟨⟨false,19405⟩,⟨false,19634⟩⟩, ⟨⟨true,2115⟩,⟨true,2046⟩⟩,
        ⟨⟨false,199⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2898057685046⟩,⟨false,2898769631130⟩⟩, [
        ⟨⟨false,2888711141284⟩,⟨false,2889415260707⟩⟩,
        ⟨⟨true,214055194202⟩,⟨true,213872160912⟩⟩,
        ⟨⟨false,18642931643⟩,⟨false,18673199095⟩⟩, ⟨⟨true,1751540747⟩,⟨true,1747131643⟩⟩,
        ⟨⟨false,170793055⟩,⟨false,171410197⟩⟩, ⟨⟨true,17255243⟩,⟨true,17170942⟩⟩,
        ⟨⟨false,1761343⟩,⟨false,1772707⟩⟩, ⟨⟨true,184973⟩,⟨true,183406⟩⟩,
        ⟨⟨false,19294⟩,⟨false,19573⟩⟩, ⟨⟨true,2133⟩,⟨true,2019⟩⟩,
        ⟨⟨false,182⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩], [
        ⟨⟨false,2898057685046⟩,⟨false,2898769631130⟩⟩,
        ⟨⟨true,214932768420⟩,⟨true,214748233777⟩⟩,
        ⟨⟨false,18728585870⟩,⟨false,18759089051⟩⟩, ⟨⟨true,1760187460⟩,⟨true,1755744154⟩⟩,
        ⟨⟨false,171676624⟩,⟨false,172298524⟩⟩, ⟨⟨true,17347923⟩,⟨true,17262969⟩⟩,
        ⟨⟨false,1771042⟩,⟨false,1782492⟩⟩, ⟨⟨true,186019⟩,⟨true,184435⟩⟩,
        ⟨⟨false,19406⟩,⟨false,19683⟩⟩, ⟨⟨true,2147⟩,⟨true,2030⟩⟩,
        ⟨⟨false,183⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3248818165422⟩,⟨false,3249641241161⟩⟩, [
        ⟨⟨false,3239322302684⟩,⟨false,3240137604438⟩⟩,
        ⟨⟨true,205655684845⟩,⟨true,205455631020⟩⟩,
        ⟨⟨false,18941005785⟩,⟨false,18972017187⟩⟩, ⟨⟨true,1739202960⟩,⟨true,1734741942⟩⟩,
        ⟨⟨false,171347573⟩,⟨false,171968771⟩⟩, ⟨⟨true,17229034⟩,⟨true,17144400⟩⟩,
        ⟨⟨false,1762608⟩,⟨false,1774031⟩⟩, ⟨⟨true,184927⟩,⟨true,183312⟩⟩,
        ⟨⟨false,19279⟩,⟨false,19606⟩⟩, ⟨⟨true,2149⟩,⟨true,1987⟩⟩,
        ⟨⟨false,166⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩], [
        ⟨⟨false,3248818165422⟩,⟨false,3249641241161⟩⟩,
        ⟨⟨true,206527064521⟩,⟨true,206325528095⟩⟩,
        ⟨⟨false,19026938792⟩,⟨false,19058185230⟩⟩, ⟨⟨true,1747836519⟩,⟨true,1743341220⟩⟩,
        ⟨⟨false,172231786⟩,⟨false,172857749⟩⟩, ⟨⟨true,17321682⟩,⟨true,17236393⟩⟩,
        ⟨⟨false,1772308⟩,⟨false,1783819⟩⟩, ⟨⟨true,185973⟩,⟨true,184341⟩⟩,
        ⟨⟨false,19391⟩,⟨false,19716⟩⟩, ⟨⟨true,2163⟩,⟨true,1998⟩⟩,
        ⟨⟨false,167⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3371551201281⟩,⟨false,3372430823632⟩⟩, [
        ⟨⟨false,3361616216471⟩,⟨false,3362488342258⟩⟩,
        ⟨⟨true,195509508145⟩,⟨true,195304759751⟩⟩,
        ⟨⟨false,19816774285⟩,⟨false,19848526495⟩⟩, ⟨⟨true,1660660704⟩,⟨true,1656120981⟩⟩,
        ⟨⟨false,178642479⟩,⟨false,179273561⟩⟩, ⟨⟨true,16530252⟩,⟨true,16444070⟩⟩,
        ⟨⟨false,1831340⟩,⟨false,1843022⟩⟩, ⟨⟨true,178026⟩,⟨true,176346⟩⟩,
        ⟨⟨false,19966⟩,⟨false,20344⟩⟩, ⟨⟨true,2099⟩,⟨true,1888⟩⟩,
        ⟨⟨false,153⟩,⟨false,347⟩⟩, ⟨⟨true,116⟩,⟨false,77⟩⟩], [
        ⟨⟨false,3371551201281⟩,⟨false,3372430823632⟩⟩,
        ⟨⟨true,196341507675⟩,⟨true,196135280192⟩⟩,
        ⟨⟨false,19906366257⟩,⟨false,19938352662⟩⟩, ⟨⟨true,1668943558⟩,⟨true,1664369671⟩⟩,
        ⟨⟨false,179561199⟩,⟨false,180197069⟩⟩, ⟨⟨true,16619430⟩,⟨true,16532580⟩⟩,
        ⟨⟨false,1841396⟩,⟨false,1853167⟩⟩, ⟨⟨true,179036⟩,⟨true,177337⟩⟩,
        ⟨⟨false,20081⟩,⟨false,20456⟩⟩, ⟨⟨true,2111⟩,⟨true,1898⟩⟩,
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
        (hz : (⟨⟨false,1013612281856⟩,⟨false,1017907249152⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,1013612281856⟩,⟨false,1017907249152⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z89B0
