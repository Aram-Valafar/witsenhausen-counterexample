import Discharge.CalEarly.P1Z43D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z43B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z43D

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

private def midA : Iv := ⟨⟨false,7324656685081⟩,⟨false,7327917342922⟩⟩
private def halfA : Iv := ⟨⟨false,3666744083145⟩,⟨false,3666783318023⟩⟩
private def midB : Iv := ⟨⟨false,14790355533261⟩,⟨false,14793733071058⟩⟩
private def halfB : Iv := ⟨⟨false,3798954765032⟩,⟨false,3799032410118⟩⟩
private def midDiff : Iv := ⟨⟨true,7465815728138⟩,⟨true,7465698848178⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3708434218475⟩,⟨true,3708370259500⟩⟩,
    ⟨⟨false,128644629722⟩,⟨false,128644717483⟩⟩, ⟨⟨false,439887202⟩,⟨false,440070939⟩⟩,
    ⟨⟨true,20201916⟩,⟨true,20199889⟩⟩, ⟨⟨true,488133⟩,⟨true,487956⟩⟩,
    ⟨⟨false,23726⟩,⟨false,23735⟩⟩, ⟨⟨false,533⟩,⟨false,537⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3708370702329⟩,⟨false,3708433830955⟩⟩,
    ⟨⟨false,129424843598⟩,⟨false,129425536179⟩⟩, ⟨⟨false,823355701⟩,⟨false,823514921⟩⟩,
    ⟨⟨true,15668339⟩,⟨true,15666681⟩⟩, ⟨⟨true,776651⟩,⟨true,776543⟩⟩,
    ⟨⟨false,14906⟩,⟨false,14913⟩⟩, ⟨⟨false,818⟩,⟨false,821⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,943323217212⟩,⟨false,943625623357⟩⟩, [
        ⟨⟨false,939458752228⟩,⟨false,939766621159⟩⟩,
        ⟨⟨true,83691890140⟩,⟨true,83601371340⟩⟩, ⟨⟨false,7697596246⟩,⟨false,7713622676⟩⟩,
        ⟨⟨true,732895664⟩,⟨true,730503028⟩⟩, ⟨⟨false,71151544⟩,⟨false,71482601⟩⟩,
        ⟨⟨true,7127861⟩,⟨true,7083813⟩⟩, ⟨⟨false,718233⟩,⟨false,723990⟩⟩,
        ⟨⟨true,74686⟩,⟨true,73914⟩⟩, ⟨⟨false,7689⟩,⟨false,7816⟩⟩, ⟨⟨true,843⟩,⟨true,789⟩⟩,
        ⟨⟨false,64⟩,⟨false,113⟩⟩, ⟨⟨true,39⟩,⟨false,10⟩⟩], [
        ⟨⟨false,943323217212⟩,⟨false,943625623357⟩⟩,
        ⟨⟨true,84058761770⟩,⟨true,83967978176⟩⟩, ⟨⟨false,7733307795⟩,⟨false,7749408731⟩⟩,
        ⟨⟨true,736464306⟩,⟨true,734058820⟩⟩, ⟨⟨false,71512112⟩,⟨false,71845084⟩⟩,
        ⟨⟨true,7165247⟩,⟨true,7120929⟩⟩, ⟨⟨false,722103⟩,⟨false,727895⟩⟩,
        ⟨⟨true,75099⟩,⟨true,74322⟩⟩, ⟨⟨false,7731⟩,⟨false,7861⟩⟩, ⟨⟨true,849⟩,⟨true,793⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,39⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1621467262540⟩,⟨false,1621851935159⟩⟩, [
        ⟨⟨false,1617171877862⟩,⟨false,1617562291992⟩⟩,
        ⟨⟨true,105058379447⟩,⟨true,104915131572⟩⟩, ⟨⟨false,8556303454⟩,⟨false,8577120253⟩⟩,
        ⟨⟨true,771664039⟩,⟨true,768923164⟩⟩, ⟨⟨false,72972505⟩,⟨false,73327957⟩⟩,
        ⟨⟨true,7219069⟩,⟨true,7173318⟩⟩, ⟨⟨false,722729⟩,⟨false,728636⟩⟩,
        ⟨⟨true,74949⟩,⟨true,74127⟩⟩, ⟨⟨false,7682⟩,⟨false,7857⟩⟩, ⟨⟨true,875⟩,⟨true,773⟩⟩,
        ⟨⟨false,48⟩,⟨false,145⟩⟩, ⟨⟨true,71⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1621467262540⟩,⟨false,1621851935159⟩⟩,
        ⟨⟨true,105444590989⟩,⟨true,105301015270⟩⟩, ⟨⟨false,8592928745⟩,⟨false,8613826861⟩⟩,
        ⟨⟨true,775278167⟩,⟨true,772523887⟩⟩, ⟨⟨false,73335340⟩,⟨false,73692746⟩⟩,
        ⟨⟨true,7256577⟩,⟨true,7210547⟩⟩, ⟨⟨false,726605⟩,⟨false,732547⟩⟩,
        ⟨⟨true,75362⟩,⟨true,74535⟩⟩, ⟨⟨false,7724⟩,⟨false,7902⟩⟩, ⟨⟨true,881⟩,⟨true,777⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,71⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2058060256722⟩,⟨false,2058505702402⟩⟩, [
        ⟨⟨false,2053550208392⟩,⟨false,2054001793650⟩⟩,
        ⟨⟨true,93522633666⟩,⟨true,93344489357⟩⟩, ⟨⟨false,8984014491⟩,⟨false,9006851265⟩⟩,
        ⟨⟨true,753516696⟩,⟨true,750634605⟩⟩, ⟨⟨false,73800628⟩,⟨false,74165799⟩⟩,
        ⟨⟨true,7179546⟩,⟨true,7133103⟩⟩, ⟨⟨false,724657⟩,⟨false,730647⟩⟩,
        ⟨⟨true,74871⟩,⟨true,74000⟩⟩, ⟨⟨false,7669⟩,⟨false,7892⟩⟩, ⟨⟨true,891⟩,⟨true,741⟩⟩,
        ⟨⟨false,32⟩,⟨false,177⟩⟩, ⟨⟨true,87⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2058060256722⟩,⟨false,2058505702402⟩⟩,
        ⟨⟨true,93899710990⟩,⟨true,93721279392⟩⟩, ⟨⟨false,9021055533⟩,⟨false,9043975590⟩⟩,
        ⟨⟨true,757110964⟩,⟨true,754215295⟩⟩, ⟨⟨false,74164440⟩,⟨false,74531579⟩⟩,
        ⟨⟨true,7217006⟩,⟨true,7170282⟩⟩, ⟨⟨false,728536⟩,⟨false,734560⟩⟩,
        ⟨⟨true,75284⟩,⟨true,74408⟩⟩, ⟨⟨false,7711⟩,⟨false,7937⟩⟩, ⟨⟨true,897⟩,⟨true,745⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,87⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2309782107321⟩,⟨false,2310323941262⟩⟩, [
        ⟨⟨false,2304332025365⟩,⟨false,2304881102600⟩⟩,
        ⟨⟨true,72263878408⟩,⟨true,72060184711⟩⟩, ⟨⟨false,10857216756⟩,⟨false,10883483072⟩⟩,
        ⟨⟨true,582432301⟩,⟨true,579118725⟩⟩, ⟨⟨false,89932505⟩,⟨false,90357020⟩⟩,
        ⟨⟨true,5615658⟩,⟨true,5561287⟩⟩, ⟨⟨false,879859⟩,⟨false,886913⟩⟩,
        ⟨⟨true,59177⟩,⟨true,58140⟩⟩, ⟨⟨false,9266⟩,⟨false,9546⟩⟩, ⟨⟨true,746⟩,⟨true,547⟩⟩,
        ⟨⟨false,28⟩,⟨false,222⟩⟩, ⟨⟨true,103⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2309782107321⟩,⟨false,2310323941262⟩⟩,
        ⟨⟨true,72555086942⟩,⟨true,72351150887⟩⟩, ⟨⟨false,10902359773⟩,⟨false,10928705956⟩⟩,
        ⟨⟨true,585241263⟩,⟨true,581912920⟩⟩, ⟨⟨false,90374249⟩,⟨false,90801010⟩⟩,
        ⟨⟨true,5645229⟩,⟨true,5590534⟩⟩, ⟨⟨false,884553⟩,⟨false,891639⟩⟩,
        ⟨⟨true,59505⟩,⟨true,58464⟩⟩, ⟨⟨false,9318⟩,⟨false,9599⟩⟩, ⟨⟨true,751⟩,⟨true,551⟩⟩,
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
    ⟨true, ⟨⟨false,1973676638983⟩,⟨false,1974680702356⟩⟩, [
        ⟨⟨false,1965136282473⟩,⟨false,1966139652823⟩⟩,
        ⟨⟨true,180300336542⟩,⟨true,180036360938⟩⟩,
        ⟨⟨false,17017796965⟩,⟨false,17062530270⟩⟩, ⟨⟨true,1659360781⟩,⟨true,1652779766⟩⟩,
        ⟨⟨false,164245052⟩,⟨false,165151982⟩⟩, ⟨⟨true,16757946⟩,⟨true,16637240⟩⟩,
        ⟨⟨false,1712165⟩,⟨false,1727926⟩⟩, ⟨⟨true,180565⟩,⟨true,178508⟩⟩,
        ⟨⟨false,18797⟩,⟨false,19096⟩⟩, ⟨⟨true,2055⟩,⟨true,1980⟩⟩,
        ⟨⟨false,192⟩,⟨false,243⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1973676638983⟩,⟨false,1974680702356⟩⟩,
        ⟨⟨true,181131054303⟩,⟨true,180865894342⟩⟩,
        ⟨⟨false,17100240518⟩,⟨false,17145215882⟩⟩, ⟨⟨true,1667751317⟩,⟨true,1661131771⟩⟩,
        ⟨⟨false,165104665⟩,⟨false,166017154⟩⟩, ⟨⟨true,16848346⟩,⟨true,16726882⟩⟩,
        ⟨⟨false,1721616⟩,⟨false,1737476⟩⟩, ⟨⟨true,181588⟩,⟨true,179512⟩⟩,
        ⟨⟨false,18908⟩,⟨false,19204⟩⟩, ⟨⟨true,2068⟩,⟨true,1993⟩⟩,
        ⟨⟨false,194⟩,⟨false,244⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2858477969256⟩,⟨false,2859785935458⟩⟩, [
        ⟨⟨false,2849300451599⟩,⟨false,2850607412434⟩⟩,
        ⟨⟨true,210571498341⟩,⟨true,210215371404⟩⟩,
        ⟨⟨false,18287657095⟩,⟨false,18340511609⟩⟩, ⟨⟨true,1718455638⟩,⟨true,1711275411⟩⟩,
        ⟨⟨false,167079482⟩,⟨false,168028839⟩⟩, ⟨⟨true,16902780⟩,⟨true,16779105⟩⟩,
        ⟨⟨false,1719413⟩,⟨false,1735411⟩⟩, ⟨⟨true,180980⟩,⟨true,178869⟩⟩,
        ⟨⟨false,18798⟩,⟨false,19145⟩⟩, ⟨⟨true,2087⟩,⟨true,1964⟩⟩,
        ⟨⟨false,176⟩,⟨false,275⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2858477969256⟩,⟨false,2859785935458⟩⟩,
        ⟨⟨true,211431695333⟩,⟨true,211074256564⟩⟩,
        ⟨⟨false,18371523135⟩,⟨false,18424632211⟩⟩, ⟨⟨true,1726918394⟩,⟨true,1719698639⟩⟩,
        ⟨⟨false,167942741⟩,⟨false,168897736⟩⟩, ⟨⟨true,16993375⟩,⟨true,16868938⟩⟩,
        ⟨⟨false,1728874⟩,⟨false,1744970⟩⟩, ⟨⟨true,182004⟩,⟨true,179873⟩⟩,
        ⟨⟨false,18909⟩,⟨false,19253⟩⟩, ⟨⟨true,2100⟩,⟨true,1977⟩⟩,
        ⟨⟨false,178⟩,⟨false,276⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3210862903750⟩,⟨false,3212305749907⟩⟩, [
        ⟨⟨false,3201534433158⟩,⟨false,3202976672309⟩⟩,
        ⟨⟨true,202109954347⟩,⟨true,201720741660⟩⟩,
        ⟨⟨false,18588266135⟩,⟨false,18642636138⟩⟩, ⟨⟨true,1706004380⟩,⟨true,1698730866⟩⟩,
        ⟨⟨false,167639365⟩,⟨false,168595072⟩⟩, ⟨⟨true,16876309⟩,⟨true,16752173⟩⟩,
        ⟨⟨false,1720692⟩,⟨false,1736758⟩⟩, ⟨⟨true,180934⟩,⟨true,178775⟩⟩,
        ⟨⟨false,18783⟩,⟨false,19178⟩⟩, ⟨⟨true,2103⟩,⟨true,1932⟩⟩,
        ⟨⟨false,160⟩,⟨false,307⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3210862903750⟩,⟨false,3212305749907⟩⟩,
        ⟨⟨true,202963886728⟩,⟨true,202573386880⟩⟩,
        ⟨⟨false,18672414200⟩,⟨false,18727038097⟩⟩, ⟨⟨true,1714453826⟩,⟨true,1707140690⟩⟩,
        ⟨⟨false,168503276⟩,⟨false,169464629⟩⟩, ⟨⟨true,16966872⟩,⟨true,16841973⟩⟩,
        ⟨⟨false,1730155⟩,⟨false,1746319⟩⟩, ⟨⟨true,181958⟩,⟨true,179779⟩⟩,
        ⟨⟨false,18894⟩,⟨false,19286⟩⟩, ⟨⟨true,2116⟩,⟨true,1945⟩⟩,
        ⟨⟨false,162⟩,⟨false,308⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3335535022358⟩,⟨false,3337065220542⟩⟩, [
        ⟨⟨false,3325759573383⟩,⟨false,3327289772123⟩⟩,
        ⟨⟨true,191797965377⟩,⟨true,191395896758⟩⟩,
        ⟨⟨false,19478810377⟩,⟨false,19535066165⟩⟩, ⟨⟨true,1626099709⟩,⟨true,1618608185⟩⟩,
        ⟨⟨false,175063727⟩,⟨false,176045524⟩⟩, ⟨⟨true,16164903⟩,⟨true,16037359⟩⟩,
        ⟨⟨false,1790684⟩,⟨false,1807220⟩⟩, ⟨⟨true,173904⟩,⟨true,171656⟩⟩,
        ⟨⟨false,19483⟩,⟨false,19928⟩⟩, ⟨⟨true,2051⟩,⟨true,1832⟩⟩,
        ⟨⟨false,148⟩,⟨false,343⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3335535022358⟩,⟨false,3337065220542⟩⟩,
        ⟨⟨true,192611796553⟩,⟨true,192208450983⟩⟩,
        ⟨⟨false,19566685844⟩,⟨false,19623195707⟩⟩, ⟨⟨true,1634191789⟩,⟨true,1626660498⟩⟩,
        ⟨⟨false,175962807⟩,⟨false,176950322⟩⟩, ⟨⟨true,16251930⟩,⟨true,16123604⟩⟩,
        ⟨⟨false,1800508⟩,⟨false,1817149⟩⟩, ⟨⟨true,174891⟩,⟨true,172623⟩⟩,
        ⟨⟨false,19597⟩,⟨false,20043⟩⟩, ⟨⟨true,2064⟩,⟨true,1844⟩⟩,
        ⟨⟨false,150⟩,⟨false,344⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨false,188978561024⟩,⟨false,206158430208⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,188978561024⟩,⟨false,206158430208⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z43B1
