import Discharge.CalEarly.P0Z22D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z22B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z22D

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

private def midA : Iv := ⟨⟨false,144955146240⟩,⟨false,148176371712⟩⟩
private def halfA : Iv := ⟨⟨false,3622495470539⟩,⟨false,3622496251919⟩⟩
private def midB : Iv := ⟨⟨false,7435538473447⟩,⟨false,7438800308638⟩⟩
private def halfB : Iv := ⟨⟨false,3668087856668⟩,⟨false,3668127685010⟩⟩
private def midDiff : Iv := ⟨⟨true,7290623936926⟩,⟨true,7290583327207⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3611939951656⟩,⟨true,3611917038249⟩⟩,
    ⟨⟨false,128620082945⟩,⟨false,128620083984⟩⟩, ⟨⟨false,9010998⟩,⟨false,9211252⟩⟩,
    ⟨⟨true,22856009⟩,⟨true,22855951⟩⟩, ⟨⟨true,11133⟩,⟨true,10888⟩⟩,
    ⟨⟨false,30106⟩,⟨false,30109⟩⟩, ⟨⟨false,12⟩,⟨false,14⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨true,1⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3611917039834⟩,⟨false,3611939969387⟩⟩,
    ⟨⟨false,128647691074⟩,⟨false,128647783732⟩⟩, ⟨⟨false,446117051⟩,⟨false,446301207⟩⟩,
    ⟨⟨true,20132978⟩,⟨true,20130938⟩⟩, ⟨⟨true,493895⟩,⟨true,493718⟩⟩,
    ⟨⟨false,23571⟩,⟨false,23581⟩⟩, ⟨⟨false,538⟩,⟨false,542⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,491204774302⟩,⟨false,491359561616⟩⟩, [
        ⟨⟨false,489279954458⟩,⟨false,489435287152⟩⟩,
        ⟨⟨true,42579122770⟩,⟨true,42551886493⟩⟩, ⟨⟨false,3838752789⟩,⟨false,3842211677⟩⟩,
        ⟨⟨true,358477725⟩,⟨true,357909599⟩⟩, ⟨⟨false,34349981⟩,⟨false,34435251⟩⟩,
        ⟨⟨true,3391224⟩,⟨true,3379116⟩⟩, ⟨⟨false,339356⟩,⟨false,341037⟩⟩,
        ⟨⟨true,34914⟩,⟨true,34657⟩⟩, ⟨⟨false,3576⟩,⟨false,3640⟩⟩, ⟨⟨true,404⟩,⟨true,353⟩⟩,
        ⟨⟨false,19⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,491204774302⟩,⟨false,491359561616⟩⟩,
        ⟨⟨true,42758599196⟩,⟨true,42731451426⟩⟩, ⟨⟨false,3855979196⟩,⟨false,3859463081⟩⟩,
        ⟨⟨true,360176717⟩,⟨true,359604486⟩⟩, ⟨⟨false,34520232⟩,⟨false,34606105⟩⟩,
        ⟨⟨true,3408707⟩,⟨true,3396516⟩⟩, ⟨⟨false,341159⟩,⟨false,342853⟩⟩,
        ⟨⟨true,35102⟩,⟨true,34846⟩⟩, ⟨⟨false,3594⟩,⟨false,3662⟩⟩, ⟨⟨true,405⟩,⟨true,357⟩⟩,
        ⟨⟨false,20⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1033505664878⟩,⟨false,1033731123733⟩⟩, [
        ⟨⟨false,1031274889050⟩,⟨false,1031501740741⟩⟩,
        ⟨⟨true,58330895263⟩,⟨true,58288608024⟩⟩, ⟨⟨false,4448571400⟩,⟨false,4453899291⟩⟩,
        ⟨⟨true,385247945⟩,⟨true,384530484⟩⟩, ⟨⟨false,35589773⟩,⟨false,35686188⟩⟩,
        ⟨⟨true,3452176⟩,⟨true,3439232⟩⟩, ⟨⟨false,342337⟩,⟨false,344112⟩⟩,
        ⟨⟨true,35097⟩,⟨true,34789⟩⟩, ⟨⟨false,3566⟩,⟨false,3678⟩⟩, ⟨⟨true,436⟩,⟨true,337⟩⟩,
        ⟨⟨false,3⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1033505664878⟩,⟨false,1033731123733⟩⟩,
        ⟨⟨true,58523698463⟩,⟨true,58481556863⟩⟩, ⟨⟨false,4466419056⟩,⟨false,4471775563⟩⟩,
        ⟨⟨true,386977363⟩,⟨true,386255520⟩⟩, ⟨⟨false,35761529⟩,⟨false,35858561⟩⟩,
        ⟨⟨true,3469737⟩,⟨true,3456709⟩⟩, ⟨⟨false,344144⟩,⟨false,345931⟩⟩,
        ⟨⟨true,35285⟩,⟨true,34979⟩⟩, ⟨⟨false,3584⟩,⟨false,3700⟩⟩, ⟨⟨true,437⟩,⟨true,341⟩⟩,
        ⟨⟨false,4⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1571106695461⟩,⟨false,1571401764255⟩⟩, [
        ⟨⟨false,1568574470597⟩,⟨false,1568871762548⟩⟩,
        ⟨⟨true,42794981166⟩,⟨true,42737452977⟩⟩, ⟨⟨false,5049417018⟩,⟨false,5056577070⟩⟩,
        ⟨⟨true,359055308⟩,⟨true,358191420⟩⟩, ⟨⟨false,36808284⟩,⟨false,36915626⟩⟩,
        ⟨⟨true,3393146⟩,⟨true,3379385⟩⟩, ⟨⟨false,345263⟩,⟨false,347129⟩⟩,
        ⟨⟨true,34966⟩,⟨true,34610⟩⟩, ⟨⟨false,3556⟩,⟨false,3716⟩⟩, ⟨⟨true,452⟩,⟨true,305⟩⟩,
        ⟨⟨true,13⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1571106695461⟩,⟨false,1571401764255⟩⟩,
        ⟨⟨true,42974615850⟩,⟨true,42917289623⟩⟩, ⟨⟨false,5067875267⟩,⟨false,5075067468⟩⟩,
        ⟨⟨true,360755125⟩,⟨true,359886582⟩⟩, ⟨⟨false,36981514⟩,⟨false,37089494⟩⟩,
        ⟨⟨true,3410631⟩,⟨true,3396784⟩⟩, ⟨⟨false,347073⟩,⟨false,348952⟩⟩,
        ⟨⟨true,35154⟩,⟨true,34800⟩⟩, ⟨⟨false,3574⟩,⟨false,3738⟩⟩, ⟨⟨true,453⟩,⟨true,309⟩⟩,
        ⟨⟨true,12⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2049650575827⟩,⟨false,2050095456803⟩⟩, [
        ⟨⟨false,2045247396965⟩,⟨false,2045695011265⟩⟩,
        ⟨⟨true,1388865127⟩,⟨true,1304592298⟩⟩, ⟨⟨false,8780796738⟩,⟨false,8791280554⟩⟩,
        ⟨⟨true,11488361⟩,⟨true,10078015⟩⟩, ⟨⟨false,70138169⟩,⟨false,70327644⟩⟩,
        ⟨⟨true,116676⟩,⟨true,91240⟩⟩, ⟨⟨false,674114⟩,⟨false,677605⟩⟩,
        ⟨⟨true,1395⟩,⟨true,798⟩⟩, ⟨⟨false,7016⟩,⟨false,7239⟩⟩, ⟨⟨true,110⟩,⟨false,86⟩⟩,
        ⟨⟨false,4⟩,⟨false,199⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2049650575827⟩,⟨false,2050095456803⟩⟩,
        ⟨⟨true,1394127161⟩,⟨true,1310139478⟩⟩, ⟨⟨false,8815971210⟩,⟨false,8826508236⟩⟩,
        ⟨⟨true,11544781⟩,⟨true,10125831⟩⟩, ⟨⟨false,70476380⟩,⟨false,70667071⟩⟩,
        ⟨⟨true,117305⟩,⟨true,91711⟩⟩, ⟨⟨false,677672⟩,⟨false,681183⟩⟩,
        ⟨⟨true,1400⟩,⟨true,800⟩⟩, ⟨⟨false,7054⟩,⟨false,7279⟩⟩, ⟨⟨true,108⟩,⟨false,84⟩⟩,
        ⟨⟨false,6⟩,⟨false,199⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,953184743850⟩,⟨false,953489773817⟩⟩, [
        ⟨⟨false,949282033670⟩,⟨false,949589386415⟩⟩,
        ⟨⟨true,84543588561⟩,⟨true,84487456344⟩⟩, ⟨⟨false,7780101365⟩,⟨false,7790016124⟩⟩,
        ⟨⟨true,739946061⟩,⟨true,738395704⟩⟩, ⟨⟨false,71923821⟩,⟨false,72148522⟩⟩,
        ⟨⟨true,7191923⟩,⟨true,7160797⟩⟩, ⟨⟨false,726027⟩,⟨false,730238⟩⟩,
        ⟨⟨true,75303⟩,⟨true,74713⟩⟩, ⟨⟨false,7772⟩,⟨false,7877⟩⟩, ⟨⟨true,853⟩,⟨true,798⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,953184743850⟩,⟨false,953489773817⟩⟩,
        ⟨⟨true,84914280615⟩,⟨true,84857732300⟩⟩, ⟨⟨false,7816172803⟩,⟨false,7826163205⟩⟩,
        ⟨⟨true,743549468⟩,⟨true,741987439⟩⟩, ⟨⟨false,72288030⟩,⟨false,72514407⟩⟩,
        ⟨⟨true,7229646⟩,⟨true,7198286⟩⟩, ⟨⟨false,729934⟩,⟨false,734178⟩⟩,
        ⟨⟨true,75716⟩,⟨true,75127⟩⟩, ⟨⟨false,7816⟩,⟨false,7924⟩⟩, ⟨⟨true,857⟩,⟨true,805⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1633810530244⟩,⟨false,1634199490793⟩⟩, [
        ⟨⟨false,1629475833231⟩,⟨false,1629866480478⟩⟩,
        ⟨⟨true,105975027378⟩,⟨true,105891165844⟩⟩, ⟨⟨false,8642640655⟩,⟨false,8655776886⟩⟩,
        ⟨⟨true,778792441⟩,⟨true,776988685⟩⟩, ⟨⟨false,73752853⟩,⟨false,73996284⟩⟩,
        ⟨⟨true,7283181⟩,⟨true,7250686⟩⟩, ⟨⟨false,730542⟩,⟨false,734884⟩⟩,
        ⟨⟨true,75566⟩,⟨true,74927⟩⟩, ⟨⟨false,7765⟩,⟨false,7918⟩⟩, ⟨⟨true,885⟩,⟨true,782⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1633810530244⟩,⟨false,1634199490793⟩⟩,
        ⟨⟨true,106365130489⟩,⟨true,106280773063⟩⟩, ⟨⟨false,8679628432⟩,⟨false,8692847170⟩⟩,
        ⟨⟨true,782441426⟩,⟨true,780625475⟩⟩, ⟨⟨false,74119332⟩,⟨false,74364482⟩⟩,
        ⟨⟨true,7321023⟩,⟨true,7288293⟩⟩, ⟨⟨false,734455⟩,⟨false,738830⟩⟩,
        ⟨⟨true,75979⟩,⟨true,75341⟩⟩, ⟨⟨false,7809⟩,⟨false,7965⟩⟩, ⟨⟨true,889⟩,⟨true,789⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2069020367033⟩,⟨false,2069470904167⟩⟩, [
        ⟨⟨false,2064471894084⟩,⟨false,2064924087748⟩⟩,
        ⟨⟨true,94467029432⟩,⟨true,94364536806⟩⟩, ⟨⟨false,9069440337⟩,⟨false,9083725784⟩⟩,
        ⟨⟨true,760673632⟩,⟨true,758777259⟩⟩, ⟨⟨false,74580251⟩,⟨false,74830644⟩⟩,
        ⟨⟨true,7243661⟩,⟨true,7210631⟩⟩, ⟨⟨false,732472⟩,⟨false,736886⟩⟩,
        ⟨⟨true,75488⟩,⟨true,74801⟩⟩, ⟨⟨false,7752⟩,⟨false,7953⟩⟩, ⟨⟨true,901⟩,⟨true,750⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2069020367033⟩,⟨false,2069470904167⟩⟩,
        ⟨⟨true,94848028855⟩,⟨true,94745072654⟩⟩, ⟨⟨false,9106842822⟩,⟨false,9121212732⟩⟩,
        ⟨⟨true,764302789⟩,⟨true,762394068⟩⟩, ⟨⟨false,74947708⟩,⟨false,75199829⟩⟩,
        ⟨⟨true,7281454⟩,⟨true,7248188⟩⟩, ⟨⟨false,736388⟩,⟨false,740836⟩⟩,
        ⟨⟨true,75901⟩,⟨true,75214⟩⟩, ⟨⟨false,7796⟩,⟨false,8000⟩⟩, ⟨⟨true,905⟩,⟨true,757⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2318217647231⟩,⟨false,2318764393648⟩⟩, [
        ⟨⟨false,2312738793375⟩,⟨false,2313287506189⟩⟩,
        ⟨⟨true,73414822404⟩,⟨true,73296349557⟩⟩, ⟨⟨false,10924971990⟩,⟨false,10941082627⟩⟩,
        ⟨⟨true,591155017⟩,⟨true,589040202⟩⟩, ⟨⟨false,90569197⟩,⟨false,90852865⟩⟩,
        ⟨⟨true,5693138⟩,⟨true,5655263⟩⟩, ⟨⟨false,886401⟩,⟨false,891518⟩⟩,
        ⟨⟨true,59916⟩,⟨true,59106⟩⟩, ⟨⟨false,9338⟩,⟨false,9588⟩⟩, ⟨⟨true,759⟩,⟨true,559⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2318217647231⟩,⟨false,2318764393648⟩⟩,
        ⟨⟨true,73710808767⟩,⟨true,73591881760⟩⟩, ⟨⟨false,10970398239⟩,⟨false,10986590026⟩⟩,
        ⟨⟨true,594006183⟩,⟨true,591878145⟩⟩, ⟨⟨false,91013893⟩,⟨false,91299497⟩⟩,
        ⟨⟨true,5723111⟩,⟨true,5684969⟩⟩, ⟨⟨false,891122⟩,⟨false,896279⟩⟩,
        ⟨⟨true,60246⟩,⟨true,59433⟩⟩, ⟨⟨false,9390⟩,⟨false,9645⟩⟩, ⟨⟨true,760⟩,⟨true,564⟩⟩,
        ⟨⟨false,29⟩,⟨false,224⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨false,773094113280⟩,⟨false,790273982464⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,773094113280⟩,⟨false,790273982464⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z22B1
