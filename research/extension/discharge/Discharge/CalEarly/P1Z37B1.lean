import Discharge.CalEarly.P1Z37D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z37B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z37D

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

private def midA : Iv := ⟨⟨false,7285531474663⟩,⟨false,7288791751612⟩⟩
private def halfA : Iv := ⟨⟨false,3666274617365⟩,⟨false,3666313660256⟩⟩
private def midB : Iv := ⟨⟨false,14749830374137⟩,⟨false,14753207160572⟩⟩
private def halfB : Iv := ⟨⟨false,3798024282106⟩,⟨false,3798101748708⟩⟩
private def midDiff : Iv := ⟨⟨true,7464415408962⟩,⟨true,7464298899473⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3707677674640⟩,⟨true,3707614803056⟩⟩,
    ⟨⟨false,128643589213⟩,⟨false,128643675396⟩⟩, ⟨⟨false,437685019⟩,⟨false,437868619⟩⟩,
    ⟨⟨true,20226144⟩,⟨true,20224123⟩⟩, ⟨⟨true,486085⟩,⟨true,485910⟩⟩,
    ⟨⟨false,23782⟩,⟨false,23790⟩⟩, ⟨⟨false,531⟩,⟨false,534⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3707614767000⟩,⟨false,3707677766015⟩⟩,
    ⟨⟨false,129416562350⟩,⟨false,129417250835⟩⟩, ⟨⟨false,821446597⟩,⟨false,821605742⟩⟩,
    ⟨⟨true,15688020⟩,⟨true,15686371⟩⟩, ⟨⟨true,775415⟩,⟨true,775307⟩⟩,
    ⟨⟨false,14940⟩,⟨false,14946⟩⟩, ⟨⟨false,816⟩,⟨false,819⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,939870934987⟩,⟨false,940172445146⟩⟩, [
        ⟨⟨false,936021620287⟩,⟨false,936328481908⟩⟩,
        ⟨⟨true,83374129889⟩,⟨true,83285012888⟩⟩, ⟨⟨false,7667603193⟩,⟨false,7683383468⟩⟩,
        ⟨⟨true,729943984⟩,⟨true,727586084⟩⟩, ⟨⟨false,70861679⟩,⟨false,71188206⟩⟩,
        ⟨⟨true,7097967⟩,⟨true,7054483⟩⟩, ⟨⟨false,715222⟩,⟨false,720906⟩⟩,
        ⟨⟨true,74364⟩,⟨true,73600⟩⟩, ⟨⟨false,7657⟩,⟨false,7781⟩⟩, ⟨⟨true,838⟩,⟨true,788⟩⟩,
        ⟨⟨false,64⟩,⟨false,113⟩⟩, ⟨⟨true,39⟩,⟨false,11⟩⟩], [
        ⟨⟨false,939870934987⟩,⟨false,940172445146⟩⟩,
        ⟨⟨true,83739531482⟩,⟨true,83650148047⟩⟩, ⟨⟨false,7703168517⟩,⟨false,7719022862⟩⟩,
        ⟨⟨true,733497725⟩,⟨true,731127087⟩⟩, ⟨⟨false,71220727⟩,⟨false,71549158⟩⟩,
        ⟨⟨true,7135193⟩,⟨true,7091440⟩⟩, ⟨⟨false,719076⟩,⟨false,724796⟩⟩,
        ⟨⟨true,74773⟩,⟨true,74008⟩⟩, ⟨⟨false,7699⟩,⟨false,7826⟩⟩, ⟨⟨true,845⟩,⟨true,790⟩⟩,
        ⟨⟨false,64⟩,⟨false,113⟩⟩, ⟨⟨true,39⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1617142658129⟩,⟨false,1617525857443⟩⟩, [
        ⟨⟨false,1612863236980⟩,⟨false,1613252103523⟩⟩,
        ⟨⟨true,104703603918⟩,⟨true,104562575091⟩⟩, ⟨⟨false,8524675174⟩,⟨false,8545191174⟩⟩,
        ⟨⟨true,768630723⟩,⟨true,765928073⟩⟩, ⟨⟨false,72678769⟩,⟨false,73029473⟩⟩,
        ⟨⟨true,7188964⟩,⟨true,7143792⟩⟩, ⟨⟨false,719706⟩,⟨false,725542⟩⟩,
        ⟨⟨true,74627⟩,⟨true,73813⟩⟩, ⟨⟨false,7650⟩,⟨false,7822⟩⟩, ⟨⟨true,870⟩,⟨true,772⟩⟩,
        ⟨⟨false,48⟩,⟨false,145⟩⟩, ⟨⟨true,71⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1617142658129⟩,⟨false,1617525857443⟩⟩,
        ⟨⟨true,105088305509⟩,⟨true,104946947085⟩⟩, ⟨⟨false,8561152262⟩,⟨false,8581749113⟩⟩,
        ⟨⟨true,772229846⟩,⟨true,769513905⟩⟩, ⟨⟨false,73040076⟩,⟨false,73392725⟩⟩,
        ⟨⟨true,7226311⟩,⟨true,7180865⟩⟩, ⟨⟨false,723568⟩,⟨false,729438⟩⟩,
        ⟨⟨true,75036⟩,⟨true,74221⟩⟩, ⟨⟨false,7692⟩,⟨false,7867⟩⟩, ⟨⟨true,877⟩,⟨true,774⟩⟩,
        ⟨⟨false,48⟩,⟨false,145⟩⟩, ⟨⟨true,71⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2054224793353⟩,⟨false,2054668485454⟩⟩, [
        ⟨⟨false,2049730315491⟩,⟨false,2050180061274⟩⟩,
        ⟨⟨true,93148891599⟩,⟨true,92973393083⟩⟩, ⟨⟨false,8953192884⟩,⟨false,8975710097⟩⟩,
        ⟨⟨true,750446345⟩,⟨true,747603448⟩⟩, ⟨⟨false,73508672⟩,⟨false,73869043⟩⟩,
        ⟨⟨true,7149353⟩,⟨true,7103491⟩⟩, ⟨⟨false,721638⟩,⟨false,727556⟩⟩,
        ⟨⟨true,74549⟩,⟨true,73686⟩⟩, ⟨⟨false,7637⟩,⟨false,7857⟩⟩, ⟨⟨true,886⟩,⟨true,740⟩⟩,
        ⟨⟨false,32⟩,⟨false,177⟩⟩, ⟨⟨true,87⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2054224793353⟩,⟨false,2054668485454⟩⟩,
        ⟨⟨true,93524440741⟩,⟨true,93348653073⟩⟩, ⟨⟨false,8990086600⟩,⟨false,9012686636⟩⟩,
        ⟨⟨true,754025566⟩,⟨true,751169201⟩⟩, ⟨⟨false,73870959⟩,⟨false,74233291⟩⟩,
        ⟨⟨true,7186653⟩,⟨true,7140512⟩⟩, ⟨⟨false,725503⟩,⟨false,731456⟩⟩,
        ⟨⟨true,74958⟩,⟨true,74094⟩⟩, ⟨⟨false,7679⟩,⟨false,7902⟩⟩, ⟨⟨true,893⟩,⟨true,742⟩⟩,
        ⟨⟨false,32⟩,⟨false,177⟩⟩, ⟨⟨true,87⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2306843061743⟩,⟨false,2307383207867⟩⟩, [
        ⟨⟨false,2301404976393⟩,⟨false,2301952261715⟩⟩,
        ⟨⟨true,71811543846⟩,⟨true,71610663129⟩⟩, ⟨⟨false,10833561060⟩,⟨false,10859475321⟩⟩,
        ⟨⟨true,578688091⟩,⟨true,575417575⟩⟩, ⟨⟨false,89705662⟩,⟨false,90124955⟩⟩,
        ⟨⟨true,5579023⟩,⟨true,5525282⟩⟩, ⟨⟨false,877492⟩,⟨false,884464⟩⟩,
        ⟨⟨true,58786⟩,⟨true,57760⟩⟩, ⟨⟨false,9242⟩,⟨false,9516⟩⟩, ⟨⟨true,740⟩,⟨true,546⟩⟩,
        ⟨⟨false,28⟩,⟨false,222⟩⟩, ⟨⟨true,103⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2306843061743⟩,⟨false,2307383207867⟩⟩,
        ⟨⟨true,72100887729⟩,⟨true,71899762191⟩⟩, ⟨⟨false,10878589294⟩,⟨false,10904582941⟩⟩,
        ⟨⟨true,581478784⟩,⟨true,578193619⟩⟩, ⟨⟨false,90146206⟩,⟨false,90567733⟩⟩,
        ⟨⟨true,5608400⟩,⟨true,5554339⟩⟩, ⟨⟨false,882171⟩,⟨false,889185⟩⟩,
        ⟨⟨true,59111⟩,⟨true,58084⟩⟩, ⟨⟨false,9292⟩,⟨false,9571⟩⟩, ⟨⟨true,747⟩,⟨true,547⟩⟩,
        ⟨⟨false,29⟩,⟨false,222⟩⟩, ⟨⟨true,103⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1965292672027⟩,⟨false,1966289173000⟩⟩, [
        ⟨⟨false,1956791746420⟩,⟨false,1957787566190⟩⟩,
        ⟨⟨true,179499372280⟩,⟨true,179237284033⟩⟩,
        ⟨⟨false,16939281580⟩,⟨false,16983703888⟩⟩, ⟨⟨true,1651429780⟩,⟨true,1644893803⟩⟩,
        ⟨⟨false,163438264⟩,⟨false,164339039⟩⟩, ⟨⟨true,16673314⟩,⟨true,16553424⟩⟩,
        ⟨⟨false,1703347⟩,⟨false,1719004⟩⟩, ⟨⟨true,179613⟩,⟨true,177572⟩⟩,
        ⟨⟨false,18698⟩,⟨false,18992⟩⟩, ⟨⟨true,2046⟩,⟨true,1969⟩⟩,
        ⟨⟨false,191⟩,⟨false,242⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1965292672027⟩,⟨false,1966289173000⟩⟩,
        ⟨⟨true,180326121172⟩,⟨true,180062856748⟩⟩,
        ⟨⟨false,17021319895⟩,⟨false,17065982651⟩⟩, ⟨⟨true,1659777956⟩,⟨true,1653203710⟩⟩,
        ⟨⟨false,164293451⟩,⟨false,165199747⟩⟩, ⟨⟨true,16763240⟩,⟨true,16642594⟩⟩,
        ⟨⟨false,1712745⟩,⟨false,1728503⟩⟩, ⟨⟨true,180626⟩,⟨true,178572⟩⟩,
        ⟨⟨false,18805⟩,⟨false,19102⟩⟩, ⟨⟨true,2056⟩,⟨true,1981⟩⟩,
        ⟨⟨false,192⟩,⟨false,243⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2848704984167⟩,⟨false,2850003378623⟩⟩, [
        ⟨⟨false,2839568370532⟩,⟨false,2840865771896⟩⟩,
        ⟨⟨true,209708560848⟩,⟨true,209354728069⟩⟩,
        ⟨⟨false,18206213234⟩,⟨false,18258724115⟩⟩, ⟨⟨true,1710376261⟩,⟨true,1703243460⟩⟩,
        ⟨⟨false,166265190⟩,⟨false,167208224⟩⟩, ⟨⟨true,16817740⟩,⟨true,16694897⟩⟩,
        ⟨⟨false,1710571⟩,⟨false,1726467⟩⟩, ⟨⟨true,180027⟩,⟨true,177930⟩⟩,
        ⟨⟨false,18699⟩,⟨false,19041⟩⟩, ⟨⟨true,2078⟩,⟨true,1953⟩⟩,
        ⟨⟨false,175⟩,⟨false,274⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2848704984167⟩,⟨false,2850003378623⟩⟩,
        ⟨⟨true,210564715122⟩,⟨true,210209579112⟩⟩,
        ⟨⟨false,18289670261⟩,⟨false,18342434049⟩⟩, ⟨⟨true,1718796456⟩,⟨true,1711624394⟩⟩,
        ⟨⟨false,167124015⟩,⟨false,168072642⟩⟩, ⟨⟨true,16907862⟩,⟨true,16784255⟩⟩,
        ⟨⟨false,1719981⟩,⟨false,1735975⟩⟩, ⟨⟨true,181041⟩,⟨true,178930⟩⟩,
        ⟨⟨false,18806⟩,⟨false,19151⟩⟩, ⟨⟨true,2088⟩,⟨true,1965⟩⟩,
        ⟨⟨false,176⟩,⟨false,275⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3201503302310⟩,⟨false,3202936076322⟩⟩, [
        ⟨⟨false,3192215443942⟩,⟨false,3193647622307⟩⟩,
        ⟨⟨true,201232506793⟩,⟨true,200845620179⟩⟩,
        ⟨⟨false,18507406680⟩,⟨false,18561432681⟩⟩, ⟨⟨true,1697899335⟩,⟨true,1690673155⟩⟩,
        ⟨⟨false,166826263⟩,⟨false,167775654⟩⟩, ⟨⟨true,16791213⟩,⟨true,16667906⟩⟩,
        ⟨⟨false,1711853⟩,⟨false,1727816⟩⟩, ⟨⟨true,179981⟩,⟨true,177836⟩⟩,
        ⟨⟨false,18684⟩,⟨false,19074⟩⟩, ⟨⟨true,2094⟩,⟨true,1921⟩⟩,
        ⟨⟨false,159⟩,⟨false,306⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3201503302310⟩,⟨false,3202936076322⟩⟩,
        ⟨⟨true,202082383568⟩,⟨true,201694218440⟩⟩,
        ⟨⟨false,18591146331⟩,⟨false,18645424566⟩⟩, ⟨⟨true,1706306190⟩,⟨true,1699040655⟩⟩,
        ⟨⟨false,167685740⟩,⟨false,168640731⟩⟩, ⟨⟨true,16881301⟩,⟨true,16757232⟩⟩,
        ⟨⟨false,1721264⟩,⟨false,1737326⟩⟩, ⟨⟨true,180995⟩,⟨true,178836⟩⟩,
        ⟨⟨false,18791⟩,⟨false,19184⟩⟩, ⟨⟨true,2104⟩,⟨true,1933⟩⟩,
        ⟨⟨false,160⟩,⟨false,307⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3326671826675⟩,⟨false,3328192006468⟩⟩, [
        ⟨⟨false,3316935127998⟩,⟨false,3318455320670⟩⟩,
        ⟨⟨true,190878486249⟩,⟨true,190478707281⟩⟩,
        ⟨⟨false,19401663746⟩,⟨false,19457579587⟩⟩, ⟨⟨true,1617654945⟩,⟨true,1610210317⟩⟩,
        ⟨⟨false,174282682⟩,⟨false,175258234⟩⟩, ⟨⟨true,16076705⟩,⟨true,15949972⟩⟩,
        ⟨⟨false,1782151⟩,⟨false,1798588⟩⟩, ⟨⟨true,172921⟩,⟨true,170687⟩⟩,
        ⟨⟨false,19386⟩,⟨false,19830⟩⟩, ⟨⟨true,2042⟩,⟨true,1820⟩⟩,
        ⟨⟨false,147⟩,⟨false,342⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3326671826675⟩,⟨false,3328192006468⟩⟩,
        ⟨⟨true,191688091440⟩,⟨true,191287044213⟩⟩,
        ⟨⟨false,19489146887⟩,⟨false,19545315135⟩⟩, ⟨⟨true,1625702868⟩,⟨true,1618218747⟩⟩,
        ⟨⟨false,175177481⟩,⟨false,176158706⟩⟩, ⟨⟨true,16163237⟩,⟨true,16035729⟩⟩,
        ⟨⟨false,1791925⟩,⟨false,1808464⟩⟩, ⟨⟨true,173896⟩,⟨true,171647⟩⟩,
        ⟨⟨false,19499⟩,⟨false,19943⟩⟩, ⟨⟨true,2051⟩,⟨true,1831⟩⟩,
        ⟨⟨false,148⟩,⟨false,343⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨true,17179869184⟩,⟨false,0⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,17179869184⟩,⟨false,0⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z37B1
