import Discharge.CalEarly.P1Z29D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z29B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z29D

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

private def midA : Iv := ⟨⟨false,7230112064529⟩,⟨false,7233372930134⟩⟩
private def halfA : Iv := ⟨⟨false,3665613558740⟩,⟨false,3665652898342⟩⟩
private def midB : Iv := ⟨⟨false,14692435456582⟩,⟨false,14695813404242⟩⟩
private def halfB : Iv := ⟨⟨false,3796709833308⟩,⟨false,3796787575774⟩⟩
private def midDiff : Iv := ⟨⟨true,7462440474113⟩,⟨true,7462323392050⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3706610701757⟩,⟨true,3706548060565⟩⟩,
    ⟨⟨false,128642147981⟩,⟨false,128642236602⟩⟩, ⟨⟨false,434562031⟩,⟨false,434745841⟩⟩,
    ⟨⟨true,20260382⟩,⟨true,20258352⟩⟩, ⟨⟨true,483175⟩,⟨true,482998⟩⟩,
    ⟨⟨false,23858⟩,⟨false,23867⟩⟩, ⟨⟨false,528⟩,⟨false,532⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3706546853680⟩,⟨false,3706611963965⟩⟩,
    ⟨⟨false,129404916214⟩,⟨false,129405611032⟩⟩, ⟨⟨false,818740256⟩,⟨false,818899518⟩⟩,
    ⟨⟨true,15716053⟩,⟨true,15714392⟩⟩, ⟨⟨true,773664⟩,⟨true,773556⟩⟩,
    ⟨⟨false,14986⟩,⟨false,14993⟩⟩, ⟨⟨false,814⟩,⟨false,817⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,935005126265⟩,⟨false,935305561661⟩⟩, [
        ⟨⟨false,931181826940⟩,⟨false,931487553729⟩⟩,
        ⟨⟨true,82874320944⟩,⟨true,82786049078⟩⟩, ⟨⟨false,7615854314⟩,⟨false,7631479499⟩⟩,
        ⟨⟨true,724499317⟩,⟨true,722165243⟩⟩, ⟨⟨false,70287400⟩,⟨false,70610530⟩⟩,
        ⟨⟨true,7035983⟩,⟨true,6992971⟩⟩, ⟨⟨false,708566⟩,⟨false,714187⟩⟩,
        ⟨⟨true,73627⟩,⟨true,72878⟩⟩, ⟨⟨false,7577⟩,⟨false,7701⟩⟩, ⟨⟨true,830⟩,⟨true,778⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,935005126265⟩,⟨false,935305561661⟩⟩,
        ⟨⟨true,83236997223⟩,⟨true,83148461332⟩⟩, ⟨⟨false,7651131165⟩,⟨false,7666829713⟩⟩,
        ⟨⟨true,728022031⟩,⟨true,725675341⟩⟩, ⟨⟨false,70643107⟩,⟨false,70968114⟩⟩,
        ⟨⟨true,7072842⟩,⟨true,7029565⟩⟩, ⟨⟨false,712379⟩,⟨false,718036⟩⟩,
        ⟨⟨true,74033⟩,⟨true,73276⟩⟩, ⟨⟨false,7620⟩,⟨false,7744⟩⟩, ⟨⟨true,836⟩,⟨true,783⟩⟩,
        ⟨⟨false,63⟩,⟨false,113⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1611044192075⟩,⟨false,1611425609825⟩⟩, [
        ⟨⟨false,1606793127708⟩,⟨false,1607180237316⟩⟩,
        ⟨⟨true,104113482934⟩,⟨true,103973648648⟩⟩, ⟨⟨false,8468178396⟩,⟨false,8488507218⟩⟩,
        ⟨⟨true,762925817⟩,⟨true,760249635⟩⟩, ⟨⟨false,72090247⟩,⟨false,72437344⟩⟩,
        ⟨⟨true,7126170⟩,⟨true,7081482⟩⟩, ⟨⟨false,713004⟩,⟨false,718778⟩⟩,
        ⟨⟨true,73888⟩,⟨true,73089⟩⟩, ⟨⟨false,7570⟩,⟨false,7742⟩⟩, ⟨⟨true,862⟩,⟨true,762⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1611044192075⟩,⟨false,1611425609825⟩⟩,
        ⟨⟨true,104495329412⟩,⟨true,104355168421⟩⟩, ⟨⟨false,8504359864⟩,⟨false,8524768766⟩⟩,
        ⟨⟨true,766493505⟩,⟨true,763804161⟩⟩, ⟨⟨false,72448190⟩,⟨false,72797210⟩⟩,
        ⟨⟨true,7163145⟩,⟨true,7118189⟩⟩, ⟨⟨false,716824⟩,⟨false,722632⟩⟩,
        ⟨⟨true,74294⟩,⟨true,73487⟩⟩, ⟨⟨false,7613⟩,⟨false,7785⟩⟩, ⟨⟨true,868⟩,⟨true,767⟩⟩,
        ⟨⟨false,47⟩,⟨false,145⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2048820130573⟩,⟨false,2049261675837⟩⟩, [
        ⟨⟨false,2044352782548⟩,⟨false,2044800405193⟩⟩,
        ⟨⟨true,92507222686⟩,⟨true,92332999979⟩⟩, ⟨⟨false,8899147639⟩,⟨false,8921480921⟩⟩,
        ⟨⟨true,744616165⟩,⟨true,741799217⟩⟩, ⟨⟨false,72926797⟩,⟨false,73283606⟩⟩,
        ⟨⟨true,7086197⟩,⟨true,7040817⟩⟩, ⟨⟨false,714958⟩,⟨false,720814⟩⟩,
        ⟨⟨true,73808⟩,⟨true,72961⟩⟩, ⟨⟨false,7557⟩,⟨false,7777⟩⟩, ⟨⟨true,878⟩,⟨true,730⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2048820130573⟩,⟨false,2049261675837⟩⟩,
        ⟨⟨true,92879853811⟩,⟨true,92705345029⟩⟩, ⟨⟨false,8935749065⟩,⟨false,8958164410⟩⟩,
        ⟨⟨true,748163770⟩,⟨true,745333482⟩⟩, ⟨⟨false,73285727⟩,⟨false,73644477⟩⟩,
        ⟨⟨true,7123121⟩,⟨true,7077474⟩⟩, ⟨⟨false,718779⟩,⟨false,724670⟩⟩,
        ⟨⟨true,74214⟩,⟨true,73359⟩⟩, ⟨⟨false,7600⟩,⟨false,7820⟩⟩, ⟨⟨true,884⟩,⟨true,735⟩⟩,
        ⟨⟨false,31⟩,⟨false,177⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2302713138719⟩,⟨false,2303251291740⟩⟩, [
        ⟨⟨false,2297295863487⟩,⟨false,2297841179439⟩⟩,
        ⟨⟨true,71043945352⟩,⟨true,70844267073⟩⟩, ⟨⟨false,10792118055⟩,⟨false,10817856737⟩⟩,
        ⟨⟨true,571580244⟩,⟨true,568333851⟩⟩, ⟨⟨false,89255314⟩,⟨false,89671374⟩⟩,
        ⟨⟨true,5502120⟩,⟨true,5448805⟩⟩, ⟨⟨false,872268⟩,⟨false,879187⟩⟩,
        ⟨⟨true,57890⟩,⟨true,56879⟩⟩, ⟨⟨false,9178⟩,⟨false,9454⟩⟩, ⟨⟨true,731⟩,⟨true,534⟩⟩,
        ⟨⟨false,28⟩,⟨false,220⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2302713138719⟩,⟨false,2303251291740⟩⟩,
        ⟨⟨true,71329730085⟩,⟨true,71129810301⟩⟩, ⟨⟨false,10836920047⟩,⟨false,10862737317⟩⟩,
        ⟨⟨true,574332418⟩,⟨true,571071498⟩⟩, ⟨⟨false,89693232⟩,⟨false,90111515⟩⟩,
        ⟨⟨true,5531042⟩,⟨true,5477422⟩⟩, ⟨⟨false,876913⟩,⟨false,883875⟩⟩,
        ⟨⟨true,58208⟩,⟨true,57190⟩⟩, ⟨⟨false,9230⟩,⟨false,9505⟩⟩, ⟨⟨true,737⟩,⟨true,538⟩⟩,
        ⟨⟨false,28⟩,⟨false,222⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1953489857591⟩,⟨false,1954476572345⟩⟩, [
        ⟨⟨false,1945034069808⟩,⟨false,1946020488371⟩⟩,
        ⟨⟨true,178484132437⟩,⟨true,178220448758⟩⟩,
        ⟨⟨false,16848637384⟩,⟨false,16893411121⟩⟩, ⟨⟨true,1643203217⟩,⟨true,1636615760⟩⟩,
        ⟨⟨false,162668366⟩,⟨false,163575845⟩⟩, ⟨⟨true,16601619⟩,⟨true,16480896⟩⟩,
        ⟨⟨false,1696459⟩,⟨false,1712216⟩⟩, ⟨⟨true,178972⟩,⟨true,176914⟩⟩,
        ⟨⟨false,18637⟩,⟨false,18929⟩⟩, ⟨⟨true,2040⟩,⟨true,1964⟩⟩,
        ⟨⟨false,190⟩,⟨false,242⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1953489857591⟩,⟨false,1954476572345⟩⟩,
        ⟨⟨true,179306732398⟩,⟨true,179041899983⟩⟩,
        ⟨⟨false,16930292477⟩,⟨false,16975304840⟩⟩, ⟨⟨true,1651515204⟩,⟨true,1644889576⟩⟩,
        ⟨⟨false,163520124⟩,⟨false,164433131⟩⟩, ⟨⟨true,16691217⟩,⟨true,16569738⟩⟩,
        ⟨⟨false,1705825⟩,⟨false,1721687⟩⟩, ⟨⟨true,179977⟩,⟨true,177911⟩⟩,
        ⟨⟨false,18742⟩,⟨false,19039⟩⟩, ⟨⟨true,2049⟩,⟨true,1974⟩⟩,
        ⟨⟨false,192⟩,⟨false,243⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2834941003624⟩,⟨false,2836226921126⟩⟩, [
        ⟨⟨false,2825849859838⟩,⟨false,2827135233553⟩⟩,
        ⟨⟨true,208656895253⟩,⟨true,208300173556⟩⟩,
        ⟨⟨false,18114794642⟩,⟨false,18167747792⟩⟩, ⟨⟨true,1702161712⟩,⟨true,1694971422⟩⟩,
        ⟨⟨false,165497725⟩,⟨false,166447859⟩⟩, ⟨⟨true,16746304⟩,⟨true,16622602⟩⟩,
        ⟨⟨false,1703704⟩,⟨false,1719698⟩⟩, ⟨⟨true,179387⟩,⟨true,177276⟩⟩,
        ⟨⟨false,18638⟩,⟨false,18978⟩⟩, ⟨⟨true,2072⟩,⟨true,1948⟩⟩,
        ⟨⟨false,174⟩,⟨false,274⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2834941003624⟩,⟨false,2836226921126⟩⟩,
        ⟨⟨true,209508904292⟩,⟨true,209150908480⟩⟩,
        ⟨⟨false,18197869782⟩,⟨false,18251073987⟩⟩, ⟨⟨true,1710545845⟩,⟨true,1703316385⟩⟩,
        ⟨⟨false,166353130⟩,⟨false,167308864⟩⟩, ⟨⟨true,16836097⟩,⟨true,16711633⟩⟩,
        ⟨⟨false,1713080⟩,⟨false,1729179⟩⟩, ⟨⟨true,180393⟩,⟨true,178273⟩⟩,
        ⟨⟨false,18743⟩,⟨false,19088⟩⟩, ⟨⟨true,2081⟩,⟨true,1958⟩⟩,
        ⟨⟨false,176⟩,⟨false,275⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3188325499463⟩,⟨false,3189745130866⟩⟩, [
        ⟨⟨false,3179083172971⟩,⟨false,3180502672707⟩⟩,
        ⟨⟨true,200180726510⟩,⟨true,199790252660⟩⟩,
        ⟨⟨false,18415833075⟩,⟨false,18470334474⟩⟩, ⟨⟨true,1689700788⟩,⟨true,1682415313⟩⟩,
        ⟨⟨false,166057590⟩,⟨false,167014178⟩⟩, ⟨⟨true,16719857⟩,⟨true,16595686⟩⟩,
        ⟨⟨false,1704981⟩,⟨false,1721042⟩⟩, ⟨⟨true,179341⟩,⟨true,177182⟩⟩,
        ⟨⟨false,18623⟩,⟨false,19011⟩⟩, ⟨⟨true,2088⟩,⟨true,1916⟩⟩,
        ⟨⟨false,158⟩,⟨false,306⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3188325499463⟩,⟨false,3189745130866⟩⟩,
        ⟨⟨true,201026465449⟩,⟨true,200634742533⟩⟩,
        ⟨⟨false,18499190206⟩,⟨false,18553942093⟩⟩, ⟨⟨true,1698071619⟩,⟨true,1690746882⟩⟩,
        ⟨⟨false,166913647⟩,⟨false,167875841⟩⟩, ⟨⟨true,16809617⟩,⟨true,16684686⟩⟩,
        ⟨⟨false,1714358⟩,⟨false,1730526⟩⟩, ⟨⟨true,180347⟩,⟨true,178179⟩⟩,
        ⟨⟨false,18728⟩,⟨false,19121⟩⟩, ⟨⟨true,2097⟩,⟨true,1926⟩⟩,
        ⟨⟨false,160⟩,⟨false,307⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3314199985353⟩,⟨false,3315707150382⟩⟩, [
        ⟨⟨false,3304506751973⟩,⟨false,3306014416540⟩⟩,
        ⟨⟨true,189774144052⟩,⟨true,189370457096⟩⟩,
        ⟨⟨false,19314169544⟩,⟨false,19370609274⟩⟩, ⟨⟨true,1609128968⟩,⟨true,1601619036⟩⟩,
        ⟨⟨false,173540957⟩,⟨false,174524443⟩⟩, ⟨⟨true,16003095⟩,⟨true,15875414⟩⟩,
        ⟨⟨false,1775466⟩,⟨false,1792013⟩⟩, ⟨⟨true,172266⟩,⟨true,170015⟩⟩,
        ⟨⟨false,19327⟩,⟨false,19767⟩⟩, ⟨⟨true,2035⟩,⟨true,1815⟩⟩,
        ⟨⟨false,146⟩,⟨false,342⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3314199985353⟩,⟨false,3315707150382⟩⟩,
        ⟨⟨true,190579445406⟩,⟨true,190174520635⟩⟩,
        ⟨⟨false,19401283853⟩,⟨false,19457974233⟩⟩, ⟨⟨true,1617139724⟩,⟨true,1609590380⟩⟩,
        ⟨⟨false,174432435⟩,⟨false,175421597⟩⟩, ⟨⟨true,16089291⟩,⟨true,15960838⟩⟩,
        ⟨⟨false,1785211⟩,⟨false,1801866⟩⟩, ⟨⟨true,173234⟩,⟨true,170976⟩⟩,
        ⟨⟨false,19438⟩,⟨false,19881⟩⟩, ⟨⟨true,2044⟩,⟨true,1824⟩⟩,
        ⟨⟨false,148⟩,⟨false,343⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨true,309237645312⟩,⟨true,292057776128⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,309237645312⟩,⟨true,292057776128⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z29B0
