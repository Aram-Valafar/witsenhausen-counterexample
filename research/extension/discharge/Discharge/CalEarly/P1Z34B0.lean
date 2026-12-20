import Discharge.CalEarly.P1Z34D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z34B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z34D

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

private def midA : Iv := ⟨⟨false,7262710505583⟩,⟨false,7265971024917⟩⟩
private def halfA : Iv := ⟨⟨false,3666001805847⟩,⟨false,3666040970912⟩⟩
private def midB : Iv := ⟨⟨false,14726194781689⟩,⟨false,14729572046254⟩⟩
private def halfB : Iv := ⟨⟨false,3797482470254⟩,⟨false,3797560050430⟩⟩
private def midDiff : Iv := ⟨⟨true,7463601021340⟩,⟨true,7463484276104⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3707237760601⟩,⟨true,3707174951326⟩⟩,
    ⟨⟨false,128642990798⟩,⟨false,128643077984⟩⟩, ⟨⟨false,436399513⟩,⟨false,436583199⟩⟩,
    ⟨⟨true,20240256⟩,⟨true,20238230⟩⟩, ⟨⟨true,484889⟩,⟨true,484713⟩⟩,
    ⟨⟨false,23813⟩,⟨false,23822⟩⟩, ⟨⟨false,530⟩,⟨false,533⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3707174465741⟩,⟨false,3707238301508⟩⟩,
    ⟨⟨false,129411753875⟩,⟨false,129412444967⟩⟩, ⟨⟨false,820332459⟩,⟨false,820491653⟩⟩,
    ⟨⟨true,15699543⟩,⟨true,15697888⟩⟩, ⟨⟨true,774694⟩,⟨true,774586⟩⟩,
    ⟨⟨false,14959⟩,⟨false,14966⟩⟩, ⟨⟨false,815⟩,⟨false,819⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,937863823473⟩,⟨false,938164891475⟩⟩, [
        ⟨⟨false,934028040110⟩,⟨false,934334436089⟩⟩,
        ⟨⟨true,83136753117⟩,⟨true,83047966364⟩⟩, ⟨⟨false,7640680488⟩,⟨false,7656395746⟩⟩,
        ⟨⟨true,726926305⟩,⟨true,724579144⟩⟩, ⟨⟨false,70527225⟩,⟨false,70852121⟩⟩,
        ⟨⟨true,7060474⟩,⟨true,7017227⟩⟩, ⟨⟨false,711056⟩,⟨false,716709⟩⟩,
        ⟨⟨true,73889⟩,⟨true,73139⟩⟩, ⟨⟨false,7603⟩,⟨false,7730⟩⟩, ⟨⟨true,832⟩,⟨true,780⟩⟩,
        ⟨⟨false,63⟩,⟨false,112⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,937863823473⟩,⟨false,938164891475⟩⟩,
        ⟨⟨true,83500643249⟩,⟨true,83411591314⟩⟩, ⟨⟨false,7676077832⟩,⟨false,7691866803⟩⟩,
        ⟨⟨true,730461271⟩,⟨true,728101431⟩⟩, ⟨⟨false,70884179⟩,⟨false,71210966⟩⟩,
        ⟨⟨true,7097464⟩,⟨true,7053955⟩⟩, ⟨⟨false,714883⟩,⟨false,720568⟩⟩,
        ⟨⟨true,74299⟩,⟨true,73537⟩⟩, ⟨⟨false,7646⟩,⟨false,7771⟩⟩, ⟨⟨true,837⟩,⟨true,785⟩⟩,
        ⟨⟨false,64⟩,⟨false,113⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1614627535952⟩,⟨false,1615009990178⟩⟩, [
        ⟨⟨false,1610363321569⟩,⟨false,1610751465282⟩⟩,
        ⟨⟨true,104406278505⟩,⟨true,104265706595⟩⟩, ⟨⟨false,8494366364⟩,⟨false,8514801894⟩⟩,
        ⟨⟨true,765419055⟩,⟨true,762728632⟩⟩, ⟨⟨false,72333299⟩,⟨false,72682240⟩⟩,
        ⟨⟨true,7150830⟩,⟨true,7105899⟩⟩, ⟨⟨false,715504⟩,⟨false,721308⟩⟩,
        ⟨⟨true,74150⟩,⟨true,73350⟩⟩, ⟨⟨false,7596⟩,⟨false,7771⟩⟩, ⟨⟨true,864⟩,⟨true,764⟩⟩,
        ⟨⟨false,47⟩,⟨false,144⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1614627535952⟩,⟨false,1615009990178⟩⟩,
        ⟨⟨true,104789371788⟩,⟨true,104648471824⟩⟩, ⟨⟨false,8530669952⟩,⟨false,8551185929⟩⟩,
        ⟨⟨true,768999078⟩,⟨true,766295434⟩⟩, ⟨⟨false,72692494⟩,⟨false,73043369⟩⟩,
        ⟨⟨true,7187938⟩,⟨true,7142742⟩⟩, ⟨⟨false,719336⟩,⟨false,725173⟩⟩,
        ⟨⟨true,74560⟩,⟨true,73749⟩⟩, ⟨⟨false,7639⟩,⟨false,7812⟩⟩, ⟨⟨true,869⟩,⟨true,769⟩⟩,
        ⟨⟨false,48⟩,⟨false,145⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2051995231438⟩,⟨false,2052438027756⟩⟩, [
        ⟨⟨false,2047515064759⟩,⟨false,2047963938039⟩⟩,
        ⟨⟨true,92815666393⟩,⟨true,92640644445⟩⟩, ⟨⟨false,8924671256⟩,⟨false,8947111317⟩⟩,
        ⟨⟨true,747139831⟩,⟨true,744308704⟩⟩, ⟨⟨false,73168387⟩,⟨false,73527037⟩⟩,
        ⟨⟨true,7110931⟩,⟨true,7065305⟩⟩, ⟨⟨false,717454⟩,⟨false,723340⟩⟩,
        ⟨⟨true,74071⟩,⟨true,73222⟩⟩, ⟨⟨false,7583⟩,⟨false,7806⟩⟩, ⟨⟨true,880⟩,⟨true,732⟩⟩,
        ⟨⟨false,31⟩,⟨false,176⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2051995231438⟩,⟨false,2052438027756⟩⟩,
        ⟨⟨true,93189559588⟩,⟨true,93014250164⟩⟩, ⟨⟨false,8961394070⟩,⟨false,8983916561⟩⟩,
        ⟨⟨true,750699807⟩,⟨true,747855284⟩⟩, ⟨⟨false,73528571⟩,⟨false,73889168⟩⟩,
        ⟨⟨true,7147987⟩,⟨true,7102098⟩⟩, ⟨⟨false,721288⟩,⟨false,727208⟩⟩,
        ⟨⟨true,74480⟩,⟨true,73621⟩⟩, ⟨⟨false,7626⟩,⟨false,7847⟩⟩, ⟨⟨true,885⟩,⟨true,737⟩⟩,
        ⟨⟨false,32⟩,⟨false,177⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2305137703655⟩,⟨false,2305677017168⟩⟩, [
        ⟨⟨false,2299710611069⟩,⟨false,2300257088107⟩⟩,
        ⟨⟨true,71418126041⟩,⟨true,71217682302⟩⟩, ⟨⟨false,10811652657⟩,⟨false,10837496193⟩⟩,
        ⟨⟨true,574666722⟩,⟨true,571406759⟩⟩, ⟨⟨false,89442555⟩,⟨false,89860339⟩⟩,
        ⟨⟨true,5532225⟩,⟨true,5478683⟩⟩, ⟨⟨false,874223⟩,⟨false,881171⟩⟩,
        ⟨⟨true,58207⟩,⟨true,57195⟩⟩, ⟨⟨false,9197⟩,⟨false,9476⟩⟩, ⟨⟨true,734⟩,⟨true,537⟩⟩,
        ⟨⟨false,28⟩,⟨false,221⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2305137703655⟩,⟨false,2305677017168⟩⟩,
        ⟨⟨true,71705455139⟩,⟨true,71504768368⟩⟩, ⟨⟨false,10856548754⟩,⟨false,10882471267⟩⟩,
        ⟨⟨true,577433966⟩,⟨true,574159417⟩⟩, ⟨⟨false,89881457⟩,⟨false,90301467⟩⟩,
        ⟨⟨true,5561305⟩,⟨true,5507464⟩⟩, ⟨⟨false,878876⟩,⟨false,885863⟩⟩,
        ⟨⟨true,58531⟩,⟨true,57508⟩⟩, ⟨⟨false,9249⟩,⟨false,9525⟩⟩, ⟨⟨true,738⟩,⟨true,541⟩⟩,
        ⟨⟨false,29⟩,⟨false,222⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1960422091437⟩,⟨false,1961414549057⟩⟩, [
        ⟨⟨false,1951933771684⟩,⟨false,1952925700917⟩⟩,
        ⟨⟨true,179145552623⟩,⟨true,178882830279⟩⟩,
        ⟨⟨false,16913864877⟩,⟨false,16958439332⟩⟩, ⟨⟨true,1649740341⟩,⟨true,1643180126⟩⟩,
        ⟨⟨false,163341180⟩,⟨false,164245413⟩⟩, ⟨⟨true,16671278⟩,⟨true,16550913⟩⟩,
        ⟨⟨false,1703841⟩,⟨false,1719556⟩⟩, ⟨⟨true,179752⟩,⟨true,177699⟩⟩,
        ⟨⟨false,18722⟩,⟨false,19012⟩⟩, ⟨⟨true,2047⟩,⟨true,1973⟩⟩,
        ⟨⟨false,191⟩,⟨false,243⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1960422091437⟩,⟨false,1961414549057⟩⟩,
        ⟨⟨true,179971445294⟩,⟨true,179707557074⟩⟩,
        ⟨⟨false,16995855840⟩,⟨false,17040670221⟩⟩, ⟨⟨true,1658087400⟩,⟨true,1651488907⟩⟩,
        ⟨⟨false,164196625⟩,⟨false,165106387⟩⟩, ⟨⟨true,16761273⟩,⟨true,16640148⟩⟩,
        ⟨⟨false,1713248⟩,⟨false,1729072⟩⟩, ⟨⟨true,180767⟩,⟨true,178703⟩⟩,
        ⟨⟨false,18826⟩,⟨false,19123⟩⟩, ⟨⟨true,2059⟩,⟨true,1984⟩⟩,
        ⟨⟨false,193⟩,⟨false,243⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2843025918356⟩,⟨false,2844319158714⟩⟩, [
        ⟨⟨false,2833901032911⟩,⟨false,2835193459037⟩⟩,
        ⟨⟨true,209369354850⟩,⟨true,209014370936⟩⟩,
        ⟨⟨false,18182502681⟩,⟨false,18235207542⟩⟩, ⟨⟨true,1708820373⟩,⟨true,1701660154⟩⟩,
        ⟨⟨false,166176967⟩,⟨false,167123697⟩⟩, ⟨⟨true,16816295⟩,⟨true,16692956⟩⟩,
        ⟨⟨false,1711103⟩,⟨false,1727057⟩⟩, ⟨⟨true,180168⟩,⟨true,178061⟩⟩,
        ⟨⟨false,18723⟩,⟨false,19061⟩⟩, ⟨⟨true,2079⟩,⟨true,1957⟩⟩,
        ⟨⟨false,175⟩,⟨false,275⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2843025918356⟩,⟨false,2844319158714⟩⟩,
        ⟨⟨true,210224718691⟩,⟨true,209868442367⟩⟩,
        ⟨⟨false,18265916846⟩,⟨false,18318874100⟩⟩, ⟨⟨true,1717239746⟩,⟨true,1710040248⟩⟩,
        ⟨⟨false,167036069⟩,⟨false,167988401⟩⟩, ⟨⟨true,16906485⟩,⟨true,16782380⟩⟩,
        ⟨⟨false,1720520⟩,⟨false,1736584⟩⟩, ⟨⟨true,181184⟩,⟨true,179065⟩⟩,
        ⟨⟨false,18827⟩,⟨false,19172⟩⟩, ⟨⟨true,2091⟩,⟨true,1968⟩⟩,
        ⟨⟨false,177⟩,⟨false,275⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3196065522612⟩,⟨false,3197492868172⟩⟩, [
        ⟨⟨false,3186789704176⟩,⟨false,3188216637699⟩⟩,
        ⟨⟨true,200905112860⟩,⟨true,200516796373⟩⟩,
        ⟨⟨false,18483062439⟩,⟨false,18537294379⟩⟩, ⟨⟨true,1696380374⟩,⟨true,1689126205⟩⟩,
        ⟨⟨false,166735867⟩,⟨false,167688981⟩⟩, ⟨⟨true,16789895⟩,⟨true,16666092⟩⟩,
        ⟨⟨false,1712375⟩,⟨false,1728399⟩⟩, ⟨⟨true,180122⟩,⟨true,177967⟩⟩,
        ⟨⟨false,18708⟩,⟨false,19094⟩⟩, ⟨⟨true,2095⟩,⟨true,1925⟩⟩,
        ⟨⟨false,159⟩,⟨false,307⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3196065522612⟩,⟨false,3197492868172⟩⟩,
        ⟨⟨true,201754217490⟩,⟨true,201364633409⟩⟩,
        ⟨⟨false,18566758150⟩,⟨false,18621241807⟩⟩, ⟨⟨true,1704786475⟩,⟨true,1697492927⟩⟩,
        ⟨⟨false,167595620⟩,⟨false,168554340⟩⟩, ⟨⟨true,16880052⟩,⟨true,16755483⟩⟩,
        ⟨⟨false,1721797⟩,⟨false,1737928⟩⟩, ⟨⟨true,181138⟩,⟨true,178971⟩⟩,
        ⟨⟨false,18812⟩,⟨false,19205⟩⟩, ⟨⟨true,2107⟩,⟨true,1936⟩⟩,
        ⟨⟨false,161⟩,⟨false,307⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3321524346623⟩,⟨false,3323039150603⟩⟩, [
        ⟨⟨false,3311799187339⟩,⟨false,3313314196622⟩⟩,
        ⟨⟨true,190533650323⟩,⟨true,190132313595⟩⟩,
        ⟨⟨false,19378302456⟩,⟨false,19434442660⟩⟩, ⟨⟨true,1616091399⟩,⟨true,1608616572⟩⟩,
        ⟨⟨false,174192592⟩,⟨false,175172129⟩⟩, ⟨⟨true,16075710⟩,⟨true,15948455⟩⟩,
        ⟨⟨false,1782607⟩,⟨false,1799108⟩⟩, ⟨⟨true,173073⟩,⟨true,170827⟩⟩,
        ⟨⟨false,19410⟩,⟨false,19849⟩⟩, ⟨⟨true,2043⟩,⟨true,1824⟩⟩,
        ⟨⟨false,147⟩,⟨false,343⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3321524346623⟩,⟨false,3323039150603⟩⟩,
        ⟨⟨true,191342460364⟩,⟨true,190939866698⟩⟩,
        ⟨⟨false,19465741869⟩,⟨false,19522133957⟩⟩, ⟨⟨true,1624138725⟩,⟨true,1616624382⟩⟩,
        ⟨⟨false,175087634⟩,⟨false,176072849⟩⟩, ⟨⟨true,16162319⟩,⟨true,16034280⟩⟩,
        ⟨⟨false,1792391⟩,⟨false,1809003⟩⟩, ⟨⟨true,174050⟩,⟨true,171793⟩⟩,
        ⟨⟨false,19518⟩,⟨false,19963⟩⟩, ⟨⟨true,2054⟩,⟨true,1834⟩⟩,
        ⟨⟨false,149⟩,⟨false,343⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨true,137438953472⟩,⟨true,120259084288⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,137438953472⟩,⟨true,120259084288⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z34B0
