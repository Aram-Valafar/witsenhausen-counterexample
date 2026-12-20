import Discharge.CalEarly.P1Z45D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z45B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z45D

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

private def midA : Iv := ⟨⟨false,7337699524093⟩,⟨false,7340960320441⟩⟩
private def halfA : Iv := ⟨⟨false,3666901127266⟩,⟨false,3666940431960⟩⟩
private def midB : Iv := ⟨⟨false,14803866093367⟩,⟨false,14807243904404⟩⟩
private def halfB : Iv := ⟨⟨false,3799265442004⟩,⟨false,3799343152008⟩⟩
private def midDiff : Iv := ⟨⟨true,7466283583965⟩,⟨true,7466166569272⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3708686943362⟩,⟨true,3708622609104⟩⟩,
    ⟨⟨false,128644981142⟩,⟨false,128645069474⟩⟩, ⟨⟨false,440620867⟩,⟨false,440804653⟩⟩,
    ⟨⟨true,20193828⟩,⟨true,20191799⟩⟩, ⟨⟨true,488813⟩,⟨true,488637⟩⟩,
    ⟨⟨false,23708⟩,⟨false,23717⟩⟩, ⟨⟨false,534⟩,⟨false,537⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3708623205928⟩,⟨false,3708686401850⟩⟩,
    ⟨⟨false,129427615879⟩,⟨false,129428309949⟩⟩, ⟨⟨false,823991853⟩,⟨false,824151102⟩⟩,
    ⟨⟨true,15661796⟩,⟨true,15660137⟩⟩, ⟨⟨true,777063⟩,⟨true,776955⟩⟩,
    ⟨⟨false,14895⟩,⟨false,14902⟩⟩, ⟨⟨false,819⟩,⟨false,822⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,944477240655⟩,⟨false,944779947480⟩⟩, [
        ⟨⟨false,940607709715⟩,⟨false,940915917551⟩⟩,
        ⟨⟨true,83798127796⟩,⟨true,83707128291⟩⟩, ⟨⟨false,7707623229⟩,⟨false,7723734073⟩⟩,
        ⟨⟨true,733882776⟩,⟨true,731478228⟩⟩, ⟨⟨false,71248452⟩,⟨false,71581066⟩⟩,
        ⟨⟨true,7137861⟩,⟨true,7093614⟩⟩, ⟨⟨false,719238⟩,⟨false,725021⟩⟩,
        ⟨⟨true,74794⟩,⟨true,74022⟩⟩, ⟨⟨false,7700⟩,⟨false,7828⟩⟩, ⟨⟨true,845⟩,⟨true,790⟩⟩,
        ⟨⟨false,64⟩,⟨false,113⟩⟩, ⟨⟨true,39⟩,⟨false,10⟩⟩], [
        ⟨⟨false,944477240655⟩,⟨false,944779947480⟩⟩,
        ⟨⟨true,84165490958⟩,⟨true,84074227227⟩⟩, ⟨⟨false,7743383674⟩,⟨false,7759569181⟩⟩,
        ⟨⟨true,737456399⟩,⟨true,735038970⟩⟩, ⟨⟨false,71609534⟩,⟨false,71944059⟩⟩,
        ⟨⟨true,7175304⟩,⟨true,7130789⟩⟩, ⟨⟨false,723111⟩,⟨false,728934⟩⟩,
        ⟨⟨true,75204⟩,⟨true,74428⟩⟩, ⟨⟨false,7741⟩,⟨false,7872⟩⟩, ⟨⟨true,852⟩,⟨true,795⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,39⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1622912474489⟩,⟨false,1623297641721⟩⟩, [
        ⟨⟨false,1618611751288⟩,⟨false,1619002687889⟩⟩,
        ⟨⟨true,105176979201⟩,⟨true,105032969772⟩⟩, ⟨⟨false,8566876204⟩,⟨false,8587796173⟩⟩,
        ⟨⟨true,772678425⟩,⟨true,769924449⟩⟩, ⟨⟨false,73070702⟩,⟨false,73427791⟩⟩,
        ⟨⟨true,7229139⟩,⟨true,7183184⟩⟩, ⟨⟨false,723738⟩,⟨false,729671⟩⟩,
        ⟨⟨true,75057⟩,⟨true,74235⟩⟩, ⟨⟨false,7693⟩,⟨false,7869⟩⟩, ⟨⟨true,877⟩,⟨true,774⟩⟩,
        ⟨⟨false,48⟩,⟨false,145⟩⟩, ⟨⟨true,71⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1622912474489⟩,⟨false,1623297641721⟩⟩,
        ⟨⟨true,105563695606⟩,⟨true,105419358937⟩⟩, ⟨⟨false,8603551052⟩,⟨false,8624552506⟩⟩,
        ⟨⟨true,776297573⟩,⟨true,773530152⟩⟩, ⟨⟨false,73434054⟩,⟨false,73793092⟩⟩,
        ⟨⟨true,7266701⟩,⟨true,7220475⟩⟩, ⟨⟨false,727616⟩,⟨false,733589⟩⟩,
        ⟨⟨true,75467⟩,⟨true,74641⟩⟩, ⟨⟨false,7734⟩,⟨false,7913⟩⟩, ⟨⟨true,884⟩,⟨true,779⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,71⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2059342533986⟩,⟨false,2059788568284⟩⟩, [
        ⟨⟨false,2054827277944⟩,⟨false,2055279483674⟩⟩,
        ⟨⟨true,93647552122⟩,⟨true,93468499136⟩⟩, ⟨⟨false,8994318515⟩,⟨false,9017264972⟩⟩,
        ⟨⟨true,754543416⟩,⟨true,751647893⟩⟩, ⟨⟨false,73898231⟩,⟨false,74265056⟩⟩,
        ⟨⟨true,7189645⟩,⟨true,7142998⟩⟩, ⟨⟨false,725665⟩,⟨false,731681⟩⟩,
        ⟨⟨true,74979⟩,⟨true,74108⟩⟩, ⟨⟨false,7680⟩,⟨false,7904⟩⟩, ⟨⟨true,893⟩,⟨true,742⟩⟩,
        ⟨⟨false,32⟩,⟨false,177⟩⟩, ⟨⟨true,87⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2059342533986⟩,⟨false,2059788568284⟩⟩,
        ⟨⟨true,94025140380⟩,⟨true,93845800742⟩⟩, ⟨⟨false,9031408823⟩,⟨false,9054438730⟩⟩,
        ⟨⟨true,758142722⟩,⟨true,755233574⟩⟩, ⟨⟨false,74262558⟩,⟨false,74631349⟩⟩,
        ⟨⟨true,7227161⟩,⟨true,7180237⟩⟩, ⟨⟨false,729545⟩,⟨false,735601⟩⟩,
        ⟨⟨true,75389⟩,⟨true,74514⟩⟩, ⟨⟨false,7721⟩,⟨false,7948⟩⟩, ⟨⟨true,900⟩,⟨true,747⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,87⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2310766205409⟩,⟨false,2311308606738⟩⟩, [
        ⟨⟨false,2305312104183⟩,⟨false,2305861786925⟩⟩,
        ⟨⟨true,72414937952⟩,⟨true,72210277195⟩⟩, ⟨⟨false,10865137413⟩,⟨false,10891524680⟩⟩,
        ⟨⟨true,583683136⟩,⟨true,580354780⟩⟩, ⟨⟨false,90008453⟩,⟨false,90434772⟩⟩,
        ⟨⟨true,5627898⟩,⟨true,5573309⟩⟩, ⟨⟨false,880651⟩,⟨false,887733⟩⟩,
        ⟨⟨true,59304⟩,⟨true,58272⟩⟩, ⟨⟨false,9274⟩,⟨false,9556⟩⟩, ⟨⟨true,748⟩,⟨true,548⟩⟩,
        ⟨⟨false,28⟩,⟨false,222⟩⟩, ⟨⟨true,103⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2310766205409⟩,⟨false,2311308606738⟩⟩,
        ⟨⟨true,72706769302⟩,⟨true,72501867036⟩⟩, ⟨⟨false,10910318868⟩,⟨false,10936786190⟩⟩,
        ⟨⟨true,586498206⟩,⟨true,583155038⟩⟩, ⟨⟨false,90450607⟩,⟨false,90879165⟩⟩,
        ⟨⟨true,5657533⟩,⟨true,5602629⟩⟩, ⟨⟨false,885342⟩,⟨false,892468⟩⟩,
        ⟨⟨true,59631⟩,⟨true,58590⟩⟩, ⟨⟨false,9326⟩,⟨false,9609⟩⟩, ⟨⟨true,754⟩,⟨true,553⟩⟩,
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
    ⟨true, ⟨⟨false,1976481066722⟩,⟨false,1977487673655⟩⟩, [
        ⟨⟨false,1967927514372⟩,⟨false,1968933428158⟩⟩,
        ⟨⟨true,180568327019⟩,⟨true,180303674682⟩⟩,
        ⟨⟨false,17044064827⟩,⟨false,17088910361⟩⟩, ⟨⟨true,1662015521⟩,⟨true,1655418276⟩⟩,
        ⟨⟨false,164515009⟩,⟨false,165424147⟩⟩, ⟨⟨true,16786284⟩,⟨true,16665287⟩⟩,
        ⟨⟨false,1715118⟩,⟨false,1730915⟩⟩, ⟨⟨true,180882⟩,⟨true,178824⟩⟩,
        ⟨⟨false,18832⟩,⟨false,19127⟩⟩, ⟨⟨true,2059⟩,⟨true,1984⟩⟩,
        ⟨⟨false,193⟩,⟨false,243⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1976481066722⟩,⟨false,1977487673655⟩⟩,
        ⟨⟨true,181400372901⟩,⟨true,181134533648⟩⟩,
        ⟨⟨false,17126644014⟩,⟨false,17171732145⟩⟩, ⟨⟨true,1670420233⟩,⟨true,1663784378⟩⟩,
        ⟨⟨false,165376104⟩,⟨false,166290819⟩⟩, ⟨⟨true,16876847⟩,⟨true,16755084⟩⟩,
        ⟨⟨false,1724585⟩,⟨false,1740484⟩⟩, ⟨⟨true,181908⟩,⟨true,179825⟩⟩,
        ⟨⟨false,18938⟩,⟨false,19241⟩⟩, ⟨⟨true,2070⟩,⟨true,1995⟩⟩,
        ⟨⟨false,194⟩,⟨false,245⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2861746272197⟩,⟨false,2863057455853⟩⟩, [
        ⟨⟨false,2852555066173⟩,⟨false,2853865244828⟩⟩,
        ⟨⟨true,210860200674⟩,⟨true,210503241536⟩⟩,
        ⟨⟨false,18314902753⟩,⟨false,18367881739⟩⟩, ⟨⟨true,1721160002⟩,⟨true,1713962665⟩⟩,
        ⟨⟨false,167351943⟩,⟨false,168303573⟩⟩, ⟨⟨true,16931253⟩,⟨true,16807285⟩⟩,
        ⟨⟨false,1722374⟩,⟨false,1738406⟩⟩, ⟨⟨true,181298⟩,⟨true,179185⟩⟩,
        ⟨⟨false,18833⟩,⟨false,19176⟩⟩, ⟨⟨true,2091⟩,⟨true,1968⟩⟩,
        ⟨⟨false,177⟩,⟨false,275⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2861746272197⟩,⟨false,2863057455853⟩⟩,
        ⟨⟨true,211721750462⟩,⟨true,211363476799⟩⟩,
        ⟨⟨false,18398905692⟩,⟨false,18452139786⟩⟩, ⟨⟨true,1729637005⟩,⟨true,1722400056⟩⟩,
        ⟨⟨false,168216690⟩,⟨false,169173969⟩⟩, ⟨⟨true,17022012⟩,⟨true,16897272⟩⟩,
        ⟨⟨false,1731850⟩,⟨false,1747984⟩⟩, ⟨⟨true,182324⟩,⟨true,180186⟩⟩,
        ⟨⟨false,18939⟩,⟨false,19290⟩⟩, ⟨⟨true,2102⟩,⟨true,1979⟩⟩,
        ⟨⟨false,178⟩,⟨false,277⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3213993486109⟩,⟨false,3215439717172⟩⟩, [
        ⟨⟨false,3204651424211⟩,⟨false,3206097049135⟩⟩,
        ⟨⟨true,202403493007⟩,⟨true,202013429760⟩⟩,
        ⟨⟨false,18615317015⟩,⟨false,18669811986⟩⟩, ⟨⟨true,1708717299⟩,⟨true,1701426687⟩⟩,
        ⟨⟨false,167911431⟩,⟨false,168869406⟩⟩, ⟨⟨true,16904803⟩,⟨true,16780373⟩⟩,
        ⟨⟨false,1723653⟩,⟨false,1739753⟩⟩, ⟨⟨true,181252⟩,⟨true,179091⟩⟩,
        ⟨⟨false,18818⟩,⟨false,19209⟩⟩, ⟨⟨true,2107⟩,⟨true,1936⟩⟩,
        ⟨⟨false,161⟩,⟨false,307⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3213993486109⟩,⟨false,3215439717172⟩⟩,
        ⟨⟨true,203258782477⟩,⟨true,202867429360⟩⟩,
        ⟨⟨false,18699601779⟩,⟨false,18754351193⟩⟩, ⟨⟨true,1717181002⟩,⟨true,1709850683⟩⟩,
        ⟨⟨false,168776829⟩,⟨false,169740462⟩⟩, ⟨⟨true,16995527⟩,⟨true,16870325⟩⟩,
        ⟨⟨false,1733130⟩,⟨false,1749331⟩⟩, ⟨⟨true,182278⟩,⟨true,180092⟩⟩,
        ⟨⟨false,18924⟩,⟨false,19323⟩⟩, ⟨⟨true,2118⟩,⟨true,1947⟩⟩,
        ⟨⟨false,162⟩,⟨false,309⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3338500491546⟩,⟨false,3340034057200⟩⟩, [
        ⟨⟨false,3328712070317⟩,⟨false,3330245637303⟩⟩,
        ⟨⟨true,192105484175⟩,⟨true,191702574342⟩⟩,
        ⟨⟨false,19504626360⟩,⟨false,19561006226⟩⟩, ⟨⟨true,1628925623⟩,⟨true,1621417079⟩⟩,
        ⟨⟨false,175325131⟩,⟨false,176309182⟩⟩, ⟨⟨true,16194431⟩,⟨true,16066593⟩⟩,
        ⟨⟨false,1793541⟩,⟨false,1810112⟩⟩, ⟨⟨true,174232⟩,⟨true,171983⟩⟩,
        ⟨⟨false,19518⟩,⟨false,19959⟩⟩, ⟨⟨true,2055⟩,⟨true,1836⟩⟩,
        ⟨⟨false,149⟩,⟨false,343⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3338500491546⟩,⟨false,3340034057200⟩⟩,
        ⟨⟨true,192920729092⟩,⟨true,192516539592⟩⟩,
        ⟨⟨false,19592633176⟩,⟨false,19649267675⟩⟩, ⟨⟨true,1637032478⟩,⟨true,1629484082⟩⟩,
        ⟨⟨false,176225645⟩,⟨false,177215429⟩⟩, ⟨⟨true,16281620⟩,⟨true,16152997⟩⟩,
        ⟨⟨false,1803383⟩,⟨false,1820053⟩⟩, ⟨⟨true,175221⟩,⟨true,172948⟩⟩,
        ⟨⟨false,19626⟩,⟨false,20079⟩⟩, ⟨⟨true,2066⟩,⟨true,1846⟩⟩,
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
        (hz : (⟨⟨false,257698037760⟩,⟨false,274877906944⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,257698037760⟩,⟨false,274877906944⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z45B1
